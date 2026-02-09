function onBackClick() {
    var indexTab = (MainPageControl.GetActiveTab()).index;
    MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab - 1));
    location.reload();
}

function onDetailsClick(s, e) {
    if (e.buttonID == 'DETAILS') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REF_NO;PASSPORT_NO;APPLICANT;DOB;SEX;CITZ;APP_NAME', OnDetailsValues);
    }
}

function onDetailsClickVisaWaiver(s, e) {
    if (e.buttonID == 'DETAILS') {
        //var tmp1 = MainGrid.GetFocusedRowIndex();
        //if (tmp1 === 0) {
        //    s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REF_NO;PASSPORT_NO;APPLICANT;DOB;SEX;CITZ', OnDetailsValues);
        //}
        //else {
        //    lblPopupMessageHead.SetText("UNABLE TO CONTINUE");
        //    lblPopupMessage.SetText("Kindly select the first transaction to continue");
        //    popupMessage.Show();
        //}
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REF_NO;PASSPORT_NO;APPLICANT;DOB;SEX;CITZ;APP_NAME', OnDetailsValues);
    }
}

function OnDetailsValues(values) {

    hfEFormsDetails.Set("Id", values[0]);
    hfEFormsDetails.Set("ReferenceNo", values[1]);

    hfEFormsDetails.Set("PassportNo", values[2]);
    hfEFormsDetails.Set("Fullname", values[3]);

    var tmpDOB = values[4];
    var myNewDOBDate = new Date(tmpDOB);
    hfEFormsDetails.Set("DOB", myNewDOBDate.toLocaleDateString('en-GB'));

    var tmpG1 = values[5];
    var tmpG2 = "";
    if (tmpG1 === "M") tmpG2 = "MALE"; else if (tmpG1 === "F") tmpG2 = "FEMALE";

    hfEFormsDetails.Set("Gender", tmpG2);
    hfEFormsDetails.Set("Citz", values[6]);
    hfEFormsDetails.Set("AppName", values[7]);

    cbpGetDetails.PerformCallback();
}

function cbpGetDetailsEndCB() {
    var panelActionStatus = $('#cbPanelAction').val();
    if (panelActionStatus === '200') {
        populateEformDetails();
        var indexTab = (MainPageControl.GetActiveTab()).index;
        MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab + 1));
    }
    else if (panelActionStatus === '400') {
        lblPopupMessageHead.SetText("Oops, something went wrong.");
        lblPopupMessage.SetText("Error [D]. Call Administrator");
        popupMessage.Show();
    }
}

function populateEformDetails() {
    lblSelRefNo.SetText(hfEFormsDetails.Get("ReferenceNo"));
    lblSelPassportNo.SetText("Passport No.: " + hfEFormsDetails.Get("PassportNo"));
    lblSelFullname.SetText("Fullname: " + hfEFormsDetails.Get("Fullname"));
    lblSelDOB.SetText("DOB: " + hfEFormsDetails.Get("DOB"));
    lblSelGender.SetText("Gender: " + hfEFormsDetails.Get("Gender"));
    lblSelCitz.SetText("Citizenship: " + hfEFormsDetails.Get("Citz"));
}

function onSaving_Confirm() {
    var selAction = cmbApproveReject.GetText();
    var remarks = txtRemarks.GetText();
    //alert(selAction);
    //alert(remarks);
    lblPopupMessage.GetMainElement().style.color = 'Red';

    if (selAction === "") {
        lblPopupMessageHead.SetText("SELECT ACTION");
        lblPopupMessage.SetText("");
        popupMessage.Show();
    }
    else {
        if (remarks === "") {
            lblPopupMessageHead.SetText("INPUT REMARKS");
            lblPopupMessage.SetText("");
            popupMessage.Show();
        }
        else {
            txtConfirmPW.Focus();
            lblMsg.SetText("");
            popupPassword.Show();
        }
    }
}

function ComplianceAction_EndCallback() {
    var result = $("#hidComplianceActionEndCalllback").val();
    lblPopupMessage.GetMainElement().style.color = 'Green';
    if (result == "success") {
        popupPassword.Hide();
        lblPopupMessageHead.SetText("Action Successfully Saved");
        lblPopupMessage.SetText("APPROVED");
        popupMessage.Show();
        btnNextApplication.SetText("NEXT TRANSACTION");
    }
    else if (result == "success_nobicc") {
        popupPassword.Hide();
        lblPopupMessageHead.SetText("Action Successfully Saved");
        lblPopupMessage.SetText("APPROVED (NO BICC)");
        popupMessage.Show();
        btnNextApplication.SetText("NEXT TRANSACTION");
    }
    else if (result == "success_compliance") {
        popupPassword.Hide();
        lblPopupMessageHead.SetText("Action Successfully Saved");
        lblPopupMessage.SetText("FOR COMPLIANCE");
        popupMessage.Show();
        btnNextApplication.SetText("NEXT TRANSACTION");
    }
    else if (result == "success_disapproved") {
        popupPassword.Hide();
        lblPopupMessage.GetMainElement().style.color = 'Red';
        lblPopupMessageHead.SetText("Action Successfully Saved");
        lblPopupMessage.SetText("DISAPPROVED");
        popupMessage.Show();
        btnNextApplication.SetText("NEXT TRANSACTION");
    }
    else if (result == "failed") {
        popupPassword.Hide();
        lblPopupMessage.GetMainElement().style.color = 'Red';
        lblPopupMessageHead.SetText("Error on Saving");
        lblPopupMessage.SetText("Error. Call Administrator");
        popupMessage.Show();
    }
    else if (result == "input_remarks") {
        popupPassword.Hide();
        lblPopupMessage.GetMainElement().style.color = 'Red';
        lblPopupMessageHead.SetText("INPUT REMARKS");
        lblPopupMessage.SetText("");
        popupMessage.Show();
    }
}

function saveActionDetails() {
    $("#hidComplianceAction").val("saveVerificationDetails");
    cbpActions.PerformCallback();
}

function confirmPW() {
    $("#hidComplianceAction").val("saveVerificationDetails");
    cbpActions.PerformCallback();
}