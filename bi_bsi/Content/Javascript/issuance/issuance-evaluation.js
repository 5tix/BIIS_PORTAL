let ApplicationID = null;
let ServiceID = null;
let ReferenceNo = null;
let SignificatAction = null;
let ApplicationAction = null;
let RecordsID = null;

function onApplicationInformationEndCallback(s, e) {
    LoadingPanel.Hide();
}
function onCallbackComplete(s, e) {

}
function onCallbackBegin(s, e) {

}
function onDetailsClick(s, e) {
    if (e.buttonID == 'DETAILS')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REFERENCE_NO;SERVICE_ID;SIG_ACTION', OnDetailsValues);
}
function OnDetailsValues(values) {
    var indexTab = (ApprovalPageControl.GetActiveTab()).index;
    ApprovalPageControl.SetActiveTab(ApprovalPageControl.GetTab(indexTab + 1));
    ApplicationID = values[0];
    ServiceID = values[2];
    TimeLockPopup.Show();
}
function onBackClick() {
    MainGrid.Refresh();
    var indexTab = (ApprovalPageControl.GetActiveTab()).index;
    ApprovalPageControl.SetActiveTab(ApprovalPageControl.GetTab(indexTab - 1));
    var indexTab = (PrincipalInformationControl.GetActiveTab()).index;
    if (indexTab != 0)
        PrincipalInformationControl.SetActiveTab(PrincipalInformationControl.GetTab(indexTab - 1));
}
function onTimelockInformationEnd() {

}

function onTimeLockEndCallback() {
    TimeLockPopup.Hide();
    LoadingPanel.SetText('Redirecting.....');
    ApplicationInformationCallback.PerformCallback(ApplicationID);
}
function TimeLockPopupEvent() {

}
function TimeLockPopupClose() {
    var indexTab = (ApprovalPageControl.GetActiveTab()).index;
    ApprovalPageControl.SetActiveTab(ApprovalPageControl.GetTab(indexTab - 1));
    var indexTab = (PrincipalInformationControl.GetActiveTab()).index;
    if (indexTab != 0)
        PrincipalInformationControl.SetActiveTab(PrincipalInformationControl.GetTab(indexTab - 1));
}
function onEvaluateClickTimeLock() {
    ApplicationAction = "EvaluateClick";
    MessageControl.Show();
}
function onConfirmAction() {
    switch (ApplicationAction) {

        case "EvaluateClick":
            TimeLockCallbackPanel.PerformCallback(ApplicationID);
            break;
        default:
            breeak;
    }
    MessageControl.Hide();
    ApplicationAction = null;
}

function MessageControlpopup() {
    popupMessage.SetText("Press yes to confirm you action.")
}
function onNextInformationClick() {
    var indexTab = (PrincipalInformationControl.GetActiveTab()).index;
    if (Principalnextinformation.GetText() == "Next ") {
        Principalnextinformation.SetText('&#xf0a8; Back');
        PrincipalInformationControl.SetActiveTab(PrincipalInformationControl.GetTab(indexTab + 1));
        return;
    }
    if (Principalnextinformation.GetText() == " Back") {
        Principalnextinformation.SetText('Next &#xf0a9');
        PrincipalInformationControl.SetActiveTab(PrincipalInformationControl.GetTab(indexTab - 1));
        return;
    }
}
function OnDependentActionClick(s, e) {

}
function ondependentInformationPopup() {


    dependentInformationCallback.PerformCallback(ApplicationID);
}
function onRecordsClick(s,e) {
    if (e.buttonID == 'DependentDetails')
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnRecordsValues);

}
function OnRecordsValues(values) {
    dependentInformation.Show();
}
function OnEvaluateClick() {
    schedPopup.Show();
}
function SchedOPSEndCallback(s,e) {

}
function onSchedCalendarEndCallback() {

}
function CalendarInit() {
    $('#calendar').fullCalendar('refetchEvents');
}
function CalendarRefresh() {
    $('#calendar').fullCalendar('refetchEvents');
    var indexTab = (SchedulingPageControl.GetActiveTab()).index;
    if (indexTab > 0)
        SchedulingPageControl.SetActiveTab(SchedulingPageControl.GetTab(indexTab - 1));
    SchedOffice.SetText("");
    SchedDate.SetText("");
    SchedTime.SetText("");
    controlEvaluated.SetVisible(false);
    btnSubmitApplication.SetText("SUBMIT APPLICATION");
}

function onScheduleNextClick () {
    if (SchedTime.GetText() === "") {
        PickSlot.Show();
    } else {
        var indexTab = (SchedulingPageControl.GetActiveTab()).index;
        SchedulingPageControl.SetActiveTab(SchedulingPageControl.GetTab(indexTab + 1));
        SchedOPSGridCallback.PerformCallback(ServiceID);
    }
}
function RecordsReset() {
    var indexTab = (DependentInformationPageControl.GetActiveTab()).index;
    if (indexTab > 0)
        DependentInformationPageControl.SetActiveTab(DependentInformationPageControl.GetTab(indexTab - 1));

    var indexTab = (DependentDocomentInformationPageControl.GetActiveTab()).index;
    if (indexTab > 0)
        DependentDocomentInformationPageControl.SetActiveTab(DependentDocomentInformationPageControl.GetTab(indexTab - 1));
}

function onSchedBackClick() {
    if (finalBack.GetText() == "Close")
        schedPopup.Hide();
    else {
        $('#calendar').fullCalendar('refetchEvents');
        var indexTab = (SchedulingPageControl.GetActiveTab()).index;
        SchedulingPageControl.SetActiveTab(SchedulingPageControl.GetTab(indexTab - 1));
    }
}
