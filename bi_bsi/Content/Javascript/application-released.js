var officer = null;
var ApplicationID = null;
let alias = true;
let PopupMessage = null;
let ApplicationReferenceNo = null;
let ApplicationAction = null;
let ServiceID = null;
let DependentID = null;
function onDetailsClick(s, e) {
    if (e.buttonID == 'DETAILS')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REFERENCE_NO;SERVICE_ID', OnDetailsValues);
    if (e.buttonID == 'RDETAILS')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REFERENCE_NO;SERVICE_ID', OnDetailsValues);
}
function OnDetailsValues(values) {
    ApplicationID = values[0];
    ServiceID = values[2];
    var indexTab = (ApprovalPageControl.GetActiveTab()).index;
    ApprovalPageControl.SetActiveTab(ApprovalPageControl.GetTab(indexTab + 1));
    ApplicationInformationCallback.PerformCallback(values[0]);
    ApplicationReferenceNo = values[1];
}
function onBackClick() {
    MainGrid.Refresh();
    var indexTab = (ApprovalPageControl.GetActiveTab()).index;
    ApprovalPageControl.SetActiveTab(ApprovalPageControl.GetTab(indexTab - 1));
}
function ApplicationInformationEndCallback() {
    var dependent = $("#dependentCallback").val();
    if (txtStatus.GetText() == "RELEASED") {
        txtViewcert.SetVisible(false);
        txtComplete.SetText("PRINT DOCUMENTS");
    }
    if (dependent == "noDependent") {
        var elem = document.getElementById('dependentDiv');
        elem.style.display = "none";
    }
    LoadingPanel.Hide();
}
function OnPrintOOA() {
    alert("OOA");
}
function OnEvaluateClick() {
    if (txtStatus.GetText() == "RELEASED") {
        DocumentPrint.Show();
    } else {
        ApplicationAction = "ReleaseApplication";
        MessageControl.Show();
    }
}
function onActionButtonClick(s, e) {
    if (e.buttonID == 'Preview')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnDocumentPreview);
    if (e.buttonID == 'Download')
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
    if (e.buttonID == 'CompliedPreview')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentPreviewDependent);
    if (e.buttonID == 'CompliedDownload')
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
function onDownloadPrincipal(values) {
    if (btngender.GetText() != "")
        window.open('../IHandler/DownloadPrincipalIC.aspx?Id=' + ApplicationID + "&Officer=" + officer + '', '_self');
    else {
        alert("Please Select Officer");
        btngender.Focus();
        btngender.ShowDropDown();
    }
}
function oDownloadDependent(values) {
    if (btngender.GetText() != "")
        window.open('../IHandler/DocumentDependentIC.aspx?Id=' + values + "&Officer=" + officer + '', '_self');
    else {
        alert("Please Select Officer");
        btngender.Focus();
        btngender.ShowDropDown();
    }
}

function onPreviewPrincipal(values) {
    if (btngender.GetText() != "")
        window.open('../IHandler/DownloadPrincipalIC.aspx?Id=' + ApplicationID + "&Officer=" + officer + "&Preview=" + 'Yes' + "&Alias=" + alias + '', '_blank', "toolbar=yes,scrollbars=yes,resizable=yes,top=500,left=500,width=1000,height=800");
    else {
        PopupMessage = "Please select officer";
        popupMessageControl.Show();
    }

}
function onPreviewDependent(values) {
    if (btngender.GetText() != "")
        window.open('../IHandler/DocumentDependentIC.aspx?Id=' + values + "&Officer=" + officer + "&Preview=" + 'Yes' + '', '_blank', "toolbar=yes,scrollbars=yes,resizable=yes,top=300,left=500,width=1000,height=800");
    else {
        PopupMessage = "Please select officer";
        popupMessageControl.Show();
    }
}
function onDocumentDownloadDependent(values) {
    window.open('../IHandler/DocumentDownload.aspx?Id=' + values + "&DocuType=" + 'Dependent' + '', '_self');
}
function onDocumentDownloadPrincipal(values) {
    window.open('../IHandler/DownloadPrincipalIC.aspx?', '_self');
}
function DocumentViewInit() {
    DocumentPrintCallbackPanel.PerformCallback();
}
function onOfficersChange(s, e) {
    officer = btngender.GetText();
}
function Search() {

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
    if (btngender.GetText() != "")
        window.open('../IHandler/DocumentPrintAll.aspx?Id=' + ApplicationID + "&Officer=" + officer + "&Preview=" + 'Yes' + "&Alias=" + alias + '', '_blank', "toolbar=yes,scrollbars=yes,resizable=yes,top=500,left=500,width=1000,height=800");
    else {
        PopupMessage = "Please select officer";
        popupMessageControl.Show();
    
    }
}
function onCancelationClick(s, e) {
    if (e.item.name == "RELEASED") {
        var indexTab = (ApprovalGridPage.GetActiveTab()).index;
        ApprovalGridPage.SetActiveTab(ApprovalGridPage.GetTab(indexTab + 1));
    }
    if (e.item.name == "RELEASING") {
        var indexTab = (ApprovalGridPage.GetActiveTab()).index;
        ApprovalGridPage.SetActiveTab(ApprovalGridPage.GetTab(indexTab - 1));
    }
}
function OnPreviewClick() {
    window.open('../IHandler/DocumentPrintAllSample.aspx?Id=' + ApplicationID + "&Officer=" + "N/A OFFICER" + "&Preview=" + 'Yes' + "&Alias=" + alias + "&ServiceID=" + ServiceID + '', '_blank', "toolbar=yes,scrollbars=yes,resizable=yes,top=500,left=500,width=1000,height=800");
}

function ChangePopupText() {
    popupMessageControlTxt.SetText(PopupMessage);
    PopupMessage = null;
}

function DropDownOfficer() {
    btngender.Focus();
    btngender.ShowDropDown();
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
function MessageControlpopup() {
    popupMessage.SetText("Press yes to confirm you action.")
}

function onConfirmAction() {
    switch (ApplicationAction) {
        case "ReleaseApplication":
            ApplicationInformationCallback.PerformCallback("UPDATE");
            break;
        default:
            break;
    }
    MessageControl.Hide();
    ApplicationAction = null;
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
function onReviewingEditClick() {
    popupMessageDenied.Show();
}
