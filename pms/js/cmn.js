function PopupSystemMsg_Show(y, z) {
    //if (x != '') {
    //    PopupSystemMsg.SetHeaderText(x);
    //}
    lblMessageHead.SetText(y);
    lblMessageBody.SetText(z);
    PopupSystemMsg.Show();
}

function PopupAction_Show(iRemarksBox, x, y, z) {
    if (x != '') {
        PopupActions.SetHeaderText(x);
    }
    lblPopupMessageHead.SetText(y);
    lblPopupMessage.SetText(z);

    if (iRemarksBox === '1') pnlPopupRemarks.SetVisible(true);
    else pnlPopupRemarks.SetVisible(false);
    lblMsgPopupAction.SetText("");
    txtPopupRemarks.SetText("");
    PopupActions.Show();
}

function onBackClick() {
    var indexTab = (MainPageControl.GetActiveTab()).index;
    MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab - 1));
    location.reload();
}