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
using System.Web.Services;
using System.Web.Script.Serialization;
using System.Net.Http;
using System.Net.Http.Headers;
using Newtonsoft.Json;
using System.Threading;
using System.Xml.Serialization;
using System.Xml;
using System.Text;
using BIIS_PORTAL.bi_bsi.Services;
using BIIS_PORTAL.bi_bsi.Contract;
using static BIIS_PORTAL.bi_bsi.Services.EvaluationService;

namespace BIIS_PORTAL.bi_bsi.Admin
{
    public partial class application_maintenance : System.Web.UI.Page
    {
        static BaseModel _BaseModel = new BaseModel();
        static ApplicationCode _applicationCode = new ApplicationCode();
        static ApplicationStatusModel Status = new ApplicationStatusModel();
        static ServiceModel Services = new ServiceModel();
        static List<TimeLockModel> result;
        static string ServiceID;
        static byte[] ImageUpdateContent;
        private List<ItemFeeModel> ItemTempDB;
        private static List<UpdateApplicationPaymentModel> UpdateTempList = new List<UpdateApplicationPaymentModel>();
        private static int DependentCount = 0;
        static Boolean clear = false;
        static IApplicationCommand _services;
        static IEvaluationCommand _evaluationService;
        ApplicationLogCategory Category;

        public application_maintenance()
        {
            Category = new ApplicationLogCategory();
            _services = new MaintenanceServices();
            _evaluationService = new EvaluationService();
        }

