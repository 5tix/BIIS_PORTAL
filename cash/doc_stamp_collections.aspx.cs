using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Threading.Tasks;
using BI_Domain.Domain.bi_vims_db.Models;
using BI_Domain.Domain.bi_vims_dba_22;
using Dapper;
using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;

namespace BIIS_PORTAL.cash
{
    public partial class doc_stamp_collections : System.Web.UI.Page
    {
        protected async void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                deDate.Value = DateTime.Now.Date;


            gvCollections.DataSource =
                await DocStampCollectionsRepository.GetAllReleasedByOrDateOrTellerAsync(deDate.Date, Convert.ToString(cmbTeller.Value));
            gvCollections.DataBind();
        }

        protected void gvCollections_OnCustomColumnDisplayText(object sender, ASPxGridViewColumnDisplayTextEventArgs e)
        {
            if (e.Column.Caption == "NO.")
            {
                e.DisplayText = (e.VisibleIndex + 1).ToString();
            }
        }
    }

    public class AppApplicMstr : ApplicMstr
    {
        public AppProfileMstr AppProfileMstr { get; set; }
    }

    public class AppProfileMstr : ProfileMstr
    {
        public string PayorName => $"{LASTNAME}, {FIRSTNAME} {MIDDLENAME}";
    } 

    public class DocStampCollectionsReport
    {
        public string REPORT_DATE { get; set; }
        public string CASHIER { get; set; }
        public string PREPARED_BY { get; set; }
        public IEnumerable<AppApplicMstr> ApplicMstrs { get; set; }
        public double TOTAL_AMOUNT { get; set; }
    }

    public class DocStampCollectionsRepository
    {
        private static async Task<T> StaticWithConnectionAsync<T>(Func<IDbConnection, Task<T>> getData, IDbConnection dbConnection = null, string connectionStringName = "BIVAIS_OracleDataAccessClient")
        {
            try
            {
                if (dbConnection != null)
                    return await getData(dbConnection);

                using (IDbConnection oracleConnection = new OracleConnection(ConfigurationManager.ConnectionStrings[connectionStringName].ConnectionString))
                {
                    return await getData(oracleConnection);
                }

            }
            catch (Exception exception)
            {
                throw new Exception(exception.ToString(), exception);
            }
        }

        public static async Task<IEnumerable<AppApplicMstr>> GetAllReleasedByOrDateOrTellerAsync(DateTime orDate, string teller)
        {
            string query = !string.IsNullOrWhiteSpace(teller)
                ? "SELECT A.APPLIC_ID, B.PROFILE_ID, B.LASTNAME, B.FIRSTNAME, B.MIDDLENAME, C.APPLIC_ID, C.MORDATE, C.MORNO, C.TELLER, D.APPLIC_ID, D.ITEM_ID, D.ITEM_FEE, E.USER_ID, E.USER_NAM FROM APPLIC_MSTR A INNER JOIN PROFILE_MSTR B ON A.PROFILE_ID = B.PROFILE_ID INNER JOIN ORMISC C ON A.APPLIC_ID = C.APPLIC_ID INNER JOIN ASSESS_ITEMS D ON A.APPLIC_ID = D.APPLIC_ID INNER JOIN USERTAB1 E ON C.TELLER = E.USER_ID WHERE C.MORDATE = :MORDATE AND C.MORSTAT = 'RELEASED' AND D.ITEM_ID = '20231' AND C.TELLER = :TELLER"
                : "SELECT A.APPLIC_ID, B.PROFILE_ID, B.LASTNAME, B.FIRSTNAME, B.MIDDLENAME, C.APPLIC_ID, C.MORDATE, C.MORNO, C.TELLER, D.APPLIC_ID, D.ITEM_ID, D.ITEM_FEE, E.USER_ID, E.USER_NAM FROM APPLIC_MSTR A INNER JOIN PROFILE_MSTR B ON A.PROFILE_ID = B.PROFILE_ID INNER JOIN ORMISC C ON A.APPLIC_ID = C.APPLIC_ID INNER JOIN ASSESS_ITEMS D ON A.APPLIC_ID = D.APPLIC_ID INNER JOIN USERTAB1 E ON C.TELLER = E.USER_ID WHERE C.MORDATE = :MORDATE AND C.MORSTAT = 'RELEASED' AND D.ITEM_ID = '20231'";
            return await StaticWithConnectionAsync(async connection => await connection.QueryAsync<AppApplicMstr, AppProfileMstr, OrMisc, AssessItems, UserTab1, AppApplicMstr>(query,
                (applicMstr, profileMstr, orMisc, assessItems, userTab1) =>
                {
                    applicMstr.AppProfileMstr = profileMstr;
                    applicMstr.OrMisc = orMisc;
                    applicMstr.AssessItems = assessItems;
                    applicMstr.OrMisc.UserTab1 = userTab1;
                    return applicMstr;
                }, new { MORDATE = orDate, TELLER = teller }, splitOn: "APPLIC_ID,PROFILE_ID,APPLIC_ID,APPLIC_ID,USER_ID"));
        }

        public static async Task<UserTeller> GetAsync(string userId)
        {
            return await StaticWithConnectionAsync(async connection =>
                await connection.QueryFirstOrDefaultAsync<UserTeller>(
                    "SELECT * FROM USER_TELLER WHERE USER_ID = :USER_ID", new { USER_ID = userId }));
        }
    }
}