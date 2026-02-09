var officer = null;
var ApplicationID = null;
var ServiceID = null;
let calendar = $('#calendar');
let alias = true;
let ApplicationAction = null;
let PopupMessage = null;
let ApplicationReferenceNo = null;
let DependentID = null;
function onDetailsClick(s, e) {
    if (e.buttonID == 'DETAILS') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REFERENCE_NO;SERVICE_ID', OnDetailsValues);
    }
}
function OnDetailsValues(values) {
    var indexTab = (ApprovalPageControl.GetActiveTab()).index;
    ApprovalPageControl.SetActiveTab(ApprovalPageControl.GetTab(indexTab + 1));
    ApplicationInformationCallback.PerformCallback(values[0]);
    ApplicationID = values[0];
    ServiceID = values[2];
    ApplicationReferenceNo = values[1];
}
function onBackClick() {
    MainGrid.Refresh();
    var indexTabApproval = (ApprovalPageControl.GetActiveTab()).index;
    ApprovalPageControl.SetActiveTab(ApprovalPageControl.GetTab(indexTabApproval - 1));
    var indexTab = (PrincipalInformationControl.GetActiveTab()).index;
    if (indexTab != 0)
        PrincipalInformationControl.SetActiveTab(PrincipalInformationControl.GetTab(indexTab - 1));
}
function ApplicationInformationEndCallback() {

    var AppointmentSet = $("#isAppointmentExisting").val();
    var dependent = $("#dependentCallback").val();
    if (AppointmentSet == "1") {
        controlEvaluated.SetVisible(true);
        btnSchedSubmit.SetVisible(false);
        btnSchedCancel.SetText('CLOSE');
        txtComplete.SetText("PREVIEW CERTIFICATE");
        $('#calendar').fullCalendar('refetchEvents');
        $("#isAppointmentExisting").val("0");
    }
    if (dependent == "noDependent") {
        var elem = document.getElementById('dependentDiv');
        elem.style.display = "none";
    }
    LoadingPanel.Hide();
}
function OnEvaluateClick() {
    var indexTab = (PrincipalInformationControl.GetActiveTab()).index;
    if (indexTab != 0)
        PrincipalInformationControl.SetActiveTab(PrincipalInformationControl.GetTab(indexTab - 1));
    if (txtComplete.GetText() == "PREVIEW CERTIFICATE") {
        window.open('../IHandler/DocumentPrintAllSample.aspx?Id=' + ApplicationID + "&Officer=" + "N/A OFFICER" + "&Preview=" + 'Yes' + "&Alias=" + alias + "&ServiceID=" + ServiceID + '', '_blank', "toolbar=yes,scrollbars=yes,resizable=yes,top=500,left=500,width=1000,height=800");
        return;
    } else {
        schedPopup.Show();
    }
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
    if (e.buttonID == 'PrintDownload')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDownloadPrincipal);
    if (e.buttonID == 'PrintDependentDownload')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', oDownloadDependent);
    if (e.buttonID == 'PrintPreview')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onPreviewPrincipal);
    if (e.buttonID == 'PrintDependentPreview')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onPreviewDependent);
}
function OnDocumentPreview(values) {
    DocumentPreview.SetContentUrl("../IHandler/DocumentPreview.aspx?Id=" + values + "&DocuType=" + 'Principal');
    DocumentPreview.Show();
}
function onDocumentDownload(values) {
    window.open('../IHandler/DocumentDownload.aspx?Id=' + values + "&DocuType=" + 'Principal' + '', '_self');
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
function OnDependentActionClick(s, e) {
    if (e.buttonID == 'Preview')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentPreviewDependent);
    if (e.buttonID == 'Download')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentDownloadDependent);
    if (e.buttonID == 'CompliedDependentPreview')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentPreviewDependent);
    if (e.buttonID == 'CompliedDependentDownload')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentDownloadDependent);
    if (e.buttonID == 'DependentPreview')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentPreviewDependent);
    if (e.buttonID == 'DependentDownload')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentDownloadDependent);
}
function onDocumentPreviewDependent(values) {
    DocumentPreview.SetContentUrl("../IHandler/DocumentPreview.aspx?Id=" + values + "&DocuType=" + 'Dependent')
    DocumentPreview.Show();
}

function onDocumentDownloadDependent(values) {
    window.open('../IHandler/DocumentDownload.aspx?Id=' + values + "&DocuType=" + 'Dependent' + '', '_self');
}

function onDownloadPrincipal(values) {
    if (btngender.GetText() != "")
        window.open('../IHandler/DocomentPreviewSample.aspx?Id=' + ApplicationID + "&Officer=" + officer + '', '_self');
    else {
        alert("Please Select Officer");
        btngender.Focus();
        btngender.ShowDropDown();
    }
}
function oDownloadDependent(values) {
    if (btngender.GetText() != "")
        window.open('../IHandler/DocumentPreviewSampleDependent.aspx?Id=' + values + "&Officer=" + officer + '', '_self');
    else {
        alert("Please Select Officer");
        btngender.Focus();
        btngender.ShowDropDown();
    }
}

