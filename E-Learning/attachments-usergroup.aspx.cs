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
using BIIS_PORTAL.E_Learning.cls;
using static BIIS_PORTAL.E_Learning.cls.ELConnection;
using static BIIS_PORTAL.E_Learning.cls.ELModels;
using static BIIS_PORTAL.E_Learning.cls.ManageTrainings;
using System.Threading.Tasks;

namespace BIIS_PORTAL.E_Learning
{
    public partial class attachments_usergroup : System.Web.UI.Page
    {
        ELConnection eConn = new ELConnection();
        ELModels eMod = new ELModels();
        ManageTrainings mt = new ManageTrainings();

        protected void Page_Load(object sender, EventArgs e)
        {
            //START TEST
            //Session["USER_LOC_CODE"] = "101";
            //Session["USER_LOC_NAME"] = "TEST LOCATION";
            //Session["USER_ID"] = "D82FFC18E75B456E9B4C33B3766D3B3F";
            //Session["USERNAME"] = "TESTLR";
            //Session["FULLNAME"] = "TEST LAYDIA";
            //END TEST

            gridAttachmentUserGroup.DataBind();
        }

        protected async void gridAttachmentUserGroup_DataBinding(object sender, EventArgs e)
        {
            gridAttachmentUserGroup.DataSource = await mt.GetAttachmentUserGrp_GridLists();
        }

        protected async void gridAttachmentUserGroup_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            int tmpID;
            string tmpCheckLastId = mt.sinQuery("SELECT MAX(ID) AS ID FROM TRAINING_ATTACH_ACCESSGRP");

            if (string.IsNullOrEmpty(tmpCheckLastId)) tmpID = 0; else tmpID = Convert.ToInt32(tmpCheckLastId);
            tmpID += 1;

            var grpname = e.NewValues["GROUP_NAME"].ToString();
            if (await InsertNewRecord(tmpID, grpname) == true)
            {
                gridAttachmentUserGroup.DataBind();
                e.Cancel = true;
                gridAttachmentUserGroup.CancelEdit();
            }
        }

        public async Task<bool> InsertNewRecord(int tmpId, string grpname)
        {
            var isSuccess = false;
            try
            {

                using (System.Data.IDbConnection connection = GetConnectionEL_Static())
                    await connection.ExecuteAsync("INSERT INTO TRAINING_ATTACH_ACCESSGRP (ID, GROUP_NAME) VALUES (:ID, :GROUP_NAME)", new { ID = tmpId, GROUP_NAME = grpname });
                isSuccess = true;
            }
            catch (Exception ex)
            {
                var tempEx = ex.ToString();
                isSuccess = false;
            }
            return isSuccess;
        }

        protected async void gridAttachmentUserGroup_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            var tmpId = e.Keys[0].ToString();
            var grpname = e.NewValues["GROUP_NAME"].ToString();
            if (await updateRecord(tmpId, grpname) == true)
            {
                gridAttachmentUserGroup.DataBind();
                e.Cancel = true;
                gridAttachmentUserGroup.CancelEdit();
            }
        }

        public async Task<bool> updateRecord(string tmpID, string grpname)
        {
            var isSuccess = false;
            try
            {
                using (System.Data.IDbConnection connection = GetConnectionEL_Static())
                    await connection.ExecuteAsync("UPDATE TRAINING_ATTACH_ACCESSGRP SET GROUP_NAME = :GROUP_NAME WHERE ID = :ID", new { GROUP_NAME = grpname, ID = tmpID });
                isSuccess = true;
            }
            catch (Exception ex)
            {
                var tempEx = ex.ToString();
                isSuccess = false;
            }
            return isSuccess;
        }

    }
}