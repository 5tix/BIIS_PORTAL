
function onDetailsClick(s, e) {
    if (e.buttonID == 'VIEW') {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;PROJECT_NAME;STATUS;PROJ_ID', OnGetDetailsValues);
    }
}
function OnGetDetailsValues(values) {
    $("#hidTaskID").val(values[0]);
    $("#hidProjName").val(values[1]);
    $("#hidTaskStatus").val(values[2]);
    $("#hidProjID").val(values[3]);
    cbpGetDetails.PerformCallback("LoadProjectDetails");
}


function cbpGetDetailsEndCallBack() {
    var panelActionStatus = $('#cbGetDetailsAction').val();
    if (panelActionStatus === '200') {
        var indexTab = (MainPageControl.GetActiveTab()).index;
        MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab + 1));
    }
}

