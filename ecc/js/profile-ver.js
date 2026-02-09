function onBackClick() {
    var indexTab = (MainPageControl.GetActiveTab()).index;
    MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab - 1));
    location.reload();
}

function onDetailsClick(s, e) {
    if (e.buttonID == 'DETAILS') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'TRANSACTION_ID;REFERENCE_NO;ARPS_ID;SSRN_NO;APPLICANT_PROFILE_ID;SERVICE_NAME;SERVICE_CODE', OnDetailsValues);
    }
}

function OnDetailsValues(values) {
    $("#hidSelOLTransID").val(values[0]);
    $("#hidSelRefNo").val(values[1]);
    $("#hidSelArpsID").val(values[2]);
    $("#hidSelSSRN").val(values[3]);
    $("#hidSelOLProfileId").val(values[4]);
    $("#hidSelServiceName").val(values[5]);
    $("#hidSelServiceCode").val(values[6]);

    cbpGetDetails.PerformCallback("LoadRegistrationDetails");
}

function cbpGetDetailsEndCallBack() {
    var panelActionStatus = $('#cbGetDetailsAction').val();
    if (panelActionStatus === 'load_reg_details_success') {
        var indexTab = (MainPageControl.GetActiveTab()).index;
        if (indexTab === 0) {
            MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab + 1));
        }
    }
    else if (panelActionStatus === 'load_reg_details_success_ssrn') {
        var indexTab = (MainPageControl.GetActiveTab()).index;
        if (indexTab === 0) MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab + 1));
        pnlRemarks.SetVisible(true);
        lblMsg.GetMainElement().style.color = '#194569';
        lblMsg.SetText("ARPS ALREADY VERIFIED");
    }
    else if (panelActionStatus === 'load_reg_details_success_failed_arps') {
        var indexTab = (MainPageControl.GetActiveTab()).index;
        if (indexTab === 0) MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab + 1));
        pnlRemarks.SetVisible(true);
        //lblMsg.GetMainElement().style.color = '#194569';
        lblMsg.SetText("ERROR LOADING ARPS");
    }
    else if (panelActionStatus === 'load_reg_details_error') {
        PopupActions.SetHeaderText("System Error");
        lblPopupMessageHead.SetText("Error. Call Administrator");
        lblPopupMessage.SetText("Oops, something went wrong. ");
        btnPopupActionSave.SetVisible(false);
        PopupActions.Show();
    }
    else if (panelActionStatus === 'reload_reg_details_success') {
        pnlRemarks.SetVisible(true);
        //btnStartApplication.SetVisible(true);
        lblMsg.GetMainElement().style.color = 'Green';
        lblMsg.SetText("ARPS SUCCESSFULLY VERIFIED");
    }
}

function cbpActionEndCallback() {
    var actionParam = $('#hidcbpAction').val();
    if (actionParam === 'save_selected_arps_to_profile_success') {

        var tempSelARPSId = $('#hidSelArpsID').val();
        //alert(tempSelARPSId);
        if (tempSelARPSId === '') {
            var tempSavedARPSId = $('#hidARPS_ID').val();
            //alert(tempSavedARPSId);
            $("#hidSelArpsID").val(tempSavedARPSId);
        }

        PopupActions.Hide();
        cbpGetDetails.PerformCallback("ReLoadRegistrationDetails");
    }
    else if (actionParam === 'save_selected_arps_to_profile_error') {
        PopupActions.Hide();
        pnlRemarks.SetVisible(false);
        //btnStartApplication.SetVisible(false);
        lblMsg.SetText("ERROR ON ARPS VERIFICATION");
        lblMsg.GetMainElement().style.color = 'Red';
    }
    else if (actionParam === 'save_new_ecc_success') {
        PopupActions.Hide();
        lblMsg.SetText("SAVING NEW ECC TRANSACTION SUCCESS");
        lblMsg.GetMainElement().style.color = '#194569';
        btnNextApplication.SetText("NEXT TRANSACTION");
    }
    else if (actionParam === 'save_new_ecc_error') {
        PopupActions.Hide();
        lblMsg.SetText("ERROR ON SAVING NEW ECC TRANSACTION");
        lblMsg.GetMainElement().style.color = 'Red';
    }
    else if (actionParam === 'save_new_ecc_error_guardian') {
        PopupActions.Hide();
        pnlRemarks.SetVisible(true);
        lblMsg.SetText("GUARDIAN SSRN REQUIRED");
        lblMsg.GetMainElement().style.color = 'Red';
    }
}


function SavePopupAction() {
    var actionParam = $('#hidcbpAction').val();
    if (actionParam === 'save_selected_arps_to_profile') {
        cbpAction.PerformCallback('save_selected_arps_to_profile');
    }
    else if (actionParam === 'start_new_app') {
        cbpAction.PerformCallback('start_new_app');
    }
}


function gridARPSAction(s, e) {
    if (e.buttonID == 'VERIFY') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'Id;SSRN', selectedARPSValue);
        $("#hidcbpAction").val("save_selected_arps_to_profile");
        PopupActions.SetHeaderText("Confirm ARPS Profile");
        lblPopupMessageHead.SetText("Confirm ARPS to this Profile");
        lblPopupMessage.SetText("Are you sure you want to confirm this ARPS record to this profile?");
        btnPopupActionSave.SetVisible(true);
        PopupActions.Show();
    }
   
}

function selectedARPSValue(a) {
    $("#hidARPS_ID").val(a[0]);
    $("#hidARPS_SSRN").val(a[1]);
}

function start_new_app() {
    $("#hidcbpAction").val("start_new_app");
    PopupActions.SetHeaderText("Start New Transaction");
    lblPopupMessageHead.SetText("Start New ECC Transaction");
    lblPopupMessage.SetText("Are you sure you want to START new ECC transaction?");
    btnPopupActionSave.SetVisible(true);
    PopupActions.Show();
}

function showGuardianPage() {
    var tempSelSSRN = $('#hidSelSSRN').val();

    if (tempSelSSRN === '') {
        PopupActions.SetHeaderText("System Message");
        lblPopupMessageHead.SetText("Applicants SSRN Verification");
        lblPopupMessage.SetText("Please Choose and Verify Applicants SSRN First. ");
        btnPopupActionSave.SetVisible(false);
        PopupActions.Show();
    }
    else {
        PopupAddGuardian.Show();
    }
}

function cbpPopupAddGuardian_EndCallback() {

}

function searchGuardian() {
    cbpPopupAddGuardian.PerformCallback("SearchGuardianARPS");
}

function gridARPSAction_Guardian(s, e) {
    if (e.buttonID == 'SELECT') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'Id;SSRN', selectedARPSValue_Guardian);
    }

}
function selectedARPSValue_Guardian(a) {
    $("#hidGuardianARPSId").val(a[0]);
    $("#hidGuardianSSRN").val(a[1]);

    txtSelGuardian_ARPS_ID.SetText(a[0]);
    txtSelGuardian_ARPS_SSRN.SetText(a[1]);
}

function saveGuardianRelation() {
    //var tmpRel = $('#txtSelGuardian_Relation').val();
    var tmpRel = txtSelGuardian_Relation.GetValue();
    //alert(tmpRel);
    $("#hidGuardianRelation").val(tmpRel);
    lblMsg.SetText("GUARDIAN SSRN ADDED");
    lblMsg.GetMainElement().style.color = '#194569';
    lblGuardianSSRN.SetText($('#hidGuardianSSRN').val());
    PopupAddGuardian.Hide();
}