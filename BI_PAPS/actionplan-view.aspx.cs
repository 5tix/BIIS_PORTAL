using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using System.Configuration;
using Oracle.ManagedDataAccess.Client;
using Dapper;
using DevExpress.Data;
using System.Windows.Forms;
namespace BIIS_PORTAL.BI_PAPS
{
    public partial class actionplan_view : System.Web.UI.Page
    {
        string papsId;
        protected void Page_Load(object sender, EventArgs e)
        {
            //TEST
            //Session["USER_LOC_CODE"] = "101";
            //Session["USER_LOC_NAME"] = "TEST LOCATION";
            //Session["USER_ID"] = "DE854B2009844B8099E8F457E852F0CD";
            //Session["USERNAME"] = "cd";
            //Session["FULLNAME"] = "Datinguinoo, Ken";

            papsId = Request.QueryString["papsId"];

            if (Request.QueryString["papsId"] == null)
            {
                Response.Redirect("plans-prog-view.aspx");
                return;
            }


            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_PAPS"].ConnectionString))
            {
                string dbCommandString = "UPDATE PAPS_ACTIONPLAN SET STATUS = 'DELAYED' WHERE STATUS = 'ONGOING' AND TO_CHAR(DEADLINE,'mm-dd-yyyy') < TO_CHAR(SYSDATE,'mm-dd-yyyy')";


                dbConnect.Open();
                dbConnect.Execute(dbCommandString);
                dbConnect.Close();

            }


        }

        protected void ColoredStatus_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "STATUS")
            {
                try
                {
                    if (Convert.ToString(e.GetValue("STATUS").ToString()) == "CANCELLED")
                    {
                        e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#D3D3D3");
                        e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#000000");
                    }
                }

                catch (Exception ee)
                {

                }
            }
        }
    }
}