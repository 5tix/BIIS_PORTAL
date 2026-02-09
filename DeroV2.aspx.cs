using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL
{
    public partial class DeroV2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (IsPostBack)
            {
                var connStr = ConfigurationManager.ConnectionStrings["BI_DERO_RMF_CONN"].ConnectionString;
                var dero = new DerogatoryV2();

                DateTime? dob;

                if (dateBdate.Value == null)
                {
                    dob = null;
                }
                else
                {
                    dob = dateBdate.Date;
                }


                // default sort descending
                var hits = dero.GenerateSQL<DeroResult>(connStr, "CONSO_DISS_RMF", "FULLNAME", txtName.Text, txtPassportNumber.Text, dob, 60, "CTRL_NO", "DERO_TYPE", "DERO_STATUS", "FULLNAME", "SURNAME", "FIRSTNAME", "MIDDLENAME", "BIRTHDATE", "PASSPORT_NO", "CASE_DESC", "ORD_REF_NO", "ORD_DATE");


                var txtSearchNameWordCount = txtName.Text.Split(' ').Where(w => !string.IsNullOrEmpty(w)).Count();

                foreach (var hit in hits)
                {
                    if (hit.SCORE < 100)
                    {
                        // if score is not 100 skip function - Get 100 only
                        break;
                    }

                    if (hit.SCORE == 100.99f)
                    {
                        continue;
                    }

                    var count = hit.FULLNAME.Split(' ').Where(w => !string.IsNullOrEmpty(w)).Distinct().Count();

                    if (count == txtSearchNameWordCount)
                    {
                        hit.SCORE = 100.8f;
                    }

                    if (dob.HasValue)
                    {
                        if (hit.BIRTHDATE.HasValue)
                        {
                            hit.SCORE = dob.Value.Date == hit.BIRTHDATE.Value.Date ? 100.9f : hit.SCORE;
                        }
                    }
                }

                //order by descending again
                hits = hits.OrderByDescending(o => o.SCORE);

                gridDero.DataSource = hits;
                gridDero.DataBind();
            }


        }

        public class DerogatoryV2
        {

            /// <summary>
            /// Derogatory SQL with required name.
            /// </summary>
            /// <param name="connStr"></param>
            /// <param name="tableName"></param>
            /// <param name="nDataColumn"></param>
            /// <param name="name"></param>
            /// <param name="passportNumber"></param>
            /// <param name="bdate"></param>
            /// <param name="limit"></param>
            /// <param name="columns"></param>
            /// <returns></returns>
            public IEnumerable<T> GenerateSQL<T>(string connStr, string tableName, string nDataColumn, string name, string passportNumber = null, DateTime? bdate = null, int limit = 60, params string[] columns) where T : class
            {

                if (string.IsNullOrEmpty(tableName))
                {
                    throw new ArgumentNullException("tableName");
                }

                if (string.IsNullOrEmpty(nDataColumn))
                {
                    throw new ArgumentNullException("nDataColumn");
                }

                if (string.IsNullOrEmpty(name))
                {
                    throw new ArgumentNullException("name");
                }

                if (limit < 0 || limit > 100)
                {
                    throw new ArgumentOutOfRangeException("limit");
                }

                var dynParam = new DynamicParameters();
                var sb = new StringBuilder();

                string sqlHere;
                string sqlColumns = string.Join(", ", columns);

                if (!string.IsNullOrEmpty(passportNumber))
                {
                    sqlHere = "(CASE WHEN PASSPORT_NO = :PassportNumber THEN 100.99 ELSE SCORE(1)  END) AS SCORE, (CASE WHEN PASSPORT_NO = :PassportNumber THEN 'YES' ELSE 'NO'  END) AS PPHIT, ";
                }
                else
                {
                    sqlHere = "SCORE(1) as SCORE, ";
                }

                sb.Append($"SELECT /*+ FIRST_ROWS */ {sqlHere} {sqlColumns} FROM {tableName} WHERE ");

                dynParam.Add("name", name);

                if (bdate.HasValue)
                {
                    string strBdate = bdate.Value.ToString("yyyyMMdd");

                    if (!string.IsNullOrEmpty(passportNumber))
                    {

                        sb.Append(" ((CONTAINS(FULLNAME, 'ndata( FULLNAME,' || :name || ') ', 1) >= :scorelimit) ");
                        sb.Append(" AND (BIRTHDATE IS NULL OR BIRTHDATE = TO_DATE(:dob, 'YYYYMMDD')) ");

                        dynParam.Add("dob", strBdate);

                        sb.Append(" OR PASSPORT_NO = :passportNumber) ");
                        dynParam.Add("passportNumber", passportNumber);
                    }
                    else
                    {
                        sb.Append(" (CONTAINS(FULLNAME, 'ndata( FULLNAME,' || :name || ') ', 1) >= :scorelimit) ");
                        sb.Append(" AND (BIRTHDATE IS NULL OR BIRTHDATE = TO_DATE(:dob, 'YYYYMMDD')) ");

                        dynParam.Add("dob", strBdate);
                    }

                }
                else
                {
                    sb.Append(" (CONTAINS(FULLNAME, 'ndata( FULLNAME,' || :name || ') ', 1) >= :scorelimit) ");

                    if (!string.IsNullOrEmpty(passportNumber))
                    {
                        sb.Append(" OR PASSPORT_NO = :passportNumber");
                        dynParam.Add("passportNumber", passportNumber);
                    }

                }


                sb.Append(" ORDER BY SCORE DESC");

                dynParam.Add("scorelimit", limit);


                var sql = sb.ToString();

                IEnumerable<T> result = new List<T>();

                using (var dbConnect = new OracleConnection(connStr))
                {
                    dbConnect.Open();
                    result = dbConnect.Query<T>(sql, dynParam);
                    dbConnect.Close();
                }


                //



                return result;


            }

        }

        public interface IDeroResult
        {
            string PPHIT { get; set; }
            int SCORE { get; set; }
        }

        public class DeroResult
        {

            public string PPHIT { get; set; }
            public string CTRL_NO { get; set; }
            public DateTime? ORD_DATE { get; set; }
            public string CASE_DESC { get; set; }
            public string DERO_TYPE { get; set; }
            public string DERO_STATUS { get; set; }
            public string FULLNAME { get; set; }
            public string SURNAME { get; set; }
            public string FIRSTNAME { get; set; }
            public string MIDDLENAME { get; set; }
            public DateTime? BIRTHDATE { get; set; }
            public string PASSPORT_NO { get; set; }
            public string ORD_REF_NO { get; set; }
            public float SCORE { get; set; }

            public string STATUS_DISPLAY
            {
                get
                {
                    if (DERO_STATUS == "1")
                    {
                        return "ACTIVE";
                    }
                    else if (DERO_STATUS == "2")
                    {
                        return "LIFTED";
                    }
                    else
                    {
                        return DERO_STATUS;
                    }
                }
            }
        }



    }
}

