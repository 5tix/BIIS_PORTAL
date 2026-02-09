using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using DevExpress.XtraReports.UI;
using System.Net.Mail;
using DevExpress.XtraPrinting;
using DevExpress.XtraReports.Parameters;
using DevExpress.XtraReports.Expressions;
using System.Threading.Tasks;
namespace BIIS_PORTAL.ecc_approval.Helper
{
    public class EmailProvider
    {
        ConnectionString constring = new ConnectionString();
        public void StatusUpdate(string EmailID)
        {
            using (var conn = constring.GetConnection())
            {
                conn.Open();
                string query = "UPDATE ECC_EMAIL_PROVIDER SET STATUS = :STATUS";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = "0";
                    cmd.ExecuteNonQuery();
                }
            }
            UpdateActive(EmailID);
        }

        void UpdateActive(string EmailID) {

            using (var conn = constring.GetConnection())
            {
                conn.Open();
                string query = "UPDATE ECC_EMAIL_PROVIDER SET STATUS = :STATUS WHERE (ID = :ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = "1";
                    cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = EmailID;
                    cmd.ExecuteNonQuery();
                }
            }

        }
    }
}