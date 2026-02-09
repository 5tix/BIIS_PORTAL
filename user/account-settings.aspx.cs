using BIIS_PORTAL.Helper;
using DATA_ENCRYPTION;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;

namespace BIIS_PORTAL.user
{
    public partial class account_settings : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtUsername.Text = Session["USERNAME"].ToString();
                txtDisplayName.Text = Session["DISPLAY_NAME"].ToString();
            }
        }
           
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                return;
            }
            if ((txtUsername.Text == "") | (txtPassword.Text == "") | (txtDisplayName.Text == ""))
            {
                return;
            }


            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_PORTAL_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {



                     var sql = "UPDATE USER_ACCOUNTS SET USERNAME = :USERNAME, PASSWORD = :PASSWORD, DISPLAY_NAME = :DISPLAY_NAME, UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME WHERE USER_ID = :USER_ID";


                        var ph = new Microsoft.AspNet.Identity.PasswordHasher();
                        var encryptedPassword = ph.HashPassword(txtPassword.Text);

                        cmd.CommandText = sql;

                      
                        cmd.Parameters.Add("USERNAME", OracleDbType.Varchar2).Value = txtUsername.Text;

                        cmd.Parameters.Add("PASSWORD", OracleDbType.Varchar2).Value = encryptedPassword;

                        cmd.Parameters.Add("DISPLAY_NAME", OracleDbType.Varchar2).Value = txtDisplayName.Text;

                        cmd.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                        cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];


                        cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];

                        cmd.ExecuteNonQuery();
                    }

                }
                catch (Exception)
                {

                }

            }




            var helper = new BISystemCentralHelper(new Uri(ConfigurationManager.AppSettings["BI_SYSTEM_CENTRAL_URI"]));
            var res = helper.ChangeMyAccount(Session["USER_ACCOUNT_TOKEN"].ToString(), txtUsername.Text, txtPassword.Text, txtDisplayName.Text);

            if (res.StatusCode == System.Net.HttpStatusCode.OK)
            {
                lblMsg.Text = "Account Updated!";
                Session["USERNAME"] = txtUsername.Text;
                Session["DISPLAY_NAME"] = txtDisplayName.Text;
            }
            else
            {
                lblMsg.Text = res.StatusCode.ToString();
            }
        }
    }
}