using BIIS_PORTAL.Expats.Repository.Tables;
using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.Expats
{
    public partial class registration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void gridARPS_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            var name = $"{txtSurname.Text}  {txtGivenName.Text}";

            var sql = "SELECT \"FullName\", \"SearchName\", \"LocationCode\", \"Id\", \"SSRN\", \"LastName\", \"FirstName\", \"MiddleName\", \"Suffix\", \"BirthDate\", \"Sex\", \"Citizenship\", \"CivilStatus\", \"MobileNumber\", \"EMail\", \"BloodType\", \"Weight\", \"Height\", \"HairColor\", \"EyeColor\", \"Race\", \"Complexion\", \"BodyBuild\", \"BodyMarks\", \"LanguageSpoken\", \"Others\", \"VisaStatus\", \"ModifiedBy\", \"Modified\", \"CreatedById\", \"CreatedBy\", \"Created\", \"OptimisticLockField\", \"GCRecord\", \"SSRNTemp\", CQ_SEARCH FROM \"Profile\" WHERE CATSEARCH(CQ_SEARCH, '" + name + "' , null) > 0   ";

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["CONN_EXPATS"].ConnectionString))
            {
                gridARPS.DataSource = conn.Query<Profile>(sql);
                gridARPS.DataBind();
            }


        }
    }
}