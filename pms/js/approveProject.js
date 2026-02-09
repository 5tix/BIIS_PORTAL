function onBackClick() {
    var indexTab = (MainPageControl.GetActiveTab()).index;
    MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab - 1));
    location.reload();
}

function onDetailsClick(s, e) {
    if (e.buttonID == 'EDIT') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;PROJECT_NAME;STATUS;PROJECT_TYPE_ID', OnDetailsValues);
    }
}
function OnDetailsValues(values) {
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

        pnlApproveReject.SetVisible(false);
        var tmpProjStatus = $('#hidProjStatus').val();
        //if (tmpProjStatus === 'Approved') {
        if (tmpProjStatus === 'For Approval') {
            pnlApproveReject.SetVisible(true);
        }
        else if (tmpProjStatus === 'In Progress') {
            //pnlApproveReject.SetVisible(false);
            pnlTasks.SetEnabled(true);
        }
        else if (tmpProjStatus === 'Rejected') {

        }
    }
    else if (panelActionStatus === '300') {

    }
}

//REMOVE ATTACHMENT-----------------------------------------------------------------------------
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
    lblPopupMessage.SetText("Delete " + values[1] + "?");
    btnPopupActionSave.SetVisible(true);
    pnlPopupRemarks.SetVisible(true);
    txtPopupRemarks.SetText("");
    PopupActions.Show();
}
//REMOVE ATTACHMENT-----------------------------------------------------------------------------

//PROJECT APPROVE/REJECT--------------------------------------------------------------------------
function ApproveProject() {
    $("#hidCbpAction").val("ApproveProject");
    PopupActions.SetHeaderText("Approve Project");
    lblPopupMessageHead.SetText("Confirm Approve Project");
    lblPopupMessage.SetText("Are you sure you want to Approve this project?");
    btnPopupActionSave.SetVisible(true);
    PopupActions.Show();
}
function RejectProject() {
    $("#hidCbpAction").val("RejectProject");
    PopupActions.SetHeaderText("Reject Project");
    lblPopupMessageHead.SetText("Confirm Reject Project");
    lblPopupMessage.SetText("Are you sure you want to Reject this project?");
    btnPopupActionSave.SetVisible(true);
    PopupActions.Show();
}
//PROJECT APPROVE/REJECT--------------------------------------------------------------------------

//POPUP ACTIONS-----------------------------------------------------------------------------
function SavePopupAction() {
    var panelActionStatus = $('#hidCbpAction').val();

    if (panelActionStatus === 'ApproveProject') {
        cbpActions.PerformCallback("ApproveProject");
    }
    else if (panelActionStatus === 'RejectProject') {
        cbpActions.PerformCallback("RejectProject");
    }
    else if (panelActionStatus === 'RemoveTask') {
        cbpTaskAction.PerformCallback("RemoveTask");
    }
    else if (panelActionStatus === 'RemoveAttachment') {
        cbpActions.PerformCallback("RemoveAttachment");
        cbpAttachments.PerformCallback("LoadAttachments");
    }
}

function actionsEndCallback() {
    var panelActionStatus = $('#ActionVal').val();
    //alert(panelActionStatus);
    //PopupActions.Hide();
    lblMsg1.GetMainElement().style.color = '#700000';
    //alert(panelActionStatus);
    if (panelActionStatus === 'project_action_success_a') {
        PopupActions.Hide();
        lblMsg1.GetMainElement().style.color = '#194569';
        pnlApproveReject.SetVisible(false);
        pnlTasks.SetEnabled(true);

        /*$("#hidProjStatus").val("Approved");*/
        $("#hidProjStatus").val("In Progress");
        lblProjectStatus.SetText($('#hidProjStatus').val());
        popupAction_msg_only('', 'Project Approved', '');
    }
    else if (panelActionStatus === 'project_action_success_r') {
        PopupActions.Hide();
        lblMsg1.GetMainElement().style.color = '#194569';
        pnlApproveReject.SetVisible(false);
        pnlTasks.SetEnabled(false);

        $("#hidProjStatus").val("Rejected");
        lblProjectStatus.SetText($('#hidProjStatus').val());
        popupAction_msg_only('', 'Project Rejected', '');
    }
    else if (panelActionStatus === 'project_task_remove_success') {
        pnlTasks.SetEnabled(true);
    }
    else if (panelActionStatus === 'attach_update_success') {
        PopupActions.Hide();
        lblMsg1.GetMainElement().style.color = '#194569';
        popupAction_msg_only('', 'Attachment Removed', '');
    }
}
//POPUP ACTIONS-----------------------------------------------------------------------------

