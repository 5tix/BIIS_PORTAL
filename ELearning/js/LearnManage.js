
//$(document).ready(function () {
//    $(".btn-menu").sideNav();
//})
var CourseName = null;
function OnCountryChanged(CourseSub) {

    if (CourseTopicSub.InCallback())
        CourseName = CourseSub.GetValue().toString();
    else
        CourseTopicSub.PerformCallback(CourseSub.GetValue().toString());

}

function OnCourseinfoChanged(_CourseInformationCombo) {
    // alert(_CourseInformationCombo.GetValue().toString());
    _CourseDetailInformation.PerformCallback(_CourseInformationCombo.GetValue().toString());
}

var CourseNameSearch = null;
function OnCourseNameChanged(CourseNameSearch) {

    if (_EmployeeListSearchName.InCallback())
        CourseNameSearch = _EmployeeListSearchName.GetValue().toString();
    else
        _ElearningGridEmployeeSearch.PerformCallback(_EmployeeListSearchName.GetValue().toString());

}

var CourseEmpChange = null
function OnCourseChanged(CourseEmpChange) {

    if (_EmployeeListCourseName.InCallback())
        CourseEmpChange = _EmployeeListCourseName.GetValue().toString();
    else
        _ElearningGridEmployeeAdd.PerformCallback(_EmployeeListCourseName.GetValue().toString());

}


function OnFileUploadComplete(s, e) {
    M.toast({ html: 'UPLOAD COMPLETE', displayLength: 3000 });
    $('#success_message_File').html("FileUpLoad Complete");
}



function OnSendMailGrid(s, e) {
    s.GetSelectedFieldValues("EMP_ID", GetSelectedFieldToSend);
}
function GetSelectedFieldToSend(values) {
    $("#SendMail").val(values);
}
function grid_SelectionChanged(s, e) {

    s.GetSelectedFieldValues("FULLNAME", GetSelectedFieldValuesCallback);

}

function GetSelectedFieldValuesCallback(values) {

    _EmpList.BeginUpdate();
    try {
        _EmpList.ClearItems();
        var employeelist = "";
        for (var i = 0; i < values.length; i++) {
            _EmpList.AddItem(values[i]);

            if (employeelist == "") {
                employeelist = values[i];
            } else {
                employeelist = (employeelist + ":") + values[i];
            }
        }

    } finally {
        _EmpList.EndUpdate();
        $("#HiddenField").val(employeelist);
    }
    document.getElementById("selCount").innerHTML = _ElearningGridEmployeeAdd.GetSelectedRowCount();
}


function _CourseRequestGridChange(s, e) {
    s.GetSelectedFieldValues("ID", _GetSelectedRequestCallback);
}

function _GetSelectedRequestCallback(values) {

    $("#HiddenFiledCourseApprove").val(values);


}

function OnUpdateCourseInformation(s, e) {
    //alert("shitcallack");
    //txtspeaker.SetEnabled(true);  
    txtcallback.PerformCallback();

}

function Ontxtendcallback(s, e) {

    if ($("#SuccessMessage").val() == "UPDATE") {

    }
    if ($("#SuccessMessage").val() == "UPDATESUCCESS") {
        M.toast({ html: 'INFORMATION UPDATED', outDuration: 50 });
    }
}
function OnCourseDetailsSubmit(s, e) {

    Course_Details_Callback.PerformCallback();
}
function CourseTopicOnClick(s, e) {
    Course_Topic_CallBackPanel.PerformCallback();


}
function OnTopicDesClick(s, e) {
    TopicDescription_CallbackPanel.PerformCallback();

}
function _EmployeeListOnAdd(s, e) {
    _EmployeeListCallBackPanel.PerformCallback();
}

function _CourseApproveOnClick(s, e) {
    _CourseRequestCallback.PerformCallback();
}
function _CourseRequestEndCallback(s, e) {
    if ($("#_CourseRequestHidden").val() == "1") {
        //alert("INFORMATION ADDED");
        M.toast({ html: 'SELECT EMPLOYEE TO APPROVE', displayLength: 3000 });
        //_EmpList.ClearItems();
        //$("#HiddenField").val("");
        //_ElearningGridEmployeeAdd.Refresh();
        //$("#EmployeeAddCourse").val() = "0";
        $("#_CourseRequestHidden").val() = "0";
    }
    if ($("#_CourseRequestHidden").val() == "2") {
        //alert("INFORMATION ADDED");
        M.toast({ html: 'EMPLOYEE APPROVED', displayLength: 3000 });
        _CourseRequest.Refresh();
        $("#HiddenFiledCourseApprove").val() = "";
        $("#_CourseRequestHidden").val() = "0";
    }

}

