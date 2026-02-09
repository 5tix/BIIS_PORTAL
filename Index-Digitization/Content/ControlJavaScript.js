var DocumentID = null;
function onDetailsClick(s, e) {
    if (e.buttonID == 'DETAILS') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnDetailsValues);
    }
}
function OnDetailsValues(values) {
    DocumentID = values;
    PersonInformation.PerformCallback(values);
    var indexTab = (ReviewingPageControl.GetActiveTab()).index;
    ReviewingPageControl.SetActiveTab(ReviewingPageControl.GetTab(indexTab + 1));
}
function onBackClick() {
    MainGrid.Refresh();
    var indexTab = (ReviewingPageControl.GetActiveTab()).index;
    ReviewingPageControl.SetActiveTab(ReviewingPageControl.GetTab(indexTab - 1));
    var indexTab = (EditPersonalInformation.GetActiveTab()).index;
    if (indexTab != 0)
        EditPersonalInformation.SetActiveTab(EditPersonalInformation.GetTab(indexTab - 1));
}
function onAddRecords(s, e) {
    if (e.item.name == "DocumentAdd") {
        addrecords.Show();
    }
}
function OnFileUploadComplete(s, e) {
    //alert("FILE UPLOADER");
}
function onPopupView() {
    DocumentDetails.GetItemByName('ACR_FIELDNAME').SetVisible(false);
    DocumentDetails.GetItemByName('ICR_FIELDNAME').SetVisible(false);
    DocumentDetails.GetItemByName('IC_FIELDNAME').SetVisible(false);
    DocumentDetails.GetItemByName('NATURE_FIELDNAME').SetVisible(false);

}
function OnNextClick() {
    var indexTab = (PopupPersonalInformation.GetActiveTab()).index;
    var tabName = (PopupPersonalInformation.GetActiveTab()).name;
    if (ASPxClientEdit.ValidateGroup(tabName))
        PopupPersonalInformation.SetActiveTab(PopupPersonalInformation.GetTab(indexTab + 1));
}
function OnSubmitClick() {
    var tabName = (PopupPersonalInformation.GetActiveTab()).name;
    if (ASPxClientEdit.ValidateGroup(tabName))
        if ((txtfname.GetValue() == "") || (txtlname.GetValue() == ""))
            alert("Information Required.....")
        else
            if (confirm("Press OK to Confirm"))
                ProfileInformation.PerformCallback();
}
function OnSubmitEnd() {
    LoadingPanel.Hide();
    MainGrid.Refresh();
    addrecords.Hide();
    alert('Record Added');
    var indexTab = (PopupPersonalInformation.GetActiveTab()).index;
    if (indexTab != 0)
        PopupPersonalInformation.SetActiveTab(PopupPersonalInformation.GetTab(indexTab - 1));
}
function OnBackClick() {
    var indexTab = (PopupPersonalInformation.GetActiveTab()).index;
    PopupPersonalInformation.SetActiveTab(PopupPersonalInformation.GetTab(indexTab - 1));
}
function OnDropDownSelect() {
    if ((NationalityAddRecord.GetValue() == 'PHL') || NationalityAddRecord.GetValue() == 'Filipino') {
        DocumentDetails.GetItemByName('IC_FIELDNAME').SetVisible(true);
        DocumentDetails.GetItemByName('NATURE_FIELDNAME').SetVisible(true);
        DocumentDetails.GetItemByName('ACR_FIELDNAME').SetVisible(false);
        DocumentDetails.GetItemByName('ICR_FIELDNAME').SetVisible(false);
    }
    else {
        DocumentDetails.GetItemByName('ACR_FIELDNAME').SetVisible(true);
        DocumentDetails.GetItemByName('ICR_FIELDNAME').SetVisible(true);
        DocumentDetails.GetItemByName('IC_FIELDNAME').SetVisible(false);
        DocumentDetails.GetItemByName('NATURE_FIELDNAME').SetVisible(false);
    }
}
function OnNationalityDropDown() {
    if ((Nationality.GetValue() == 'PHL') || Nationality.GetValue() == 'Filipino') {
        //tblacrnumber1.SetEnabled(false);
        //tblicrnumber1.SetEnabled(false);
        //tblidentification.SetEnabled(true);
        tblacrnumber1.SetVisible(false);
        tblicrnumber1.SetVisible(false);
    }
    else {
        tblacrnumber1.SetVisible(true);
        tblicrnumber1.SetVisible(true);
        tblidentification.SetEnabled(false);
    }


}
function OneditCallBack() {
    LoadingPanel.SetText("Loading Information.....");
    LoadingPanel.Show();
}
function OnEditEndCallback() {
    if ((Nationality.GetValue() == 'PHL') || Nationality.GetValue() == 'Filipino') {
        tblacrnumber1.SetEnabled(false);
        tblicrnumber1.SetEnabled(false);
        tblidentification.SetEnabled(true);
    }
    else {
        tblacrnumber1.SetEnabled(true);
        tblicrnumber1.SetEnabled(true);
        tblidentification.SetEnabled(false);
    }
    LoadingPanel.Hide();
}
function OnNextEditClick() {
    var indexTab = (EditPersonalInformation.GetActiveTab()).index;
    var tabName = (EditPersonalInformation.GetActiveTab()).name;
    if (ASPxClientEdit.ValidateGroup(tabName))
        EditPersonalInformation.SetActiveTab(EditPersonalInformation.GetTab(indexTab + 1));
}
function OnBackEditClick() {
    var indexTab = (EditPersonalInformation.GetActiveTab()).index;
    EditPersonalInformation.SetActiveTab(EditPersonalInformation.GetTab(indexTab - 1));
}
function OnsubmitEditClick() {
    if (confirm("Press OK to Confirm"))
        UpdateInformation.PerformCallback(DocumentID);
}
function OnDownloadClick(s, e) {
    switch (e.buttonID) {
        case 'FileDownload':
            var rowVisibleIndex = e.visibleIndex;
            var rowKeyValue = s.GetRowKey(rowVisibleIndex);
            window.open('download-attachment.aspx?ID=' + rowKeyValue + '&Action=Download', '_parent');
            break;
        case 'UpdateFile':
            var rowVisibleIndex = e.visibleIndex;
            var rowKeyValue = s.GetRowKey(rowVisibleIndex);
            //alert(rowKeyValue);
            DocumentFileUpdate.PerformCallback(rowKeyValue);
            break;
        default:
            break;
    }
}
function FileUpdateEndCallback() {
    alert("fileUpdate");
    FileUpdateUpload.Show();
}
function OnAddFileClick(s, e) {
    alert(e.item.name);

    if (e.item.name == "AddDocument") {
        FileUpdateUpload.Show();
        alert(e.item.name);
    }
    if (e.item.name == "CertDocument") {
        // var indexTab = (SubDocumentPageControl.GetActiveTab()).index;
        // SubDocumentPageControl.SetActiveTab(SubDocumentPageControl.GetTab(indexTab + 2));
        alert(e.item.name);
    }
    if (e.item.name == "InformationLogs") {
        // var indexTab = (SubDocumentPageControl.GetActiveTab()).index;
        // SubDocumentPageControl.SetActiveTab(SubDocumentPageControl.GetTab(indexTab + 2));
        alert(e.item.name);
    }
}
function onDocumentBack(s, e) {
    if (e.item.name == "BackDocument") {
        var indexTab = (SubDocumentPageControl.GetActiveTab()).index;
        SubDocumentPageControl.SetActiveTab(SubDocumentPageControl.GetTab(indexTab - 2));
    }
}
function OnFileUploadClick() {
    if (confirm("Press OK to Confirm")) {
        FIleuploadUpdate.PerformCallback(DocumentID);
        FileDocumentGrid.Refresh();
    }
}
// function OnCertFileDownload(s,e){


// }
// function OnaddCertDocumentFile(s,e){
//     if (e.item.name == "AddDocument") {
//         FileUpdateUpload.Show();
//     }
//     if(e.item.name == "ProfileDocument"){
//         var indexTab = (SubDocumentPageControl.GetActiveTab()).index;
//         SubDocumentPageControl.SetActiveTab(SubDocumentPageControl.GetTab(indexTab - 1));
//     }
//     if (e.item.name == "InformationLogs") {
//         var indexTab = (SubDocumentPageControl.GetActiveTab()).index;
//         SubDocumentPageControl.SetActiveTab(SubDocumentPageControl.GetTab(indexTab + 1));
//     }
// }