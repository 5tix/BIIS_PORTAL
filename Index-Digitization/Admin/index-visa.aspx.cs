using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Net.Mail;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using RestSharp;
using Dapper;
using Dapper.Oracle;
using BIIS_PORTAL.Index_Digitization.IRepository;
using BIIS_PORTAL.Index_Digitization.Helper;

namespace BIIS_PORTAL.Index_Digitization.Admin
{
    public partial class index_visa : System.Web.UI.Page
    {
        static ConnectionString constring = new ConnectionString();
        IndexCode indexCode = new IndexCode();
        string USERID;
        string FULLNAME;

        protected async void Page_Load(object sender, EventArgs e)
        {
            if (Session["USER_ID"] != null)
            {
                USERID = Session["USER_ID"].ToString();
                FULLNAME = Session["FULLNAME"].ToString();
            }
            else
            {
                USERID = "SYSTEM ADMIN";
                FULLNAME = "SYSTEM ADMIN";
            }
        }
    }
}