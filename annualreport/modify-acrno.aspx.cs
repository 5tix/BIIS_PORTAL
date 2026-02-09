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
using BIIS_PORTAL.annualreport.models;
using static BIIS_PORTAL.annualreport.models.EvaluationModel;
using static BIIS_PORTAL.annualreport.models.EvaluationClass;
using static BIIS_PORTAL.annualreport.models.EvaluationQuery;

namespace BIIS_PORTAL.annualreport
{
    public partial class modify_acrno : System.Web.UI.Page
    {
        EvaluationModel em = new EvaluationModel();
        EvaluationClass ec = new EvaluationClass();
        EvaluationQuery eq = new EvaluationQuery();

        protected void Page_Load(object sender, EventArgs e)
        {
            //TEST
            //Session["USER_LOC_CODE"] = "101";
            //Session["USER_LOC_NAME"] = "TEST LOCATION";
            //Session["USER_ID"] = "0012300";
            //Session["USERNAME"] = "TESTLR";
            //Session["FULLNAME"] = "TEST LAYDIA";
            //END TEST

            string user_loc_code = null;
            if (Session["USER_LOC_CODE"] != null) user_loc_code = Session["USER_LOC_CODE"].ToString();

            if (string.IsNullOrEmpty(user_loc_code) == false)
            {
                MainGrid.DataBind();
                lblUserLocation.Text = Session["USER_LOC_NAME"].ToString();
            }
            else lblUserLocation.Text = "LOCATION NOT FOUND";

        }

        protected async void MainGrid_DataBinding(object sender, EventArgs e)
        {
            MainGrid.DataSource = await eq.GetMainGridLists(Session["USER_LOC_CODE"].ToString());
        }

        protected void MainGrid_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "ICARD_NO")
            {
                if (e.GetValue("APB").ToString() == "1")
                {
                    e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#C1E3ED");
                }
            }
            else if (e.DataColumn.FieldName == "APB")
            {
                if (e.GetValue("APB").ToString() == "1")
                {
                    //e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#C1E3ED");
                    e.Cell.Text = "YES";
                }
                else
                {
                    e.Cell.Text = "NO";
                }
            }
        }

        protected void cbpAction_Callback(object sender, CallbackEventArgsBase e)
        {
            var tempParam = e.Parameter.ToString();
            if (tempParam == "UpdateValue")
            {
                UpdateACRValue();
            }
            else if (tempParam == "UpdatePB")
            {
                UpdatePBValue();
            }
        }
        private void UpdateACRValue()
        {
            if (StartUpdatingACRValue() == true)
            {
                MainGrid.DataBind();
                hidIcardNo.Value = txtNewNum.Text;
                txtOldNum.Text = txtNewNum.Text;
                txtNewNum.Text = "";
                lblMsg.Text = "ICARD NUMBER UPDATED";
            }
            else
            {
                lblMsg.Text = "ERROR";
            }
        }

        private Boolean StartUpdatingACRValue()
        {
            try
            {
                using (var conn = ec.GetConnection())
                {
                    conn.Open();
                    using (var transaction = conn.BeginTransaction())
                    {
                        using (var cmd = conn.CreateCommand())
                        {
                            String query1 = "UPDATE ARIS_REGISTRATIONS SET ICARD_NO = :ICARD_NO, MODIFIED_BY = :MODIFIED_BY, MODIFIED = :MODIFIED WHERE ID = :ID";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query1;
                            cmd.Parameters.Add("ICARD_NO", txtNewNum.Text);
                            cmd.Parameters.Add("MODIFIED_BY", Session["USER_ID"].ToString());
                            cmd.Parameters.Add("MODIFIED", DateTime.Now);
                            cmd.Parameters.Add("ID", hidArisRegIdId.Value);
                            cmd.ExecuteNonQuery();

                            transaction.Commit();
                            return true;
                        }
                    }
                    conn.Close();
                }
            }
            catch (Exception ex)
            {
                return false;
            }
        }

        private void UpdatePBValue()
        {
            if (StartUpdatingPBValue() == true)
            {
                MainGrid.DataBind();
                hidACRPaperBased.Value = cmbPBVal.Value.ToString();
                txtOldPBValue.Text = cmbPBVal.Text;
                cmbPBVal.SelectedIndex = -1;
                lblMsg1.Text = "PAPER BASED VALUE UPDATED";
            }
            else
            {
                lblMsg1.Text = "ERROR";
            }
        }
        private Boolean StartUpdatingPBValue()
        {
            try
            {
                using (var conn = ec.GetConnection())
                {
                    conn.Open();
                    using (var transaction = conn.BeginTransaction())
                    {
                        using (var cmd = conn.CreateCommand())
                        {
                            String query1 = "UPDATE ARIS_REGISTRATIONS SET ACR_PAPER_BASED = :ACR_PAPER_BASED, MODIFIED_BY = :MODIFIED_BY, MODIFIED = :MODIFIED WHERE ID = :ID";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query1;
                            cmd.Parameters.Add("ACR_PAPER_BASED", cmbPBVal.Value.ToString());
                            cmd.Parameters.Add("MODIFIED_BY", Session["USER_ID"].ToString());
                            cmd.Parameters.Add("MODIFIED", DateTime.Now);
                            cmd.Parameters.Add("ID", hidArisRegIdId.Value);
                            cmd.ExecuteNonQuery();

                            transaction.Commit();
                            return true;
                        }
                    }
                    conn.Close();
                }
            }
            catch (Exception ex)
            {
                return false;
            }
        }
    }
}