//UPDATE PROJECT STATUS-----------------------------------------------------------------------
function UpdateProjectStatusPopup() {
    cbpProjStatusUpdate.PerformCallback("LoadComboBox");
    popupProjStatusUpdate.Show();
}
function cbpProjStatusUpdateEndCallback() {
    var panelActionStatus = $('#UpdateProjStatusActionVal').val();
    //cbpProjStatusUpdate.PerformCallback("LoadComboBox");
    if (panelActionStatus === 'cmbStatus_loaded') {
        
    }
    else if (panelActionStatus === 'update_projstat_success') {
        lblProjectStatus.SetText(cmbUPS_Status.GetText());
        lblMsgUPS.SetText("Project Status Updated");
        //cbpGetDetails.PerformCallback("UpdateProjectStatusText");
    }
    else if (panelActionStatus === 'update_projstat_error') {
        lblMsgUPS.SetText("Error on Project Status Update");
    }
    else if (panelActionStatus === 'ups_selectPS') {
        lblMsgUPS.SetText("Select Project Status");
    }
    else if (panelActionStatus === 'ups_inputRemarks') {
        lblMsgUPS.SetText("Remarks field required");
    }
    else if (panelActionStatus === 'ups_tasks_notdone') {
        lblMsgUPS.SetText("Complete all tasks before updating the project status to Completed");
    }
}
function UpdateProjectStatus() {
    cbpProjStatusUpdate.PerformCallback("UpdateProjectStatus");
}

//UPDATE PROJECT STATUS-----------------------------------------------------------------------

//ADD TASKS--------------------------------------------------------------------------
function AddTaskPopup() {
    cbpTaskAction.PerformCallback("LoadTaskComboBox");
    PopupAddTasks.SetHeaderText("Add New Task");
    PopupAddTasks.Show();
}
function cbpTaskActionEndCallback() {
    var panelActionStatus = $('#TaskActionVal').val();
    

    if (panelActionStatus === 'project_task_success') {
        PopupAddTasks.Hide();
        cbpActions.PerformCallback("LoadTasks");
        popupAction_msg_only('', 'New Task Added', '');
    }
    else if (panelActionStatus === 'project_task_error') {
        PopupAddTasks.Hide();
        popupAction_msg_only('', 'Error (Add New Task)', '');
    }
    else if (panelActionStatus === 'project_task_remove_success') {
        PopupActions.Hide();
        $("#ActionVal").val("project_task_remove_success");
        cbpActions.PerformCallback("LoadTasks");
        popupAction_msg_only('', 'Task Removed', '');
    }
    else if (panelActionStatus === 'project_task_remove_error') {
        PopupActions.Hide();
        popupAction_msg_only('', 'Error (Remove Task)', '');
    } 

    pnlTasks.SetEnabled(true);
}
function SaveTasks() {
    cbpTaskAction.PerformCallback("SaveTasks");
}
//ADD TASKS--------------------------------------------------------------------------

function popupAction_msg_only(x, y, z) {

    if (x != '') {
        PopupActions.SetHeaderText("Project Rejected");
    }

    lblPopupMessageHead.SetText(y);
    lblPopupMessage.SetText(z);
    btnPopupActionSave.SetVisible(false);
    pnlPopupRemarks.SetVisible(false);
    PopupActions.Show();
}

function ShowActivity() {
    cbpActivities.PerformCallback();
    popupActivities.Show();
}

//TASKS CUSTOM BUTTONS--------------------------------------------------------------------------
function OnTaskCustomBtnClick(s, e) {
    if (e.buttonID == 'cbTaskOwner') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;TASK_NAME', OnTaskDetailsValuesOwners);
    }
    else if (e.buttonID == 'cbRemoveTask') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;TASK_NAME', OnTaskDetailsValuesRemove);
    }
    else if (e.buttonID == 'cbTaskRemarks') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;TASK_NAME', OnTaskDetailsValuesNotes);
    }
    else if (e.buttonID == 'cbEditTask') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;TASK_NAME', OnTaskDetailsValuesEdit);
    }
}
function OnTaskDetailsValuesOwners(values) {
    $("#hidSelectedTaskId").val(values[0]);

    popupTaskOwners.SetHeaderText("Owners: " + values[1]);
    pnlTaskOwnerLists.SetVisible(true);
    pnlAddTaskOwner.SetVisible(false);
    cbpTaskOwner.PerformCallback("LoadTaskOwners");
    popupTaskOwners.Show();
}
function OnTaskDetailsValuesRemove(values) {
    $("#hidSelectedTaskId").val(values[0]);

    $("#hidCbpAction").val("RemoveTask");
    PopupActions.SetHeaderText("Remove: " + values[1]);
    lblPopupMessageHead.SetText("Confirm Removing Task");
    lblPopupMessage.SetText("Are you sure you want to Remove this Task?");
    btnPopupActionSave.SetVisible(true);
    PopupActions.Show();
}
function OnTaskDetailsValuesNotes(values) {
    $("#hidSelectedTaskId").val(values[0]);

    popupNotes.SetHeaderText("Notes: " + values[1]);
    pnlTaskNotesLists.SetVisible(true);
    pnlAddTaskNotes.SetVisible(false);
    cbpTaskNotes.PerformCallback("LoadTaskNotes");
    popupNotes.Show();
}
function OnTaskDetailsValuesEdit(values) {
    $("#hidSelectedTaskId").val(values[0]);
    cbpEditTaskAction.PerformCallback("LoadTaskDetails");
    PopupEditTasks.SetHeaderText("Edit Task: " + values[1]);
    PopupEditTasks.Show();
}
//TASKS CUSTOM BUTTONS--------------------------------------------------------------------------


