using BIIS_PORTAL.Helper;
using Dapper;
using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.IntelDivision
{
    public partial class Edit_Profile : System.Web.UI.Page
    {

        // readonly string AccessGroupTransferLocation = "085ADF1494F67E22E06328021FAC6F7D"; // INTEL DIVISION TRANSFER ON BAIL LOCATION
        // readonly string AccessGroupStopReporting = "07E1C4497E8B5D37E06328021FAC9747"; // INTEL DIVISION STOP ON BAIL

        readonly string StopReportAccess = "07E1C4497E8B5D37E06328021FAC9747"; // INTEL DIVISION STOP ON BAIL

        readonly string TransferLocationAccess = "07E1C4497E8B5D37E06328021FAC9747"; // INTEL DIVISION STOP ON BAIL

        readonly string ReportingOfficerAccess = "088077E9C6A949C8E06328021FAC1A48"; // INTEL DIVISION REPORTING OFFICER

        readonly string ReportingOfficerAnyOffice = "0A1669CDC830DDD3E06328021FAC0F3F"; // INTEL DIVISION REPORTING OFFICER - ALL OFFICE

        IEnumerable<BISystemCentralHelper.Usergroup> _UserGroups;

        public bool CanStopReporting { get; set; }
        public bool CanTransferLocation { get; set; }
        public bool CanReleaseOnBail { get; set; }

        string _USERID;
        protected void Page_Load(object sender, EventArgs e)
        {
            var profileId = Request.QueryString["ProfileId"];

            if (Session["USER_ID"] != null)
            {
                _USERID = Session["USER_ID"].ToString();
            }

            if (Session["USER_GROUPS"] != null)
            {
                _UserGroups = Session["USER_GROUPS"] as IEnumerable<BISystemCentralHelper.Usergroup>;
            }


            if (_UserGroups != null)
            {

                if (_UserGroups.FirstOrDefault(fe => fe.GroupId == StopReportAccess) != null)
                {
                    CanStopReporting = true;
                }

                if (_UserGroups.FirstOrDefault(fe => fe.GroupId == TransferLocationAccess) != null)
                {
                    CanTransferLocation = true;
                }
            }


            var activeReportingId = GetActiveReportingId(profileId);


            if (string.IsNullOrEmpty(activeReportingId))
            {
                CanReleaseOnBail = true;
            }
        }

        string GetActiveReportingId(string profileId)
        {
            using (var connection = new OracleConnection(ConfigurationManager.ConnectionStrings["CONN_INTEL_DIV"].ConnectionString))
            {
                var sql = "SELECT ID FROM INTEL_REPORTING WHERE PROFILE_ID = :PROFILE_ID AND STATUS = :STATUS";

                return connection.QueryFirstOrDefault<string>(sql, new { PROFILE_ID = profileId, STATUS = "ACTIVE" });


            }

        }



        protected void gridIntelCase_CellEditorInitialize(object sender, DevExpress.Web.ASPxGridViewEditorEventArgs e)
        {
            var gridView = sender as ASPxGridView;

            if (gridView.IsEditing)
            {
                var cmbFieldsNames = new string[] { "ArrestedPHProvince", "ArrestedPHCityMun", "ArrestedPHBrgy" };
                var cmbParentFieldsNames = new string[] { "ArrestedPHRegion", "ArrestedPHProvince", "ArrestedPHCityMun" };

                if (cmbFieldsNames.Contains(e.Column.FieldName))
                {
                    var parentIndex = Array.IndexOf(cmbFieldsNames, e.Column.FieldName);

                    var cmbChild = e.Editor as ASPxComboBox;
                    ComboEditorInitialize(cmbChild, gridView, e.VisibleIndex, cmbParentFieldsNames[parentIndex], e.KeyValue);
                }

            }
        }

        void ComboEditorInitialize(ASPxComboBox cmb, ASPxGridView gridView, int visibleIndex, string parentFieldName, object keyValue)
        {


            cmb.Callback += cmbChild_OnCallback;

            var cmbParentValue = GetParentGridComboEditorValue(gridView, visibleIndex, parentFieldName);

            if (keyValue != DBNull.Value && keyValue != null && cmbParentValue != null && cmbParentValue != DBNull.Value)
            {

                if (parentFieldName == "ArrestedPHRegion")
                {
                    FillProvinceCombo(cmb, cmbParentValue.ToString());
                }
                else if (parentFieldName == "ArrestedPHProvince")
                {
                    FillCityCombo(cmb, cmbParentValue.ToString());
                }
                else if (parentFieldName == "ArrestedPHCityMun")
                {
                    FillBrgyCombo(cmb, cmbParentValue.ToString());
                }

            }
            else
            {
                cmb.DataSourceID = null;
                cmb.Items.Clear();
            }
        }

        object GetParentGridComboEditorValue(ASPxGridView grid, int visibleIndex, string parentFieldName)
        {
            return grid.GetRowValues(visibleIndex, parentFieldName);
        }

        protected void FillProvinceCombo(ASPxComboBox cmb, string parentValue)
        {
            cmb.DataSourceID = null;
            if (string.IsNullOrEmpty(parentValue))
            {
                cmb.DataSourceID = null;
                cmb.Items.Clear();
                return;
            }

            dsProvince.SelectCommand = "SELECT \"Id\", \"Province\" FROM \"LkPhProvince\" WHERE \"RegionId\" = :p1 ORDER BY \"Province\"";
            dsProvince.SelectParameters.Clear();
            dsProvince.SelectParameters.Add("p1", parentValue);


            cmb.DataSource = dsProvince;
            cmb.DataBindItems();
        }

        protected void FillCityCombo(ASPxComboBox cmb, string parentValue)
        {
            cmb.DataSourceID = null;
            if (string.IsNullOrEmpty(parentValue))
            {
                cmb.DataSourceID = null;
                cmb.Items.Clear();
                return;
            }

            dsCity.SelectCommand = "SELECT \"Id\", \"CityMunicipality\" FROM \"LkPhCityMun\" Where \"ProvinceId\" = :p1 ORDER BY \"CityMunicipality\"";
            dsCity.SelectParameters.Clear();
            dsCity.SelectParameters.Add("p1", parentValue);

            cmb.DataSourceID = null;
            cmb.DataSource = dsCity;
            cmb.DataBindItems();
        }

        protected void FillBrgyCombo(ASPxComboBox cmb, string parentValue)
        {
            cmb.DataSourceID = null;
            if (string.IsNullOrEmpty(parentValue))
            {
                cmb.DataSourceID = null;
                cmb.Items.Clear();
                return;
            }

            dsBarangay.SelectCommand = "SELECT \"Id\", \"Barangay\" FROM \"LkPhBarangay\" Where \"CityMunicipalityId\" = :p1 ORDER BY \"Barangay\"";
            dsBarangay.SelectParameters.Clear();
            dsBarangay.SelectParameters.Add("p1", parentValue);

            cmb.DataSourceID = null;
            cmb.DataSource = dsBarangay;
            cmb.DataBindItems();
        }

        void cmbChild_OnCallback(object source, CallbackEventArgsBase e)
        {
            var values = e.Parameter.Split(';');

            if (values[1] == "ArrestedPHProvince")
            {
                FillProvinceCombo(source as ASPxComboBox, values[0]);
            }
            else if (values[1] == "ArrestedPHCityMun")
            {
                FillCityCombo(source as ASPxComboBox, values[0]);
            }
            else if (values[1] == "ArrestedPHBrgy")
            {
                FillBrgyCombo(source as ASPxComboBox, values[0]);
            }


        }

        protected void gridIntelCase_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            var profileId = Request.QueryString["ProfileId"];

            if (string.IsNullOrEmpty(profileId))
            {
                //SKIP if profile id is null
                e.Cancel = true;
                return;
            }

            // primary key
            e.NewValues["Id"] = Guid.NewGuid().ToString();

            // Set profile Id
            e.NewValues["ProfileId"] = profileId;



            e.NewValues["UpByUserId"] = _USERID;
            e.NewValues["UpByDate"] = DateTime.Now;
            e.NewValues["DateCreated"] = DateTime.Now;
            e.NewValues["OptimisticLockField"] = Int64.Parse(DateTime.Now.ToString("yyyyMMddHHmmss"));

        }
        protected void gridIntelCase_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            e.NewValues["UpByUserId"] = _USERID;
            e.NewValues["UpByDate"] = DateTime.Now;
            e.NewValues["OptimisticLockField"] = Int64.Parse(DateTime.Now.ToString("yyyyMMddHHmmss"));
        }


        protected void gridDeportation_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            var profileId = Request.QueryString["ProfileId"];

            if (string.IsNullOrEmpty(profileId))
            {
                //SKIP if profile id is null
                e.Cancel = true;
                return;
            }

            // primary key
            e.NewValues["Id"] = Guid.NewGuid().ToString();

            // Set profile Id
            e.NewValues["ProfileId"] = profileId;



            e.NewValues["UpByUserId"] = _USERID;
            e.NewValues["UpByDate"] = DateTime.Now;
            e.NewValues["DateCreated"] = DateTime.Now;
            e.NewValues["OptimisticLockField"] = Int64.Parse(DateTime.Now.ToString("yyyyMMddHHmmss"));


        }

        protected void gridDeportation_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            e.NewValues["UpByUserId"] = _USERID;
            e.NewValues["UpByDate"] = DateTime.Now;
            e.NewValues["OptimisticLockField"] = Int64.Parse(DateTime.Now.ToString("yyyyMMddHHmmss"));
        }

        protected void gridIndigency_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            var profileId = Request.QueryString["ProfileId"];

            if (string.IsNullOrEmpty(profileId))
            {
                //SKIP if profile id is null
                e.Cancel = true;
                return;
            }

            // primary key
            e.NewValues["Id"] = Guid.NewGuid().ToString();

            // Set profile Id
            e.NewValues["ProfileId"] = profileId;



            e.NewValues["UpByUserId"] = _USERID;
            e.NewValues["UpByDate"] = DateTime.Now;
            e.NewValues["DateCreated"] = DateTime.Now;
            e.NewValues["OptimisticLockField"] = Int64.Parse(DateTime.Now.ToString("yyyyMMddHHmmss"));
        }

        protected void gridIndigency_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            e.NewValues["UpByUserId"] = _USERID;
            e.NewValues["UpByDate"] = DateTime.Now;
            e.NewValues["OptimisticLockField"] = Int64.Parse(DateTime.Now.ToString("yyyyMMddHHmmss"));
        }

        protected void gridTurnOver_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            var profileId = Request.QueryString["ProfileId"];

            if (string.IsNullOrEmpty(profileId))
            {
                //SKIP if profile id is null
                e.Cancel = true;
                return;
            }

            // primary key
            e.NewValues["Id"] = Guid.NewGuid().ToString();

            // Set profile Id
            e.NewValues["ProfileId"] = profileId;



            e.NewValues["UpByUserId"] = _USERID;
            e.NewValues["UpByDate"] = DateTime.Now;
            e.NewValues["DateCreated"] = DateTime.Now;
            e.NewValues["OptimisticLockField"] = Int64.Parse(DateTime.Now.ToString("yyyyMMddHHmmss"));
        }

        protected void gridTurnOver_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            e.NewValues["UpByUserId"] = _USERID;
            e.NewValues["UpByDate"] = DateTime.Now;
            e.NewValues["OptimisticLockField"] = Int64.Parse(DateTime.Now.ToString("yyyyMMddHHmmss"));
        }

        protected void gridTurnOver_CellEditorInitialize(object sender, ASPxGridViewEditorEventArgs e)
        {
            var gridView = sender as ASPxGridView;

            if (gridView.IsEditing)
            {
                var cmbFieldsNames = new string[] { "ArrestedPHProvince", "ArrestedPHCityMun", "ArrestedPHBrgy" };
                var cmbParentFieldsNames = new string[] { "ArrestedPHRegion", "ArrestedPHProvince", "ArrestedPHCityMun" };

                if (cmbFieldsNames.Contains(e.Column.FieldName))
                {
                    var parentIndex = Array.IndexOf(cmbFieldsNames, e.Column.FieldName);

                    var cmbChild = e.Editor as ASPxComboBox;
                    ComboEditorInitialize(cmbChild, gridView, e.VisibleIndex, cmbParentFieldsNames[parentIndex], e.KeyValue);
                }

            }
        }

        protected void gridIntelReporting_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            var profileId = Request.QueryString["ProfileId"];

            if (string.IsNullOrEmpty(profileId))
            {
                //SKIP if profile id is null
                e.Cancel = true;
                return;
            }


            dsSql.UpdateCommand = "UPDATE INTEL_REPORTING SET STATUS = 'DISABLED' WHERE PROFILE_ID = :PROFILE_ID AND STATUS = 'ENABLED'";
            dsSql.UpdateParameters.Clear();
            dsSql.UpdateParameters.Add("PROFILE_ID", profileId);
            int result = dsSql.Update();


            // primary key
            e.NewValues["ID"] = Guid.NewGuid().ToString();

            // Set profile Id
            e.NewValues["PROFILE_ID"] = profileId;

            e.NewValues["STATUS"] = "ENABLED";


            e.NewValues["CREATED_BY"] = _USERID;
            e.NewValues["CREATED"] = DateTime.Now;

            e.NewValues["MODIFIED_BY"] = _USERID;
            e.NewValues["MODIFIED"] = DateTime.Now;


        }

        protected void gridIntelReporting_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            e.NewValues["MODIFIED_BY"] = _USERID;
            e.NewValues["MODIFIED"] = DateTime.Now;
        }

        protected void gridIntelReporting_CustomButtonInitialize(object sender, ASPxGridViewCustomButtonEventArgs e)
        {
            var gridView = sender as ASPxGridView;




            if (e.ButtonID == "btnReportingTransfer")
            {
                var status = Convert.ToString(gridView.GetRowValues(e.VisibleIndex, "STATUS"));

                if (CanTransferLocation && status == "ACTIVE")
                {
                    e.Visible = DevExpress.Utils.DefaultBoolean.True;
                }
                else
                {
                    e.Visible = DevExpress.Utils.DefaultBoolean.False;
                }
            }
            else if (e.ButtonID == "btnReportingStop")
            {
                var status = Convert.ToString(gridView.GetRowValues(e.VisibleIndex, "STATUS"));

                if (CanStopReporting && status == "ACTIVE")
                {
                    e.Visible = DevExpress.Utils.DefaultBoolean.True;
                }
                else
                {
                    e.Visible = DevExpress.Utils.DefaultBoolean.False;
                }
            }



        }

        protected void gridIntelReporting_CustomButtonCallback(object sender, ASPxGridViewCustomButtonCallbackEventArgs e)
        {
            var profileId = Request.QueryString["ProfileId"];
            var gridView = sender as ASPxGridView;
            if (e.ButtonID == "btnDisabled")
            {
                dsSql.UpdateCommand = "UPDATE INTEL_REPORTING SET STATUS = 'DISABLED' WHERE PROFILE_ID = :PROFILE_ID AND STATUS = 'ENABLED'";
                dsSql.UpdateParameters.Clear();
                dsSql.UpdateParameters.Add("PROFILE_ID", profileId);
                int result = dsSql.Update();

                gridView.DataBind();
            }
        }


    }
}