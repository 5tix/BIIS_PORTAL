using DevExpress.XtraBars;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL
{
    public partial class DeroImage : System.Web.UI.Page
    {
        public string paramVal = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                if (txt_searchName.Text != "")
                {
                    Sql_filePath.SelectCommand = string.Format("SELECT * FROM IMAGE_REG_INDICES  WHERE   (REFERENCE_NUMBER LIKE '%{0}%'  OR FOLDER_NUMBER  LIKE '%{0}%' OR SUBJECT_PROFILE LIKE '%{0}%')", txt_searchName.Text.Replace(" ", "%").ToUpper());
                    gridDeroResult.DataSourceID = "Sql_filePath";
                    gridDeroResult.DataBind();
                }
            }
            else
            {
                if (Request.QueryString["val1"] != null)
                {
                    paramVal = Request.QueryString["val1"].Replace(" ", "%").ToUpper();
                    Sql_filePath.SelectCommand = string.Format("SELECT * FROM IMAGE_REG_INDICES  WHERE   (REFERENCE_NUMBER LIKE '%{0}%'  OR FOLDER_NUMBER  LIKE '%{0}%' OR SUBJECT_PROFILE LIKE '%{0}%')", paramVal);
                    gridDeroResult.DataSourceID = "Sql_filePath";
                    gridDeroResult.DataBind();
                    txt_searchName.Text = paramVal.Replace("%", " ");
                }
            }
        }

        protected void cb_getrefnumber_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {

        }
        protected void cb_search_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            //Sql_filePath.SelectCommand = string.Format("SELECT * FROM IMAGE_REG_INDICES  WHERE   (REFERENCE_NUMBER LIKE '%{0}%'  OR FOLDER_NUMBER  LIKE '%{0}%' OR SUBJECT_PROFILE LIKE '%{0}%')", txt_searchName.Text.Replace(" ", "%").ToUpper());
            //gridDeroResult.DataSourceID = "Sql_filePath";
            //gridDeroResult.DataBind();
        }

        protected void cb_getdocumentpath_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            Session["DOC_PATH"] = gridDeroResult.GetRowValues(gridDeroResult.FocusedRowIndex, "DOCUMENT_PATH").ToString();
            Session["REFERENCE_NO"] = gridDeroResult.GetRowValues(gridDeroResult.FocusedRowIndex, "REFERENCE_NUMBER").ToString();

        }

        private string clientIPdr()
        {
            string workstation_ip = Request.UserHostAddress;

            return workstation_ip;

        }
        private string clientPCnameDR()
        {
            string computer_name = System.Net.Dns.GetHostEntry(Request.UserHostName).HostName;

            return computer_name;

        }
    }

}