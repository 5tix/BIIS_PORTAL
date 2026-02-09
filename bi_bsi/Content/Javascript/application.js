let ApplicationAction = null;
let popupmessage = null;
let Foldername = null;
let FolderID = null;
let FileUploaded = false;

function onActionButtonClick(s, e) {
    if (e.buttonID == 'openfolder')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;FOLDER_NAME', OnDetailsValues);
    if (e.buttonID == 'DOWNLOAD')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnFileDownload);
}
function OnDetailsValues(values) {
    FolderID = values[0];
    Foldername = values[1];
    FolderNametxt.SetText(Foldername);
    FileList.Show();
}
function onToolBackClick(s, e) {
    if (e.item.name == "ADDFOLDER") {
        FolderAdd.Show();
    }
}
function CloseAlias() {
    FolderAdd.Hide();
}
function MessageControlpopup() {
    popupMessage.SetText("Press yes to confirm you action.")
}
function onConfirmAction() {
    switch (ApplicationAction) {
        case "addfolder":
            AddfolderCallback.PerformCallback();
            break;
        case "addfile":
            AddFileCallback.PerformCallback(FolderID);
            FileUploaded = false;
            break;
        default:
            break;

    }
    ApplicationAction = null;
    MessageControl.Hide();
}
function onAddfolderclick() {
    ApplicationAction = "addfolder";
    MessageControl.Show();
}
function onAddfolderEndCallback() {
    FolderFormLayout.GetItemByName('LoadingCallback').SetVisible(false);
    PrintDependentDocuments.Refresh();
    FolderAdd.Hide();
}
function onAddfolderBeginCallback(s, e) {
    FolderFormLayout.GetItemByName('LoadingCallback').SetVisible(true);
}

function onFileAddbutton() {
    FileAdd.Show();
}
function CloseFile() {
    FileAdd.Hide();
}
function ImageUploadFileCompleteDependent(s, e) {
    UploadtxtVisible.SetText('File Uploaded');
    UploadtxtVisible.SetVisible(true);
    FileUploaded = true;
}
function ImageUploadStart(s, e) {
    UploadtxtVisible.SetVisible(false);
}
function onSaveFileClick() {
    if (!FileUploaded) {
        popupMessageControl.Show();
        return;
    }

    ApplicationAction = "addfile";
    MessageControl.Show();
}
function loadGridview() {
    FileListGridCallback.PerformCallback(FolderID);
}
function OnFileDownload(values) {
    window.open('../IHandler/DocumentFileDownload.aspx?Id=' + values + '', '_self');
}
function onDeleteFolderClick() {
    DeleteFolderCallback.PerformCallback(FolderID);
}
function onFileClose() {
    FileUploaded = false;
}
function FileInform() {
    lastUpdate.SetText('Maintenance Ongoing');
    folderNameS.SetText($("#FolderNameH").val());
    remarks.SetText($("#Remarks").val());
    created.SetText($("#Created").val());
    date.SetText($("#Date").val());
}
function fileInfomrationDetails() {
    FileInformationCallback.PerformCallback(FolderID);
}
function DeleteRefresh() {
    popupDelete.Hide();
    ApplicationLogs.Hide();
    FileList.Hide();
    PrintDependentDocuments.Refresh();
}