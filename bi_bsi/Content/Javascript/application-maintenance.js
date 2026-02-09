var DocumentID = null;
let ApplicationReferenceNo = null;
let ApplndaicationStatus = null;
let ApplicationID = null;
let ServiceID = null;
let caler = $('#calendar');
let AppointmentSched = null;
let ApplicationModel = null;
let OPSApplicationID = null
var InformationEditID = null;
let url = "application-appointment.aspx/GetReleasingAppointments";
let ApplicationAction = null;
let buttonContent = null;
let OverrideID = null;

function onViewongoing() {
    EmailLogsPopup.Show();
}
function ViewGridOngoingPopup() {
    ViewGridCallback.PerformCallback();
}
function onViewsettings() {
    SettingsPopup.Show();
}
function onViewlegalsettings() {
    LegalGridView.Refresh();
    LegalOfficersPopup.Show();
}
function onViewstatistics() {
    appointmentsCallBack.PerformCallback();
    StatisticsPopup.Show();
}
function StillOnline() {
    if (txtSearchComment.GetText() === "")
        commentRefresh.PerformCallback();

    PaymentCallback.PerformCallback();
}
function onSubmitClick() {
    ApplicationAction = "SubmitSlots";
    MessageControl.Show();
}
function onViewSettingsPopup() {
    ViewSettingsCallback.PerformCallback();
}
function onDetailsClick(s, e) {
    if (e.buttonID == 'DETAILS')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REFERENCE_NO;SERVICE_ID;SIG_ACTION', OnDetailsValues);
    if (e.buttonID == 'ReleasingEdit')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REFERENCE_NO;SERVICE_ID;APPOINTMENT_DATE', OnReleasingValues);
    if (e.buttonID == 'EvaluationEdit')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REFERENCE_NO;SERVICE_ID;APPOINTMENT_DATE', OnEvaluationValues);
    if (e.buttonID == 'OPSReprint')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REFERENCE_NO;SERVICE_ID', OnOPSReprint);
    if (e.buttonID == 'activate')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onEmailProvider);
    if (e.buttonID == 'EDITINFO')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', EditInformationValues);
}
function EditInformationValues(values) {
    InformationEditID = values;
    viewInformation.Show();
}

function onEmailProvider(values) {
    if (confirm("Press OK to Confirm"))
        EmailProviderCallback.PerformCallback(values);
}

function OnOPSReprint(values) {
    OPSApplicationID = values[0];
    OPSResendingPopup.Show();
}
function OnDetailsValues(values) {
    if (confirm("Press OK to CONFIRM")) {
        LoadingPanel.SetText('Saving Action.....');
        DisapproveCallback.PerformCallback(values[0]);
        disApprovedGridView.Refresh();
    }
}
function OnEvaluationValues(values) {
    ApplicationModel = null;
    ApplicationID = values[0];
    ApplicationReferenceNo = values[1];
    ServiceID = values[2];
    SchedDate.SetText(moment(values[3]).format("dddd, MMMM D YYYY hh:mm:ss A"));
    schedPopup.Show();
}
function onAppointmentAddEndCallBack() {
    LoadingPanel.Hide();
}
function onTimeSet(s, e) {
    ApplicationAction = "TimeSet";
    MessageControl.Show();
}
function CalendarRelease() {
    $('#releasingCalendar').fullCalendar('refetchEvents');
}
function ViewCalendarpopup() {
    $('#ViewCalendar').fullCalendar('refetchEvents');
}
function onReleasingEndCallback() {
    LoadingPanel.Hide();
    ReleasingAppoinment.Refresh();
    $('#releasingCalendar').fullCalendar('refetchEvents');
    releasingPreSched.SetText("");
    releasingTime.SetText("");
    releasingOldSched.SetText(AppointmentSched);
}

