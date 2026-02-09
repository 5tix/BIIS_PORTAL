using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.BIeti
{
    public partial class training_info : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void training_grid_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            e.NewValues["CREATED_BY"] = Session["USER_ID"];
            e.NewValues["DATE_CREATED"] = DateTime.Now;
        }

        protected void training_grid_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {

        }
        protected void cb_image_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
          var emp_id =  training_grid.GetRowValues(training_grid.FocusedRowIndex, "ID").ToString();

            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO CTR_TRAINING_CERT (EMP_IMG_ID, CERT_IMAGE, IMAGE_DESC, DATE_CREATED, CREATED_BY, IMAGE_TYPE) VALUES (:EMP_IMG_ID, :CERT_IMAGE, :IMAGE_DESC, :DATE_CREATED, :CREATED_BY, :IMAGE_TYPE)");
                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":EMP_IMG_ID", OracleDbType.Varchar2).Value = emp_id;
                    cmd.Parameters.Add(":CERT_IMAGE", OracleDbType.Blob).Value = biProfileImg.ContentBytes;
                    cmd.Parameters.Add(":IMAGE_DESC", OracleDbType.Varchar2).Value = image_desc.Text;
                    cmd.Parameters.Add(":DATE_CREATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":CREATED_BY", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":IMAGE_TYPE", OracleDbType.Varchar2).Value = iameg_type.Value;
                    cmd.ExecuteNonQuery();
                }
            }


        }
    }
}