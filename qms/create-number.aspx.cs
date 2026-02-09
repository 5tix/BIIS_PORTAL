using BIIS_PORTAL._1Public;
using DevExpress.Web;
using Oracle.DataAccess.Client;
using System;
using System.Configuration;

namespace BIIS_PORTAL.queuing
{
    public partial class create_number : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            txtTransaction.Focus();
            datasrcQueuing.SelectCommand = string.Format("SELECT ID, Q_NO, TRANS_OFFICE_ID, FULLNAME, DATE_CREATED FROM Q_MAIN WHERE TRANS_OFFICE_ID = '{0}' AND TRUNC(Q_DATE) = TRUNC(TO_DATE('{1}', 'MM/dd/yyyy')) ORDER BY DATE_CREATED DESC", txtTransaction.Value, DateTime.Now.ToString("MM/dd/yyyy"));
            datasrcQueuing.DataBind();
        }

        protected void txtTransaction_SelectedIndexChanged(object sender, EventArgs e)
        {
            //datasrcQueuing.SelectCommand = string.Format("SELECT ID, Q_NO, TRANS_OFFICE_ID, FULLNAME, DATE_CREATED FROM Q_MAIN WHERE TRANS_OFFICE_ID = '{0}' AND TRUNC(Q_DATE) = TRUNC(TO_DATE('{1}', 'MM/dd/yyyy')) ORDER BY DATE_CREATED DESC", txtTransaction.Value, DateTime.Now.ToString("MM/dd/yyyy"));
            //datasrcQueuing.DataBind();
        }

        void insertQueue()
        {
            string result = " ";
            string fname = txtFname.Text.ToUpper().Trim();
           // string mname = txtMname.Text.ToUpper().Trim();
           // string lname = txtLname.Text.ToUpper().Trim();
            string fullname = fname;
            string qstatus = "FOR RECEIVING";
            DateTime rn = DateTime.Now;

           

            //if (mname != "N/A" & mname != "NA" & mname != "-")
            //{
            //    fullname = fullname + " " + mname;
            //}

            //if (lname != "N/A" & lname != "NA" & lname != "-")
            //{
            //    fullname = fullname + " " + lname;
            //}







            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_QMS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {

                        Int32 qnum = 1;

                        if (string.IsNullOrWhiteSpace(fname))
                        {
                            fullname = "CLIENT" + " " + qnum;
                        }

                        cmd.Parameters.Clear();
                        try
                        {
                            cmd.CommandText = string.Format("SELECT MAX(Q_NO) FROM Q_MAIN WHERE TRANS_OFFICE_ID = '{0}' AND TRUNC(Q_DATE) = TRUNC(TO_DATE('{1}', 'MM/dd/yyyy'))", txtTransaction.Value, rn.ToString("MM/dd/yyyy"));
                            using (OracleDataReader dr = cmd.ExecuteReader())
                            {
                                while (dr.Read())
                                {
                                    qnum = dr.GetInt32(0) + 1;
                                }
                            }
                        }
                        catch (Exception)
                        {
                        }

                        if (string.IsNullOrWhiteSpace(fname))
                        {
                            fullname = "CLIENT" + " " + qnum;
                        }

                        cmd.CommandText = "INSERT INTO Q_MAIN (TRANS_OFFICE_ID, Q_DATE, Q_NO, Q_STATUS, FULLNAME, FIRSTNAME, LASTNAME, MIDDLENAME, DATE_CREATED, UP_BY_USER_ID, UP_BY_FULLNAME, UP_DATE) VALUES (:TRANS_OFFICE_ID, :Q_DATE, :Q_NO, :Q_STATUS, :FULLNAME, :FIRSTNAME, :LASTNAME, :MIDDLENAME, :DATE_CREATED, :UP_BY_USER_ID, :UP_BY_FULLNAME, :UP_DATE)";

                        cmd.Parameters.Add("TRANS_OFFICE_ID", OracleDbType.Varchar2).Value = txtTransaction.Value;
                        cmd.Parameters.Add("Q_DATE", OracleDbType.Date).Value = rn;
                        cmd.Parameters.Add("Q_NO", OracleDbType.Varchar2).Value = qnum;
                        cmd.Parameters.Add("Q_STATUS", OracleDbType.Varchar2).Value = qstatus;
                        cmd.Parameters.Add("FULLNAME", OracleDbType.Varchar2).Value = fullname;
                        cmd.Parameters.Add("FIRSTNAME", OracleDbType.Varchar2).Value = "";
                        cmd.Parameters.Add("LASTNAME", OracleDbType.Varchar2).Value = "";
                        cmd.Parameters.Add("MIDDLENAME", OracleDbType.Varchar2).Value = "";
                       // cmd.Parameters.Add("BIRTHDATE", OracleDbType.Date).Value = txtBdate.Value;
                      //  cmd.Parameters.Add("SEX", OracleDbType.Varchar2).Value = txtSex.Value;
                        cmd.Parameters.Add("DATE_CREATED", OracleDbType.Date).Value = rn;
                        cmd.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                        cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                        cmd.Parameters.Add("UP_DATE", OracleDbType.Date).Value = rn;

                        if (cmd.ExecuteNonQuery() > 0)
                        {
                            result = "Queued!" + qnum + "!" + fullname + "!" + txtBdate.Text;
                        }
                    }
                }
                catch (Exception ex)
                {
                    result = "Error!" + ex.Message;
                }
            }
        }

        protected void clbckSubmit_Callback(object source, CallbackEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Result = Module1.errorMessageHelper("error", "Try again later or contact the MISD");
                return;
            }

            //if ((txtTransaction.Value == null) || (txtFname.Value == null) || (txtLname.Value == null))
            //{
            //    return;
            //}

            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_QMS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                }
                catch (Exception)
                {
                    e.Result = Module1.errorMessageHelper("Connection error", "Try again later or contact the MISD");
                    return;
                }

                using (OracleTransaction tran = conn.BeginTransaction())
                {
                    try
                    {
                        using (OracleCommand cmd = conn.CreateCommand())
                        {
                            cmd.Transaction = tran;
                            insertQueue();
                            tran.Commit();
                        }
                    }
                    catch (Exception)
                    {
                        try
                        {
                            tran.Rollback();
                            e.Result = Module1.errorMessageHelper("Transaction failed", "Try again later or contact the MISD");
                            return;
                        }
                        catch (Exception)
                        {
                            e.Result = Module1.errorMessageHelper("error", "Try again later or contact the MISD");
                        }
                    }
                }
            }
        }

    }

}