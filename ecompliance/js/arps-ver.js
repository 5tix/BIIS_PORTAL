function onDetailsClick(s, e) {
    if (e.buttonID == 'DETAILS') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REF_NO;SSRN;APP_NAME;APPTYPE_ID', OnDetailsValues);
    }
}

function OnDetailsValues(values) {

    hidDetails.Set("Id", values[0]);
    hidDetails.Set("RefNo", values[1]);
    hidDetails.Set("SSRN", values[2]);
    hidDetails.Set("AppName", values[3]);
    hidDetails.Set("AppCode", values[4]);

    cbpGetDetails.PerformCallback("LoadRegistrationDetails");
}

function onBackClick() {
    var indexTab = (MainPageControl.GetActiveTab()).index;
    MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab - 1));
    location.reload();
}

function cbpGetDetailsEndCB() {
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
        //pnlRemarks.SetVisible(true);
        lblMsg.GetMainElement().style.color = '#194569';
        lblMsg.SetText("ARPS ALREADY VERIFIED");
    }
    else if (panelActionStatus === 'load_reg_details_success_failed_arps') {
        var indexTab = (MainPageControl.GetActiveTab()).index;
        if (indexTab === 0) MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab + 1));
        //pnlRemarks.SetVisible(false);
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
        //pnlRemarks.SetVisible(true);
        //btnStartApplication.SetVisible(true);
        lblMsg.GetMainElement().style.color = 'Green';
        lblMsg.SetText("ARPS SUCCESSFULLY VERIFIED");
    }
}

function gridARPSAction(s, e) {
    if (e.buttonID == 'VERIFY') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'Id;SSRN', selectedARPSValue);
        $("#hidcbpAction").val("save_selected_arps_to_profile");
        PopupActions.SetHeaderText("Confirm ARPS Profile");
        lblPopupMessageHead.SetText("Confirm ARPS to this Application");
        lblPopupMessage.SetText("Are you sure you want to confirm this ARPS record to this Application?");
        btnPopupActionSave.SetVisible(true);
        PopupActions.Show();
    }
}

function selectedARPSValue(a) {
    hidSelARPS.Set("Id", a[0]);
    hidSelARPS.Set("SSRN", a[1]);
}

function start_new_app() {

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

function cbpActionEndCallback() {
    var actionParam = $('#hidcbpAction').val();
    if (actionParam === 'save_selected_arps_to_profile_success') {
        var tempSelARPSId = hidDetails.Get("SSRN");
        //alert(tempSelARPSId);
        if (tempSelARPSId === '') {
            var tempSavedARPSId = hidSelARPS.Get("SSRN");
            //alert(tempSavedARPSId);
            hidDetails.Set("SSRN", tempSavedARPSId);
        }
        btnNextApplication.SetText("NEXT TRANSACTION");
        PopupActions.Hide();
        cbpGetDetails.PerformCallback("ReLoadRegistrationDetails");
    }
    else if (actionParam === 'save_selected_arps_to_profile_error') {
        PopupActions.Hide();
        //pnlRemarks.SetVisible(false);
        //btnStartApplication.SetVisible(false);
        lblMsg.SetText("ERROR ON ARPS VERIFICATION");
        lblMsg.GetMainElement().style.color = 'Red';
    }
}
