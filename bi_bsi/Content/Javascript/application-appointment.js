
const MainOffice = '7a76b81f-973b-4066-8186-1c37c5c09e94';
const IndividualAccountType = 'A4CF2D4D4AD948D6B6833CE7E1D9A0CC';
$('#calendar').fullCalendar({
    themeSystem: 'bootstrap4',
    header: {
        left: '',
        center: 'title',
        right: 'today prev,next'
    },
    aspectRatio: 2,
    selectable: true,
    editable: false,
    now: new Date(),
    eventSources: [
        {
            events: function (start, end, timezone, callback) {
                var events = [];
                $.ajax({
                    type: "GET",
                    url: '/api/appointment/GetAllAppointmentsByOfficeIdServiceIdAndAccountTypeId',
                    data: { officeId: MainOffice, serviceId: ServiceID, accountTypeId: IndividualAccountType },
                    dataType: "json",
                    contentType: "application/json",
                    success: function (response) {
                        $.each(response,
                            function (i, data) {
                                if (data.SLOTS >= 1) {
                                    events.push({
                                        id: data.APPOINTMENT_ID,
                                        title: `${data.SLOTS} ${(data.SLOTS > 1) ? "Slots" : "Slot"}`,
                                        start: new Date(data.APPOINTMENT_DATE_STR),
                                        clickable: true
                                    });
                                } else {
                                    events.push({
                                        id: data.APPOINTMENT_ID,
                                        title: "No slots available!",
                                        start: new Date(data.APPOINTMENT_DATE_STR),
                                        color: "red",
                                        clickable: false
                                    });
                                }
                            });
                        callback(events);
                    },
                    error: function (jqXHR, status, err) {
                        callback(events);
                    }
                });
            }
        }
    ],
    timeFormat: 'h(:mm) A',
    eventRender: function (eventObj, $el) {
        if (eventObj.url) {
            $el.removeAttr('href');
        }
        $el.css('margin-top', '0.2em');
        $el.css('margin-bottom', '0.2em');
        $el.css('box-shadow', '3px 3px #636363');
        $el.css('text-align', 'center');
        $el.css('cursor', 'pointer');
        $el.css('height', '3em');
        $el.find('.fc-time').append('<br/>');
    },
    eventClick: function (calEvent, jsEvent, view) {
        if (!calEvent.clickable)
            return;
        var appointmentDate = new Date(calEvent.start);
        var appointmentID = calEvent.id;
        SchedOffice.SetText("Main Office");
        SchedDate.SetText(moment(appointmentDate).format("dddd, MMMM D YYYY"));
        SchedTime.SetText(moment(appointmentDate).format("h:mm A"));
        Sched1.SetText(moment(appointmentDate).format("dddd, MMMM D YYYY"));
        Sched2.SetText(moment(appointmentDate).format("h:mm A"));
        var TravelDate = new Date(appointmentDate).toLocaleDateString();
        $("#HAppointmentDate").val(moment(appointmentDate).format("DD/MM/YYYY hh:mm:ss A"));
        $("#AppointmentID").val(appointmentID);
    }
})





//ESERVICES CALENDAR
//$('#calendar').fullCalendar({
//    themeSystem: 'bootstrap4',
//    header: {
//        left: '',
//        center: 'title',
//        right: 'today prev,next'
//    },
//    aspectRatio: 2,
//    selectable: true,
//    editable: false,
//    now: new Date(),
//    eventSources: [
//        {
//            events: function (start, end, timezone, callback) {
//                var events = [];
//                $.ajax({
//                    type: "POST",
//                    url: "application-appointment.aspx/GetAppointments",
//                    async: true,
//                    dataType: "json",
//                    contentType: "application/json; charset=utf-8",
//                    data: "{ ServiceID: '" + ServiceID + "'}",
//                    success: function (response) {
//                        $.each(JSON.parse(response.d),
//                            function (i, data) {
//                                if (data.SLOTS >= 1) {
//                                    events.push({
//                                        id: data.APPOINTMENT_ID,
//                                        title: `${data.SLOTS} ${(data.SLOTS > 1) ? "Slots" : "Slot"}`,
//                                        start: new Date(data.APPOINTMENT_DATE_STR),
//                                        clickable: true
//                                    });
//                                } else {
//                                    events.push({
//                                        id: data.APPOINTMENT_ID,
//                                        title: "No slots available!",
//                                        start: new Date(data.APPOINTMENT_DATE_STR),
//                                        color: "red",
//                                        clickable: false
//                                    });
//                                }
//                            });
//                        callback(events);
//                    },
//                    error: function (jqXHR, status, err) {
//                        callback(events);
//                    }
//                });
//            }
//        }
//    ],
//    timeFormat: 'h(:mm) A',
//    eventRender: function (eventObj, $el) {
//        if (eventObj.url) {
//            $el.removeAttr('href');
//        }
//        $el.css('margin-top', '0.2em');
//        $el.css('margin-bottom', '0.2em');
//        $el.css('box-shadow', '3px 3px #636363');
//        $el.css('text-align', 'center');
//        $el.css('cursor', 'pointer');
//        $el.css('height', '3em');
//        $el.find('.fc-time').append('<br/>');
//    },
//    eventClick: function (calEvent, jsEvent, view) {
//        if (!calEvent.clickable)
//            return;
//        var appointmentDate = new Date(calEvent.start);
//        var appointmentID = calEvent.id;
//        SchedOffice.SetText("Main Office");
//        SchedDate.SetText(moment(appointmentDate).format("dddd, MMMM D YYYY"));
//        SchedTime.SetText(moment(appointmentDate).format("h:mm A"));
//        Sched1.SetText(moment(appointmentDate).format("dddd, MMMM D YYYY"));
//        Sched2.SetText(moment(appointmentDate).format("h:mm A"));
//        var TravelDate = new Date(appointmentDate).toLocaleDateString();
//        $("#HAppointmentDate").val(moment(appointmentDate).format("DD/MM/YYYY hh:mm:ss A"));
//        $("#AppointmentID").val(appointmentID);
//    }
//})