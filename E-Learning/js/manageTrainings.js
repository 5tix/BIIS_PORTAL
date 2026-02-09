function onActionsTabClick(s, e) {
    //alert(e.tab.name);
    var strTabName = e.tab.name;
    if (strTabName === 'tabAction_Modules') {
        ClearModuleFields();
    }
}

function SGSIC() {
    //var x = addcmbSG.SelectedIndex;
    var index = addcmbSG.GetSelectedIndex();
    //alert(index);
    //alert(addcmbSG.GetText());

    if (index === 0) {
        addtxtSGfrom.SetEnabled(false);
        addtxtSGto.SetEnabled(false);
        addtxtSGfrom.SetText(0);
        addtxtSGto.SetText(0);
    }
    else if (index === 1 || index === 2 || index === 3) {
        addtxtSGfrom.SetEnabled(true);
        addtxtSGto.SetEnabled(false);
        addtxtSGto.SetText(0);
    }
    else if (index === 4) {
        addtxtSGfrom.SetEnabled(true);
        addtxtSGto.SetEnabled(true);
    }
}


function onBackClick() {
    var indexTab = (MainPageControl.GetActiveTab()).index;

    if (indexTab === 1) {
        MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab - 1));
    }
    //else if (indexTab === 2) {
    //    MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab - 2));
    //}
    //MainGrid.Refresh();
    //cbpAction.PerformCallback("SessionFlush");
    location.reload();
}

function toolbarMainGridClick(s, e) {
    if (e.item.name == "CreateNewTraining") {
        var indexTab = (MainPageControl.GetActiveTab()).index;
        MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab + 1));
        btnSaveTrainingInfo.SetVisible(true);
        btnUpdateTrainingInfo.SetVisible(false);

        lblHeadName.SetText("CREATE NEW TRAINING");

    }
}

function onDetailsClick(s, e) {
    if (e.buttonID == 'EDIT') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'TRAINING_ID;TRAINING_NAME', OnDetailsValues);
    }
}

function OnDetailsValues(values) {
    $("#hidTrainingID").val(values[0]);
    $("#hidTrainingName").val(values[1]);
    //$("#hidTrainingStatus").val(values[2]);

    cbpGetDetails.PerformCallback("loadTrainingDetails");
}

function onDetailsClickModule(s, e) {
    if (e.buttonID == 'SELECT_MOD') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'MODULE_ID;MODULE_NAME;MODULE_DESC;START_DATE;END_DATE;START_TIME;END_TIME;LECTURER_NAME;LECTURER_AFFILIATION', OnDetailsValuesModule);
        
    }
}
function OnDetailsValuesModule(values) {
    $("#hidSelModuleId").val(values[0]);

    modName.SetText(values[1]);
    modDesc.SetText(values[2]);

    if (values[3] === null) {
        modStartDate.SetText("");
    }
    else {
        var sdate = new Date(values[3]);
        modStartDate.SetDate(sdate);
    }

    if (values[4] === null) {
        
        modEndDate.SetText("");
        
    }
    else {
        var edate = new Date(values[4]);
        modEndDate.SetDate(edate);
    }

    if (values[5] === null) {
        ////var today = new Date();
        ////today.setHours(0, 0, 0, 0);
        ////alert(today);
        modStartTime.SetDate(sTime);
    }
    else {
        var sTime = new Date(values[5]);
        modStartTime.SetDate(sTime);
    }

    if (values[6] === null) {
        ////var today = new Date();
        ////today.setHours(0, 0, 0, 0);
        modEndTime.SetDate(eTime);
    }
    else {
        var eTime = new Date(values[6]);
        modEndTime.SetDate(eTime);
    }

    modLecturerName.SetText(values[7]);
    modLecturerAffiliation.SetText(values[8]);

    hfModModule.Set("MODULE_NAME", values[1]);
    hfModModule.Set("MODULE_DESC", values[2]);
    hfModModule.Set("START_DATE", values[3]);
    hfModModule.Set("END_DATE", values[4]);
    hfModModule.Set("START_TIME", values[5]);
    hfModModule.Set("END_TIME", values[6]);
    hfModModule.Set("LECTURER_NAME", values[7]);
    hfModModule.Set("LECTURER_AFFILIATION", values[8]);

    btnSaveModuleDet.SetVisible(false);
    btnUpdateModuleDet.SetVisible(true);
    btnClearModuleFields.SetVisible(true);
    //$("#hidCbpAction").val("FillModuleFields");
}


function ClearModuleFields() {
    btnSaveModuleDet.SetVisible(true);
    btnUpdateModuleDet.SetVisible(false);
    btnClearModuleFields.SetVisible(false);
    cbpActions.PerformCallback("clearModFields");
}


