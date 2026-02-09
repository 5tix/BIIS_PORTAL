using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;

namespace BIIS_PORTAL.ola
{
    public partial class manage_for_approval_lm : System.Web.UI.Page
    {
        protected void Page_Init(object sender, EventArgs e)
        {
            string getCurrOffice = "";
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "SELECT PRESENT_DIV_CLUSTER FROM EMP_INFO WHERE USER_ID = :USER_ID";
                        cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                getCurrOffice = dr.IsDBNull(0) ? "" : dr.GetString(0);
                            }
                        }
                    }
                }
                catch (Exception)
                {
                }
            }
            datasrcManageLeaves.SelectCommand = String.Format("SELECT * FROM OLA_APPLIC WHERE USER_ID != '{0}' AND OFFICE_ID = '{1}' AND APPLIC_STATUS = '{2}'", Session["USER_ID"], getCurrOffice, lblForApprovStatus.Text);
        }        

        protected void grdvwManageLeaves_DetailRowExpandedChanged(object sender, ASPxGridViewDetailRowEventArgs e)
        {
            ASPxGridView gv = (ASPxGridView)sender;
            object keyValue = gv.GetRowValues(e.VisibleIndex, gv.KeyFieldName);
            datasrcInclusiveDates.SelectCommand = String.Format("SELECT INCL_DATE FROM OLA_DATES WHERE APPLIC_ID = '{0}' AND STATUS = '1'", keyValue);
        }

        protected void grdvwManageLeaves_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            xportr.GridViewID = "grdvwManageLeaves";
            xportr.FileName = "Leave_Applications_For_Approval_" + DateTime.Now.ToString("yyyyMMdd");
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    xportr.WritePdfToResponse();
                    break;
                case "ExportToXLS":
                    xportr.WriteXlsToResponse();
                    break;
                case "ExportToXLSX":
                    xportr.WriteXlsxToResponse();
                    break;
                default:
                    break;
            }
        }

        protected void grdvwManageLeaves_RowUpdated(object sender, DevExpress.Web.Data.ASPxDataUpdatedEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                return;
            }

            DateTime rn = DateTime.Now;
            e.NewValues["UP_DATE"] = rn;

            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "UPDATE OLA_APPLIC SET UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME, UP_DATE = :UP_DATE WHERE ID = :ID";
                        cmd.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                        cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                        cmd.Parameters.Add("UP_DATE", OracleDbType.Date).Value = rn;
                        cmd.Parameters.Add("ID", OracleDbType.Varchar2).Value = e.Keys["ID"];
                        cmd.ExecuteNonQuery();
                    }
                }
                catch (Exception ex)
                {
                    lblMsg.CssClass = "red-text";
                    lblMsg.Text = "Your request could not be completed. Please try again later. \n Error Details: \n" + ex.Message;
                    return;
                }
            }
        }

        protected void grdvwViewCredits_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            xportr.GridViewID = "grdvwViewCredits";
            xportr.FileName = "Leave_Credits_" + cmbxEmployees.Text + "_" + DateTime.Now.ToString("yyyyMMdd");
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    xportr.WritePdfToResponse();
                    break;
                case "ExportToXLS":
                    xportr.WriteXlsToResponse();
                    break;
                case "ExportToXLSX":
                    xportr.WriteXlsxToResponse();
                    break;
                default:
                    break;
            }
        }

        protected void grdvwInclusiveDates_CustomColumnDisplayText(object sender, ASPxGridViewColumnDisplayTextEventArgs e)
        {
            if (e.Column.Caption == "No.")
            {
                e.DisplayText = ((e.VisibleRowIndex) + 1).ToString();
            }
        }
    }
}