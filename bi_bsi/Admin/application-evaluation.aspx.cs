using Oracle.ManagedDataAccess.Client;
using System;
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
using BIIS_PORTAL.bi_bsi.Contract;
using BIIS_PORTAL.bi_bsi.Services;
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
using Newtonsoft.Json.Linq;
using System.Net;
using System.Management;
using System.Collections.Generic;
using static BIIS_PORTAL.bi_bsi.Services.EvaluationService;


namespace BIIS_PORTAL.bi_bsi.Admin
{
    public partial class profile_evaluation : System.Web.UI.Page
    {
        static ConnectionString _ConnectionString = new ConnectionString();
        static BaseModel _BaseModel = new BaseModel();
        static ApplicationCode _ApplicationCode = new ApplicationCode();
        static ServiceModel Services = new ServiceModel();
        static ApplicationStatusModel Status = new ApplicationStatusModel();
        static IEvaluationCommand _evaluationService;
        static byte[] ImageUpdateContent;
        static string DependentID;
        static string LogsID;
        static string ApplicationReferenceno;
        private static int DependentCount = 0;
        private static string ServiceID;
        private static IEnumerable<ApplicationModel> ApplicationDetails;
        private static IEnumerable<CashApplicationModel> CashApplicationIDList;
        private static IEnumerable<DependentModel> DependentInformation;
        private List<ItemFeeModel> ItemTempDB;
        private int Total;

        public profile_evaluation()
        {
            _evaluationService = new EvaluationService();
        }

        protected async void Page_Load(object sender, EventArgs e)
        {

        }
        protected async void Page_Init(object sender, EventArgs e)
        {
            var T = new List<Task>();
            T.Add(Task.Run(() => MainGrid.DataBind()));
            T.Add(Task.Run(() => ComplianceGrid.DataBind()));
            T.Add(Task.Run(() => CancelationGrid.DataBind()));
            await Task.WhenAll(T);

            if (Session["FULLNAME"] == null) Session["FULLNAME"] = "BOLA, JULIUS JOHN C.";
            if (Session["USER_ID"] == null) Session["USER_ID"] = "SYSTEM ERROR";
            if (Session["EMP_NO"] == null) Session["EMP_NO"] = "172884";
        }

        protected async void ApplicationInformationCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            PrincipalModel infoModel = new PrincipalModel();
            //PAGE ACTION
            if (Session["ApplicationID"] != null)
            {
                var isActionValid = await _BaseModel.GetIfTimeisValid(Session["ApplicationID"].ToString(), Session["USER_ID"].ToString());
                if (isActionValid != 0)
                {
                    if (e.Parameter.ToString() == "PRINTOPS") successcallback.Value = "0";
                    else if (e.Parameter.ToString() == "CANCELATION") await CancelationApplication(Session["ApplicationID"].ToString());
                    else if (e.Parameter.ToString() == "REVIEW") await ReviewApplication(Session["ApplicationID"].ToString());
                    else if (e.Parameter.ToString() == "RECOMMEND") await RecommendApplication(Session["ApplicationID"].ToString());
                    else if (e.Parameter.ToString() == "APPROVAL") await ApprovalApplication(Session["ApplicationID"].ToString());
                    else if (e.Parameter.ToString() == "DISAPPROVED") await DisapprovedApplication(Session["ApplicationID"].ToString());
                    else if (e.Parameter.ToString() == "COMPLIED") await CompliedApplication(Session["ApplicationID"].ToString());
                    else if (e.Parameter.ToString() == "COMPLIANCE") await CompliedApplication(Session["ApplicationID"].ToString());
                    else if (e.Parameter.ToString() == "CANCELATIONCOMPLIANCE") await CancelationComplianceApplication(Session["ApplicationID"].ToString());
                    else Session["ApplicationID"] = e.Parameter.ToString();
                    timeOurCallback.Value = "0";
                }
                else
                {
                    switch (e.Parameter.ToString())
                    {
                        case "PRINTOPS":
                            Session["isCompliance"] = true;
                            successcallback.Value = "0";
                            break;
                        case "CANCELATION":
                        case "REVIEW":
                        case "RECOMMEND":
                        case "APPROVAL":
                        case "DISAPPROVED":
                        case "COMPLIED":
                        case "COMPLIANCE":
                        case "CANCELATIONCOMPLIANCE":
                            break;
                        default:
                            Session["ApplicationID"] = e.Parameter.ToString();
                            break;
                    }
                    if (Convert.ToBoolean(Session["isCompliance"]))
                        timeOurCallback.Value = "0";
                    else
                        timeOurCallback.Value = "1";
                }
            }
            else
            {
                timeOurCallback.Value = "0";
                Session["ApplicationID"] = e.Parameter.ToString();
            }

            var MultiQuery = await _BaseModel.GetMultipleAsyncInformation(Session["ApplicationID"].ToString());
            ApplicationDetails = MultiQuery.ApplicationInformation;
            foreach (var info in MultiQuery.PrincipalInformation)
            {
                infoModel.FIRST_NAME = info.FIRST_NAME;
                infoModel.LAST_NAME = info.LAST_NAME;
                infoModel.MIDDLE_NAME = info.MIDDLE_NAME;
                infoModel.DOB = info.DOB;
                infoModel.PASSPORT_NO = info.PASSPORT_NO;
                infoModel.GENDER = info.GENDER;
            }

            Session["IcardAPIList"] = infoModel;

            PersonalInformationGrid.DataSource = MultiQuery.PrincipalInformation;
            PersonalInformationGrid.DataBind();
            PersonalInformationGridshit.DataSource = MultiQuery.PrincipalInformation;
            PersonalInformationGridshit.DataBind();
            ApplicationTopDetails.DataSource = MultiQuery.ApplicationInformation;
            ApplicationTopDetails.DataBind();
            ASPxFormLayout8.DataSource = MultiQuery.ApplicationInformation;
            ASPxFormLayout8.DataBind();
            foreach (var x in MultiQuery.ApplicationInformation)
            {
                if (x.SERVICE_ID == Services.Dependent)
                    x.SERVICE_NAME = "Petition for Reacquition/Retention of Philippine Citizenship (Dependent)";
                if (x.SERVICE_ID == Services.Principal)
                    x.SERVICE_NAME = "Petition for Reacquition/Retention of Philippine Citizenship (Principal)";
            }
            PersonalLayout.DataSource = MultiQuery.ApplicationInformation;
            PersonalLayout.DataBind();
            DependentProfile.DataBind();
            PrincipalDocuments.DataBind();
            CompliedGrid.DataBind();

