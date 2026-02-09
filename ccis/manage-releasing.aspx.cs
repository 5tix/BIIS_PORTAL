using System;
using System.Configuration;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using BIIS_PORTAL._1Public;
using Oracle.ManagedDataAccess.Client;

namespace BIIS_PORTAL.ccis
{
    public partial class manage_releasing : System.Web.UI.Page
    {
        
        protected void Page_Init(object sender, EventArgs e)
        {
            datasrcDisplaying.SelectCommand = string.Format("SELECT ID, APPLIC_ID, FULLNAME FROM STATUS_DISPLAY WHERE DATE_CREATED = TO_DATE('{0}', 'MM/dd/yyyy') AND DISPLAY = '1'", System.DateTime.Now.ToString("MM/dd/yyyy"));

            datasrcDone.SelectCommand = string.Format("SELECT ID, APPLIC_ID, FULLNAME FROM STATUS_DISPLAY WHERE DATE_CREATED = TO_DATE('{0}', 'MM/dd/yyyy') AND DISPLAY = '2'", System.DateTime.Now.ToString("MM/dd/yyyy"));
        }




        protected void grdvwForReleasing_CustomButtonCallback(object sender, ASPxGridViewCustomButtonCallbackEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                return;
            }

            string result = " ";
            string rowApplicID;
            string rowFullName;
            string rowID = "";

            rowApplicID = grdvwForReleasing.GetRowValues(e.VisibleIndex, new string[] { "APPLIC_ID" }).ToString();
            rowFullName = grdvwForReleasing.GetRowValues(e.VisibleIndex, new string[] { "FULLNAME" }).ToString();
            

            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_CCIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {

                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "SELECT ID FROM STATUS_DISPLAY WHERE APPLIC_ID = :APPLIC_ID";
                        cmd.Parameters.Add("APPLIC_ID", OracleDbType.Varchar2).Value = rowApplicID;                      
                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                rowID = dr.GetString(0);                                
                            }
                        }
                    }

                    if (rowID != "")
                    {                           
                        return;
                    }
                    
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "INSERT INTO STATUS_DISPLAY (APPLIC_ID, DISPLAY, FULLNAME, DATE_CREATED, UP_BY_USER_ID, UP_BY_FULLNAME, UP_DATE) VALUES (:APPLIC_ID, :DISPLAY, :FULLNAME, :DATE_CREATED, :UP_BY_USER_ID, :UP_BY_FULLNAME, :UP_DATE)";
                        cmd.Parameters.Add("APPLIC_ID", OracleDbType.Varchar2).Value = rowApplicID;
                        cmd.Parameters.Add("DISPLAY", OracleDbType.Varchar2).Value = "1";
                        cmd.Parameters.Add("FULLNAME", OracleDbType.Varchar2).Value = rowFullName;
                        cmd.Parameters.Add("DATE_CREATED", OracleDbType.Date).Value = System.DateTime.Now.Date;
                        cmd.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                        cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                        cmd.Parameters.Add("UP_DATE", OracleDbType.Date).Value = DateTime.Now;
                        cmd.ExecuteNonQuery();                        
                    }
                }
                catch (Exception ex)
                {
                    result = "Error!" + ex.Message;
                }
            }

            
        }      

        protected void grdvwDisplaying_CustomButtonCallback(object sender, ASPxGridViewCustomButtonCallbackEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                return;
            }

            string result = " ";
            string rowApplicID;
            rowApplicID = grdvwDisplaying.GetRowValues(e.VisibleIndex, new string[] { "APPLIC_ID" }).ToString();


            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_CCIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "UPDATE STATUS_DISPLAY SET DISPLAY = :DISPLAY, UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME, UP_DATE = :UP_DATE WHERE APPLIC_ID = :APPLIC_ID";
                        cmd.Parameters.Add("DISPLAY", OracleDbType.Varchar2).Value = "2";                        
                        cmd.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                        cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                        cmd.Parameters.Add("UP_DATE", OracleDbType.Date).Value = DateTime.Now;
                        cmd.Parameters.Add("APPLIC_ID", OracleDbType.Varchar2).Value = rowApplicID;
                        cmd.ExecuteNonQuery();                        
                    }
                }
                catch (Exception ex)
                {
                    result = "Error!" + ex.Message;
                }
            }
 
            
        }

        protected void grdvwDone_CustomButtonCallback(object sender, ASPxGridViewCustomButtonCallbackEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                return;
            }

            string result = " ";
            string rowApplicID;
            rowApplicID = grdvwDone.GetRowValues(e.VisibleIndex, new string[] { "APPLIC_ID" }).ToString();


            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_CCIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "UPDATE STATUS_DISPLAY SET DISPLAY = :DISPLAY, UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME, UP_DATE = :UP_DATE WHERE APPLIC_ID = :APPLIC_ID";
                        cmd.Parameters.Add("DISPLAY", OracleDbType.Varchar2).Value = "1";
                        cmd.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                        cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                        cmd.Parameters.Add("UP_DATE", OracleDbType.Date).Value = DateTime.Now;
                        cmd.Parameters.Add("APPLIC_ID", OracleDbType.Varchar2).Value = rowApplicID;
                        cmd.ExecuteNonQuery();                        
                    }
                }
                catch (Exception ex)
                {
                    result = "Error!" + ex.Message;
                }
            }
        }  

        protected void clbkpnlDisplaying_Callback(object sender, CallbackEventArgsBase e)
        {
            grdvwDisplaying.DataBind();
            grdvwDone.DataBind();
        }

             
        

    }
}