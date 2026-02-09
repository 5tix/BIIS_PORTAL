
//cbpGetDetails start
function onDetailsClick(s, e) {
    if (e.buttonID == 'DETAILS') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;APPTYPE_ID;APPTYPE;REF_NO;ICARD_NO;APB;OLTID', OnDetailsValues);
    }
}
function OnDetailsValues(values) {
    $("#hidArisRegIdId").val(values[0]);
    $("#hidAppTypeId").val(values[1]);
    $("#hidAppTypeName").val(values[2]);
    $("#hidRefNo").val(values[3]);
    $("#hidIcardNo").val(values[4]);
    $("#hidACRPaperBased").val(values[5]);
    $("#hidOLTransId").val(values[6]);

    cbpGetDetails.PerformCallback();
}
function cbpGetDetailsEndCB() {
    
    var panelActionStatus = $('#cbPanelAction').val();
    if (panelActionStatus === '200') {
        var indexTab = (MainPageControl.GetActiveTab()).index;
        MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab + 1));
        cbpGetPaymentLists.PerformCallback();
    }
    else if (panelActionStatus === '400') {
        //alert("Error");
        lblPopupMessageHead.SetText("Oops, something went wrong. ");
        lblPopupMessage.SetText("Error. Call Administrator");
        document.getElementById("lnkModAcrNo").style.visibility = "hidden";
        popupMessage.Show();
    }
    else if (panelActionStatus === '401') {
        //alert("Error");
        lblPopupMessageHead.SetText("Oops, something went wrong[1]. ");
        lblPopupMessage.SetText("Error. Call Administrator");
        document.getElementById("lnkModAcrNo").style.visibility = "hidden";
        popupMessage.Show();
    }
    else if (panelActionStatus === '404') {
        //alert("Icard No. does not exist...");
        lblPopupMessageHead.SetText("Failed to retrieve data for this application!");
        lblPopupMessage.SetText("ACR ICard Number does not exist!");
        document.getElementById("lnkModAcrNo").style.visibility = "visible";
        popupMessage.Show();
    }
}
function onBackClick() {
    var indexTab = (MainPageControl.GetActiveTab()).index;
    MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab - 1));
    //MainGrid.Refresh();
    location.reload();
}

//cbpGetDetails end

//POPUPS
function onSavingOPS_Confirm() {
    popupConfirmSavingOPS.Show();
}
function popupMsg() {
    //popupMessage.SetText("PRESS OK TO CONFIRM");
}

function OnPopUp_ACRInfo_CLick() {
    $("#hidPopupAction").val("ACRInfo");
    cbpPopupAction.PerformCallback("ACRInfo");
}

function OnPopUp_OnlineApp_CLick() {
    $("#hidPopupAction").val("OnlineApp");
    cbpPopupAction.PerformCallback("OnlineApp");
}

function OnPopUp_ARPaymentUpdate_CLick() {
    $("#hidPopupAction").val("UpdatePayment");
    cbpPopupAction.PerformCallback("UpdatePayment");
}

function OnPopUp_ARPaymentVerification_CLick(){
    $("#hidPopupAction").val("PaymentVerification");
    cbpPopupAction.PerformCallback("PaymentVerification");
}

function cbpPopup_EndCallback() {

    var popupAction = $('#hidPopupAction').val();
    if (popupAction === 'ACRInfo') {
        PopupACRInfo.Show();
    }
    else if (popupAction === 'OnlineApp') {
        PopupOnlineApp.Show();
    }
    else if (popupAction === 'UpdatePayment') {
        PopupUpdatePayment.Show();
    }
    else if (popupAction === 'FinishedPaymentUpdate') {
        //cbpGetDetails.PerformCallback("FinishedPaymentUpdate");
        cbpGetPaymentLists.PerformCallback();
    }
    else if (popupAction === 'PaymentVerification') {
        PopupPaymentVerification.Show();
    }

}

function onprSearchBy_CMBChange() {
    $("#hidPopupAction").val("searchbySelChange");
    cbpPopupAction.PerformCallback("searchbySelChange");
}

function prStartSearch() {
    $("#hidPopupAction").val("prStartSearch");
    cbpPopupAction.PerformCallback("prStartSearch");
}

//END POPUP

//START update ar payment
function updateARPayment() {
    cbpPopupAction.PerformCallback("save_update_ar_payments");
}

function addARYear_UP() {
    cbpPopupAction.PerformCallback("AddARYear");
}
//END update ar payment

//start assessment
function onOPS_CMBChange() {
    $("#hidAssessmentAction").val("cmbOPSSelectionChange");
    cbpAssessmentAction.PerformCallback();
}
function addARYear() {
    $("#hidAssessmentAction").val("addARYear");
    cbpAssessmentAction.PerformCallback();
}
function addARF() {
    $("#hidAssessmentAction").val("addARF");
    cbpAssessmentAction.PerformCallback();
}
function resetARF() {
    $("#hidAssessmentAction").val("resetARF");
    cbpAssessmentAction.PerformCallback();
}
function editARF() {
    if (txtAddedARQty.GetText() != "0" && txtAddedARFineQty.GetText() != "0") {
        txtAddedARQty.SetReadOnly(false);
        txtAddedARFineQty.SetReadOnly(false);
    }
    else {
        txtAddedARQty.SetReadOnly(true);
        txtAddedARFineQty.SetReadOnly(true);
    }
}

function saveOPSDetails() {
    $("#hidAssessmentAction").val("saveOPSDetails");
    cbpAssessmentAction.PerformCallback();
}
function AssessmentAction_EndCallback() {
    
    var result = $("#hidAssessmentActionEndCalllback").val();
    //alert(result);
    if (result == "success") {

        let ApplicationID = $('#hidApplicId').val();
        let url_string = "./reports/PrintDocumentOPS.aspx";
        let urlParams = url_string + "?ApplicID=" + ApplicationID;
        document.getElementById("FrameToPrint").src = urlParams;

        lblMsg.GetMainElement().style.color = 'Green';
        popupConfirmSavingOPS.Hide();
        btnNextApplication.SetText("NEXT TRANSACTION");
    }
    else if (result == "failed") {
        lblMsg.GetMainElement().style.color = 'Red';
        popupConfirmSavingOPS.Hide();
    }
    else if (result == "success1") {
        lblMsg.GetMainElement().style.color = 'Green';
        popupConfirmSavingOPS.Hide();
        btnNextApplication.SetText("NEXT TRANSACTION");
    }
    else if (result == "payment_exist") {
        lblMsg.GetMainElement().style.color = 'Red';
        popupConfirmSavingOPS.Hide();
    }
    else if (result == "initiate_camera") {
        popupCapturePhoto.Show();
        $("#hidAssessmentActionEndCalllback").val("");
        document.getElementById("camCaptured").innerHTML = "";
        Reset();
    }
    else if (result == "capturing_required") {
        lblMsg.GetMainElement().style.color = 'Red';
        popupConfirmSavingOPS.Hide();

        AddTakePhotoClick();
    }
}

function printOPSDetails() {
    $("#hidAssessmentAction").val("printOPSDetails");
    cbpAssessmentAction.PerformCallback();
}


//end assessment


