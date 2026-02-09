let ApplicationID = null;
let alias = true;
let ApplicationAction = null;
let PopupMessage = null;
let ApplicationReferenceNo = null;
let ServiceID = null;
let DependentID = null;
function onDetailsClick(s, e) {
    if (e.buttonID == 'DETAILS')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REFERENCE_NO;SERVICE_ID', OnDetailsValues);
    if (e.buttonID == 'CANDETAILS')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REFERENCE_NO;SERVICE_ID', OnDetailsValues);
}
function OnDetailsValues(values) {
    ApplicationID = values[0];
    ServiceID = values[2];
    ApplicationReferenceNo = values[1];
    var indexTab = (ApprovalPageControl.GetActiveTab()).index;
    ApprovalPageControl.SetActiveTab(ApprovalPageControl.GetTab(indexTab + 1));
    ApplicationInformationCallback.PerformCallback(values[0]);
}
function onBackClick() {
    MainGrid.Refresh();
    CancelationGrid.Refresh();
    var indexTab = (ApprovalPageControl.GetActiveTab()).index;
    ApprovalPageControl.SetActiveTab(ApprovalPageControl.GetTab(indexTab - 1));
    var indexTab = (PrincipalInformationControl.GetActiveTab()).index;
    if (indexTab != 0)
        PrincipalInformationControl.SetActiveTab(PrincipalInformationControl.GetTab(indexTab - 1));
}
function ApplicationInformationEndCallback() {
    var dependent = $("#dependentCallback").val();
    var elem = document.getElementById('applicationAction');
    if (txtStatus.GetText() == "FOR REVIEW CANCELATION") {
        txtViewcert.SetVisible(false);
        txtDeny.SetVisible(false);
        txtDecline.SetVisible(false);
        txtComplete.SetText('APPROVE APPLICATION CANCELATION');
    }
    if (txtStatus.GetText() == "FOR RECOMMENDING") {
        elem.style.display = "none";
    }
    if (txtStatus.GetText() == "FOR RECOMMEND CANCELATION") {
        elem.style.display = "none";
    }
    if (txtStatus.GetText() == "FOR RECOMMENDING DISMISSAL") {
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
function OnDeclineClick() {
    compliancePopup.Show();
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
    //
    if (e.buttonID == 'PrintDownload')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDownloadPrincipal);
    if (e.buttonID == 'PrintDependentDownload')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', oDownloadDependent);
    if (e.buttonID == 'PrintPreview')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onPreviewPrincipal);
    if (e.buttonID == 'PrintDependentPreview')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onPreviewDependent);
}
//
function onPreviewPrincipal(values) {
    window.open('../IHandler/DocomentPreviewSample.aspx?Id=' + ApplicationID + "&Preview=" + 'Yes' + "&Alias=" + alias, '_blank', "toolbar=yes,scrollbars=yes,resizable=yes,top=500,left=500,width=1000,height=800");
}
function onDownloadPrincipal(values) {
    window.open('../IHandler/DocomentPreviewSample.aspx?Id=' + ApplicationID, '_self');
}
function oDownloadDependent(values) {
    window.open('../IHandler/DocumentPreviewSampleDependent.aspx?Id=' + values, '_self');
}
function onPreviewDependent(values) {
    window.open('../IHandler/DocumentPreviewSampleDependent.aspx?Id=' + values + "&Preview=" + 'Yes', '_blank', "toolbar=yes,scrollbars=yes,resizable=yes,top=300,left=500,width=1000,height=800");
}
function onPrintAllClick() {
    window.open('../IHandler/DocumentPrintAllSample.aspx?Id=' + ApplicationID + "&Officer=" + "N/A OFFICER" + "&Preview=" + 'Yes' + "&Alias=" + alias + "&ServiceID=" + ServiceID + '', '_blank', "toolbar=yes,scrollbars=yes,resizable=yes,top=500,left=500,width=1000,height=800");
}
//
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
function onCancelationClick(s, e) {
    if (e.item.name == "CANCELATION") {
        var indexTab = (ApprovalGridPage.GetActiveTab()).index;
        ApprovalGridPage.SetActiveTab(ApprovalGridPage.GetTab(indexTab + 1));
    }
    if (e.item.name == "REVIEWING") {
        var indexTab = (ApprovalGridPage.GetActiveTab()).index;
        ApprovalGridPage.SetActiveTab(ApprovalGridPage.GetTab(indexTab - 1));
    }
}
function onDenyClick() {
    popupDeniedMessage.Show();
}
function DenyApplication() {
    LoadingPanel.SetText('Processing Application.....')
    ApplicationInformationCallback.PerformCallback("DENY");
    popupDeniedMessage.Hide();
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

function OnFileUploadComplete(s, e) {
    if (e.callbackData) {
        lblFileName.SetVisible(true);
        lblFileName.SetText('File Uploaded');
    }
}
function Search() {
    AliasPopup.Show();
}
function OnAliasPopup() {
    AliasGrid.Refresh();
}
function OnPreviewClick() {
    //DocumentPrint.Show();
    window.open('../IHandler/DocumentPrintAllSample.aspx?Id=' + ApplicationID + "&Officer=" + "N/A OFFICER" + "&Preview=" + 'Yes' + "&Alias=" + alias + '', '_blank', "toolbar=yes,scrollbars=yes,resizable=yes,top=500,left=500,width=1000,height=800");
}
function DocumentInit() {
    DocumentPrintCallbackPanel.PerformCallback();
}
function MessageControlpopup() {
    popupMessage.SetText("Press yes to confirm you action.")
}

function OnEvaluateClick() {
    if (txtComplete.GetText() == "APPROVE APPLICATION CANCELATION") {
        ApplicationAction = "ApproveCancel";
        MessageControl.Show();
    }
    else {
        ApplicationAction = "ApproveApplication";
        MessageControl.Show();
    }
}


function onConfirmAction() {
    switch (ApplicationAction) {
        case "ApproveApplication":
            ApplicationInformationCallback.PerformCallback("UPDATE");
            break;
        case "ApproveCancel":
            ApplicationInformationCallback.PerformCallback("CANCELATION");
            break;
        case "ApplicationCompliance":
            LoadingPanel.SetText('Processing Application.....')
            ApplicationInformationCallback.PerformCallback("COMPLIANCE");
            compliancePopup.Hide();
            break;
        default:
            break;
    }
    MessageControl.Hide();
    ApplicationAction = null;
}

function ChangePopupText() {
    popupMessageControlTxt.SetText(PopupMessage);
    PopupMessage = null;
}
function onReviewingEditClick() {
    PopupMessageClientVisibility(true);
    txtinstruction.SetText("You dont have access to this feature.")
    PopupMessage = "Access Denied";
    popupMessageControl.Show();
}
function onComplianceClick() {
    if (txtComplianceContent.GetText() === "") {
        PopupMessageClientVisibility(false);
        txtinstruction.SetText("Please input instruction for the evaluator.")
        PopupMessage = "Instruction required";
        popupMessageControl.Show();
        return;
    }
    ApplicationAction = "ApplicationCompliance";
    MessageControl.Show();
}
function PopupMessageClientVisibility(values) {
    popupMessageClient.GetItemByName('Warning').SetVisible(values);
    popupMessageClient.GetItemByName('LightWarning').SetVisible(!values);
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

