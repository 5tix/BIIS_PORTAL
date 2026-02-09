var DocumentID = null;
let ApplicationReferenceNo = null;
let ApplndaicationStatus = null;
let ApplicationID = null;
let ServiceID = null;
let caler = $('#calendar');
let AppointmentSched = null;
let ApplicationModel = null;
let Action = null;
let viewing = false;
let alias = true;
let ApplicationAction = null;
let ImageUpdatetext = "File Uploaded";
let DependentID = null;
//MANUAL TABLE HOVER
var TableBackgroundNormalColor = "#007BFF";
var TableBackgroundMouseoverColor = "#858a93";
var TableCursor = "pointer";

// These two functions need no customization.
function ChangeBackgroundColor(row) { row.style.backgroundColor = TableBackgroundMouseoverColor; row.style.cursor = TableCursor; }
function RestoreBackgroundColor(row) { row.style.backgroundColor = TableBackgroundNormalColor; }


function onDetailsClick(s, e) {
    if (e.buttonID == 'DETAILS')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REFERENCE_NO;SERVICE_ID;SIG_ACTION', OnDetailsValues);
    else if (e.buttonID == 'CANDETAILS')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REFERENCE_NO;SERVICE_ID;SIG_ACTION', OnDetailsValues);
    else
        s.GetRowValues(e.visibleIndex, 'ID;REFERENCE_NO;SERVICE_ID;SIG_ACTION', OnDetailsValues);
}
function OnDetailsValues(values) {
    ApplicationModel = null;
    ApplicationID = values[0];
    ApplicationReferenceNo = values[1];
    ServiceID = values[2];
    Action = values[3];
    var indexTab = (ApprovalPageControl.GetActiveTab()).index;
    ApprovalPageControl.SetActiveTab(ApprovalPageControl.GetTab(indexTab + 1));
    LoadingPanel.SetText('Loading Information.....');
    TimeLockPopup.Show();

    var indexTab = (PersonalInformationPageControl.GetActiveTab()).index;
    if (indexTab != 0)
        PersonalInformationPageControl.SetActiveTab(PersonalInformationPageControl.GetTab(indexTab - 1));
}
function onBackClick() {
    MainGrid.Refresh();
    ComplianceGrid.Refresh();
    CancelationGrid.Refresh();
    var indexTab = (ApprovalPageControl.GetActiveTab()).index;
    ApprovalPageControl.SetActiveTab(ApprovalPageControl.GetTab(indexTab - 1));
    var indexTab = (PrincipalInformationControl.GetActiveTab()).index;
    if (indexTab != 0)
        PrincipalInformationControl.SetActiveTab(PrincipalInformationControl.GetTab(indexTab - 1));
}
function OnEvaluateClick() {
    if (ApplicationModel == "CANCEL") {
        CancelationGridview.Refresh();
        CancelationPopup.Show();
    }
    else if (ApplicationModel == "REVIEW") {
        if (confirm("Press OK to Confirm")) {
            ApplicationModel = null;
            ApplicationInformationCallback.PerformCallback("REVIEW");
        }
    }
    else if (ApplicationModel == "RECOMMEND") {
        if (confirm("Press OK to Confirm")) {
            ApplicationModel = null;
            ApplicationInformationCallback.PerformCallback("RECOMMEND");
        }
    }
    else if (ApplicationModel == "APPROVAL") {
        if (confirm("Press OK to Confirm")) {
            ApplicationModel = null;
            ApplicationInformationCallback.PerformCallback("APPROVAL");
        }
    }
    else if (ApplicationModel == "COMPLIED") {
        if (Action != null) {
            ApplicationAction = "ApproveComplied";
            MessageControl.Show();
        }
        else
            schedPopup.Show();
    }
    else if (ApplicationModel == "COMPLIANCE") {
        ApplicationAction = "ComplianceApprove";
        popupComplianceApprove.Show();
    }
    else
        schedPopup.Show();
}
function CalendarInit() {
    $('#calendar').fullCalendar('refetchEvents');
}
function OnDeclineClick() {


    LoadingPanel.SetText("Fetching emial information...");
    DeclinePopup.Show();


}
function onActionButtonClick(s, e) {
    if (e.buttonID == 'Preview')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnDocumentPreview);
    if (e.buttonID == 'Download')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentDownload);
    if (e.buttonID == 'CompliedPreview')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnDocumentPreview);
    if (e.buttonID == 'CompliedDownload')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentDownload);
    if (e.buttonID == 'CancelationPreview')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnCancelationDocumentPreview);
    if (e.buttonID == 'CancelationDownload')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnCancelationDocumentDownload);
    if (e.buttonID == 'ImageUpdatePreview')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnDocumentPreview);
    if (e.buttonID == 'ImageUpdateDownload')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentDownload);

}
function OnCancelationDocumentPreview(values) {
    DocumentPreview.Show();
    DocumentPreview.SetContentUrl("../IHandler/DocumentPreview.aspx?Id=" + values + "&DocuType=" + 'Cancelation');
}
function OnCancelationDocumentDownload(values) {
    window.open('../IHandler/DocumentDownload.aspx?Id=' + values + "&DocuType=" + 'Cancelation' + '', '_self');
}
function OnDocumentPreview(values) {
    DocumentPreview.Show();
    DocumentPreview.SetContentUrl("../IHandler/DocumentPreview.aspx?Id=" + values + "&DocuType=" + 'Principal');
}
function onDocumentDownload(values) {
    window.open('../IHandler/DocumentDownload.aspx?Id=' + values + "&DocuType=" + 'Principal' + '', '_self');
}
function OnDependentActionClick(s, e) {
    if (e.buttonID == 'DependentPreview')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentPreviewDependent);
    if (e.buttonID == 'DependentDownload')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentDownloadDependent);
    if (e.buttonID == 'CompliedDependentPreview')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentPreviewDependent);
    if (e.buttonID == 'CompliedDependentDownload')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentDownloadDependent);
    if (e.buttonID == 'ImageUpdatePreviewDependent')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentPreviewDependent);
    if (e.buttonID == 'ImageUpdateDownloadDependent')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentDownloadDependent);

}
function onDocumentPreviewDependent(values) {
    DocumentPreview.Show();
    DocumentPreview.SetContentUrl("../IHandler/DocumentPreview.aspx?Id=" + values + "&DocuType=" + 'Dependent')
}
function onDocumentDownloadDependent(values) {
    window.open('../IHandler/DocumentDownload.aspx?Id=' + values + "&DocuType=" + 'Dependent' + '', '_self');
}
var isDetailRowExpanded = new Array();
function onDoubleClickRow(s, e) {
    if (isDetailRowExpanded[e.visibleIndex] != true)
        s.ExpandDetailRow(e.visibleIndex);
    else
        s.CollapseDetailRow(e.visibleIndex);
}
function OnDetailRowExpanding(s, e) {
    isDetailRowExpanded[e.visibleIndex] = true;
}
function OnDetailRowCollapsing(s, e) {
    isDetailRowExpanded[e.visibleIndex] = false;
}
function OnFileUploadComplete(s, e) {
    if (e.callbackData) {
        lblFileName.SetVisible(true);
        lblFileName.SetText('File Uploaded');
    }
}

