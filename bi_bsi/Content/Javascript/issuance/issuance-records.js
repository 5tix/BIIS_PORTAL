let ApplicationID = null;
let ApplicationReferenceNo = null;
let ServiceID = null;
function onDetailsClick(s, e) {
    if (e.buttonID == 'DETAILS')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REFERENCE_NO', OnDetailsValues);
}

function OnDetailsValues(values) {
    ApplicationID = values[0];
    ApplicationReferenceNo = values[1];
    ServiceID = values[2];

    var indexTab = (ApprovalPageControl.GetActiveTab()).index;
    ApprovalPageControl.SetActiveTab(ApprovalPageControl.GetTab(indexTab + 1));


    console.log(values);
}

function onComplianceClick(s,e) {

}
function onBackClick() {
    var indexTab = (ApprovalPageControl.GetActiveTab()).index;
    ApprovalPageControl.SetActiveTab(ApprovalPageControl.GetTab(indexTab - 1));
}