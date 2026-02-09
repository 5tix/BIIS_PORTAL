// Step 1 : validate client side
function onClickConfirmPassword(s, e) {
    var isValid = ASPxClientEdit.ValidateGroup(s.validationGroup)
    if (isValid) {
        cbPopupPassword.PerformCallback();
    }
}

// Step 2: api validation
function onCallbackCompletePassword(s, e) {
    if (e.result == "true") {
        //NOTE: Implement this function in your own webpage
        onSuccessConfirmPassword(s, e);
    }
    else {
        passwordErrMsg.SetText(e.result);
    }
}

function onPasswordChanged() {
    passwordErrMsg.SetText("");
}

function onPopupClose() {
    passwordErrMsg.SetText("");
    txtConfirmPW.Clear();
    popupPassword.Hide();
}