function _EmployeeListEndCallBack(s, e) {

    _EmpList.BeginUpdate();
    try {

        if ($("#EmployeeAddCourse").val() == "1") {
            //alert("INFORMATION ADDED");
            M.toast({ html: 'SELECT EMPLOYEE TO ADD', displayLength: 3000 });
            $("#EmployeeAddCourse").val() = "0";
        }
        if ($("#EmployeeAddCourse").val() == "2") {
            //alert("INFORMATION ADDED");
            M.toast({ html: 'EMPLOYEE ADDED', displayLength: 3000 });
            _EmpList.ClearItems();
            $("#HiddenField").val("");
            _ElearningGridEmployeeAdd.Refresh();
            $("#EmployeeAddCourse").val() = "0";
        }

    } finally {
        _EmpList.EndUpdate();

    }


}

function CourseDetailsOnEndCallBack(s, e) {

    if ($("#Course_Details_HiddenField").val() == "1") {
        //alert("INFORMATION ADDED");
        M.toast({ html: 'INFORMATION ADDED', displayLength: 3000 });
        CourseName.PerformCallback();
        _ELearningCourse.Refresh();
        $("#Course_Details_HiddenField").val() = "0";
    }
    if ($("#Course_Details_HiddenField").val() == "2") {
        //alert("COURSE NAME ALREADY EXIST");
        $('#error_message').html("Course Name Already Exist");
        $("#Course_Details_HiddenField").val() = "0";
    }
    if ($("#Course_Details_HiddenField").val() == "3") {
        //alert("COURSE NAME REQUIRED");
        //alert(M.toast({ html: 'COURSE NAME REQUIRED' }));
        $('#error_message').html("Course Name Fields are required");
        $("#Course_Details_HiddenField").val() = "0";
    }

}
function Course_Topic_EndCallBack(s, e) {
    if ($("#Course_Topic_HiddenField").val() == "1") {
        //alert("Topic Name Required");
        $('#error_message1').html("Topic Name Fields are required");
        $("#Course_Topic_HiddenField").val() = "0";
    }
    if ($("#Course_Topic_HiddenField").val() == "2") {
        M.toast({ html: 'TOPIC ADDED', outDuration: 50 });
        _ELearningCourse.Refresh();
        CourseSub.PerformCallback();
        $("#Course_Topic_HiddenField").val() = "0";
    }
    if ($("#Course_Topic_HiddenField").val() == "3") {
        //alert("Topic Name Required");
        $('#error_message1').html("Topic Name Already Exist");
        $("#Course_Topic_HiddenField").val() = "0";
    }


}
function TopicDescriptionOnEndCallBack(s, e) {
    //TopicDescriptionHiddenField;
    if ($("#TopicDescriptionHiddenField").val() == "1") {

        alert("Topic Required");

        $("#TopicDescriptionHiddenField").val() = "0";
    }
    if ($("#TopicDescriptionHiddenField").val() == "2") {
        //alert("Topic Description Required");
        $('#error_message2').html("Topic Description Required");
        $("#TopicDescriptionHiddenField").val() = "0";
    }
    if ($("#TopicDescriptionHiddenField").val() == "3") {
        M.toast({ html: 'TOPIC ADDED', outDuration: 50 });
        _ELearningCourse.Refresh();
        $("#TopicDescriptionHiddenField").val() = "0";
    }


}
function OnModalConfirmation() {
    ConfirmationPopup.Show();
}

function OnSendMailCLick() {
    SendMailCallBack.PerformCallback();
}

function SendMailEndCallBack() {
    _ElearningGridEmployeeSearch.Refresh();
    if ($("#SendMailValid").val() == "1") {
        M.toast({ html: 'Email Sent', outDuration: 50 });
        _ELearningCourse.Refresh();
        $("#SendMailValid").val() = "0";
    }

}