function cbpGetDetailsEndCallBack() {
    var panelActionStatus = $('#cbGetDetailsAction').val();
    if (panelActionStatus === 'load_training_details_success') {
        btnSaveTrainingInfo.SetVisible(false);
        btnUpdateTrainingInfo.SetVisible(true);
        actionsTab.GetTab(0).SetEnabled(true);
        actionsTab.GetTab(1).SetEnabled(true); //modules
        actionsTab.GetTab(2).SetEnabled(true); //attachment
        actionsTab.GetTab(3).SetEnabled(true); //batch
        actionsTab.GetTab(4).SetEnabled(true); //participants
        var indexTab = (MainPageControl.GetActiveTab()).index;
        if (indexTab === 0) {
            MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab + 1));
        }
    }
}




function uploadComplete(s, e) {
    //tokenUploadedFiles.ClearTokenCollection();
    tokenUploadedFiles.AddToken(e.callbackData);
}

function SaveNewTrainingInfo() {
    $("#hidCbpAction").val("SaveNewTraining");
    PopupActions.SetHeaderText("Save");
    lblPopupMessageHead.SetText("Save New Training Details");
    lblPopupMessage.SetText("Are you sure you want to submit new training details?");
    btnPopupActionSave.SetVisible(true);
    PopupActions.Show();
}

function UpdateTrainingInfo() {
    $("#hidCbpAction").val("ModifyTrainingDetails");
    PopupActions.SetHeaderText("Update");
    lblPopupMessageHead.SetText("Update Training Details");
    lblPopupMessage.SetText("Are you sure you want to update training details?");
    btnPopupActionSave.SetVisible(true);
    PopupActions.Show();
}


function SaveNewModuleDet() {
    $("#hidCbpAction").val("SaveNewModuleDet");
    PopupActions.SetHeaderText("Save");
    lblPopupMessageHead.SetText("Save New Module Details");
    lblPopupMessage.SetText("Are you sure you want to submit new module details?");
    btnPopupActionSave.SetVisible(true);
    PopupActions.Show();
}

function UpdateModuleDet() {
    $("#hidCbpAction").val("UpdateModuleDet");
    PopupActions.SetHeaderText("Update");
    lblPopupMessageHead.SetText("Update Module Details");
    lblPopupMessage.SetText("Are you sure you want to update module details?");
    btnPopupActionSave.SetVisible(true);
    PopupActions.Show();
}

function SaveNewAttachments() {
    $("#hidCbpAction").val("SaveNewAttachments");
    PopupActions.SetHeaderText("Save");
    lblPopupMessageHead.SetText("Save New Attachments");
    lblPopupMessage.SetText("Are you sure you want to submit new attachments?");
    btnPopupActionSave.SetVisible(true);
    PopupActions.Show();
}

function SaveNewParticipants() {
    $("#hidCbpAction").val("SaveNewParticipants");
    PopupActions.SetHeaderText("Save");
    lblPopupMessageHead.SetText("Save New Participants");
    lblPopupMessage.SetText("Are you sure you want to submit new Participants?");
    btnPopupActionSave.SetVisible(true);
    PopupActions.Show();
}

//function SaveNewBatch() {
//    $("#hidCbpAction").val("SaveNewBatch");
//    PopupActions.SetHeaderText("Save");
//    lblPopupMessageHead.SetText("Save New Batch Details");
//    lblPopupMessage.SetText("Are you sure you want to submit new batch details?");
//    btnPopupActionSave.SetVisible(true);
//    PopupActions.Show();
//}


function OnAttachCustomBtnClick(s, e) {
    var rowVisibleIndex = e.visibleIndex;
    var rowKeyValue = s.GetRowKey(rowVisibleIndex);
    //alert('Row key value: ' + rowKeyValue);
    if (e.buttonID == 'cbDownload') {
        window.open('dl-attach.aspx?ID=' + rowKeyValue + '&Action=Download', '_parent');
    }
    else if (e.buttonID == 'cbDelete') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;ATTACHMENT_NAME', OnAttachDetailsValues);
    }
}

function OnAttachDetailsValues(values) {
    //alert(values[0]);
    //alert(values[1]);
    $("#hidSelRemoveAttachId").val(values[0]);
    $("#hidSelRemoveAttachFilename").val(values[1]);

    $("#hidCbpAction").val("RemoveAttachment");
    PopupActions.SetHeaderText("Remove");
    lblPopupMessageHead.SetText("Remove Attachment");
    lblPopupMessage.SetText("Are you sure you want to remove this document?");
    btnPopupActionSave.SetVisible(true);
    PopupActions.Show();
}