            //PAGE CONDITION
            ASPxLabel24.Text = ASPxLabel24.Text != DateTime.MinValue.ToString() ? Convert.ToDateTime(ASPxLabel24.Text).ToString("MMMM dd, yyyy hh:mm:ss tt") : "";
            DependentCount = await _ApplicationCode.SiQuery(Session["PrincipalID"].ToString(), ConnectionString.isDependentExisting());
            dependentCallback.Value = DependentCount <= 0 ? "noDependent" : "Dependent";
            var Lastupdate = await _BaseModel.GetLastUpdatedDate(Session["ApplicationID"].ToString());
            var PreferedD = await _BaseModel.GetClientPreferedDate(Session["ApplicationID"].ToString());
            PreferedDate.Value = PreferedD.ToString("MMMM dd, yyyy hh:mm:ss tt");
            if (Lastupdate != DateTime.MinValue)
                ASPxLabel15.Text = Convert.ToDateTime(Lastupdate).ToString("MMMM dd, yyyy hh:mm:ss tt");

            foreach (var x in ApplicationDetails)
            {
                Evalhidden.Value = x.EVALUATED_BY;
                Revhidden.Value = x.REVIEWED_BY;
                Rechidden.Value = x.RECOMMENDED_BY;
                Apphidden.Value = x.APPROVED_BY;
            }


            Session["isCompliance"] = false;
        }
        protected async void DependentProfile_DataBinding(object sender, EventArgs e)
        {
            DependentInformation = await _BaseModel.GetDependentInformation(principalTxt.Text);
            DependentProfile.DataSource = DependentInformation;
        }
        protected async void PrincipalDocuments_DataBinding(object sender, EventArgs e)
        {
            Session["PrincipalID"] = principalTxt.Text;
            PrincipalDocuments.DataSource = await _BaseModel.GetDocumentInformation(principalTxt.Text);
        }
        protected void ASPxUploadControl1_FileUploadComplete(object sender, FileUploadCompleteEventArgs e)
        {
            if (!e.IsValid)
                return;
            Session["DismissalFile"] = e.UploadedFile.FileBytes;
            Session["DismissalFileEX"] = Path.GetExtension(e.UploadedFile.FileName);
            e.CallbackData = "File Uploaded";
        }
        protected async void EmailpopupCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            var ApplicationTaskList = new List<Task>();
            ApplicationTaskList.Clear();

