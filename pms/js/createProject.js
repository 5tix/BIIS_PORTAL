function onBackClick() {
    var indexTab = (MainPageControl.GetActiveTab()).index;

    if (indexTab === 1) {
        MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab - 1));
    }
    else if (indexTab === 2) {
        MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab - 2));
    }
    //MainGrid.Refresh();
    //cbpAction.PerformCallback("SessionFlush");
    location.reload();
}

function toolbarMainGridClick(s, e) {
    if (e.item.name == "CreateNewProject") {
        var indexTab = (MainPageControl.GetActiveTab()).index;
        MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab + 1));
    }
}

function onDetailsClick(s, e) {
    if (e.buttonID == 'EDIT') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;PROJECT_NAME;STATUS', OnDetailsValues);
    }
}
function OnDetailsValues(values) {
    $("#hidProjID").val(values[0]);
    $("#hidProjName").val(values[1]);
    $("#hidProjStatus").val(values[2]);

    //var indexTab = (MainPageControl.GetActiveTab()).index;
    //MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab + 2));
    cbpGetDetails.PerformCallback("LoadProjectDetails");
}

function cbpGetDetailsEndCallBack() {
    var panelActionStatus = $('#cbGetDetailsAction').val();
    if (panelActionStatus === '200') {
        var indexTab = (MainPageControl.GetActiveTab()).index;
        MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab + 2));
    }
}


function uploadComplete(s, e) {
    //tokenUploadedFiles.ClearTokenCollection();
    tokenUploadedFiles.AddToken(e.callbackData);
}

function CreateProject() {
    $("#hidCbpAction").val("CreateProject");
    PopupActions.SetHeaderText("Create New Project");
    lblPopupMessageHead.SetText("Confirm Saving New Project");
    lblPopupMessage.SetText("Are you sure you want to Save New Project?");
    btnPopupActionSave.SetVisible(true);
    PopupActions.Show();
}

function actionsEndCallbackCreate() {
    var panelActionStatus = $('#actionCallback').val();

    PopupActions.Hide();
    lblMsg.GetMainElement().style.color = '#700000';

    if (panelActionStatus === 'action_create_project_success') {
        lblMsg.GetMainElement().style.color = '#194569';
        btnCreateProject.SetVisible(false);
    }
}

function SavePopupAction() {
    var panelActionStatus = $('#hidCbpAction').val();

    if (panelActionStatus === 'CreateProject') {
        cbpActionsCreate.PerformCallback("CreateProject");
    }
    else if (panelActionStatus === 'RemoveAttachment') {
        cbpActionsUpdate.PerformCallback("RemoveAttachment");
    }
    else if (panelActionStatus === 'UpdateProject') {
        cbpActionsUpdate.PerformCallback("UpdateProject");
    }
}

function UpdateProject() {
    $("#hidCbpAction").val("UpdateProject");
    PopupActions.SetHeaderText("Update Project Details");
    lblPopupMessageHead.SetText("Confirm Update Project Details");
    lblPopupMessage.SetText("Are you sure you want to Update Project Details?");
    btnPopupActionSave.SetVisible(true);
    PopupActions.Show();
}

function actionsEndCallbackUpdate() {
    var panelActionStatus = $('#actionCallback1').val();

    PopupActions.Hide();
    lblMsg1.GetMainElement().style.color = '#700000';

    if (panelActionStatus === 'attach_update_success') {
        lblMsg1.GetMainElement().style.color = '#194569';
        btnUpdateProject.SetVisible(false);
    }
    else if (panelActionStatus === 'add_attachment_success') {
        lblMsg1.GetMainElement().style.color = '#194569';
        popup_Attachments.Hide();
    }
    else if (panelActionStatus === 'add_attachment_noattach') {
        popup_Attachments.Hide();
    }
    else if (panelActionStatus === 'action_update_project_success') {
        lblMsg1.GetMainElement().style.color = '#194569';
        //btnUpdateProject.SetVisible(false);
    }
}

function saveAttachments() {
    cbpActionsUpdate.PerformCallback("SaveNewAttachments");
}

function uploadComplete1(s, e) {
    tokenUploadedFiles1.AddToken(e.callbackData);
}

function AddAttachments_Edit() {
    tokenUploadedFiles1.ClearTokenCollection();
    popup_Attachments.Show();
}

function OnAttachCustomBtnClick(s, e) {
    var rowVisibleIndex = e.visibleIndex;
    var rowKeyValue = s.GetRowKey(rowVisibleIndex);
    //alert('Row key value: ' + rowKeyValue);
    if (e.buttonID == 'cbDownload') {
        window.open('dl-attachment.aspx?ID=' + rowKeyValue + '&Action=Download', '_parent');
    }
    else if (e.buttonID == 'cbDelete') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;ATTACHMENT_NAME', OnAttachDetailsValues);
    }
}

function OnAttachDetailsValues(values) {
    $("#hidSelRemoveAttachId").val(values[0]);
    $("#hidSelRemoveAttachFilename").val(values[1]);

    $("#hidCbpAction").val("RemoveAttachment");
    PopupActions.SetHeaderText("Remove Attachment");
    lblPopupMessageHead.SetText("Confirm Delete Attachment");
    lblPopupMessage.SetText("Are you sure you want to remove attachment?");
    btnPopupActionSave.SetVisible(true);
    PopupActions.Show();
}