function SavePopupAction() {
    var panelActionStatus = $('#hidCbpAction').val();

    if (panelActionStatus === 'SaveNewTraining') {
        cbpActions.PerformCallback("SaveNewTraining");
    }
    else if (panelActionStatus === 'ModifyTrainingDetails') {
        cbpActions.PerformCallback("ModifyTrainingDetails");
    }
    else if (panelActionStatus === 'SaveNewModuleDet') {
        cbpActions.PerformCallback("SaveNewModuleDet");
    }
    else if (panelActionStatus === 'UpdateModuleDet') {
        cbpActions.PerformCallback("UpdateModuleDet");
    }
    else if (panelActionStatus === 'SaveNewAttachments') {
        cbpActions.PerformCallback("SaveNewAttachments");
    }
    else if (panelActionStatus === 'RemoveAttachment') {
        cbpActions.PerformCallback("RemoveAttachment");
    }
    else if (panelActionStatus === 'SaveNewParticipants') {
        cbpActions.PerformCallback("SaveNewParticipants");
    }
    else if (panelActionStatus === 'RemoveParticipant') {
        cbpActions.PerformCallback("RemoveParticipant");
    }
}

function actionsEndCallback() {
    var panelActionStatus = $('#actionCallback').val();

    //alert(panelActionStatus);
    PopupActions.Hide();
    lblMsgAction.GetMainElement().style.color = '#700000';
    actionTab_Open();
    btnSaveTrainingInfo.SetVisible(false);
    btnUpdateTrainingInfo.SetVisible(true);
    if (panelActionStatus === 'training_save_success') {
        var tName = $('#hidTrainingName').val();
        lblHeadName.SetText(tName);
        //btnSaveTrainingInfo.SetVisible(false);
        //btnUpdateTrainingInfo.SetVisible(true);
    }
    else if (panelActionStatus === 'training_save_error' || panelActionStatus === 'training_save_required') {
        btnSaveTrainingInfo.SetVisible(true);
        btnUpdateTrainingInfo.SetVisible(false);
        SGSIC();
        actionTab_Close();
        actionsTab.SetActiveTab(actionsTab.GetTab(0));
    }
    else if (panelActionStatus === 'training_update_success' || panelActionStatus === 'training_update_error' || panelActionStatus === 'training_update_required') {
        SGSIC();
        actionTab_Open();
        actionsTab.SetActiveTab(actionsTab.GetTab(0));
    }
    else if (panelActionStatus === 'module_save_success' || panelActionStatus === 'module_clear_success') {
        actionsTab.SetActiveTab(actionsTab.GetTab(1));
    }
    else if (panelActionStatus === 'module_update_success') {
        btnSaveModuleDet.SetVisible(false);
        btnUpdateModuleDet.SetVisible(true);
        btnClearModuleFields.SetVisible(true);
        actionsTab.SetActiveTab(actionsTab.GetTab(1));
    }
    else if (panelActionStatus === 'attach_save_success') {
        tokenUploadedFiles.ClearTokenCollection();
        actionsTab.SetActiveTab(actionsTab.GetTab(3));
    }
    else if (panelActionStatus === 'attach_save_required' || panelActionStatus === 'attach_delete_success') {
        actionsTab.SetActiveTab(actionsTab.GetTab(3));
    }
    else if (panelActionStatus === 'participants_save_success') {
        tokenAddParticipants.ClearTokenCollection();
        actionsTab.SetActiveTab(actionsTab.GetTab(4));
    }
    else if (panelActionStatus === 'participants_save_required' || panelActionStatus === 'participants_save_error') {
        actionsTab.SetActiveTab(actionsTab.GetTab(4));
    }
    else if (panelActionStatus === 'participant_remove_success' || panelActionStatus === 'participant_remove_error') {
        actionsTab.SetActiveTab(actionsTab.GetTab(4));
    }
}

function actionTab_Open() {
    lblMsgAction.GetMainElement().style.color = '#194569';
    actionsTab.GetTab(0).SetEnabled(true);
    actionsTab.GetTab(1).SetEnabled(true); //modules
    actionsTab.GetTab(2).SetEnabled(true); //attachment
    actionsTab.GetTab(3).SetEnabled(true); //batch
    actionsTab.GetTab(4).SetEnabled(true); //participants
}

function actionTab_Close() {
    lblMsgAction.GetMainElement().style.color = '#194569';
    actionsTab.GetTab(0).SetEnabled(true);
    actionsTab.GetTab(1).SetEnabled(false); //modules
    actionsTab.GetTab(2).SetEnabled(false); //attachment
    actionsTab.GetTab(3).SetEnabled(false); //batch
    actionsTab.GetTab(4).SetEnabled(false); //participants
}



function OnParticipantsCustomBtnClick(s, e) {
    if (e.buttonID == 'cbRemoveParticipant') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;USER_ID;PARTICIPANT_NAME', OnTaskOwnersDetailsValues);
    }
}
function OnTaskOwnersDetailsValues(values) {
    $("#hidSelParticipantId").val(values[0]);
    $("#hidSelParticipantUserId").val(values[1]);
    $("#hidSelParticipantName").val(values[2]);

    $("#hidCbpAction").val("RemoveParticipant");
    PopupActions.SetHeaderText("Remove");
    lblPopupMessageHead.SetText("Remove Participant");
    lblPopupMessage.SetText("Are you sure you want to remove this participant?");
    btnPopupActionSave.SetVisible(true);
    PopupActions.Show();
}