//GET DETAILS-------------------------------------------------------------------------------------------------------
function onDetailsClick(s, e) {
    if (e.buttonID == 'VIEW') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;PROJECT_NAME;STATUS;PROJECT_TYPE_ID', OnGetDetailsValues);
    }
}
function OnGetDetailsValues(values) {
    $("#hidProjID").val(values[0]);
    $("#hidProjName").val(values[1]);
    $("#hidProjStatus").val(values[2]);
    $("#hidProjTypeId").val(values[3]);
    cbpGetDetails.PerformCallback("LoadProjectDetails");
}
function cbpGetDetailsEndCallBack() {
    var panelActionStatus = $('#cbGetDetailsAction').val();
    if (panelActionStatus === '200') {
        var indexTab = (MainPageControl.GetActiveTab()).index;
        MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab + 1));
    }
}
//GET DETAILS-------------------------------------------------------------------------------------------------------

//ATTACHMENTS-------------------------------------------------------------------------------------------------------
function AddAttachments() {
    tokenUploadedFiles.ClearTokenCollection();
    popup_Attachments.Show();
}

function uploadComplete(s, e) {
    tokenUploadedFiles.AddToken(e.callbackData);
}

function saveAttachments() {
    cbpAddAttachments.PerformCallback();
}

function cbpAddAttachECB() {
    var panelActionStatus = $('#AddAttachActionVal').val();

    if (panelActionStatus === 'add_attach_success') {
        tokenUploadedFiles.ClearTokenCollection();
        lblMsgAddAttach.SetText("New Attachment Saved");
    }
    else if (panelActionStatus === 'add_attach_error') {
        lblMsgAddAttach.SetText("New Attachment Saving Error");
    }
    else if (panelActionStatus === 'add_attach_req') {
        lblMsgAddAttach.SetText("No Attachment(s) found");
    }
    cbpAttachments.PerformCallback("LoadAttachments");
}


function OnAttachCustomBtnClick(s, e) {
    var rowVisibleIndex = e.visibleIndex;
    var rowKeyValue = s.GetRowKey(rowVisibleIndex);
    //alert('Row key value: ' + rowKeyValue);
    if (e.buttonID == 'cbDownload') {
        window.open('dl-attachment.aspx?ID=' + rowKeyValue + '&Action=Download', '_parent');
    }
    else if (e.buttonID == 'cbDelete') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;ATTACHMENT_NAME', OnRemoveAttachDetailsValues);
    }
}

function OnRemoveAttachDetailsValues(values) {
    $("#hidSelRemoveAttachId").val(values[0]);
    $("#hidSelRemoveAttachFilename").val(values[1]);
    //alert("RemoveAttachment");
    $("#hidCbpAction").val("RemoveAttachment");
    var z = "Delete " + values[1] + "?";
    PopupAction_Show("1", "Remove Attachment","Confirm Delete Attachment",z);
}

function cbpAttachmentsECB() {
    var panelActionStatus = $('#hidAttachmentsAction').val();
    //alert(panelActionStatus);
    if (panelActionStatus === 'attach_remove_success') {
        PopupActions.Hide();
        PopupSystemMsg_Show('Attachment Removed', '');
    }
    else if (panelActionStatus === 'attach_remove_error') {
        lblMsgPopupAction.SetText("Error on Removing Attachment");
    }
    else if (panelActionStatus === 'attach_remove_notes_req') {
        lblMsgPopupAction.SetText("Remarks Field Required");
    }
    else if (panelActionStatus === 'attach_remove_denied') {
        PopupActions.Hide();
        PopupSystemMsg_Show('Action Denied', 'Not Attachment Owner');
    }
}
//ATTACHMENTS-------------------------------------------------------------------------------------------------------

//POPUP ACTION------------------------------------------------------------------------------------------------------
function SavePopupAction() {
    var panelActionStatus = $('#hidCbpAction').val();
    //alert(panelActionStatus);
    if (panelActionStatus === 'RemoveAttachment') {
        cbpAttachments.PerformCallback("RemoveAttachment");
        //cbpAttachments.PerformCallback("LoadAttachments");
    }

}
//POPUP ACTION------------------------------------------------------------------------------------------------------

//CBP TASK ACTION---------------------------------------------------------------------------------------------------
function OnTaskCustomBtnClick(s, e) {
    if (e.buttonID == 'cbTaskOwner') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;TASK_NAME', OnTaskDetailsValuesOwners);
    }
    else if (e.buttonID == 'cbTaskRemarks') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;TASK_NAME;TASK_STATUS_ID', OnTaskDetailsValuesNotes);
    }
}
function OnTaskDetailsValuesOwners(values) {
    $("#hidSelectedTaskId").val(values[0]);

    popupTaskOwners.SetHeaderText("Owners: " + values[1]);
    pnlTaskOwnerLists.SetVisible(true);
    lblMsgPTO.SetText("...");
    cbpTaskOwner.PerformCallback("LoadTaskOwners");
    popupTaskOwners.Show();
}
function OnTaskDetailsValuesNotes(values) {
    $("#hidSelectedTaskId").val(values[0]);
    $("#hidSelectedTaskStatusId").val(values[2]);

    popupNotes.SetHeaderText("Notes: " + values[1]);
    pnlTaskNotesLists.SetVisible(true);
    cbpTaskNotes.PerformCallback("LoadTaskNotes");
    popupNotes.Show();
}

function TaskActionECB() {

}

//CBP TASK ACTION---------------------------------------------------------------------------------------------------

//CBP TASK OWNER----------------------------------------------------------------------------------------------------
function AddTaskOwner() {

}

function OnTaskOwnerCustomBtnClick() {

}

function cbpTaskOwnerEndCallback() {

}
//CBP TASK OWNER----------------------------------------------------------------------------------------------------

//CBP TASK NOTES----------------------------------------------------------------------------------------------------
function cbpTaskNotesEndCallback() {
    var panelActionStatus = $('#TaskNoteActionVal').val();

    if (panelActionStatus === 'task_status_loaded') {
        lblMsgNotes.SetText("...");
        txtTaskNote.SetText("");
        pnlTaskNotesLists.SetVisible(false);
        pnlAddTaskNotes.SetVisible(true);
    }
    else if (panelActionStatus === 'task_note_load_success') {
        //lblMsgNotes.SetText("Task Notes Loaded");
    }
    else if (panelActionStatus === 'task_note_add_success') {
        cbpTaskActions.PerformCallback("LoadTasks");
        BackTaskNotesList();
        lblMsgNotes.SetText("Task Note Added");
    }
    else if (panelActionStatus === 'task_note_add_error') {
        AddTaskNotes();
        lblMsgNotes.SetText("Error on Adding Task Note");
    }
    else if (panelActionStatus === 'task_note_add_req') {
        AddTaskNotes();
        lblMsgNotes.SetText("Task Note Required");
    }
    else if (panelActionStatus === 'task_status_input_denied') {
        lblMsgNotes.SetText("Access Denied");
    }
}

function AddTaskNotes() {
    cbpTaskNotes.PerformCallback("LoadTaskStatus");
}

function BackTaskNotesList() {
    lblMsgNotes.SetText("...");
    pnlTaskNotesLists.SetVisible(true);
    pnlAddTaskNotes.SetVisible(false);
}

function SaveNewTaskNotes() {
    cbpTaskNotes.PerformCallback("SaveNewTaskNotes");
}

//CBP TASK NOTES----------------------------------------------------------------------------------------------------