function CalendarInit() {
    $('#calendar').fullCalendar('refetchEvents');
}
function onSchedCalendarEndCallback() {
    LoadingPanel.Hide();
    evaluationAppointmentGridView.Refresh();
    $('#calendar').fullCalendar('refetchEvents');
    PreSchedDate.SetText("");
    SchedTime.SetText("");
    SchedDate.SetText(AppointmentSched);
}
function OnReleasingValues(values) {
    ApplicationModel = null;
    ApplicationID = values[0];
    ApplicationReferenceNo = values[1];
    ServiceID = values[2];
    releasingOldSched.SetText(moment(values[3]).format("dddd, MMMM D YYYY hh:mm:ss A"));
    releasingPopup.Show();
}

function onOrderClick() {
    OPSResendCallback.PerformCallback(OPSApplicationID);
}
function OPSResendEndCallback() {
    var result = $("#successcallback").val();
    if (result == "0") {
        let url_string = "../IHandler/DocumentPrintPreview.aspx";
        let urlParams = url_string + "?ApplicID=" + OPSApplicationID;
        //console.log(urlParams);
        document.getElementById("FrameToPrint").src = urlParams;
        $("#successcallback").val("1");
    }
    LoadingPanel.Hide();
}

function onReprintClick() {
    if (confirm("Press OK To Confirm"))
        OPSResendCallback.PerformCallback("PRINT");
}
function onResendClick() {
    popupMessageControl.Show();
}
function onEmailSubmitClick() {
    if (confirm("Press OK To Confirm"))
        OPSResendCallback.PerformCallback("SEND");

    popupMessageControl.Hide();
}
function popupMsg() {
    OPSEmailSending.PerformCallback(OPSApplicationID);
}
function onViewSlotsClick() {
    viewSlotspopup.Show();
}
function loadInformation() {
    var indexTab = (PrincipalInformationControl.GetActiveTab()).index;
    if (indexTab > 0)
        PrincipalInformationControl.SetActiveTab(PrincipalInformationControl.GetTab(indexTab - 1));

    exportName.ClearItems();
    DocumentPrintCallbackPanel.PerformCallback(InformationEditID);
}

function onImageUpdateSubmit() {
    ApplicationAction = "ImageUpdate";
    MessageControl.Show();
}

function ImageUploadFileComplete(s, e) {
    editimageCallback.PerformCallback('override');
}
function ImageUploadStart(s, e) {
    UploadtxtVisible.SetVisible(false);
}
function DocumentPrinEndCallBack() {
    LoadingPanel.Hide();
}
function nextEditInformation() {
    var indexTab = (PrincipalInformationControl.GetActiveTab()).index;
    if (DependentScrollControl.GetText() == "Next ") {
        DependentScrollControl.SetText('&#xf0a8; Back');
        PrincipalInformationControl.SetActiveTab(PrincipalInformationControl.GetTab(indexTab + 1));
        return;
    }
    if (DependentScrollControl.GetText() == " Back") {
        DependentScrollControl.SetText('Next &#xf0a9');
        PrincipalInformationControl.SetActiveTab(PrincipalInformationControl.GetTab(indexTab - 1));
        return;
    }
}

function onEditInformationClick() {
    if (DependentEditButton.GetText() == "Edit ") {
        DependentSearchLoading.GetItemByName('EditingCallbackDependent').SetVisible(true);
        DependentEditButton.SetText('Save &#xf0c7');
        readOnly(false);
        return;
    }

    if (DependentEditButton.GetText() == "Save ") {
        ApplicationAction = "UpdateClientInformation";
        MessageControl.Show();
        return;
    }
}
function readOnly(value) {
    txtlastname.GetInputElement().readOnly = value;
    txtfirstname.GetInputElement().readOnly = value;
    txtmiddlename.GetInputElement().readOnly = value;
    txtbirthdate.SetEnabled(!value);
    btngender.SetEnabled(!value);
    txtaddress.GetInputElement().readOnly = value;
    txtMothersName.GetInputElement().readOnly = value;
    txtFathersName.GetInputElement().readOnly = value;
    txtBirthplace.GetInputElement().readOnly = value;
    txtPassportNo.GetInputElement().readOnly = value;
    txtIssunceDate.SetEnabled(!value);
    ASPxComboBox1.SetEnabled(!value);
}
function MessageControlpopup() {
    popupMessage.SetText("Press yes to confirm you action.")
}
function onUpdateClick() {
    if (SchedTime.GetText() === "")
        PickSlot.Show();
    else {
        ApplicationAction = "EvaluationUpdateDate";
        MessageControl.Show();
    }
}
function onReleasingUpdate() {
    if (releasingPreSched.GetText() === "")
        PickSlot.Show();
    else {
        ApplicationAction = "ReleasingUpdateDate";
        MessageControl.Show();
    }
}