function onDeclinePopup(s, e) {
    ApplicationStatus = "ApplicationLoading";
    EmailpopupCallback.PerformCallback(ApplicationReferenceNo);
}
function onEmailCallBackEnd(s, e) {
    if (ApplicationStatus == "ApplicationSending") {
        setTimeout(withDelay, 0);
    }
    else {
        ComplianceLoadingPanel.GetItemByName('ComplianceLoadingCallback').SetVisible(false);
    }
}
function withDelay() {
    setTimeout(withSent, 0);
}
function withSent() {
    DeclinePopup.Hide();
    LoadingPanel.SetText('Updating Information.....');
    ApplicationInformationCallback.PerformCallback(ApplicationID);
}
function onDeclinePopupClose(s, e) {
    lblFileName.SetVisible(false);
    txtClientEmail.SetText('');
    txtEmailContent.SetText('');
}
function ApplicationInformationEndCallback() {
    var result = $("#successcallback").val();
    var dependent = $("#dependentCallback").val();
    var elem = document.getElementById('applicationAction');
    var reminder = document.getElementById('reminder');
    var reminder1 = document.getElementById('reminder1');
    var timeoutresulr = $("#timeOurCallback").val();
    DependentFooterAction.SetVisible(true);

    if (timeoutresulr == "1")
        popupMessageControl.Show();
    if (txtStatus.GetText() == "FOR PAYMENT") {
        elem.style.display = "none";
        controlEvaluated.SetVisible(true);
        btnSubmitApplication.SetText("PRINT ORDER PAYMENT SLIP");
        finalBack.SetText("Close");
        DependentFooterAction.SetVisible(false);
    }
    if (txtStatus.GetText() == "FOR REVIEW CANCELATION") {
        elem.style.display = "none";
    }
    if (txtStatus.GetText() == "FOR CANCELATION") {
        ApplicationModel = "CANCEL";
        txtDeny.SetVisible(false);
        txtDecline.SetVisible(false);
        txtComplete.SetText("EVALUATE REASON");
    }
    if (txtStatus.GetText() == "FOR REVIEW COMPLIANCE") {
        ApplicationModel = "REVIEW";
        reminder.style.display = "block";
        reminder1.style.display = "block";
    }
    if (txtStatus.GetText() == "FOR RECOMMEND COMPLIANCE") {
        ApplicationModel = "RECOMMEND";
        reminder.style.display = "block";
        reminder1.style.display = "block";
    }
    if (txtStatus.GetText() == "FOR APPROVAL COMPLIANCE") {
        ApplicationModel = "APPROVAL";
        reminder.style.display = "block";
        reminder1.style.display = "block";
    }
    if (txtStatus.GetText() == "FOR COMPLIANCE") {
        ApplicationModel = "COMPLIANCE";
        reminder.style.display = "block";
        reminder1.style.display = "block";
    }
    if (txtStatus.GetText() == "COMPLIED") {
        ApplicationModel = "COMPLIED";
        reminder.style.display = "block";
        reminder1.style.display = "block";
    }
    if (txtStatus.GetText() == "FOR REVIEWING") {
        elem.style.display = "none";
    }
    if (txtStatus.GetText() == "FOR RECOMMENDING") {
        elem.style.display = "none";
    }
    if (txtStatus.GetText() == "FOR APPROVAL") {
        elem.style.display = "none";
    }
    if (txtStatus.GetText() == "DISAPPROVED") {
        elem.style.display = "none";
    }
    if (txtStatus.GetText() == "FOR EVALUATION") {
        var tab = PrincipalPageControl.GetTab(2);
        tab.SetVisible(false);
    }
    if (txtStatus.GetText() == "CANCELATION COMPLIANCE") {
        elem.style.display = "none";
    }
    if (viewing) {
        elem.style.display = "none";
    }
    if (Action != null)
        txtDeny.SetVisible(false);

    if (result == "0") {
        let url_string = "../IHandler/DocumentPrintPreview.aspx";
        let urlParams = url_string + "?ApplicID=" + ApplicationID + "&ServiceID=" + ServiceID;
        //console.log(urlParams);
        document.getElementById("FrameToPrint").src = urlParams;
        $("#successcallback").val("1");
    }
    if (dependent == "noDependent") {
        var elem = document.getElementById('dependentDiv');
        elem.style.display = "none";
    }
    //FOR DEVELOPMENT
    iCardInformation.Refresh();
    LoadingPanel.Hide();
    PreSchedDate.SetText($("#PreferedDate").val());
    Preftxt.SetText($("#PreferedDate").val());
}
function onPrintClick() {
    ApplicationInformationCallback.PerformCallback("PRINTOPS");
}
function ClearIFrame() {
    document.getElementById('FrameToPrint').src += '';
}
function onComplianceClick(s, e) {
    switch (e.item.name) {
        case "COMPLIANCE":
            var indexTab = (ApprovalGridPage.GetActiveTab()).index;
            ApprovalGridPage.SetActiveTab(ApprovalGridPage.GetTab(indexTab + 1));
            break;
        case "CANCELATION":
            var indexTab = (ApprovalGridPage.GetActiveTab()).index;
            ApprovalGridPage.SetActiveTab(ApprovalGridPage.GetTab(indexTab + 2));
            break;
        case "EVALUATION":
            var indexTab = (ApprovalGridPage.GetActiveTab()).index;
            ApprovalGridPage.SetActiveTab(ApprovalGridPage.GetTab(indexTab - 1));
            break;
        case "CANCEL":
            var indexTab = (ApprovalGridPage.GetActiveTab()).index;
            ApprovalGridPage.SetActiveTab(ApprovalGridPage.GetTab(indexTab + 1));
            break;
        case "EVAL":
            var indexTab = (ApprovalGridPage.GetActiveTab()).index;
            ApprovalGridPage.SetActiveTab(ApprovalGridPage.GetTab(indexTab - 2));
            break;
        case "COMP":
            var indexTab = (ApprovalGridPage.GetActiveTab()).index;
            ApprovalGridPage.SetActiveTab(ApprovalGridPage.GetTab(indexTab - 1));
            break;
        default:
            break;
    }
}
function onSchedCalendarEndCallback() {

}
function RefreshGrid(s, e) {
    MainGrid.Refresh();
    ComplianceGrid.Refresh();
    CancelationGrid.Refresh();
}
function CalendarRefresh() {
    $('#calendar').fullCalendar('refetchEvents');
    var indexTab = (SchedulingPageControl.GetActiveTab()).index;
    if (indexTab > 0)
        SchedulingPageControl.SetActiveTab(SchedulingPageControl.GetTab(indexTab - 1));
    SchedOffice.SetText("");
    SchedDate.SetText("");
    SchedTime.SetText("");
    controlEvaluated.SetVisible(false);
    btnSubmitApplication.SetText("SUBMIT APPLICATION");
}
function onCalendarCancel() {
    schedPopup.Hide();
}
function onScheduleNextClick() {
    if (SchedTime.GetText() === "") {
        PickSlot.Show();
    } else {
        var indexTab = (SchedulingPageControl.GetActiveTab()).index;
        SchedulingPageControl.SetActiveTab(SchedulingPageControl.GetTab(indexTab + 1));
        SchedOPSGridCallback.PerformCallback(ServiceID);
    }
}
function onSchedBackClick() {
    if (finalBack.GetText() == "Close")
        schedPopup.Hide();
    else {
        $('#calendar').fullCalendar('refetchEvents');
        var indexTab = (SchedulingPageControl.GetActiveTab()).index;
        SchedulingPageControl.SetActiveTab(SchedulingPageControl.GetTab(indexTab - 1));
    }
    ApplicationModel = null;
}

