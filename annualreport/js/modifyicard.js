
function onDetailsClick(s, e) {
    if (e.buttonID == 'MODIFYACR') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;APPTYPE_ID;APPTYPE;REF_NO;ICARD_NO;APB', OnDetailsValues);
    }
    else if (e.buttonID == 'MODIFYPB') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;APPTYPE_ID;APPTYPE;REF_NO;ICARD_NO;APB', OnDetailsValuesPB);
    }
}

function OnDetailsValues(values) {
    $("#hidArisRegIdId").val(values[0]);
    $("#hidAppTypeId").val(values[1]);
    $("#hidAppTypeName").val(values[2]);
    $("#hidRefNo").val(values[3]);
    $("#hidIcardNo").val(values[4]);
    $("#hidACRPaperBased").val(values[5]);
    txtOldNum.SetText(values[4]);
    popup_modify_acr.Show();
}
function OnDetailsValuesPB(values) {
    $("#hidArisRegIdId").val(values[0]);
    $("#hidAppTypeId").val(values[1]);
    $("#hidAppTypeName").val(values[2]);
    $("#hidRefNo").val(values[3]);
    $("#hidIcardNo").val(values[4]);
    $("#hidACRPaperBased").val(values[5]);

    var tempPBVal = values[5];
    var tempVal;

    if (tempPBVal == '0') {
        tempVal = "NO";
    }
    else {
        tempVal = "YES";
    }

    txtOldPBValue.SetText(tempVal);
    popup_modify_pb.Show();
}

function saveNewACR() {
    cbpAction.PerformCallback("UpdateValue");
}

function saveNewPB() {
    cbpAction.PerformCallback("UpdatePB");
}

function cbpActionEndCB() {

}