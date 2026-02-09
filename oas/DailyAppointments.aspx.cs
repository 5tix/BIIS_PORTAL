using BIIS_PORTAL.oas.Repositories;
using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.oas
{
    public partial class DailyAppointments : System.Web.UI.Page
    {

        private async Task SearchTransactionAsync()
        {
            gvTransaction.DataSource = await TransactionRepository.GetAllByAppointmentDateFromAndAppointmentDateToAsync(deFrom.Date, deTo.Date);
            gvTransaction.DataBind();
        }

        protected async void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                var today = DateTime.Now;
                deFrom.Date = today;
                deTo.Date = today;
            }

            await SearchTransactionAsync();
        }

        [WebMethod]
        public static string GetTransactionByReferenceNoAsync(string referenceNo)
        {
            var js = new JavaScriptSerializer();
            try
            {
                var transaction = Task.Run(async () => await TransactionRepository.GetByReferenceNoAsync(referenceNo))
                    .Result;
                if (transaction == null) return js.Serialize(new { ResultType = "Record Not Found!" });

                transaction.IS_ADMITTED = true;
                Task.Run(async () => await TransactionRepository.UpdateAsync(transaction));
                return js.Serialize(new { ResultType = "Record successfully admitted!", Transaction = transaction });
            }
            catch (Exception e)
            {
                return js.Serialize(new { ResultType = "Your request could not be completed. Please try again later!" });
            }

        }


        protected async void cpTransaction_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
            {
                switch (Convert.ToString(e.Parameter))
                {
                    case "Search":
                        await SearchTransactionAsync();
                        break;
                }
            }
            catch (Exception)
            {
                cpTransaction.JSProperties["cpTransactionMessage"] = "Your request could not be completed. Please try again later!";
            }
        }

        protected async void gvTransaction_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            try
            {
                var transactionId = e.Parameters;
                var transaction = await TransactionRepository.GetByTransactionIdAsync(transactionId);
                if (transaction == null) return;

                transaction.IS_ADMITTED = true;
                await TransactionRepository.UpdateAsync(transaction);
                gvTransaction.JSProperties["cpGvTransactionMessage"] = "Record successfully updated!";
            }
            catch (Exception exception)
            {
                gvTransaction.JSProperties["cpGvTransactionMessage"] = "Your request could not be completed. Please try again later!";
            }
        }

        protected void gvTransaction_CustomColumnDisplayText(object sender, DevExpress.Web.ASPxGridViewColumnDisplayTextEventArgs e)
        {
            if (e.Column.FieldName == "RowIndex")
            {
                int rowNumber = e.VisibleIndex + 1;
                e.DisplayText = Convert.ToString(rowNumber);
            }
        }
    }
}