function SchedOPSEndCallback() {
    SchedOPSGrid.Refresh();
}
function onEditInformationClick() {
    if (txteditInformation.GetText() == "SAVE INFORMATION") {
        if (confirm("Press OK to Confirm")) {
            saveInformationCallback.PerformCallback(ApplicationID);
            alert("Information Saved");
            txteditInformation.SetText('EDIT INFORMATION');
            readOnly(true);
        }
        return;
    }
    xmlConvertCallback.PerformCallback();
    readOnly(false);
    txteditInformation.SetText('SAVE INFORMATION');
}
function readOnly(value) {
    txtlastname.GetInputElement().readOnly = value;
    txtfirstname.GetInputElement().readOnly = value;
    txtmiddlename.GetInputElement().readOnly = value;
    //txtalias.GetInputElement().readOnly = value;
    txtbirthdate.SetEnabled(!value);
    btngender.SetEnabled(!value);
    //txtEmail.GetInputElement().readOnly = value;
    //txtmobile.GetInputElement().readOnly = value;
    txtaddress.GetInputElement().readOnly = value;

    txtMothersName.GetInputElement().readOnly = value;
    txtFathersName.GetInputElement().readOnly = value;
    txtBirthplace.GetInputElement().readOnly = value;
    txtPassportNo.GetInputElement().readOnly = value;
    txtIssunceDate.SetEnabled(!value);
    ASPxComboBox1.SetEnabled(!value);
}
//function onNextInformationClick() {
//    var indexTab = (PrincipalInformationControl.GetActiveTab()).index;
//    if (txtnextInformation.GetText() == " NEXT INFORMATION") {
//        PrincipalInformationControl.SetActiveTab(PrincipalInformationControl.GetTab(indexTab + 1));
//        txtnextInformation.SetText('&#xf0a8; PREVIOUS INFORMATION');
//        txteditInformation.SetVisible(true);
//    } else {
//        PrincipalInformationControl.SetActiveTab(PrincipalInformationControl.GetTab(indexTab - 1));
//        txtnextInformation.SetText(' NEXT INFORMATION');
//        txteditInformation.SetVisible(false);
//    }
//}