function onPreviewPrincipal(values) {
    if (btngender.GetText() != "")
        window.open('../IHandler/DocomentPreviewSample.aspx?Id=' + ApplicationID + "&Officer=" + officer + "&Preview=" + 'Yes' + "&Alias=" + alias + '', '_blank', "toolbar=yes,scrollbars=yes,resizable=yes,top=500,left=500,width=1000,height=800");
    else {
        alert("Please Select Officer");
        btngender.Focus();
        btngender.ShowDropDown();
    }

}
function onPreviewDependent(values) {
    if (btngender.GetText() != "")
        window.open('../IHandler/DocumentPreviewSampleDependent.aspx?Id=' + values + "&Officer=" + officer + "&Preview=" + 'Yes' + '', '_blank', "toolbar=yes,scrollbars=yes,resizable=yes,top=300,left=500,width=1000,height=800");
    else {
        alert("Please Select Officer");
        btngender.Focus();
        btngender.ShowDropDown();
    }
}
function DocumentViewInit() {
    DocumentPrintCallbackPanel.PerformCallback();
}
function onOfficersChange(s, e) {
    officer = btngender.GetText();
}
function CalendarInit(s, e) {
    SchedOffice.SetText("");
    SchedDate.SetText("");
    SchedTime.SetText("");
    controlEvaluated.SetVisible(false);
    btnSchedSubmit.SetVisible(true);
    btnSchedCancel.SetText('Cancel');
    $('#calendar').fullCalendar('refetchEvents');
}
function CalendarRefresh(s, e) {
    $('#calendar').fullCalendar('refetchEvents');
}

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
function readOnly(value) {
    txtPetitionNo.GetInputElement().readOnly = value;
    txtcrrno.GetInputElement().readOnly = value;
}
function DownGradeChange(s, e) {
    if (chkdowngrade.GetChecked()) {
        alias = true;
    } else {
        alias = false;
    }
}
function Search() {
    AliasPopup.Show();
}
function OnAliasPopup() {
    AliasGrid.Refresh();
}
function onPrintAllClick() {
}
function MessageControlpopup() {
    popupMessage.SetText("Press yes to confirm you action.")
}

function onConfirmAction() {
    switch (ApplicationAction) {
        case "ApplicationApprove":
            ApplicationInformationCallback.PerformCallback("UPDATE");
            break;
        case "PrincipaUpdateInformation":
            saveInformationCallback.PerformCallback(ApplicationID);
            PrincipalSearchLoading.GetItemByName('EditingCallbackDependent').SetVisible(false);
            readOnly(true);
            PrincipalEditButton.SetText('Edit &#xf040');
            Materialize.toast('Information Saved!', 3000, 'sky blue');
            break;
        default:
            break;

    }
    MessageControl.Hide();
    ApplicationAction = null;
}
function PrincipalEditInformation() {
    if (PrincipalEditButton.GetText() == "Edit ") {
        PrincipalSearchLoading.GetItemByName('EditingCallbackDependent').SetVisible(true);
        PrincipalEditButton.SetText('Save &#xf0c7');
        readOnly(false);
        return;
    }

    if (PrincipalEditButton.GetText() == "Save ") {
        ApplicationAction = "PrincipaUpdateInformation";
        MessageControl.Show();
        return;
    }
}
function ChangePopupText() {
    popupMessageControlTxt.SetText(PopupMessage);
    PopupMessage = null;
}

function onSubmitClick() {
    if (SchedTime.GetText() === "") {
        PopupMessageClientVisibility(false);
        txtinstruction.SetText("Please select a valid date to proceed.")
        PopupMessage = "Appointment date required";
        popupMessageControl.Show();
    }
    else {
        ApplicationAction = "ApplicationApprove";
        MessageControl.Show();
    }
}

function onReviewingEditClick() {
    PopupMessageClientVisibility(true);
    txtinstruction.SetText("You dont have access to this feature.")
    PopupMessage = "Access Denied";
    popupMessageControl.Show();
}
function PopupMessageClientVisibility(values) {
    popupMessageClient.GetItemByName('Warning').SetVisible(values);
    popupMessageClient.GetItemByName('LightWarning').SetVisible(!values);
}
function CloseAlias() {
    AliasPopup.Hide();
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

function onRecentView() {
    EmailLogsPopup.Show();
}

function ViewGridOngoingPopup() {
    ViewGridCallback.PerformCallback(ApplicationID);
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

    DependentReleasingControl.Show();
}

function ondependentInformationPopup(s, e) {
    var indexTab = (DependentScroll.GetActiveTab()).index;
    if (indexTab > 0)
        DependentScroll.SetActiveTab(DependentScroll.GetTab(indexTab - 1));

    dependentInformationCallback.PerformCallback(DependentID);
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






