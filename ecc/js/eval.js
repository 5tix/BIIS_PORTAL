function onBackClick() {
    var indexTab = (MainPageControl.GetActiveTab()).index;
    MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab - 1));
    location.reload();
}

function onDetailsClick(s, e) {
    if (e.buttonID == 'DETAILS') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REF_NO;PROFILE_ID;SSRN', OnDetailsValues);
    }
}

function OnDetailsValues(values) {
    $("#hidSelApplicID").val(values[0]);
    $("#hidSelRefNo").val(values[1]);
    $("#hidSelArpsID").val(values[2]);
    $("#hidSelSSRN").val(values[3]);

    cbpGetDetails.PerformCallback("LoadARPSDetails");
}

function cbpGetDetailsEndCallBack() {
    var panelActionStatus = $('#cbGetDetailsAction').val();
    if (panelActionStatus === 'load_arps_details_success') {
        var indexTab = (MainPageControl.GetActiveTab()).index;
        if (indexTab === 0) {
            MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab + 1));
        }
    }
}

function onSelectLatestTravel(s, e) {
    if (e.buttonID == 'SELECT') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'TRAVEL_DATE', OnLatestTravelAssignValue);
    }
}

function OnLatestTravelAssignValue(values) {
    var str = values;
    var dt3 = new Date(str).toLocaleDateString();
    txtLatestTravelDate.SetDate(new Date(dt3));
}

function onRecordsTabClick(s, e) {
    //alert(e.tab.name);
    var strTabName = e.tab.name;
    if (strTabName === 'Payments') {
        cbpGetPaymentHistory.PerformCallback("getPayment_History");
    }
}

function SavePopupAction() {
    var panelActionStatus = $('#hidCbpAction').val();

    if (panelActionStatus === 'saveDeroAction') {
        cbpActions.PerformCallback("saveDeroAction");
    }
    else if (panelActionStatus === 'saveECCDetails') {
        cbpActions.PerformCallback("saveECCDetails");
    }
    else if (panelActionStatus === 'saveOPSDetails') {
        cbpActions.PerformCallback("saveOPSDetails");
    }
}

function actionsEndCallback() {
    var panelActionStatus = $('#actionCallback').val();

    PopupActions.Hide();
    lblMsgAction.GetMainElement().style.color = '#700000';

    if (panelActionStatus === 'action_saving_success_dero') {
        lblMsgAction.GetMainElement().style.color = '#194569';
        actionsTab.GetTab(0).SetEnabled(false);
        actionsTab.GetTab(1).SetEnabled(true); //step 2
        actionsTab.GetTab(2).SetEnabled(false);
    }
    else if (panelActionStatus === 'action_saving_success_clearance_required') {
        btnNextApplication.SetText("NEXT TRANSACTION");
    }
    else if (panelActionStatus === 'action_saving_success_ecc_details') {
        lblMsgAction.GetMainElement().style.color = '#194569';
        actionsTab.GetTab(0).SetEnabled(false);
        actionsTab.GetTab(1).SetEnabled(false); 
        actionsTab.GetTab(2).SetEnabled(true); //step 3
    }
    else if (panelActionStatus === 'ops_saving_success') {
        lblMsgAction.GetMainElement().style.color = '#194569';
        actionsTab.GetTab(0).SetEnabled(false);
        actionsTab.GetTab(1).SetEnabled(false);
        actionsTab.GetTab(2).SetEnabled(true); //step 4

        btnSubmitOPS.SetVisible(false);
        btnPrint.SetVisible(true);
        btnNextApplication.SetVisible(true);
        pnlSelOPSItems.SetVisible(false);

        var url = document.URL.split('?')[0];
        window.open(url + "?Print=true", "PrintingFrame");
        var frameElement = document.getElementById("FrameToPrint");
        frameElement.addEventListener("load", function (e) {
            if (frameElement.contentDocument.contentType !== "text/html")
                frameElement.contentWindow.print();
        });

    }
}

function saveDeroAction() {
    $("#hidCbpAction").val("saveDeroAction");
    PopupActions.SetHeaderText("STEP 1: Derogatory Action");
    lblPopupMessageHead.SetText("Confirm Saving Dero Action");
    lblPopupMessage.SetText("Are you sure you want to Save Dero Action to this application?");
    btnPopupActionSave.SetVisible(true);
    PopupActions.Show();
}

function saveECCDetails() {
    $("#hidCbpAction").val("saveECCDetails");
    PopupActions.SetHeaderText("STEP 2: Additional ECC Details");
    lblPopupMessageHead.SetText("Confirm Saving ECC Details");
    lblPopupMessage.SetText("Are you sure you want to Save Additional ECC Details to this application?");
    btnPopupActionSave.SetVisible(true);
    PopupActions.Show();
}

function saveOPSDetails() {
    $("#hidCbpAction").val("saveOPSDetails");
    PopupActions.SetHeaderText("STEP 3: Save OPS Details");
    lblPopupMessageHead.SetText("Confirm Saving OPS Details");
    lblPopupMessage.SetText("Are you sure you want to Save OPS Details?");
    btnPopupActionSave.SetVisible(true);
    PopupActions.Show();
}



function opsSelChanged() {
    selOPSSelectedItems.PerformCallback();
}
function endselitems(s, e) {
    selOPSCount1.SetText("Selected count: " + s.GetItemCount());
}
function printOPSDetails() {
    cbpActions.PerformCallback("printOPSDetails");
}