function onNextInformationClick() {
    var indexTab = (PrincipalInformationControl.GetActiveTab()).index;
    if (Principalnextinformation.GetText() == "Next ") {
        Principalnextinformation.SetText('&#xf0a8; Back');
        PrincipalInformationControl.SetActiveTab(PrincipalInformationControl.GetTab(indexTab + 1));
        return;
    }
    if (Principalnextinformation.GetText() == " Back") {
        Principalnextinformation.SetText('Next &#xf0a9');
        PrincipalInformationControl.SetActiveTab(PrincipalInformationControl.GetTab(indexTab - 1));
        return;
    }
}



function onDenyClick() {
    DisapprovalPopup.Show();
    txtDisapprovalContent.SetText(disapprovalEmail());
}

function Search(s, e) {
    AliasPopup.Show();
}
function OnAliasPopup() {
    AliasGrid.Refresh();
}
function onAliasPopupend() {

}
function TimeLockPopupEvent() {
    TimeLockCallbackInformation.PerformCallback(ApplicationID);
}
function TimeLockPopupClose() {
    var indexTab = (ApprovalPageControl.GetActiveTab()).index;
    ApprovalPageControl.SetActiveTab(ApprovalPageControl.GetTab(indexTab - 1));
    var indexTab = (PrincipalInformationControl.GetActiveTab()).index;
    if (indexTab != 0)
        PrincipalInformationControl.SetActiveTab(PrincipalInformationControl.GetTab(indexTab - 1));
}
function onEvaluateClickTimeLock() {

    ApplicationAction = "EvaluateClick";
    MessageControl.Show();
}
function onTimeLockEndCallback() {
    TimeLockPopup.Hide();
    LoadingPanel.SetText('Redirecting.....');
    ApplicationInformationCallback.PerformCallback(ApplicationID);
}
function onTimelockInformationEnd(s, e) {
    var res = lblEvaluator.GetText().localeCompare(lvlEvaluatorName.GetText());
    if ((res > 0) || (res < 0)) {
        if (lblEvaluator.GetText() != "WAITING FOR EVALUATOR") {
            TimeLockSubmit.SetVisible(false);
        }
        else
            TimeLockSubmit.SetVisible(true);
    } else {
        viewing = false;
        TimeLockPopup.Hide();
        LoadingPanel.SetText('Redirecting.....');
        ApplicationInformationCallback.PerformCallback(ApplicationID);
        return;
    }
    LoadingPanel.Hide();
}
function onViewClickTimeLock(s, e) {
    viewing = true;
    LoadingPanel.SetText('Redirecting.....');
    RecentViewCallback.PerformCallback(ApplicationID);
    ApplicationInformationCallback.PerformCallback(ApplicationID);
    var elem = document.getElementById('applicationAction');
    elem.style.display = "none";
    TimeLockPopup.Hide();
}

