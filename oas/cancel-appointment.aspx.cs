using System;
using System.Collections.Generic;
using System.Data;
using System.Data.OleDb;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;
using System.Configuration;
using DevExpress.Web;
using System.IO;

namespace BIIS_PORTAL.eservices
{
    public partial class cancel_appointment : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void grid1_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {

            
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }

            string remarks = null;
            string appointmentID = null;
            remarks = "Is_Deleted prev: " + e.OldValues["IS_DELETED"] + " new: " + e.NewValues["IS_DELETED"];
            appointmentID = e.OldValues["TRANSACTION_ID"].ToString();

            try
            {
                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ESERVICES_OracleDataAccessClient"].ConnectionString))
                {
                    string dbCommandString = "INSERT INTO CANCELLED_APPOINTMENTS (APPOINTMENT_ID, REMARKS, UP_DATE, UP_BY_USER_ID, UP_BY_FULLNAME) VALUES (:APPOINTMENT_ID, :REMARKS, :UP_DATE, :UP_BY_USER_ID, :UP_BY_FULLNAME)";
                    using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                    {
                        dbCommand.Parameters.Add("APPOINTMENT_ID", appointmentID);
                        dbCommand.Parameters.Add("REMARKS", remarks);
                        dbCommand.Parameters.Add("UP_DATE", DateTime.Now);
                        dbCommand.Parameters.Add("UP_BY_USER_ID", Session["USER_ID"].ToString());
                        dbCommand.Parameters.Add("UP_BY_FULLNAME", Session["FULLNAME"].ToString());


                        dbConnect.Open();
                        dbCommand.ExecuteNonQuery();
                        dbConnect.Close();
                    }

                }

            }
            catch (Exception ee)
            {
                string ex = ee.ToString();
            }


          
        }

        protected void grid1_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "IS_DELETED")
            {
                if (e.GetValue("IS_DELETED").ToString() == "1")
                {
                    e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ff0000");
                }
                else if (e.GetValue("IS_DELETED").ToString() == "0")
                {
                    e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#004e00");
                }
            }
        }
    }
}