function onConfirmAction() {
    switch (ApplicationAction) {
        case "TimeSet":
            EvaluationTimeCallback.PerformCallback();
            break;
        case "SubmitSlots":
            addAppointmentCallback.PerformCallback();
            break;
        case "Override":
            ViewGridCallback.PerformCallback(OverrideID);
            break;
        case "UpdateClientInformation":
            saveInformationCallback.PerformCallback(exportName.GetValue());
            DependentSearchLoading.GetItemByName('EditingCallbackDependent').SetVisible(false);
            DependentEditButton.SetText('Edit &#xf040');
            readOnly(true);
            break;
        case "ImageUpdate":
            editimageCallback.PerformCallback('update');
            break;
        case "EvaluationUpdateDate":
            schedCalendarCallback.PerformCallback(ApplicationID);
            break;
        case "ReleasingUpdateDate":
            releasingCallback.PerformCallback(ApplicationID);
            break;
        default:
            break;
    }
    MessageControl.Hide();
    ApplicationAction = null;
}
function CreateLoadingImage() {
    var img = document.createElement("img");
    img.src = "../../assets/images/rolling.svg";
    img.alt = "Loading ...";
    img.height = 15;
    img.width = 15;
    img.style = "float: right; padding-left: 2px";
    return img;
}
function EvaluationTimeEndCallback() {
    //LoadingPanel.Hide();
    //txttimeSet.SetEnabled(true);
    //setTimeout(function () {
    //    buttonContent.removeChild(buttonContent.getElementsByTagName("img")[0]);
    //}, 1000);
}
function EvaluationTimeBeginCallback() {
    txttimeSet.SetEnabled(false);
    var container = txttimeSet.GetMainElement()
    buttonContent = container.getElementsByTagName("span")[0];
    buttonContent.appendChild(CreateLoadingImage()); EvaluationTimeEndCallback
    //LoadingPanel.SetText('Performing Action....');
    //LoadingPanel.Show();
}
function onOverrideClick(s, e) {
    if (e.buttonID == "Updateinfo")
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onOverrideAction);
}
function onOverrideAction(values) {
    ApplicationAction = "Override";
    OverrideID = values;
    MessageControl.Show();
}
function Search() {
    AliasPopup.Show();
}
function OnAliasPopup() {
    AliasGrid.Refresh();
}
function onUpdateApplicationClick() {
    applicationPaymentUpdate.Show();
}
function UpdateApplicationPayment() {
    PaymentCallback.PerformCallback();
}
function UpdateApplicationPaymentReset() {
    PaymentCallback.PerformCallback("CLOSE");
}

function onActionButtonClick(s, e) {
    if (e.buttonID == 'ImageUpdatePreview')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnDocumentPreview);
    if (e.buttonID == 'ImageUpdateDownload')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentDownload);

}

function OnDocumentPreview(values) {
    DocumentPreview.Show();
    DocumentPreview.SetContentUrl("../IHandler/DocumentPreview.aspx?Id=" + values + "&DocuType=" + 'Principal');
}
function onDocumentDownload(values) {
    window.open('../IHandler/DocumentDownload.aspx?Id=' + values + "&DocuType=" + 'Principal' + '', '_self');
}
function CloseAlias() {
    AliasPopup.Hide();
}
