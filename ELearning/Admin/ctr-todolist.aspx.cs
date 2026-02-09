using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;
using DevExpress.Web;
using BIIS_PORTAL.ELearning.Helper;
using System.Net.Mail;
using DevExpress.XtraPrinting;
using DevExpress.XtraReports.Parameters;
using DevExpress.XtraReports.Expressions;
using System.Threading.Tasks;
using DevExpress.XtraReports.UI;

namespace BIIS_PORTAL.ELearning.Admin
{
    public partial class ctr_todolist : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {


        }

        protected void _elearnmain_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Session["EMP_ID"] = Session["EMP_NO"].ToString();
            Session["CURRENTDATE"] = DateTime.Now;
        }

        protected void TodoListCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try {
                Helper.IOLearnManage iOLearnManage = new Helper.IOLearnManage();
                var information = iOLearnManage._PopupPopulating(e.Parameter.ToString(), Session["EMP_NO"].ToString());
                tbFirstName.Text = information.Item1;
                coursedesc.Text = information.Item2;
                ASPxTextBox2.Text = information.Item3;
                courseins.Text = information.Item4;
                ASPxTextBox4.Text = Convert.ToDateTime(information.Item5).ToString("MMMM dd, yyyy hh:mm tt");
                ASPxTextBox5.Text = Convert.ToDateTime(information.Item6).ToString("MMMM dd, yyyy hh:mm tt");
                _MetaLoadSource(e.Parameter.ToString());
                _MetaDateLoadSource(e.Parameter.ToString());
            } catch (Exception ex) { }
            
        }

        private void BindDataVideoList(string ID)
        {
            try
            {
                using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
                {
                    conn.Open();

                    string query = "SELECT ID  FROM ELEARNING_FILE WHERE (COURSE_ID = :COURSE_ID)";
                    using (var cmd = new OracleCommand(query, conn))
                    {
                        cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = ID;
                        VideoDataList.DataSource = cmd.ExecuteReader();
                        VideoDataList.DataBind();
                        conn.Close();

                    }
                }
            }
            catch (Exception ex) { }


        }
        private void BindDateImageList(string ID)
        {
            try
            {
                using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
                {
                    conn.Open();

                    string query = "SELECT ID  FROM ELEARNING_FILE WHERE (COURSE_ID = :COURSE_ID) ";
                    using (var cmd = new OracleCommand(query, conn))
                    {
                        cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = ID;
                        ImageList.DataSource = cmd.ExecuteReader();
                        ImageList.DataBind();
                        conn.Close();

                    }
                }
            }
            catch (Exception ex) { }
        }

        private async Task _MetaLoadSource(string ID)
        {
            Helper.IOLearninformation iOLearninformation = new Helper.IOLearninformation();
            if (iOLearninformation._FileExtensionReturn(ID) == ".mp4")
                BindDataVideoList(ID);
            else
                BindDateImageList(ID);
        }
        private void BindDataVideoInstruction(string ID)
        {
            try
            {
                using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
                {
                    conn.Open();

                    string query = "SELECT ID  FROM COURSE_FILE WHERE (COURSE_INFO_ID = :COURSE_ID) ";
                    using (var cmd = new OracleCommand(query, conn))
                    {
            
                        cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = ID;
                        VideoInstruction.DataSource = cmd.ExecuteReader();
                        VideoInstruction.DataBind();
                        conn.Close();

                    }
                }
            }
            catch (Exception ex) { }

        }
        private void BindDateImageInstruction(string ID)
        {
            try
            {
                using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
                {
                    conn.Open();

                    string query = "SELECT ID  FROM COURSE_FILE WHERE (COURSE_INFO_ID = :COURSE_ID) ";
                    using (var cmd = new OracleCommand(query, conn))
                    {

                        cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = ID;
                        ImageInstruction.DataSource = cmd.ExecuteReader();
                        ImageInstruction.DataBind();
                        conn.Close();

                    }
                }
            }
            catch (Exception ex) { }
        }
        private async Task _MetaDateLoadSource(string ID)
        {
            Helper.IOLearninformation iOLearninformation = new Helper.IOLearninformation();
            if (iOLearninformation._FileExtensionReturnInstruction(ID) == ".mp4")
                BindDataVideoInstruction(ID);
            else
                BindDateImageInstruction(ID);
        }



    }
}