function onDisApprovalPopup() {
    txtDisapprovalEmail.SetText(txtEmail.GetText());
}

function onDisApprovalPopupClose() {
    lblFileName.SetVisible(false);
}

function disapprovalEmail() {
    return "Your petition has been evaluated. Based on documents submitted, we find that your petition does not fall under RA 9225. Hence, we recommend that you submit your (DATE OF PETITION) request for Recognition at Room 408 for their evaluation.";
}
function approveCancelationClick() {
    if (confirm("Press OK to Confirm")) {
        ApplicationModel = null;
        ApplicationInformationCallback.PerformCallback("CANCELATION");
        CancelationPopup.Hide();
    }
}
function onCancelComplianceClick() {
    CancelationCompliance.Show();
}
function onCancelationComPopup() {
    txtCancelEmail.SetText(txtEmail.GetText());
}
function onCancelationComClose() {

}
function onSendCancelationCompliance() {
    if (confirm("Press OK to Confirm")) {
        ApplicationModel = null;
        LoadingPanel.SetText('Executing Action.....');
        ApplicationInformationCallback.PerformCallback("CANCELATIONCOMPLIANCE");
        CancelationCompliance.Hide();
        CancelationPopup.Hide();
    }
}

function onRecentView() {
    EmailLogsPopup.Show();
}
function ViewGridOngoingPopup() {
    ViewGridCallback.PerformCallback(ApplicationID);
}

