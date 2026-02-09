using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;

namespace BIIS_PORTAL.ola
{
    public partial class apply_manage_leaves : System.Web.UI.Page
    {
        protected void Page_Init(object sender, EventArgs e)
        {
            txtEmpName.Text = Session["FULLNAME"].ToString();
            datasrcManageLeaves.SelectCommand = String.Format("SELECT * FROM OLA_APPLIC WHERE USER_ID = '{0}'", Session["USER_ID"]);            
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            datasrcViewCredits.SelectCommand = String.Format("SELECT * FROM OLA_CREDITS WHERE USER_ID = '{0}' AND LEAVE_TYPE = '{1}'", Session["USER_ID"], cmbxLeaveType.Text);
        }

            int NewApplicNo()
        {
            int lstSeq = 1;
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "SELECT MAX(ID) + 1 FROM OLA_APPLIC";
                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                lstSeq = dr.IsDBNull(0) ? 1 : dr.GetInt32(0);
                            }
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblMsg.CssClass = "red-text";
                    lblMsg.Text = "Your request could not be completed. Please try again later. \n Error Details: \n" + ex.Message;
                }
                return lstSeq;
            }
        }

        string UserOfficeID()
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
                catch (Exception ex)
                {
                    lblMsg.CssClass = "red-text";
                    lblMsg.Text = "Your request could not be completed. Please try again later. \n Error Details: \n" + ex.Message;
                }
                return getCurrOffice;
            }
        }

        protected void ucAttachments_FileUploadComplete(object sender, DevExpress.Web.FileUploadCompleteEventArgs e)
        {
            if (!e.IsValid)
            {
                return;
            }
            string fileName = e.UploadedFile.FileName;
            Session["OLA_UPLOADED_FILE_CONTENT_BYTES"] = e.UploadedFile.FileBytes;
            Session["OLA_UPLOADED_FILE_NAME"] = e.UploadedFile.FileName;
            e.CallbackData = fileName;
        }

        protected void clbkpnlLeaveForm_Callback(object sender, CallbackEventArgsBase e)
        {
            DateTime rn = DateTime.Now;
            int newID = NewApplicNo();
            string userOffice = UserOfficeID();

            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "INSERT INTO OLA_APPLIC (ID, USER_ID, OFFICE_ID, TYPE, TYPE_OTHERS, VL_LOCATION, SL_LOCATION, LOCATION_ABROAD, LOCATION_HOSPITAL, REMARKS, COMMUTATION, WORKING_DAYS, ATTACHMENT, ATTACHMENT_NAME, UP_BY_USER_ID, UP_BY_FULLNAME, DATE_CREATED) VALUES (:ID, :USER_ID, :OFFICE_ID, :TYPE, :TYPE_OTHERS, :VL_LOCATION, :SL_LOCATION, :LOCATION_ABROAD, :LOCATION_HOSPITAL, :REMARKS, :COMMUTATION, :WORKING_DAYS, :ATTACHMENT, :ATTACHMENT_NAME, :UP_BY_USER_ID, :UP_BY_FULLNAME, :DATE_CREATED)";
                        cmd.Parameters.Add("ID", OracleDbType.Decimal).Value = newID;
                        cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                        cmd.Parameters.Add("OFFICE_ID", OracleDbType.Varchar2).Value = userOffice;
                        cmd.Parameters.Add("TYPE", OracleDbType.Varchar2).Value = txtLeaveType.Value;
                        cmd.Parameters.Add("TYPE_OTHERS", OracleDbType.Varchar2).Value = txtOtherLeaveType.Text.Trim();
                        cmd.Parameters.Add("VL_LOCATION", OracleDbType.Varchar2).Value = txtLocationVL.Value;
                        cmd.Parameters.Add("SL_LOCATION", OracleDbType.Varchar2).Value = txtLocationSL.Value;
                        cmd.Parameters.Add("LOCATION_ABROAD", OracleDbType.Varchar2).Value = txtLocationAbroad.Text.Trim();
                        cmd.Parameters.Add("LOCATION_HOSPITAL", OracleDbType.Varchar2).Value = txtLocationHospital.Text.Trim();
                        cmd.Parameters.Add("REMARKS", OracleDbType.Varchar2).Value = txtRemarks.Text.Trim();
                        cmd.Parameters.Add("COMMUTATION", OracleDbType.Varchar2).Value = txtCommutation.Value;
                        cmd.Parameters.Add("WORKING_DAYS", OracleDbType.Decimal).Value = calInclDates.SelectedDates.Count;
                        if (tokenUploadedFiles.Tokens.Count > 0)
                        {
                            cmd.Parameters.Add("ATTACHMENT", OracleDbType.Blob).Value = Session["OLA_UPLOADED_FILE_CONTENT_BYTES"];
                            cmd.Parameters.Add("ATTACHMENT_NAME", OracleDbType.Varchar2).Value = Session["OLA_UPLOADED_FILE_NAME"];
                        }
                        else
                        {
                            cmd.Parameters.Add("ATTACHMENT", OracleDbType.Blob).Value = null;
                            cmd.Parameters.Add("ATTACHMENT_NAME", OracleDbType.Varchar2).Value = null;
                        }
                        cmd.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                        cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                        cmd.Parameters.Add("DATE_CREATED", OracleDbType.Date).Value = rn;
                        cmd.ExecuteNonQuery();
                        cmd.Parameters.Clear();

                        foreach (DateTime selDate in calInclDates.SelectedDates)
                        {
                            cmd.CommandText = "INSERT INTO OLA_DATES (APPLIC_ID, INCL_DATE, STATUS, UP_BY_USER_ID, UP_BY_FULLNAME, UP_DATE) VALUES (:APPLIC_ID, :INCL_DATE, :STATUS, :UP_BY_USER_ID, :UP_BY_FULLNAME, :UP_DATE)";
                            cmd.Parameters.Add("APPLIC_ID", OracleDbType.Decimal).Value = newID;
                            cmd.Parameters.Add("INCL_DATE", OracleDbType.Date).Value = selDate;
                            cmd.Parameters.Add("STATUS", OracleDbType.Varchar2).Value = "1";
                            cmd.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                            cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                            cmd.Parameters.Add("UP_DATE", OracleDbType.Date).Value = rn;
                            cmd.ExecuteNonQuery();
                            cmd.Parameters.Clear();
                        }

                        ASPxEdit.ClearEditorsInContainer(clbkpnlLeaveForm);
                        lblMsg.CssClass = "green-text";
                        lblMsg.Text = "Leave Applic #: " + newID + " submitted successfully.";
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


        protected void grdvwManageLeaves_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            xportr.GridViewID = "grdvwManageLeaves";
            xportr.FileName = "Leave_Applications_" + DateTime.Now.ToString("yyyyMMdd");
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

        protected void grdvwViewCredits_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            xportr.GridViewID = "grdvwViewCredits";
            xportr.FileName = "Leave_Credits_" + cmbxLeaveType.Text + "_" + DateTime.Now.ToString("yyyyMMdd");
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

        protected void grdvwManageLeaves_DetailRowExpandedChanged(object sender, ASPxGridViewDetailRowEventArgs e)
        {
            ASPxGridView gv = (ASPxGridView)sender;
            object keyValue = gv.GetRowValues(e.VisibleIndex, gv.KeyFieldName);
            datasrcInclusiveDates.SelectCommand = String.Format("SELECT INCL_DATE FROM OLA_DATES WHERE APPLIC_ID = '{0}' AND STATUS = '1'", keyValue);
        }

        protected void clbckCancelApplic_Callback(object source, CallbackEventArgs e)
        {

            DateTime rn = DateTime.Now;
            string applicStatus = "CANCELLED";
            string applicID = e.Parameter;

            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        //update APPLIC_STATUS to CANCELLED
                        cmd.Parameters.Clear();
                        cmd.CommandText = "UPDATE OLA_APPLIC SET APPLIC_STATUS = :APPLIC_STATUS, UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME, UP_DATE = :UP_DATE WHERE ID = :ID";
                        cmd.Parameters.Add("APPLIC_STATUS", OracleDbType.Varchar2).Value = applicStatus;
                        cmd.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                        cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                        cmd.Parameters.Add("UP_DATE", OracleDbType.Date).Value = rn;
                        cmd.Parameters.Add("ID", OracleDbType.Varchar2).Value = applicID;
                        cmd.ExecuteNonQuery();
                    }
                }
                catch (Exception ex)
                {
                    lblMsg.CssClass = "red-text";
                    lblMsg.Text = "Your request could not be completed. Please try again later. \n Error Details: \n" + ex.Message;
                }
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