//TASK OWNER--------------------------------------------------------------------------
function cbpTaskOwnerEndCallback() {
    var panelActionStatus = $('#TaskOwnerActionVal').val();
    //alert(panelActionStatus);
    if (panelActionStatus === 'task_owner_remove_success') {
        lblMsgPTO.SetText("Task Owner Removed");
    }
    else if (panelActionStatus === 'task_owner_remove_error') {
        lblMsgPTO.SetText("Error on Removing Task Owner");
    }
    else if (panelActionStatus === 'task_owner_add_success') {
        BackTaskOwnerList();
        lblMsgPTO.SetText("Task Owner(s) Added");
    }
    else if (panelActionStatus === 'task_owner_add_error') {
        AddTaskOwner();
        lblMsgPTO.SetText("Error on Adding Task Owner");
    }
    else if (panelActionStatus === 'task_owner_add_req') {
        AddTaskOwner();
        lblMsgPTO.SetText("Task Owner Required");
    }
    else {
        lblMsgPTO.SetText("...");
    }
}
function OnTaskOwnerCustomBtnClick(s, e) {
    if (e.buttonID == 'cbTaskOwnerRemove') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;USER_ID;FULLNAME', OnTaskOwnersDetailsValues);
    }
}
function OnTaskOwnersDetailsValues(values) {
    //alert(values[0]);
    //alert(values[2]);
    $("#hidSelectedTaskOwnerId").val(values[0]);
    $("#hidSelectedTaskOwnerName").val(values[2]);
    cbpTaskOwner.PerformCallback("RemoveTaskOwner");
}
function AddTaskOwner() {
    lblMsgPTO.SetText("...");
    tokenAddTaskOwner.ClearTokenCollection();
    pnlTaskOwnerLists.SetVisible(false);
    pnlAddTaskOwner.SetVisible(true);
}
function BackTaskOwnerList() {
    lblMsgPTO.SetText("...");
    pnlTaskOwnerLists.SetVisible(true);
    pnlAddTaskOwner.SetVisible(false);
}
function SaveNewTaskOwners() {
    cbpTaskOwner.PerformCallback("SaveNewTaskOwners");
}
//TASK OWNER--------------------------------------------------------------------------


//TASK NOTES--------------------------------------------------------------------------
function cbpTaskNotesEndCallback() {
    var panelActionStatus = $('#TaskNoteActionVal').val();
    //alert(panelActionStatus);
    if (panelActionStatus === 'task_note_load_success') {
        lblMsgNotes.SetText("Task Notes Loaded");
    }
    else if (panelActionStatus === 'task_note_add_success') {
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
    else {
        lblMsgNotes.SetText("...");
    }
}
function AddTaskNotes() {
    lblMsgNotes.SetText("...");
    txtTaskNote.SetText("");
    pnlTaskNotesLists.SetVisible(false);
    pnlAddTaskNotes.SetVisible(true);
}
function BackTaskNotesList() {
    lblMsgNotes.SetText("...");
    pnlTaskNotesLists.SetVisible(true);
    pnlAddTaskNotes.SetVisible(false);
}
function SaveNewTaskNotes() {
    cbpTaskNotes.PerformCallback("SaveNewTaskNotes");
}
//TASK NOTES--------------------------------------------------------------------------

//EDIT TASKS--------------------------------------------------------------------------
function cbpEditTaskActionEndCallback() {
    var panelActionStatus = $('#EditTaskActionVal').val();
    
    if (panelActionStatus === 'update_task_success') {
        cbpActions.PerformCallback("LoadTasks");
        lblMsgEditTask.SetText("Task Updated");
    }
    else if (panelActionStatus === 'update_task_error') {
        lblMsgEditTask.SetText("Error on Task Update");
    }
}

function UpdateTasks() {
    cbpEditTaskAction.PerformCallback("UpdateTasks");
}
//EDIT TASKS--------------------------------------------------------------------------

function cbpAddAttachEndCallback() {
    var panelActionStatus = $('#AddAttachActionVal').val();

    if (panelActionStatus === 'add_attach_success') {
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

function AddAttachments() {
    tokenUploadedFiles.ClearTokenCollection();
    popup_Attachments.Show();
}
function uploadComplete(s, e) {
    tokenUploadedFiles.AddToken(e.callbackData);
}
function saveAttachments() {
    cbpAddAttachments.PerformCallback("SaveAttachments");
}