function popupMsg() {
    popupMessage.SetText("Default Evaluation Time Consumed.\r\n Cannot Perform Any More Action.");
}
function OnPreviewClick() {
    window.open('../IHandler/DocumentPrintAllSample.aspx?Id=' + ApplicationID + "&Officer=" + "N/A OFFICER" + "&Preview=" + 'Yes' + "&Alias=" + alias + "&ServiceID=" + ServiceID + '', '_blank', "toolbar=yes,scrollbars=yes,resizable=yes,top=500,left=500,width=1000,height=800");
}
function MessageControlpopup() {
    popupMessage.SetText("Press yes to confirm you action.")
}
function onSubmitApplicationClick() {
    if (btnSubmitApplication.GetText() == "PRINT ORDER PAYMENT SLIP") {
        LoadingPanel.SetText('Generating Document.....');
        ApplicationInformationCallback.PerformCallback("PRINTOPS");
    }
    else {
        ApplicationAction = "ApproveApplication";
        MessageControl.Show();
    }

}
function onDisapprovalClick() {
    ApplicationAction = "DisapproveApplication";
    MessageControl.Show();
}
function onEmailpopupsendClick(s, e) {
    if (txtEmailContent.GetText() != null && txtEmailContent.GetText() != "") {
        ApplicationAction = "ComplianceSendEmail";
        MessageControl.Show();
    }
}
function onConfirmAction() {
    switch (ApplicationAction) {
        case "EvaluateClick":
            viewing = false;
            TimeLockCallbackPanel.PerformCallback(ApplicationID);
            break;
        case "ImageUpdate":
            editimageCallback.PerformCallback('update');
            break;
        case "ImageUpdateDependent":
            editimageCallbackDependent.PerformCallback('update');
            break;
        case "DependentUpdateInformation":
            UpdateDependentInformationCallback.PerformCallback(DependentID);
            DependentSearchLoading.GetItemByName('EditingCallbackDependent').SetVisible(false);
            DependentEditButton.SetText('Edit &#xf040');
            break;
        case "ApproveDependent":
            UpdateDependentStatusCallback.PerformCallback("APPROVED");
            break;
        case "DisapproveDependent":
            UpdateDependentStatusCallback.PerformCallback("RECOGNITION");
            break;
        case "PendingDependent":
            UpdateDependentStatusCallback.PerformCallback("PENDING");
            break;
        case "PrincipaUpdateInformation":
            saveInformationCallback.PerformCallback(ApplicationID);
            readOnly(true);
            PrincipalSearchLoading.GetItemByName('EditingCallbackDependent').SetVisible(false);
            PrincipalEditButton.SetText('Edit &#xf040');
            Materialize.toast('Information Saved!', 3000, 'sky blue');
            break;
        case "ApproveApplication":
            ApproveApplicationCallback.PerformCallback(ApplicationReferenceNo);

            break;
        case "DisapproveApplication":
            LoadingPanel.SetText('Executing Action.....');
            ApplicationInformationCallback.PerformCallback("DISAPPROVED");
            DisapprovalPopup.Hide();
            break;
        case "ComplianceSendEmail":
            if (ApplicationModel == "REVIEW") {
                ApplicationStatus = "ApplicationSending";
                EmailpopupCallback.PerformCallback("ReviewSending");
            }
            else if (ApplicationModel == "RECOMMEND") {
                ApplicationStatus = "ApplicationSending";
                EmailpopupCallback.PerformCallback("RecommendSending");
            }
            else if (ApplicationModel == "APPROVAL") {
                ApplicationStatus = "ApplicationSending";
                EmailpopupCallback.PerformCallback("ApprovalSending");
            }
            else {
                ApplicationStatus = "ApplicationSending";
                LoadingPanel.SetText("Sending Email Please Wait.....");
                EmailpopupCallback.PerformCallback("EmailSending");
            }
            break;
        case "ApproveComplied":
            ApplicationModel = null;
            ApplicationInformationCallback.PerformCallback("COMPLIED");
            break;
        default:
            break;
    }
    MessageControl.Hide();
    ApplicationAction = null;
}
function onOverridePicture() {
    filePictureEdit.Show();
}
function ImageUploadFileComplete(s, e) {
    editimageCallback.PerformCallback('override');
}
function ImageUploadStart(s, e) {
    UploadtxtVisible.SetVisible(false);
}
function onImageUpdateSubmit() {
    ApplicationAction = "ImageUpdate";
    MessageControl.Show();
}

