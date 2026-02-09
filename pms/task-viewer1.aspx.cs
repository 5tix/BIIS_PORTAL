using Oracle.ManagedDataAccess.Client;
using RestSharp;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using BIIS_PORTAL.ecc.Helper;
using BIIS_PORTAL.ecc_approval.Helper;
using System.Data;
using System.Globalization;
using DevExpress.XtraPrinting;
using Dapper;
using System.IO;
using System.Collections;
using DevExpress.Web;
using System.Net;
using Newtonsoft.Json.Linq;
using System.Drawing;
using Newtonsoft.Json;
using DevExpress.XtraGrid;
using System.Windows.Forms;
using System.Net.NetworkInformation;
using BIIS_PORTAL.pms.cls;
using static BIIS_PORTAL.pms.cls.ProjConnection;
using static BIIS_PORTAL.pms.cls.ProjModel;
using static BIIS_PORTAL.pms.cls.ProjQuery;

namespace BIIS_PORTAL.pms
{
    public partial class task_viewer1 : System.Web.UI.Page
    {
        ProjConnection pc = new ProjConnection();
        ProjModel pm = new ProjModel();
        ProjQuery pq = new ProjQuery();

        protected void Page_Load(object sender, EventArgs e)
        {
            //TEST V2
            //Session["USER_LOC_CODE"] = "101";
            //Session["USER_LOC_NAME"] = "TEST LOCATION";
            //Session["USER_ID"] = "D82FFC18E75B456E9B4C33B3766D3B3F";
            //Session["USERNAME"] = "LR";
            //Session["FULLNAME"] = "LAYDIA, RALPH LAUREN E.";
            //END TEST

            lblUser_Name.Text = "Hi, " + Session["USERNAME"].ToString() + "!";
            MainGrid.DataBind();
        }

        protected async void MainGrid_DataBinding(object sender, EventArgs e)
        {
            MainGrid.DataSource = await pq.GetMainGridLists_TV1();
        }

        protected void cbpGetDetails_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            if (retrieveProjectDetails() == true)
            {
                if (retrieveTaskDetails() == true)
                {
                    lblSelProjName.Text = hidProjName.Value;
                    gridTaskOwners.DataBind();
                    gridTaskNotes.DataBind();
                    cbGetDetailsAction.Value = "200"; //OK
                }
                else cbGetDetailsAction.Value = "400"; //ERROR
            }
            else cbGetDetailsAction.Value = "400"; //ERROR
        }

        private Boolean retrieveProjectDetails()
        {
            bool tempBool;
            using (var conn = pc.GetConnectionPMS())
            {
                conn.Open();
                using (var cmd = conn.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    cmd.CommandText = "SELECT a.PROJECT_NAME, b.TYPE_NAME, a.STAKEHOLDERS, a.PRIORITY, a.SCOPE, a.PROJECT_DESC, c.STATUS  FROM PROJECTS a INNER JOIN PROJ_TYPE b ON b.ID = a.PROJECT_TYPE_ID LEFT JOIN PROJ_STATUS c ON c.ID = a.STATUS WHERE a.ID = :ID";
                    cmd.Parameters.Add("ID", OracleDbType.Varchar2).Value = hidProjID.Value;
                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        try
                        {
                            if (dr.Read())
                            {
                                lblProjName.Text = dr["PROJECT_NAME"].ToString();
                                lblProjtype.Text = dr["TYPE_NAME"].ToString();
                                lblStakeholders.Text = dr["STAKEHOLDERS"].ToString();
                                lblPriority.Text = dr["PRIORITY"].ToString();
                                lblScope.Text = dr["SCOPE"].ToString();
                                lblProjDesc.Text = dr["PROJECT_DESC"].ToString();
                                lblProjectStatus.Text = dr["STATUS"].ToString();
                                tempBool = true;
                            }
                            else tempBool = false;
                        }
                        catch (Exception ex)
                        {
                            tempBool = false;
                        }
                    }
                }
                conn.Close();
                return tempBool;
            }
        }


        private Boolean retrieveTaskDetails()
        {
            bool tempBool;
            using (var conn = pc.GetConnectionPMS())
            {
                conn.Open();
                using (var cmd = conn.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    cmd.CommandText = "SELECT a.TASK_NAME, to_char(a.DATE_FROM,'Month DD, YYYY') AS DATE_FROM, to_char(a.DATE_TO,'Month DD, YYYY') AS DATE_TO, b.STATUS FROM PROJ_TASKS a LEFT JOIN TASK_STATUS b ON b.ID = a.TASK_STATUS_ID WHERE a.ID = :ID";
                    cmd.Parameters.Add("ID", OracleDbType.Varchar2).Value = hidTaskID.Value;
                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        try
                        {
                            if (dr.Read())
                            {
                                lblTaskName.Text = dr["TASK_NAME"].ToString();
                                lblTaskDTFrom.Text = dr["DATE_FROM"].ToString();
                                lblTaskDTTo.Text = dr["DATE_TO"].ToString();
                                lblTaskStatus.Text = dr["STATUS"].ToString();
                                tempBool = true;
                            }
                            else tempBool = false;
                        }
                        catch (Exception ex)
                        {
                            tempBool = false;
                        }
                    }
                }
                conn.Close();
                return tempBool;
            }
        }

        protected async void gridTaskOwners_DataBinding(object sender, EventArgs e)
        {
            gridTaskOwners.DataSource = await pq.GetTaskOwners(hidProjID.Value, hidTaskID.Value);
        }

        protected async void gridTaskNotes_DataBinding(object sender, EventArgs e)
        {
            gridTaskNotes.DataSource = await pq.GetTaskNotes(hidProjID.Value, hidTaskID.Value);
        }
    }
}