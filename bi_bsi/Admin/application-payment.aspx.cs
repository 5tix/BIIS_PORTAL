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
using BIIS_PORTAL.bi_bsi.Model;
using BIIS_PORTAL.bi_bsi.Helper;
using BIIS_PORTAL.bi_bsi.RequestCommand;
using BIIS_PORTAL.bi_bsi.Report;
using DevExpress.Web;
using DevExpress.XtraPrinting;

namespace BIIS_PORTAL.bi_bsi.Admin
{
    public partial class application_payment : System.Web.UI.Page
    {
        static ConnectionString _ConnectionString = new ConnectionString();
        static BaseModel _BaseModel = new BaseModel();
        static ApplicationCode _ApplicationCode = new ApplicationCode();
        static ServiceModel Services = new ServiceModel();
        static ApplicationStatusModel Status = new ApplicationStatusModel();
        static Boolean clear = false;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected async void Page_Init(object sender, EventArgs e)
        {
            MainGrid.DataSource = await _BaseModel.GetFormalTransactionInformation(Status.ForPayment);
            MainGrid.DataBind();
            if (Session["FULLNAME"] == null)
                Session["FULLNAME"] = "JULIUS JOHN BOLA";
        }

        protected async void ApplicationInformationCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            if (e.Parameter.ToString() == "PAYMENT")
                await UpdateApplicationPayment(Session["ApplicationID"].ToString());
            else
                Session["ApplicationID"] = e.Parameter.ToString();
            var ApplicationInformation = await _BaseModel.GetApplicationInformation(Session["ApplicationID"].ToString());
        }

        protected void OrMainGrid_CustomUnboundColumnData(object sender, ASPxGridViewColumnDataEventArgs e)
        {
            if (e.Column.FieldName == "Total")
            {
                int price = Convert.ToInt32(e.GetListSourceFieldValue("FEE"));
                int quantity = Convert.ToInt32(e.GetListSourceFieldValue("QTY"));
                e.Value = price * quantity;
            }
        }

        async Task UpdateApplicationPayment(string ApplicationID)
        {
            await _ApplicationCode.UpdateApplicationPaymentAsync(ApplicationID, Status.ForReviewing, Session["FULLNAME"].ToString());
        }

        protected async void exportName_DataBinding(object sender, EventArgs e)
        {
            var rawInformation = await _BaseModel.GetClientsNameInformationAsync(Session["ApplicationID"].ToString());

            foreach (var a in rawInformation)
                a.PETITION = await _BaseModel.isPrincipalorDependentAsync(a.ID) > 0 ? "PRINCIPAL" : "DEPENDENT";

            exportName.DataSource = rawInformation;
        }

        protected void DocumentPrintCallbackPanel_Callback(object sender, CallbackEventArgsBase e)
        {
            Session["ApplicationID"] = e.Parameter.ToString();
            exportName.DataBind();


            opsTxt.Text = "";
            clear = true;
            SchedOPSGrid.DataBind();
        }
        protected async void DocumentInformationCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            var ClientID = await _BaseModel.GetTransactionInformation(e.Parameter.ToString());
            foreach (var x in ClientID.TransactionCodeInformation)
                Session["ClientID"] = x.CASH_CODE;


            opsTxt.Text = Convert.ToString(Session["ClientID"]);
            gridReceipt.DataBind();
            SchedOPSGrid.DataBind();
            MainGrid.DataBind();
        }
        protected async void SchedOPSGrid_DataBinding(object sender, EventArgs e)
        {
            SchedOPSGrid.DataSource = clear ? null : await _BaseModel.GetOpsFeeAsync(Convert.ToString(Session["ClientID"]));

            clear = false;
        }
        protected void SchedOPSGrid_CustomUnboundColumnData(object sender, ASPxGridViewColumnDataEventArgs e)
        {
            if (e.Column.FieldName == "Total")
            {
                int price = Convert.ToInt32(e.GetListSourceFieldValue("FEE"));
                int quantity = Convert.ToInt32(e.GetListSourceFieldValue("QTY"));
                e.Value = price * quantity;
            }
        }
        protected void SchedOPSGrid_DataBound(object sender, EventArgs e)
        {
            ASPxGridView gridView = sender as ASPxGridView;
            Session["Total"] = gridView.GetTotalSummaryValue(gridView.TotalSummary["Total"]);
        }

        protected async void CashCodeCallback_Callback(object source, CallbackEventArgs e)
        {
            var applic_id = e.Parameter.ToString();
            await _BaseModel.UpdateTransactionCode(applic_id, Convert.ToString(Session["ClientID"]));

            //VIMS UPDATE
            Session["ClientID"] = opsTxt.Text;
            gridReceipt.DataBind();
            SchedOPSGrid.DataBind();
        }

        protected async void UpdatePaymentCallback_Callback(object source, CallbackEventArgs e)
        {
            var applic_id = e.Parameter.ToString();
            await _BaseModel.UpdatePaymentInformation(applic_id);
        }

        protected async void gridReceipt_DataBinding(object sender, EventArgs e)
        {
            var vimsnumberlist = await _BaseModel.GetFeeAsync(Convert.ToString(Session["ClientID"]));
            gridReceipt.DataSource = clear ? new List<Fee>() : vimsnumberlist;

            clear = false;
        }

        protected void gridReceipt_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "ITEM_DESC")
                e.Cell.Text = e.GetValue("ORNUMBERS").ToString().Contains("E") ? "EXPRESS" : "MISCELLANEOUS";
            if (e.DataColumn.FieldName == "Price")
                e.Cell.Text = e.GetValue("ORNUMBERS").ToString().Contains("E") ? "₱ 500.00" : "₱ 1260.00";
        }

        protected void SchedOPSGrid_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "ITEM_DESC")
                e.Cell.Text = e.GetValue("OPSNUMBERS").ToString().Contains("E") ? "EXPRESS" : "MISCELLANEOUS";
            if (e.DataColumn.FieldName == "Price")
                e.Cell.Text = e.GetValue("OPSNUMBERS").ToString().Contains("E") ? "₱ 500.00" : "₱ 1260.00";
        }
    }
}