function OnDependentDetailsClick(s, e) {
    if (e.buttonID == 'DependentDetails')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnDependentDetails);
}
function OnDependentDetails(values) {
    DependentID = values;
    var indexTab = (DependentInformationPageControl.GetActiveTab()).index;
    if (indexTab > 0)
        DependentInformationPageControl.SetActiveTab(DependentInformationPageControl.GetTab(indexTab - 1));
    dependentInformation.Show();
}
function onDepenedentNextClick() {
    var indexTab = (DependentScroll.GetActiveTab()).index;
    if (DependentScrollControl.GetText() == "Next ") {
        DependentScrollControl.SetText('&#xf0a8; Back');
        DependentScroll.SetActiveTab(DependentScroll.GetTab(indexTab + 1));
        return;
    }
    if (DependentScrollControl.GetText() == " Back") {
        DependentScrollControl.SetText('Next &#xf0a9');
        DependentScroll.SetActiveTab(DependentScroll.GetTab(indexTab - 1));
        return;
    }
}
function ondependentInformationPopup(s, e) {
    var indexTab = (DependentScroll.GetActiveTab()).index;
    if (indexTab > 0)
        DependentScroll.SetActiveTab(DependentScroll.GetTab(indexTab - 1));

    dependentInformationCallback.PerformCallback(DependentID);
}
function onDependentImageUpdateClick() {
    filePictureEditDependent.Show();
}
function onImageUpdateSubmitDependent() {
    ApplicationAction = "ImageUpdateDependent";
    MessageControl.Show();
}
function ImageUploadFileCompleteDependent(s, e) {
    //M.toast({ html: 'Image Successfully Uploaded' });
    editimageCallbackDependent.PerformCallback('override');
}
function onEditClickDependent() {
    if (DependentEditButton.GetText() == "Edit ") {
        DependentSearchLoading.GetItemByName('EditingCallbackDependent').SetVisible(true);
        DependentEditButton.SetText('Save &#xf0c7');
        return;
    }

    if (DependentEditButton.GetText() == "Save ") {
        ApplicationAction = "DependentUpdateInformation";
        MessageControl.Show();
        return;
    }
}
function DependentApprove() {
    ApplicationAction = "ApproveDependent";
    MessageControl.Show();
}
function DependentDisapprove() {
    ApplicationAction = "DisapproveDependent";
    MessageControl.Show();
}
function DependentPending() {
    ApplicationAction = "PendingDependent";
    MessageControl.Show();
}
function PriorityChange() {
    if (PriorityButton.GetText() == "") {
        PriorityButton.SetText("&#xf005");
        return;
    }
    else {
        PriorityButton.SetText("&#xf006");
        return;
    }
}
function PrincipalEditInformation() {
    if (PrincipalEditButton.GetText() == "Edit ") {

        PrincipalSearchLoading.GetItemByName('EditingCallbackDependent').SetVisible(true);
        PrincipalEditButton.SetText('Save &#xf0c7');
        xmlConvertCallback.PerformCallback();
        readOnly(false);
        return;
    }

    if (PrincipalEditButton.GetText() == "Save ") {
        ApplicationAction = "PrincipaUpdateInformation";
        MessageControl.Show();
        return;
    }
}
function ApplicationDetailsClick() {
    commentRefresh.PerformCallback(ApplicationReferenceNo);
    Evaluationtxt.SetText($("#Evalhidden").val());
    Reviewingtxt.SetText($("#Revhidden").val());
    Recommendingtxt.SetText($("#Rechidden").val());
    Approvaltxt.SetText($("#Apphidden").val());
    var indexTab = (ApplicationLogsControl.GetActiveTab()).index;
    if (indexTab > 0)
        ApplicationLogsControl.SetActiveTab(ApplicationLogsControl.GetTab(indexTab - 1));


    ApplicationLogs.Show();
}
function ComplianceApprovalClick() {
    if (Action != null) {
        ApplicationInformationCallback.PerformCallback("COMPLIANCE");
        popupComplianceApprove.Hide();
        ApplicationModel = null;
    }
    else {
        popupComplianceApprove.Hide();
        schedPopup.Show();
    }
}
function CloseAlias() {
    AliasPopup.Hide();
}
function onCallbackComplete(s,e) {
    if (e.result == "invalid") {
        LoadingPanel.Hide();
        Updated.Show();
    }
    else {
        LoadingPanel.SetText('Processing application...');
        ApplicationInformationCallback.PerformCallback(ApplicationID);
    }
    e.result = null;
}
function onCallbackBegin() {
    LoadingPanel.SetText('Validating application...');
    LoadingPanel.Show();
}