        protected async void Page_Load(object sender, EventArgs e)
        {
            CommentList.DataBind();

            var applicationInformation = await _services.GetApplicationInformationAsync();

            var eval = applicationInformation.Where(x => x.APP_STATUS_ID == Category.Evaluation || x.APP_STATUS_ID == Category.Compliance || x.APP_STATUS_ID == Category.Cancelation)
                                             .Count();
            var rev = applicationInformation.Where(x => x.APP_STATUS_ID == Category.Reviewing)
                                             .Count();
            var rec = applicationInformation.Where(x => x.APP_STATUS_ID == Category.Recommending)
                                             .Count();
            var approv = applicationInformation.Where(x => x.APP_STATUS_ID == Category.Approval)
                                             .Count();


            ASPxLabel1.Text = eval.ToString();
            ASPxLabel2.Text = rev.ToString();
            ASPxLabel3.Text = rec.ToString();
            ASPxLabel4.Text = approv.ToString();
            if (Session["FULLNAME"] == null) Session["FULLNAME"] = "JULIUS JOHN BOLA";
            if (Session["USER_ID"] == null) Session["USER_ID"] = "SYSTEM ERROR";
        }
        protected void LegalGridView_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (e.NewValues["NAME"] == null)
                return;
        }
        protected async void commentRefresh_Callback(object sender, CallbackEventArgsBase e)
        {
            if (String.IsNullOrWhiteSpace(e.Parameter.ToString()))
                CommentList.DataBind();
            else
            {
                Session["txtSearchCommentID"] = e.Parameter.ToString();
                CommentList.DataBind();
            }
        }
        protected async void ViewGridCallback_Callback(object sender, CallbackEventArgsBase e)
        {

            if (!String.IsNullOrWhiteSpace(Convert.ToString(e.Parameter)))
                await _BaseModel.OverrideEvaluationTime(e.Parameter.ToString());

            result = await _BaseModel.GetTimeLockAsync();
            foreach (var ress in result)
            {
                TimeSpan def = DateTime.Now - ress.TIME_LOCK;
                var indexPosition = def.TotalMinutes.ToString().IndexOf(".");
                ress.TIME_ELAPSED = def.TotalMinutes.ToString().Substring(0, indexPosition) + " Minutes";
            }
            Session["TIME_ELAPSED"] = result;
            ASPxGridView1.DataSource = Session["TIME_ELAPSED"] as List<TimeLockModel>;
            ASPxGridView1.DataBind();
        }
        protected async void ASPxCallbackPanel1_Callback(object sender, CallbackEventArgsBase e)
        {
            Session["ApplicationID"] = e.Parameter.ToString();
            ASPxSpinEdit1.Text = await _applicationCode.GetEvaluationtime();


            var T = new List<Task>();
            T.Add(Task.Run(() => disApprovedGridView.DataBind()));
            T.Add(Task.Run(() => EmailProviderGrid.DataBind()));
            T.Add(Task.Run(() => EditInformationGrid.DataBind()));

            await Task.WhenAll(T);

        }
        private async Task AmendApplicationAsync(string ApplicationID)
        {
            var Update = _applicationCode.UpdateReviewApplication(ApplicationID, Status.ForEvaluation, null);
            var action = _BaseModel.InsertApplicationAction(ApplicationAction("AMEND APPLICATION"));
            await Task.WhenAll(Update, action);

        }
        protected void disApprovedGridView_DataBinding(object sender, EventArgs e)
        {
            disApprovedGridView.DataSource = Task.Run(async () => await _BaseModel.GetTransactionInformation(Status.Disapproved, Status.Disapproved)).GetAwaiter().GetResult();
        }
        ApplicationActionModel ApplicationAction(string action)
        {
            var Action = new ApplicationActionModel()
            {
                APP_ID = Session["ApplicationID"].ToString(),
                IP_ADDRESS = _BaseModel.GetIPAddress(),
                USER_ID = Session["USER_ID"].ToString(),
                ACT_TAKEN = action
            };
            return Action;
        }
        protected async void DisapproveCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            await AmendApplicationAsync(e.Parameter.ToString());
        }
        protected async void addAppointmentCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            try
            {
                var appointmentList = new List<AppointmentModel>();
                var hour = teAddAppointmentTime.DateTime.Hour;
                var minute = teAddAppointmentTime.DateTime.Minute;
                int count = 0;

                for (DateTime startingDat = deAddAppointmentFrom.Date.AddHours(hour).AddMinutes(minute); startingDat.Date <= deAddAppointmentTo.Date; startingDat = startingDat.AddDays(1))
                {
                    if (startingDat.DayOfWeek != DayOfWeek.Saturday && startingDat.DayOfWeek != DayOfWeek.Sunday)
                    {
                        var model = new AppointmentModel
                        {
                            SLOTS = Convert.ToInt32(seAddAppointmentSlots.Text),
                            APPOINTMENT_DATE = startingDat
                        };
                        appointmentList.Add(model);
                    }
                }
                await _BaseModel.InsertAppointmentListAsync(appointmentList);
                lblError.Visible = true;
                lblError.Text = "DATA INSERTED";
            }
            catch (Exception ex)
            {
                lblError.Visible = true;
                lblError.Text = "SYSTEM ERROR: CONTACT SYSTEM ADMINISTRATOR";
            }
        }
        protected async void EvaluationTimeCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            await Task.Run(() =>
            {
                SetEvaluationTime();
            });
        }
        async Task SetEvaluationTime()
        {
            var Update = _applicationCode.UpdateEvaluationTime(ASPxSpinEdit1.Text, Session["USER_ID"].ToString(), Session["FULLNAME"].ToString());
            var action = _BaseModel.InsertApplicationAction(ApplicationAction("UPDATE EVALUATION TIME"));
            await Task.WhenAll(Update, action);
        }

        protected async void appointmentsCallBack_Callback(object sender, CallbackEventArgsBase e)
        {
            var T = new List<Task>();
            T.Add(Task.Run(() => evaluationAppointmentGridView.DataBind()));
            T.Add(Task.Run(() => ReleasingAppoinment.DataBind()));
            T.Add(Task.Run(() => ASPxGridView2.DataBind()));
            await Task.WhenAll(T);
        }

        //E-SERVICES CALENDAR
        [WebMethod]
        public static string GetAppointments(string ServiceID)
        {
            string OfficeID = "7a76b81f-973b-4066-8186-1c37c5c09e94";
            var js = new JavaScriptSerializer();
            return js.Serialize(_BaseModel.GetAppointmentAsync(ServiceID, OfficeID).GetAwaiter().GetResult());
        }

        //LOCAL CALENDAR
        [WebMethod]
        public static string GetReleasingAppointments()
        {
            var js = new JavaScriptSerializer();
            return js.Serialize(_BaseModel.GetOfficeAppointmentAsync().GetAwaiter().GetResult());
        }

        protected async void schedCalendarCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            var applicationID = e.Parameter.ToString();
            var UpdateTask = Task.Run(() => UpdateAppointement(applicationID, AppointmentID.Value));
            await UpdateTask.ContinueWith(async x => _applicationCode.UpdateAppointmentInformation(await x));
        }
        async Task<UpdateAppointmentModel> UpdateAppointement(string applicationID, string appointmentID)
        {
            var appointment = new UpdateAppointmentModel()
            {
                APP_ID = applicationID,
                APPOINTMENT_DATE = await _BaseModel.GetClientUserAppointmentDate(appointmentID),
                APPOINTMENT_ID = appointmentID
            };
            return appointment;
        }
        async Task<UpdateAppointmentModel> UpdateReleasingAppointement(string applicationID)
        {
            var appointmentdate = await _BaseModel.GetClientReleasingAppointment(releasingID.Value);
            var appointment = new UpdateAppointmentModel()
            {
                ID = releasingID.Value,
                APP_ID = applicationID,
                APPOINTMENT_DATE = appointmentdate,
                OATH_TAKEN = appointmentdate

            };
            return appointment;
        }
        protected async void releasingCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            var applicationID = e.Parameter.ToString();
            var firstUpdateTask = Task.Run(() => UpdateReleasingAppointement(applicationID));
            await firstUpdateTask.ContinueWith(async x => _applicationCode.UpdateReleasingAppointment(await x));
            if (firstUpdateTask.Status == TaskStatus.RanToCompletion || firstUpdateTask.Status == TaskStatus.Running)
                await Task.Run(() =>
                {
                    _applicationCode.SendReleasedUpdateInformation(applicationID);
                });
        }

        protected async void ReleasingAppoinment_DataBinding(object sender, EventArgs e)
        {
            ReleasingAppoinment.DataSource = await _BaseModel.GetReleasingAppointment(Status.ForReleasing);
        }

        protected async void evaluationAppointmentGridView_DataBinding(object sender, EventArgs e)
        {
            evaluationAppointmentGridView.DataSource = await _BaseModel.GetAppointmentInformation(Status.ForPayment, Status.ForPayment);
        }

        protected async void ASPxGridView2_DataBinding(object sender, EventArgs e)
        {
            ASPxGridView2.DataSource = await _BaseModel.GetFileDocketNumberInformation(Status.ForPayment);
        }

        protected async void OPSResendCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            if (e.Parameter.ToString() == "PRINT") successcallback.Value = "0";
            else if (e.Parameter.ToString() == "SEND") await ResendEmailToClientAsync(Session["ApplicationID"].ToString());
            else Session["ApplicationID"] = e.Parameter.ToString();

            DependentCount = await _applicationCode.GetDependentCount(Session["ApplicationID"].ToString());
            SchedOPSGrid.DataBind();
        }

        protected async void SchedOPSGrid_DataBinding(object sender, EventArgs e)
        {
            if (DependentCount > 0)
            {
                var temp = await _BaseModel.SelectTempBD();
                foreach (var itemFee in temp)
                {
                    if (itemFee.ID == "DAFD")
                        itemFee.QTY = itemFee.QTY * DependentCount;
                    if (itemFee.ID == "DXLF")
                        itemFee.QTY = itemFee.QTY * DependentCount;
                    if (itemFee.ID == "DLRF")
                        itemFee.QTY = itemFee.QTY * DependentCount;
                }
                ItemTempDB = temp;
                SchedOPSGrid.DataSource = ItemTempDB;
                return;
            }
            else if (DependentCount <= 0)
            {
                var temp = await _BaseModel.GetPrincipalFeeInformation();
                ItemTempDB = (List<ItemFeeModel>)temp;
                SchedOPSGrid.DataSource = ItemTempDB;
                return;
            }
            else if (ServiceID == Services.Dependent)
            {
                var temp = await _BaseModel.GetDependentFeeInformation();
                foreach (var itemFee in temp)
                    if (itemFee.QTY == 0)
                        itemFee.QTY = DependentCount;
                ItemTempDB = temp;
                SchedOPSGrid.DataSource = ItemTempDB;
                return;
            }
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

        protected async void OPSEmailSending_Callback(object sender, CallbackEventArgsBase e)
        {
            string ApplicationID = e.Parameter.ToString();
            txtEmail.Text = await _applicationCode.GetClientEmail(ApplicationID);
        }

        async Task ResendEmailToClientAsync(string ApplicationID)
        {
            await Task.Run(() =>
            {
                _applicationCode.SendEmailMailKitAsync(ApplicationID, Session["Total"].ToString(), ServiceID: ServiceID, optionalEmail: txtEmail.Text);
            });
        }

        protected async void EmailProviderCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            var EmailApplicationID = e.Parameter.ToString();
            await _applicationCode.UpdateEmailProviderAsync(EmailApplicationID);
            EmailProviderGrid.DataBind();
        }

        protected async void EmailProviderGrid_DataBinding(object sender, EventArgs e)
        {
            EmailProviderGrid.DataSource = await _BaseModel.GetEmailProviderAsync();
        }

        protected void EmailProviderGrid_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "STATUS")
            {
                e.Cell.Text = e.GetValue("STATUS").ToString() == "1" ? "ACTIVE" : "INACTIVE";
                e.Cell.ForeColor = e.GetValue("STATUS").ToString() == "1" ? System.Drawing.ColorTranslator.FromHtml("#ff0000") : System.Drawing.ColorTranslator.FromHtml("#004e00");
            }
        }

        protected async void EditInformationGrid_DataBinding(object sender, EventArgs e)
        {
            EditInformationGrid.DataSource = await _BaseModel.GetAllFormalInformationAsync();
        }

        protected async void exportName_DataBinding(object sender, EventArgs e)
        {
            var rawInformation = await _BaseModel.GetClientsNameInformationAsync(Session["InformationEdit"].ToString());

            foreach (var a in rawInformation)
                a.PETITION = await _BaseModel.isPrincipalorDependentAsync(a.ID) > 0 ? "PRINCIPAL" : "DEPENDENT";

            exportName.DataSource = rawInformation;
        }

        protected async void DocumentPrintCallbackPanel_Callback(object sender, CallbackEventArgsBase e)
        {
            Session["InformationEdit"] = e.Parameter.ToString();
            exportName.DataBind();
            clear = true;
            PersonalInformationGrid.DataBind();
            PersonalInformationGridshit.DataBind();
            clear = false;

        }
        protected async void saveInformationCallback_Callback(object source, CallbackEventArgs e)
        {
            await _BaseModel.UpdatePersonalInformation(model: PrincipalModel(e.Parameter.ToString()));
        }
        protected async void Callbackdatabinding_Callback(object sender, CallbackEventArgsBase e)
        {
            var MultiQuery = await _BaseModel.GetEditInformationAsync(e.Parameter.ToString());
            Session["ClientAliasID"] = await _BaseModel.GetApplicatinID(e.Parameter.ToString());



            Session["PrincipalInfo"] = MultiQuery.PrincipalInformation;
            clear = false;
            PersonalInformationGrid.DataBind();
            PersonalInformationGridshit.DataBind();
        }
        protected async void PersonalInformationGrid_DataBinding(object sender, EventArgs e)
        {
            PersonalInformationGrid.DataSource = clear ? new List<ApplicationModel>() : Session["PrincipalInfo"] as List<ApplicationModel>;
        }
        protected async void PersonalInformationGridshit_DataBinding(object sender, EventArgs e)
        {
            PersonalInformationGridshit.DataSource = clear ? new List<ApplicationModel>() : Session["PrincipalInfo"] as List<ApplicationModel>;
        }
        PrincipalModel PrincipalModel(string ID)
        {
            return new PrincipalModel()
            {
                ID = ID,
                LAST_NAME = txtlastname.Text,
                FIRST_NAME = txtfirstname.Text,
                MIDDLE_NAME = txtmiddlename.Text,
                DOB = Convert.ToDateTime(txtbirthdate.Text),
                GENDER = btngender.Text,
                EMAIL_ADDRESS = ASPxTextBox1.Text,
                MOBILE_NO = txtmobile.Text,
                ADDRESS = txtaddress.Text,
                BIRTH_PLACE = txtBirthplace.Text,
                FATHER_NAME = txtFathersName.Text,
                MOTHER_NAME = txtMothersName.Text,
                PASSPORT_NO = txtPassportNo.Text,
                PASSPORT_ISSUANCE_DATE = Convert.ToDateTime(txtIssunceDate.Text),
                PASSPORT_ISSUANCE_PLACE = ASPxComboBox1.Value.ToString()
            };
        }

        protected async void CommentList_DataBinding(object sender, EventArgs e)
        {
            try
            {
                var x = await _BaseModel.GetApplicationAction(Convert.ToString(Session["txtSearchCommentID"]));
                foreach (var a in x)
                    a.ACTION_DATE = a.ACT_DATE.ToString("MM/dd/yyyy hh:mm tt");

                CommentList.DataSource = x;
            }
            catch (Exception ex)
            {
                CommentList.DataSource = new List<ApplicationActionModel>();
            }
            Session["txtSearchCommentID"] = "";
        }
        protected void AliasGrid_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            e.NewValues["APP_ID"] = Session["ClientAliasID"].ToString();
        }
        protected void AliasGrid_BeforePerformDataSelect(object sender, EventArgs e)
        {
            if (Session["ClientAliasID"] != null)
                Session["APP_ID"] = Session["ClientAliasID"].ToString();
        }
        protected void AliasGrid_InitNewRow(object sender, DevExpress.Web.Data.ASPxDataInitNewRowEventArgs e)
        {
            e.NewValues["APP_ID"] = Session["ClientAliasID"].ToString();
        }
        protected void AliasPopupCallback_Callback(object sender, CallbackEventArgsBase e)
        {

        }

        protected async void PaymentCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            if (e.Parameter.ToString().Equals("CLOSE"))
                UpdateTempList.Clear();

            UpdateDataList.DataBind();
        }

        protected async void UpdateDataList_DataBinding(object sender, EventArgs e)
        {
            var Application = await _BaseModel.UpdateApplicationPaymentAsync();
            foreach (var x in Application)
            {
                if (await _BaseModel.CheckApplicationPayment(x.CASH_CODE) > 0)
                {
                    UpdateTempList.Add(new UpdateApplicationPaymentModel { REFERENCE_NO = x.REFERENCE_NO });
                    await _services.UpdateApplicationPayment(x.REFERENCE_NO);
                }
            }
            UpdateDataList.DataSource = UpdateTempList;
        }

        protected async void editimageCallback_Callback(object sender, CallbackEventArgsBase e)
        {  //OnLoad
            if (String.IsNullOrWhiteSpace(e.Parameter.ToString()))
            {
                ImageUpdateContent = null;
                var imageResult = await _evaluationService.GetCurrentLatestImage(Convert.ToString(Session["ClientAliasID"]));
                if (imageResult == null) {
                    BinaryImage.ContentBytes = null;
                    return;
                }
                Session["ImageID"] = imageResult.ID;
                editUploadtxt.ClientVisible = false;
                BinaryImage.ContentBytes = imageResult.FILE_BLOB;
                UpdateImageGridview.DataBind();
                return;
            }
            //OnCallback From UploadControl
            if (e.Parameter.ToString().Equals("override"))
            {
                BinaryImage.ContentBytes = ImageUpdateContent;
                editUploadtxt.Text = "Image Uploaded";
                editUploadtxt.ClientVisible = true;
            }
            //Update LatestImage
            if (e.Parameter.ToString().Equals("update"))
            {
                if (ImageUpdateContent == null)
                {
                    editUploadtxt.Text = "No image selected";
                    editUploadtxt.ClientVisible = true;
                    return;
                }
                await _evaluationService.UpdateLatestImage(new UpdateImageClass { ID = Convert.ToString(Session["ImageID"]), FILE_BLOB = ImageUpdateContent });
                editUploadtxt.Text = "Image Updated";
                editUploadtxt.ClientVisible = true;
            }
        }

        protected async void UpdateImageGridview_DataBinding(object sender, EventArgs e)
        {
            UpdateImageGridview.DataSource = await _evaluationService.GetDocumentImageInformation(Convert.ToString(Session["ClientAliasID"]));
        }

        protected void editImageUploadControl_FileUploadComplete(object sender, FileUploadCompleteEventArgs e)
        {
            if (!e.IsValid)
                return;
            ImageUpdateContent = e.UploadedFile.FileBytes;
        }
    }
}