            var isActionValid = await _BaseModel.GetIfTimeisValid(Session["ApplicationID"].ToString(), Session["USER_ID"].ToString());
            if (isActionValid != 0)
            {
                Session["isCompliance"] = true;
                if (e.Parameter.ToString() == "EmailSending")
                {
                    ApplicationTaskList.Add(_ApplicationCode.UpdateApplicationStatusAsync(Session["REFERENCE_NO"].ToString(), Status.ForCompliance, null, Status.ForCompliance));
                    ApplicationTaskList.Add(_ApplicationCode.UpadateTimeLockAsync(Session["ApplicationID"].ToString()));
                    ApplicationTaskList.Add(_BaseModel.InsertApplicationAction(ApplicationAction("EVALUATE SENDEMAIL")));
                    Task appsTask = Task.WhenAll(ApplicationTaskList);
                    await appsTask;
                    if (appsTask.Status == TaskStatus.RanToCompletion || appsTask.Status == TaskStatus.Running)
                        await Task.Run(() =>
                        {
                            _ApplicationCode.SendEmailToClient(EmailInformation());
                        });
                }
                else if (e.Parameter.ToString() == "ReviewSending")
                {
                    ApplicationTaskList.Add(_ApplicationCode.UpadateTimeLockAsync(Session["ApplicationID"].ToString()));
                    ApplicationTaskList.Add(_BaseModel.InsertApplicationAction(ApplicationAction("EVALUATE REVIEW")));
                    Task appsTask = Task.WhenAll(ApplicationTaskList);
                    await appsTask;
                    if (appsTask.Status == TaskStatus.RanToCompletion || appsTask.Status == TaskStatus.Running)
                        await Task.Run(() =>
                        {
                            _ApplicationCode.SendEmailToClient(EmailInformation());
                        });
                }
                else if (e.Parameter.ToString() == "RecommendSending")
                {
                    ApplicationTaskList.Add(_ApplicationCode.UpadateTimeLockAsync(Session["ApplicationID"].ToString()));
                    ApplicationTaskList.Add(_BaseModel.InsertApplicationAction(ApplicationAction("EVALUATE RECOMMEND")));
                    Task appsTask = Task.WhenAll(ApplicationTaskList);
                    await appsTask;
                    if (appsTask.Status == TaskStatus.RanToCompletion || appsTask.Status == TaskStatus.Running)
                        await Task.Run(() =>
                        {
                            _ApplicationCode.SendEmailToClient(EmailInformation());
                        });
                }
                else if (e.Parameter.ToString() == "ApprovalSending")
                {
                    ApplicationTaskList.Add(_ApplicationCode.UpadateTimeLockAsync(Session["ApplicationID"].ToString()));
                    ApplicationTaskList.Add(_BaseModel.InsertApplicationAction(ApplicationAction("EVALUATE APPROVAL")));
                    Task appsTask = Task.WhenAll(ApplicationTaskList);
                    await appsTask;
                    if (appsTask.Status == TaskStatus.RanToCompletion || appsTask.Status == TaskStatus.Running)
                        await Task.Run(() =>
                        {
                            _ApplicationCode.SendEmailToClient(EmailInformation());
                        });
                }
                else
                {
                    Session["REFERENCE_NO"] = e.Parameter.ToString();
                    var Email = txtemail.Text;
                    txtClientEmail.Text = Email;
                    var ApplicationDate = await _ApplicationCode.GetApplicationDate(Session["ApplicationID"].ToString());
                    var EmailContent = $"Pertinent to your {ApplicationDate.ToString("dd MMMM yyyy")} Petition, attached herewith is a Compliance Letter stating the discrepancies in the documents submitted. Please go back to your Account in the Online System and upload your compliance to avoid delay in the processing of this petition.";
                    txtEmailContent.Text = EmailContent;
                }
            }
            else
            {
                Session["REFERENCE_NO"] = e.Parameter.ToString();
                var Email = txtemail.Text;
                txtClientEmail.Text = Email;
                var ApplicationDate = await _ApplicationCode.GetApplicationDate(Session["ApplicationID"].ToString());
                var EmailContent = $"Pertinent to your {ApplicationDate.ToString("dd MMMM yyyy")} Petition, attached herewith is a Compliance Letter stating the discrepancies in the documents submitted. Please go back to your Account in the Online System and upload your compliance to avoid delay in the processing of this petition.";
                txtEmailContent.Text = EmailContent;
            }


        }
        protected async void ApproveApplicationCallback_Callback(object source, CallbackEventArgs e)
        {
            if (DependentInformation.Count() > 0)
                foreach (var x in DependentInformation)
                {
                    if (x.STATUS == "200")
                    {
                        e.Result = "invalid";
                        return;
                    }
                }

            var isActionValid = await _BaseModel.GetIfTimeisValid(Session["ApplicationID"].ToString(), Session["USER_ID"].ToString());
            if (isActionValid == 0)
                return;

            Session["isCompliance"] = true;
            Session["ReferenceNo"] = e.Parameter.ToString();
            var tasks = new List<Task>();
            tasks.Add(InsertAppFeeDB());
            tasks.Add(_ApplicationCode.UpdateApplicationStatusAsync(e.Parameter.ToString(), Status.ApplicationInactive, Session["FULLNAME"].ToString(), Status.ForPayment));
            tasks.Add(_ApplicationCode.UpdateAppointmentApplication(await UpdateAppointement()));
            tasks.Add(_BaseModel.InsetFileInformation(FileInformation()));
            tasks.Add(_VimsInsert(Session["ApplicationID"].ToString()));
            tasks.Add(_ApplicationCode.UpadateTimeLockAsync(Session["ApplicationID"].ToString()));
            tasks.Add(_BaseModel.InsertApplicationAction(ApplicationAction("EVALUATE APPLICATION")));
            try
            {
                Task configureTask = Task.WhenAll(tasks);
                await configureTask;
                if (configureTask.Status == TaskStatus.RanToCompletion || configureTask.Status == TaskStatus.Running)
                    await Task.Run(() =>
                    {
                        _ApplicationCode.SendOPStoClient(Session["ApplicationID"].ToString(), Session["Total"].ToString(), ServiceID);
                    });
            }
            catch
            {
                throw;
            }
        }
        private async Task _VimsInsert(string ApplicationID)
        {
            if (ServiceID == Services.Dependent)
                CashApplicationIDList = await _evaluationService.GetDependentApplicID(ApplicationID);
            else if (ServiceID == Services.Principal)
                CashApplicationIDList = await _evaluationService.GetCashCodeApplicID(ApplicationID);

            foreach (var cash in CashApplicationIDList)
                await _ApplicationCode.InsertOPStoCash(await CashApplicationModelTask(cash.CASH_CODE), await ItemsAssessCashTask(cash.CASH_CODE), await CashApplicationMiscAsyncTask(cash.CASH_CODE));
        }
        async Task<CashApplicationModel> CashApplicationModelTask(string CashCode)
        {
            return await Task.Run(() => CashApplicationModel(CashCode));
        }
        async Task<List<Assess_ItemsModel>> ItemsAssessCashTask(string CashCode)
        {
            return await Task.Run(() => ItemsAssessCash(CashCode));
        }
        async Task<OpsMiscModel> CashApplicationMiscAsyncTask(string CashCode)
        {
            return await Task.Run(() => CashApplicationMiscAsync(CashCode));
        }
        private async Task CompliedApplication(string ApplicationID)
        {
            var CompliedApplicationTask = new List<Task>();
            CompliedApplicationTask.Clear();
            var returnStatus = await _ApplicationCode.GetApplicationReturnStatus(ApplicationID);
            switch (returnStatus)
            {
                case "REVIEWING":
                    CompliedApplicationTask.Add(_ApplicationCode.UpdateReviewApplication(ApplicationID, Status.ForReviewing, null));
                    CompliedApplicationTask.Add(_ApplicationCode.UpadateTimeLockAsync(ApplicationID));
                    CompliedApplicationTask.Add(_BaseModel.InsertApplicationAction(ApplicationAction("EVALUATE REVIEW COMPLIANCE")));
                    await Task.WhenAll(CompliedApplicationTask);
                    break;
                case "RECOMMENDING":
                    CompliedApplicationTask.Add(_ApplicationCode.UpdateReviewApplication(ApplicationID, Status.ForRecommending, null));
                    CompliedApplicationTask.Add(_ApplicationCode.UpadateTimeLockAsync(ApplicationID));
                    CompliedApplicationTask.Add(_BaseModel.InsertApplicationAction(ApplicationAction("EVALUATE RECOMMEND COMPLIANCE")));
                    await Task.WhenAll(CompliedApplicationTask);

                    break;
                case "APPROVAL":
                    CompliedApplicationTask.Add(_ApplicationCode.UpdateReviewApplication(ApplicationID, Status.ForApproval, null));
                    CompliedApplicationTask.Add(_ApplicationCode.UpadateTimeLockAsync(ApplicationID));
                    CompliedApplicationTask.Add(_BaseModel.InsertApplicationAction(ApplicationAction("EVALUATE APPROVAL COMPLIANCE")));
                    await Task.WhenAll(CompliedApplicationTask);
                    break;
                case "RECEIVING":
                    CompliedApplicationTask.Add(_ApplicationCode.UpdateReviewApplication(ApplicationID, Status.ForReviewing, null));
                    CompliedApplicationTask.Add(_ApplicationCode.UpadateTimeLockAsync(ApplicationID));
                    CompliedApplicationTask.Add(_BaseModel.InsertApplicationAction(ApplicationAction("EVALUATE RECEIVING COMPLIANCE")));
                    await Task.WhenAll(CompliedApplicationTask);
                    break;
                default:
                    break;
            }
        }
        private async Task CancelationComplianceApplication(string ApplicationID)
        {
            var CancelationTask = new List<Task>();
            CancelationTask.Add(_ApplicationCode.UpdateReviewApplication(ApplicationID, Status.CancelationCompliance, null));
            CancelationTask.Add(_ApplicationCode.UpadateTimeLockAsync(ApplicationID));
            CancelationTask.Add(_BaseModel.InsertApplicationAction(ApplicationAction("EVALUATE CANCELATION COMPLIANCE")));
            var configureTask = Task.WhenAll(CancelationTask);
            await configureTask;
            if (configureTask.Status == TaskStatus.RanToCompletion || configureTask.Status == TaskStatus.Running)
                await Task.Run(() =>
                {
                    _ApplicationCode.SendCancelationCompliance(CancelationComplianceModel());
                });
        }
        private async Task DisapprovedApplication(string ApplicationID)
        {
            var T = new List<Task>();
            T.Add(_ApplicationCode.UpdateReviewApplication(ApplicationID, Status.Disapproved, null));
            T.Add(_ApplicationCode.UpadateTimeLockAsync(ApplicationID));
            T.Add(_BaseModel.InsertApplicationAction(ApplicationAction("EVALUATE DISAPPROVED")));
            var configureTask = Task.WhenAll(T);
            await configureTask;
            if (configureTask.Status == TaskStatus.RanToCompletion || configureTask.Status == TaskStatus.Running)
                await Task.Run(() =>
                {
                    _ApplicationCode.SendDisapprovalEmail(DisapprovalEmail());
                });
        }
        private async Task ApprovalApplication(string ApplicationID)
        {
            var T = new List<Task>();
            T.Add(_ApplicationCode.UpdateReviewApplication(ApplicationID, Status.ForApproval, null));
            T.Add(_ApplicationCode.UpadateTimeLockAsync(ApplicationID));
            T.Add(_BaseModel.InsertApplicationAction(ApplicationAction("EVALUATE APPROVAL COMPLIANCE")));
            await Task.WhenAll(T);
        }
        private async Task RecommendApplication(string ApplicationID)
        {
            var T = new List<Task>();
            T.Add(_ApplicationCode.UpdateReviewApplication(ApplicationID, Status.ForRecommending, null));
            T.Add(_ApplicationCode.UpadateTimeLockAsync(ApplicationID));
            T.Add(_BaseModel.InsertApplicationAction(ApplicationAction("EVALUATE RECOMMEND COMPLIANCE")));
            await Task.WhenAll(T);

        }
        private async Task ReviewApplication(string ApplicationID)
        {
            var T = new List<Task>();
            T.Add(_ApplicationCode.UpdateReviewApplication(ApplicationID, Status.ForReviewing, null));
            T.Add(_ApplicationCode.UpadateTimeLockAsync(ApplicationID));
            T.Add(_BaseModel.InsertApplicationAction(ApplicationAction("EVALUATE REVIEW COMPLIANCE")));
            await Task.WhenAll(T);
        }
        private async Task CancelationApplication(string ApplicationID)
        {
            var T = new List<Task>();
            T.Add(_ApplicationCode.UpdateReviewApplication(ApplicationID, Status.ReviewCancelation, null));
            T.Add(_ApplicationCode.UpadateTimeLockAsync(ApplicationID));
            T.Add(_BaseModel.InsertApplicationAction(ApplicationAction("EVALUATE CANCENLATION")));
            await Task.WhenAll(T);
        }

        protected void ComplianceGrid_HtmlRowPrepared(object sender, ASPxGridViewTableRowEventArgs e)
        {
            if (e.GetValue("ID") != null)
            {
                if (string.Compare(e.GetValue("STATUS_DESC").ToString(), "COMPLIED") != 0)
                {
                    e.Row.ForeColor = System.Drawing.ColorTranslator.FromHtml("#c1c1c1");
                    e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#f9fff8");
                }
                else
                {
                    e.Row.ForeColor = System.Drawing.ColorTranslator.FromHtml("#00a700");
                    e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#f9fff8");
                }
            }
        }
        protected void schedCalendarCallback_Callback(object sender, CallbackEventArgsBase e)
        {

        }
        //CALENDAR
        [WebMethod]
        public static string GetAppointments(string ServiceID)
        {
            string OfficeID = "7a76b81f-973b-4066-8186-1c37c5c09e94";
            var js = new JavaScriptSerializer();
            return js.Serialize(_BaseModel.GetAppointmentAsync(ServiceID, OfficeID).GetAwaiter().GetResult());
        }
        public async Task InsertAppFeeDB()
        {
            if (Session["ItemTempDB"] == null)
                return;
            var list = Session["ItemTempDB"] as List<ItemFeeModel>;
            List<AppFeeModel> appList = new List<AppFeeModel>();

            if (ServiceID == Services.Dependent)
                CashApplicationIDList = await _evaluationService.GetDependentApplicID(Convert.ToString(Session["ApplicationID"]));
            else if (ServiceID == Services.Principal)
                CashApplicationIDList = await _BaseModel.GetCashApplicationID(Convert.ToString(Session["ApplicationID"]));


            foreach (var cash in CashApplicationIDList)
            {
                var applicationType = await _ApplicationCode.IdentifyCashCode(cash.CASH_CODE);
                if (applicationType == 1)
                {
                    var pFEEmodel = await _BaseModel.GetPrincipalFeeInformation();
                    foreach (var pFEE in pFEEmodel)
                    {
                        var model = new AppFeeModel
                        {
                            APP_ID = Session["ApplicationID"].ToString(),
                            ITEM_ID = pFEE.ID,
                            APPLIC_ID = cash.CASH_CODE,
                            QTY = pFEE.QTY
                        };
                        appList.Add(model);
                    }
                }
                else
                {
                    var dFEEmodel = await _BaseModel.GetDependentFeeInformation();
                    foreach (var dFEE in dFEEmodel)
                    {
                        var model = new AppFeeModel
                        {
                            APP_ID = Session["ApplicationID"].ToString(),
                            ITEM_ID = dFEE.ID,
                            APPLIC_ID = cash.CASH_CODE,
                            QTY = dFEE.QTY
                        };
                        appList.Add(model);
                    }
                }
            }


            await _BaseModel.InsertBulkApplicationFee(appList);
        }
        protected async void SchedOPSGrid_DataBinding(object sender, EventArgs e)
        {
            if (ServiceID == Services.Principal && DependentCount > 0)
            {
                var DepCount = await _evaluationService.DependentApprovedAcount();
                var temp = await _BaseModel.SelectTempBD();
                temp = temp.Where(x => x.ID != "IAFD" &&
                                       x.ID != "IXLF" &&
                                       x.ID != "ILRF").ToList();
                if (DepCount <= 0)
                {
                    temp = temp.Where(x => x.ID != "DAFD" && 
                                           x.ID != "DXLF" && 
                                           x.ID != "DLRF").ToList();
                    SchedOPSGrid.DataSource = temp;
                    ItemTempDB = temp;
                    Session["ItemTempDB"] = temp;
                    return;
                }
                foreach (var itemFee in temp)
                {
                    if (itemFee.ID == "DAFD")
                        itemFee.QTY = itemFee.QTY * DepCount;
                    if (itemFee.ID == "DXLF")
                        itemFee.QTY = itemFee.QTY * DepCount;
                    if (itemFee.ID == "DLRF")
                        itemFee.QTY = itemFee.QTY * DepCount;
                }
                SchedOPSGrid.DataSource = temp;
                ItemTempDB = temp;
                Session["ItemTempDB"] = temp;
                return;
            }
            else if (ServiceID == Services.Principal && DependentCount <= 0)
            {
                var temp = await _BaseModel.GetPrincipalFeeInformation();
                temp = temp.Where(x => x.ID != "IAFD" &&
                       x.ID != "IXLF" &&
                       x.ID != "ILRF").ToList();
                SchedOPSGrid.DataSource = temp;
                ItemTempDB = (List<ItemFeeModel>)temp;
                Session["ItemTempDB"] = ItemTempDB;
                return;
            }
            else if (ServiceID == Services.Dependent)
            {
                var DepCount = await _evaluationService.DependentApprovedAcount();
                var temp = await _BaseModel.GetDependentFeeInformation();
                temp = temp.Where(x => x.ID != "IAFD" &&
                       x.ID != "IXLF" &&
                       x.ID != "ILRF").ToList();
                foreach (var itemFee in temp)
                {
                    if (itemFee.ID == "DAFD")
                        itemFee.QTY = itemFee.QTY * DepCount;
                    if (itemFee.ID == "DXLF")
                        itemFee.QTY = itemFee.QTY * DepCount;
                    if (itemFee.ID == "DLRF")
                        itemFee.QTY = itemFee.QTY * DepCount;
                }
                SchedOPSGrid.DataSource = temp;
                ItemTempDB = temp;
                Session["ItemTempDB"] = ItemTempDB;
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
        protected async void SchedOPSGridCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            ServiceID = e.Parameter.ToString();
            SchedOPSGrid.DataBind();

        }
        protected void SchedOPSGrid_DataBound(object sender, EventArgs e)
        {
            ASPxGridView gridView = sender as ASPxGridView;
            Session["Total"] = gridView.GetTotalSummaryValue(gridView.TotalSummary["Total"]);
        }
        protected async void ComplianceGrid_DataBinding(object sender, EventArgs e)
        {
            ComplianceGrid.DataSource = await _BaseModel.GetComlianceTransactionInformation(Status.ForCompliance, Status.ComplianceReview, Status.ComplianceRecommending, Status.ComplianceApproval, Status.Complied);
        }
        protected async void CancelationGrid_DataBinding(object sender, EventArgs e)
        {
            CancelationGrid.DataSource = await _BaseModel.GetTransactionInformation(Status.ForCancelation, Status.ForCancelation);
        }
        protected async void MainGrid_DataBinding(object sender, EventArgs e)
        {
            MainGrid.DataSource = await _BaseModel.GetTransactionInformation(Status.ForEvaluation, Status.ForEvaluation);
        }
        protected async void saveInformationCallback_Callback(object source, CallbackEventArgs e)
        {
            var T = new List<Task>();
            var ApplicationID = e.Parameter.ToString();
            T.Add(_ApplicationCode.UpdatePrincipalInformation(PrincipalModel(ID: ApplicationID), action: ApplicationAction("UPDATE APPLICATION INFORMATION")));
            T.Add(_ApplicationCode.XmlInsertLogs(XmlConvertInformation()));
            await Task.WhenAll(T);
            Session["BEFOREUPDATE"] = null;
        }
        protected void AliasPopupCallback_Callback(object sender, CallbackEventArgsBase e)
        {

        }

        protected void AliasGrid_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            e.NewValues["APP_ID"] = Session["ApplicationID"].ToString();
        }
        protected void AliasGrid_BeforePerformDataSelect(object sender, EventArgs e)
        {
            if (Session["ApplicationID"] != null)
                Session["APP_ID"] = Session["ApplicationID"].ToString();
        }

        protected void AliasGrid_InitNewRow(object sender, DevExpress.Web.Data.ASPxDataInitNewRowEventArgs e)
        {
            e.NewValues["APP_ID"] = Session["ApplicationID"].ToString();
        }

        protected async void CompliedGrid_DataBinding(object sender, EventArgs e)
        {
            CompliedGrid.DataSource = await _BaseModel.GetDocumentCompliedInformation(principalTxt.Text);
        }

        protected async void TimeLockCallbackPanel_Callback(object sender, CallbackEventArgsBase e)
        {
            Session["isCompliance"] = true;
            var ApplicationID = e.Parameter.ToString();
            await _BaseModel.InsertTimeLockInformationAsync(TimeLockAction(ApplicationID));

        }

        protected async void TimeLockCallbackInformation_Callback(object sender, CallbackEventArgsBase e)
        {
            lvlEvaluatorName.Text = Session["FULLNAME"].ToString();
            var timelock = await _BaseModel.GetEvaluatorAppLock(e.Parameter.ToString());
            if (timelock != null)
            {
                var res = DateTime.Compare(timelock.TIME_LOCK.AddMinutes(Convert.ToInt32(await _ApplicationCode.GetEvaluationtime())), DateTime.Now);//FROM DATEBASE
                if (res < 0)
                {
                    lblEvaluator.Text = "WAITING FOR EVALUATOR";
                    await _BaseModel.UpdateEvaluatorApplock(e.Parameter.ToString());
                }
                else
                {
                    Session["isCompliance"] = true;
                    lblEvaluator.Text = timelock.BY_NAME;
                }
            }
            else
                lblEvaluator.Text = "WAITING FOR EVALUATOR";
        }

        protected void CancelationGridview_BeforePerformDataSelect(object sender, EventArgs e)
        {
            if (Session["ApplicationID"] != null)
                Session["APP_ID"] = Session["ApplicationID"].ToString();
        }

        string XmlClassConvert(string ApplicationID)
        {
            string xmlString;
            System.Xml.Serialization.XmlSerializer serializer = new System.Xml.Serialization.XmlSerializer(typeof(PrincipalModel));
            XmlWriterSettings settings = new XmlWriterSettings();
            settings.Encoding = new UnicodeEncoding(false, false);
            settings.Indent = true;
            settings.OmitXmlDeclaration = false;

            XmlSerializerNamespaces ns = new XmlSerializerNamespaces();
            ns.Add(string.Empty, string.Empty);

            using (StringWriter textWriter = new StringWriter())
            {
                using (XmlWriter xmlWriter = XmlWriter.Create(textWriter, settings))
                {
                    try
                    {
                        serializer.Serialize(xmlWriter, PrincipalModel(ApplicationID), ns);
                    }
                    catch (Exception ex)
                    {
                        return $"-----SYSTEM ERROR-----{DateTime.Now}-----{Convert.ToString(Session["USER_ID"])}";
                    }
                }
                xmlString = textWriter.ToString();
            }
            return xmlString;
        }

        protected async void xmlConvertCallback_Callback(object source, CallbackEventArgs e)
        {
            ASPxComboBox1.DataBind();
            Session["BEFOREUPDATE"] = XmlClassConvert(Session["ApplicationID"].ToString());
        }

        protected async void RecentViewCallback_Callback(object source, CallbackEventArgs e)
        {
            Session["isCompliance"] = true;
            var ApplicationID = e.Parameter.ToString();
            var model = new ApplicationLogs
            {
                APP_ID = e.Parameter.ToString(),
                BY_NAME = Session["FULLNAME"].ToString(),
                BY_USERID = Session["USER_ID"].ToString()
            };
            await Task.Run(() =>
            {
                _ApplicationCode.InsertViewingLogs(model);
            });
        }

        protected async void ViewGridCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            LogsID = e.Parameter.ToString();
            ASPxGridView1.DataBind();
        }

        protected async void ASPxGridView1_DataBinding(object sender, EventArgs e)
        {
            ASPxGridView1.DataSource = await _BaseModel.GetApplicationView(LogsID);
        }

        protected void CompliedGridDependent_BeforePerformDataSelect(object sender, EventArgs e)
        {
            var DependentProfile = (ASPxGridView)sender;
            string applicantId = Convert.ToString(DependentProfile.GetMasterRowFieldValues("ID"));
            DependentProfile.DataSource = Task.Run(async () => await _BaseModel.GetDependentDocumentInformationCompliance(applicantId)).GetAwaiter().GetResult();
        }
        protected void iCardInformationDependent_BeforePerformDataSelect(object sender, EventArgs e)
        {

            PrincipalModel infoModel = new PrincipalModel();
            var DependentProfile = (ASPxGridView)sender;
            string applicantId = Convert.ToString(DependentProfile.GetMasterRowFieldValues("ID"));
            var DependentApplication = Task.Run(async () => await _BaseModel.GetDependentInformationAsync(applicantId)).GetAwaiter().GetResult();
            foreach (var info in DependentApplication)
            {
                infoModel.FIRST_NAME = info.FIRST_NAME;
                infoModel.LAST_NAME = info.LAST_NAME;
                infoModel.MIDDLE_NAME = info.MIDDLE_NAME;
                infoModel.DOB = info.DOB;
                infoModel.PASSPORT_NO = info.PASSPORT_NO;
                infoModel.GENDER = info.GENDER;
            }
            DependentProfile.DataSource = Task.Run(async () => await _BaseModel.GetApplicationAsync(infoModel)).GetAwaiter().GetResult();
        }
        protected async void iCardInformation_DataBinding(object sender, EventArgs e)
        {
            iCardInformation.DataSource = await _BaseModel.GetApplicationAsync(Session["IcardAPIList"] as PrincipalModel);
        }


        protected async void editimageCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            //OnLoad
            if (String.IsNullOrWhiteSpace(e.Parameter.ToString()))
            {
                ImageUpdateContent = null;
                var imageResult = await _evaluationService.GetCurrentLatestImage(Convert.ToString(Session["ApplicationID"]));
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

        protected void editImageUploadControl_FileUploadComplete(object sender, FileUploadCompleteEventArgs e)
        {
            if (!e.IsValid)
                return;
            ImageUpdateContent = e.UploadedFile.FileBytes;
        }

        protected async void UpdateImageGridview_DataBinding(object sender, EventArgs e)
        {
            UpdateImageGridview.DataSource = await _evaluationService.GetDocumentImageInformation(Convert.ToString(Session["ApplicationID"]));
        }

        protected async void dependentInformationCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            DependentID = e.Parameter.ToString();
            var res = await _evaluationService.GetDependentInformation(DependentID);

            DependentPersonalInformation.DataSource = res;
            DependentPersonalInformation.DataBind();
            DependentStatusInformation.DataSource = res;
            DependentStatusInformation.DataBind();
            UpdateDependentDocument.DataBind();
            CompliedGridDependent.DataBind();
        }

        protected async void UpdateDependentDocument_DataBinding(object sender, EventArgs e)
        {
            UpdateDependentDocument.DataSource = await _BaseModel.GetDependentDocumentInformation(DependentID);
        }

        protected async void CompliedGridDependent_DataBinding(object sender, EventArgs e)
        {
            CompliedGridDependent.DataSource = await _BaseModel.GetDependentDocumentInformationCompliance(DependentID);
        }

        protected async void editimageCallbackDependent_Callback(object sender, CallbackEventArgsBase e)
        {
            //OnCallback From UploadControl
            if (e.Parameter.ToString().Equals("override"))
            {
                ClientBinaryImageDependent.ContentBytes = ImageUpdateContent;
                ASPxLabel34.Text = "Image Uploaded";
                ASPxLabel34.ClientVisible = true;
                return;
            }
            //Update LatestImage
            if (e.Parameter.ToString().Equals("update"))
            {
                if (ImageUpdateContent == null)
                {
                    ASPxLabel34.Text = "No image selected";
                    ASPxLabel34.ClientVisible = true;
                    return;
                }
                await _evaluationService.UpdateLatestImageDependent(new UpdateImageClass { ID = Convert.ToString(Session["ImageIDDependent"]), FILE_BLOB = ImageUpdateContent });
                ASPxLabel34.Text = "Image Updated";
                ASPxLabel34.ClientVisible = true;
                ImageUpdateContent = null;
                return;
            }
            //OnLoad
            if (!String.IsNullOrWhiteSpace(e.Parameter.ToString()))
            {
                ImageUpdateContent = null;
                var imageResult = await _evaluationService.GetCurrentDependentLatestImage(e.Parameter.ToString());
                Session["ImageIDDependent"] = imageResult.ID;
                Session["DependentID"] = e.Parameter.ToString();
                ASPxLabel34.ClientVisible = false;
                ClientBinaryImageDependent.ContentBytes = imageResult.FILE_BLOB;
                UpdateImageGridviewDependent.DataBind();
                return;
            }
        }

        protected async void UpdateImageGridviewDependent_DataBinding(object sender, EventArgs e)
        {
            UpdateImageGridviewDependent.DataSource = await _evaluationService.GetDocumentImageDependentInformation(Convert.ToString(Session["DependentID"]));
        }

        protected void ASPxUploadControl4_FileUploadComplete(object sender, FileUploadCompleteEventArgs e)
        {
            if (!e.IsValid)
                return;
            ImageUpdateContent = e.UploadedFile.FileBytes;
        }

        protected async void UpdateDependentInformationCallback_Callback(object source, CallbackEventArgs e)
        {
            await _evaluationService.UpdateDependentInformation(UpdateDependentInformation(e.Parameter.ToString()));
        }


        #region ClassLibrary
        async Task<List<Assess_ItemsModel>> ItemsAssessCash(string APPLIC_ID)
        {
            List<Assess_ItemsModel> _ItemsModels = new List<Assess_ItemsModel>();
            var applicationType = await _ApplicationCode.IdentifyCashCode(APPLIC_ID);
            if (applicationType == 1)
            {
                var temp = await _BaseModel.GetPrincipalFeeInformation();
                foreach (var Ptemp in temp)
                {
                    var cash = new Assess_ItemsModel
                    {
                        APPLIC_ID = APPLIC_ID,
                        OPSNO = APPLIC_ID,
                        ITEM_ID = Ptemp.ACCD,
                        ITEM_QTY = Ptemp.QTY,
                        ITEM_FEE = Ptemp.FEE
                    };
                    _ItemsModels.Add(cash);
                }
            }
            else
            {
                var temp = await _BaseModel.GetDependentFeeInformation();
                foreach (var itemFee in temp)
                {
                    var cash = new Assess_ItemsModel
                    {
                        APPLIC_ID = APPLIC_ID,
                        OPSNO = APPLIC_ID,
                        ITEM_ID = itemFee.ACCD,
                        ITEM_QTY = itemFee.QTY,
                        ITEM_FEE = itemFee.FEE
                    };
                    _ItemsModels.Add(cash);
                }
            }
            return _ItemsModels;
        }
        async Task<CashApplicationModel> CashApplicationModel(string CashCode)
        {
            var applicationType = await _ApplicationCode.IdentifyCashCode(CashCode);
            if (applicationType == 1)
            {
                var temp = await _BaseModel.GetPrincipalBasicInformationAsync(CashCode);
                var cashmodel = new CashApplicationModel
                {
                    PROFILE_ID = await _ApplicationCode.GeneratePofileID(),
                    LASTNAME = temp.LAST_NAME,
                    FIRSTNAME = temp.FIRST_NAME,
                    MIDDLENAME = temp.MIDDLE_NAME,
                    BDATE = temp.DOB,
                    GENDER = temp.GENDER,
                    CTRY_CITZ = await _ApplicationCode.GetCountryCode(temp.CITIZENSHIP_ID),
                    FULLNAME = temp.FULLNAME,
                    DATENTRD = DateTime.Now,
                    USER_ID = Session["EMP_NO"].ToString(),
                    //
                    APPLIC_ID = CashCode,
                    STATUS_CODE = "031",
                    TRANS_CODE = "020",
                    APPLIC_CODE = "400",
                    LOCATION_CODE = "101",
                    DEPENDENT = "0",
                    DATERCVD = DateTime.Now,
                    TIMERCVD = DateTime.Now.ToString("hh:mm:ss"),
                    TRANS_ID = "0108",
                    //
                    EOPSDATE = DateTime.Now,
                    EOPSTIME = DateTime.Now.ToString("hh:mm:ss"),
                    EOPSSTAT = "ACTIVE",
                    EOPSAMT = "500"

                };
                return cashmodel;
            }
            else
            {
                var temp = await _BaseModel.GetDependentlBasicInformationAsync(CashCode);
                var cashmodel = new CashApplicationModel
                {
                    PROFILE_ID = await _ApplicationCode.GeneratePofileID(),
                    LASTNAME = temp.LAST_NAME,
                    FIRSTNAME = temp.FIRST_NAME,
                    MIDDLENAME = temp.MIDDLE_NAME,
                    BDATE = temp.DOB,
                    GENDER = temp.GENDER,
                    CTRY_CITZ = await _ApplicationCode.GetCountryCode(temp.CITIZENSHIP_ID),
                    FULLNAME = temp.FULLNAME,
                    DATENTRD = DateTime.Now,
                    USER_ID = Session["EMP_NO"].ToString(),
                    //
                    APPLIC_ID = CashCode,
                    STATUS_CODE = "031",
                    TRANS_CODE = "020",
                    APPLIC_CODE = "400",
                    LOCATION_CODE = "101",
                    DEPENDENT = "0",
                    DATERCVD = DateTime.Now,
                    TIMERCVD = DateTime.Now.ToString("hh:mm:ss"),
                    TRANS_ID = "0109",
                    //
                    EOPSDATE = DateTime.Now,
                    EOPSTIME = DateTime.Now.ToString("hh:mm:ss"),
                    EOPSSTAT = "ACTIVE",
                    EOPSAMT = "500"
                };
                return cashmodel;
            }
        }
        async Task<OpsMiscModel> CashApplicationMiscAsync(string CashCode)
        {
            var applicationType = await _ApplicationCode.IdentifyCashCode(CashCode);
            if (applicationType == 1)
            {
                var temp = new OpsMiscModel
                {
                    APPLIC_ID = CashCode,
                    MOPSDATE = DateTime.Now,
                    MOPSTIME = DateTime.Now.ToString("hh:mm:ss"),
                    MOPSSTAT = "ACTIVE",
                    MOPSAMT = "2510",
                    ASSESSOR = Session["EMP_NO"].ToString(),
                    TRANS_ID = "0108"
                };
                return temp;
            }
            else
            {
                var temp = new OpsMiscModel
                {
                    APPLIC_ID = CashCode,
                    MOPSDATE = DateTime.Now,
                    MOPSTIME = DateTime.Now.ToString("hh:mm:ss"),
                    MOPSSTAT = "ACTIVE",
                    MOPSAMT = "1260",
                    ASSESSOR = Session["EMP_NO"].ToString(),
                    TRANS_ID = "0109"
                };
                return temp;
            }
        }

        EmailLogsModel CancelationComplianceModel()
        {
            var Email = new EmailLogsModel()
            {
                APP_ID = Session["ApplicationID"].ToString(),
                ClientEmail = ASPxTextBox4.Text,
                EmailContent = ASPxMemo2.Text,
                ClientName = txtlastname.Text + " " + txtfirstname.Text + " " + txtmiddlename.Text,
                File = Session["DismissalFile"] != null ? (byte[])Session["DismissalFile"] : null,
                File_Type = Session["DismissalFileEX"] != null ? (string)Session["DismissalFileEX"] : null
            };
            Session["DismissalFile"] = null;
            return Email;
        }

        ClientEmailContent EmailInformation()
        {
            var Email = new ClientEmailContent()
            {
                ClientEmail = txtClientEmail.Text,
                EmailContent = txtEmailContent.Text,
                ClientName = txtlastname.Text + " " + txtfirstname.Text + " " + txtmiddlename.Text,
                File = Session["DismissalFile"] != null ? (byte[])Session["DismissalFile"] : null,
                File_Type = Session["DismissalFileEX"] != null ? (string)Session["DismissalFileEX"] : null
            };
            Session["DismissalFile"] = null;
            return Email;
        }
        EmailLogsModel DisapprovalEmail()
        {
            var Email = new EmailLogsModel()
            {
                APP_ID = Session["ApplicationID"].ToString(),
                ClientEmail = txtemail.Text,
                EmailContent = ASPxMemo1.Text,
                ClientName = txtlastname.Text + " " + txtfirstname.Text + " " + txtmiddlename.Text,
                File = Session["DismissalFile"] != null ? (byte[])Session["DismissalFile"] : null,
                File_Type = Session["DismissalFileEX"] != null ? (string)Session["DismissalFileEX"] : null
            };
            Session["DismissalFile"] = null;
            return Email;
        }
        FileInformationModel FileInformation()
        {
            var File = new FileInformationModel()
            {
                APP_ID = Session["ApplicationID"].ToString(),
                BY_UID = Session["USER_ID"].ToString(),
                BY_NAME = Session["FULLNAME"].ToString()
            };
            return File;
        }
        async Task<UpdateAppointmentModel> UpdateAppointement()
        {
            var appointment = new UpdateAppointmentModel()
            {
                APP_ID = Session["ApplicationID"].ToString(),
                APPOINTMENT_DATE = await _BaseModel.GetClientUserAppointmentDate(AppointmentID.Value),
                USER_ID = await _BaseModel.GetClientUserIDAsync(EMAIL: txtemail.Text),
                SERVICE_ID = Services.Principal,
                OFFICE_ID = "7a76b81f-973b-4066-8186-1c37c5c09e94",
                REFERENCE_NO = Session["ReferenceNo"].ToString(),
                APPOINTMENT_ID = AppointmentID.Value,
                STATUS_ID = Status.ForPayment
            };
            return appointment;
        }
        ApplicationActionModel ApplicationAction(string action)
        {
            return new ApplicationActionModel
            {
                APP_ID = Session["ApplicationID"].ToString(),
                IP_ADDRESS = _BaseModel.GetIPAddress(),
                USER_ID = Session["USER_ID"].ToString(),
                ACT_TAKEN = action
            };
        }
        PrincipalModel PrincipalModel(string ID)
        {
            var model = new PrincipalModel()
            {
                APPLICATION_ID = ID,
                LAST_NAME = txtlastname.Text,
                FIRST_NAME = txtfirstname.Text,
                MIDDLE_NAME = txtmiddlename.Text,
                DOB = Convert.ToDateTime(txtbirthdate.Text),
                GENDER = btngender.Text,
                EMAIL_ADDRESS = txtemail.Text,
                MOBILE_NO = txtmobile.Text,
                ADDRESS = txtaddress.Text,
                BIRTH_PLACE = txtBirthplace.Text,
                FATHER_NAME = txtFathersName.Text,
                MOTHER_NAME = txtMothersName.Text,
                PASSPORT_NO = txtPassportNo.Text,
                PASSPORT_ISSUANCE_DATE = Convert.ToDateTime(txtIssunceDate.Text),
                PASSPORT_ISSUANCE_PLACE = ASPxComboBox1.Value.ToString()
            };
            return model;
        }
        TimeLockModel TimeLockAction(string ID)
        {
            var model = new TimeLockModel()
            {
                APP_ID = ID,
                TIME_LOCK = DateTime.Now,
                BY_NAME = Session["FULLNAME"].ToString(),
                BY_UID = Session["USER_ID"].ToString()
            };
            return model;
        }
        XmlConvertModel XmlConvertInformation()
        {
            var model = new XmlConvertModel()
            {
                APP_ID = Session["ApplicationID"].ToString(),
                XML_HISTORY = "BEFORE" + System.Environment.NewLine + Session["BEFOREUPDATE"].ToString() +
                System.Environment.NewLine + "AFTER" +
                System.Environment.NewLine + XmlClassConvert(Session["ApplicationID"].ToString()),
                ACTION = "EVALUATION",
                BY_UID = Session["USER_ID"].ToString(),
                BY_NAME = Session["FULLNAME"].ToString()
            };
            return model;
        }
        DependentModel UpdateDependentInformation(string ID)
        {
            return new DependentModel()
            {
                ID = ID,
                LAST_NAME = ASPxTextBox5.Text,
                FIRST_NAME = ASPxTextBox6.Text,
                MIDDLE_NAME = ASPxTextBox7.Text,
                DOB = ASPxDateEdit2.Date,
                GENDER = Convert.ToString(DependentGender.Value),
                CIVIL_STATUS = Convert.ToString(DependentCivilStatus.Value),
                CITIZENSHIP_ID = ASPxComboBox3.Value.ToString(),
                BIRTH_PLACE = ASPxTextBox10.Text,
                RESIDENTIAL_ADDRESS = ASPxTextBox11.Text,
                PASSPORT_NO = ASPxTextBox12.Text,
                PASSPORT_ISSUANCE_DATE = ASPxDateEdit1.Date,
                PASSPORT_ISSUANCE_PLACE = ASPxComboBox2.Value.ToString(),
                FATHER_NAME = ASPxTextBox15.Text,
                MOTHER_NAME = ASPxTextBox16.Text
            };
        }


        #endregion

        protected async void UpdateDependentStatusCallback_Callback(object source, CallbackEventArgs e)
        {
            //var status = e.Parameter.ToString();
            DependentStatus status = (DependentStatus)Enum.Parse(typeof(DependentStatus), e.Parameter.ToString());
            await _evaluationService.UpdateDependentStatus(status, DependentID);

        }
        protected async void DependentStatusUpdateCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            var res = await _evaluationService.GetDependentInformation(DependentID);
            DependentStatusInformation.DataSource = res;
            DependentStatusInformation.DataBind();
        }

        protected async void commentRefresh_Callback(object sender, CallbackEventArgsBase e)
        {
            ApplicationReferenceno = e.Parameter.ToString();
            CommentList.DataBind();
        }

        protected async void CommentList_DataBinding(object sender, EventArgs e)
        {
            try
            {
                var x = await _BaseModel.GetApplicationAction(ApplicationReferenceno);
                foreach (var a in x)
                    a.ACTION_DATE = a.ACT_DATE.ToString("MM/dd/yyyy hh:mm tt");

                CommentList.DataSource = x;
            }
            catch (Exception ex)
            {
                CommentList.DataSource = new List<ApplicationActionModel>();
            }
        }

        protected void ApplicationDetailsCallback_Callback(object sender, CallbackEventArgsBase e)
        {

        }

        protected void CommentList_DataBinding1(object sender, EventArgs e)
        {

        }

        //drvss codes
        protected void sendrecordsrequest_Callback(object sender, CallbackEventArgsBase e)
        {
            if (checkifpending())
            {
                string dbCommandString = "INSERT INTO RECORDS_DOCUMENT_REQUESTS (APPLIC_ID, REQUESTED_BY_ID, REQUESTED_BY_DATE) VALUES (:APPLIC_ID, :REQUEST_BY_ID, :REQUESTED_BY_DATE)";
                string dbCommandStringLogs = "INSERT INTO RECORDS_DOCUMENT_LOGS (APPLIC_ID, USER_ID, ACTION_TAKEN, ACTION_DATETIME) VALUES (:APPLIC_ID, :USER_ID, :ACTION_TAKEN, :ACTION_DATETIME)";

                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_BSI_DB"].ConnectionString))
                {
                    dbConnect.Open();
                    using (var transQuery = dbConnect.BeginTransaction())
                    {
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("APPLIC_ID", Session["ApplicationID"].ToString());
                            dbCommand.Parameters.Add("REQUEST_BY_ID", Session["USER_ID"].ToString());
                            dbCommand.Parameters.Add("REQUESTED_BY_DATE", DateTime.Now);

                            dbCommand.ExecuteNonQuery();
                        }
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandStringLogs, dbConnect))
                        {
                            dbCommand.Parameters.Add("APPLIC_ID", Session["ApplicationID"].ToString());
                            dbCommand.Parameters.Add("USER_ID", Session["USER_ID"].ToString());
                            dbCommand.Parameters.Add("ACTION_TAKEN", "NEW REQUEST");
                            dbCommand.Parameters.Add("ACTION_DATETIME", DateTime.Now);

                            dbCommand.ExecuteNonQuery();
                        }
                        hfselectedid["alertext"] = "Verification request has been successfully added.";
                        transQuery.Commit();
                    }
                    dbConnect.Close();
                }
            }
            else
            {
                hfselectedid["alertext"] = "Error this application already has a pending verification.";
            }
        }
        protected bool checkifpending()
        {
            bool isnotpending = true;
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_BSI_DB"].ConnectionString))
            {
                string dbCommandString = "SELECT * FROM RECORDS_DOCUMENT_REQUESTS WHERE APPLIC_ID = :APPLIC_ID AND STATUS < 3";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("APPLIC_ID", Session["ApplicationID"].ToString());

                    dbConnect.Open();
                    using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                    {
                        if (dbReader.Read())
                        {
                            isnotpending = false;
                        }
                    }
                    dbConnect.Close();
                }
            }
            return isnotpending;
        }
        //drvss codes
    }
}