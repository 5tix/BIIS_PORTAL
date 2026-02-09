var officer = null;
var ApplicationID = null;
let alias = true;
let ApplicationAction = null;
let ApplicationReferenceNo = null;
let ServiceID = null;
let PopupMessage = null;
function onDetailsClick(s, e) {
    if (e.buttonID == 'DETAILS')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REFERENCE_NO;SERVICE_ID', OnDetailsValues);
    if (e.buttonID == 'RDETAILS')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REFERENCE_NO;SERVICE_ID', OnDetailsValues);
}
function OnDetailsValues(values) {
    var indexTab = (ApprovalPageControl.GetActiveTab()).index;
    ApprovalPageControl.SetActiveTab(ApprovalPageControl.GetTab(indexTab + 1));
    LoadingPanel.SetText("Loading information.....");
    ApplicationInformationCallback.PerformCallback(values[0]);
    ApplicationID = values[0];
    ApplicationReferenceNo = values[1];
    ServiceID = values[2];
}
function onBackClick() {
    MainGrid.Refresh();
    var indexTabApproval = (ApprovalPageControl.GetActiveTab()).index;
    ApprovalPageControl.SetActiveTab(ApprovalPageControl.GetTab(indexTabApproval - 1));
    var indexTab = (PrincipalInformationControl.GetActiveTab()).index;
    if (indexTab != 0)
        PrincipalInformationControl.SetActiveTab(PrincipalInformationControl.GetTab(indexTab - 1));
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

function onActionButtonClick(s, e) {
    if (e.buttonID == 'Preview')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnDocumentPreview);
    if (e.buttonID == 'Download')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentDownload);
    if (e.buttonID == 'CompliedPreview')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnDocumentPreview);
    if (e.buttonID == 'CompliedDownload')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentDownload);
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
function ApplicationInformationEndCallback() {
    var elem = document.getElementById('applicationAction');
    var dependent = $("#dependentCallback").val();
    if (txtStatus.GetText() == "FOR RECEIVING") {
        txtComplete.SetText("RECEIVE DOCUMENT");
    }
    if (txtStatus.GetText() == "FOR DRAFTING") {
        txtComplete.SetText("ORDER DRAFTED");
    }
    if (txtStatus.GetText() == "FOR REVIEWING") {
        elem.style.display = "none";
    }
    if (txtStatus.GetText() == "FOR COMPLIANCE") {
        elem.style.display = "none";
    }
    if (dependent == "noDependent") {
        var elem = document.getElementById('dependentDiv');
        elem.style.display = "none";
    }
    LoadingPanel.Hide();
}
function Search() {
    AliasPopup.Show();
}
function OnAliasPopup() {
    AliasGrid.Refresh();
}
function onExportClick() {
    DocumentPrint.Show();
}
function DocumentViewInit() {
    txtDecline.SetEnabled(false);
    exportName.ClearItems();
    DocumentPrintCallbackPanel.PerformCallback();
}
function DocumentViewClose() {
    var indexTab = (ExportExcelPageControl.GetActiveTab()).index;
    if (indexTab > 0)
        ExportExcelPageControl.SetActiveTab(ExportExcelPageControl.GetTab(0));
}

function nextEditInformation() {
    var indexTab = (ExportExcelPageControl.GetActiveTab()).index;
    ExportExcelPageControl.SetActiveTab(ExportExcelPageControl.GetTab(indexTab + 1));
    exportName.SetEnabled(false);
}
function prevInformation() {
    var indexTab = (ExportExcelPageControl.GetActiveTab()).index;
    ExportExcelPageControl.SetActiveTab(ExportExcelPageControl.GetTab(indexTab - 1));
    if (indexTab == 1)
        exportName.SetEnabled(true);
}
function onExportCompleteClick() {
    ExportCallback.PerformCallback();
}
function onExportCallbackEnd() {
    window.open('../IHandler/DocumentExportExcel.aspx?Id=' + exportName.GetValue() + '', '_self');
}
function OnEvaluateClick() {
    if (txtStatus.GetText() == "FOR RECEIVING") {
        ApplicationAction = "Receive";
        MessageControl.Show();
    }
    if (txtStatus.GetText() == "FOR DRAFTING") {
        ApplicationAction = "Draft";
        MessageControl.Show();
    }
}


function onConfirmAction() {
    switch (ApplicationAction) {
        case "Receive":
            LoadingPanel.SetText("Performing Action.....")
            ApplicationInformationCallback.PerformCallback("RECEIVE");
            break;
        case "Draft":
            LoadingPanel.SetText("Performing Action.....")
            ApplicationInformationCallback.PerformCallback("DRAFT");
            break;
        case "ApplicationCompliance":
            LoadingPanel.SetText("Performing Action.....")
            ApplicationInformationCallback.PerformCallback("COMPLIANCE");
            compliancePopup.Hide();
        default:
            break;
    }
    MessageControl.Hide();
    ApplicationAction = null;


}
function MessageControlpopup() {
    popupMessage.SetText("Press yes to confirm you action.")
}

function onPrintAllClick() {
    window.open('../IHandler/DocumentPrintAllSample.aspx?Id=' + ApplicationID + "&Officer=" + "N/A OFFICER" + "&Preview=" + 'Yes' + "&Alias=" + alias + "&ServiceID=" + ServiceID + '', '_blank', "toolbar=yes,scrollbars=yes,resizable=yes,top=500,left=500,width=1000,height=800");
}
function CloseAlias() {
    AliasPopup.Hide();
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

    DependentCallbackInformationControl.Show();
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
function OnDeclineClick(){
    compliancePopup.Show();
}
function onComplianceClick() {
    if (txtComplianceContent.GetText() === "") {
        PopupMessage = "Instruction required";
        popupMessageControl.Show();
        return;
    }
    ApplicationAction = "ApplicationCompliance";
    MessageControl.Show();
}
function ChangePopupText() {
    popupMessageControlTxt.SetText(PopupMessage);
    PopupMessage = null;
}
