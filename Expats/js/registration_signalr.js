"use strict";


var isCapturingFingerprint = false; // this will flag the system that it captures fingerprints

// Setup SignalR Connection
// with auto reconnect
var connection = new signalR.HubConnectionBuilder()
    .withUrl("http://localhost/DevicesHub")
    .withAutomaticReconnect()
    .build();


// SignalR on Start
connection.start().then(function () {

    var lbl = document.getElementById("statusSignalR");
    lbl.innerText = "Devices Service Connected.";

}).catch(function (err) {
    var lbl = document.getElementById("statusSignalR");
    lbl.innerText = err.toString();
    return console.error(err.toString());
});

// SignalR on reconnecting
connection.onreconnecting(error => {

    console.assert(connection.state === signalR.HubConnectionState.Reconnecting);

    var lbl = document.getElementById("statusSignalR");
    lbl.innerText = `Connection lost due to error "${error}". Reconnecting.`;
});

// SignalR on reconnected
connection.onreconnected(connectionId => {

    console.assert(connection.state === signalR.HubConnectionState.Connected);

    var lbl = document.getElementById("statusSignalR");
    lbl.innerText = `Connection reestablished. Connected with connectionId "${connectionId}".`;

});

// SignalR on closed
connection.onclose(error => {
    console.assert(connection.state === signalR.HubConnectionState.Disconnected);

    var lbl = document.getElementById("statusSignalR");
    lbl.innerText = `Connection closed due to error "${error}". Try refreshing this page to restart the connection.`;

});

// SignalR listening on Client_CompletePassportScanning event
connection.on("Client_CompletePassportScanning", async function () {
   
   
    await getPassportImage("http://localhost/passport/scan/vispage.jpg", "imgVisPage", txtBiopage);
    await getPassportImage("http://localhost/passport/scan/rfid.jpg", "imgPassportPhoto", txtCroppedPhoto);
    await getPassportImage("http://localhost/passport/scan/cropped.jpg", "imgPassportCroppedPhoto", txtRfidPhoto);

    await getPassportDataJson("http://localhost/passport/scan/data_v1.json");

    GoToEncoding();

    swal("Passport Capturing Complete", "", "success");

});

connection.on("Client_CompleteFingerprintScanning", async function () {


    if (isCapturingFingerprint) {

        await getFingerprintImage("http://localhost/fingerprint/scan/f1.jpg", "f1", txtF1);
        await getFingerprintImage("http://localhost/fingerprint/scan/f2.jpg", "f2", txtF2);
        await getFingerprintImage("http://localhost/fingerprint/scan/f3.jpg", "f3", txtF3);
        await getFingerprintImage("http://localhost/fingerprint/scan/f4.jpg", "f4", txtF4);
        await getFingerprintImage("http://localhost/fingerprint/scan/f5.jpg", "f5", txtF5);
        await getFingerprintImage("http://localhost/fingerprint/scan/f6.jpg", "f6", txtF6);
        await getFingerprintImage("http://localhost/fingerprint/scan/f7.jpg", "f7", txtF7);
        await getFingerprintImage("http://localhost/fingerprint/scan/f8.jpg", "f8", txtF8);
        await getFingerprintImage("http://localhost/fingerprint/scan/f9.jpg", "f9", txtF9);
        await getFingerprintImage("http://localhost/fingerprint/scan/f10.jpg", "f10", txtF10);



        await getFingerprintTemplate("http://localhost/fingerprint/scan/f1t.txt", txtF1T);
        await getFingerprintTemplate("http://localhost/fingerprint/scan/f2t.txt", txtF2T);
        await getFingerprintTemplate("http://localhost/fingerprint/scan/f3t.txt", txtF3T);
        await getFingerprintTemplate("http://localhost/fingerprint/scan/f4t.txt", txtF4T);
        await getFingerprintTemplate("http://localhost/fingerprint/scan/f5t.txt", txtF5T);
        await getFingerprintTemplate("http://localhost/fingerprint/scan/f6t.txt", txtF6T);
        await getFingerprintTemplate("http://localhost/fingerprint/scan/f7t.txt", txtF7T);
        await getFingerprintTemplate("http://localhost/fingerprint/scan/f8t.txt", txtF8T);
        await getFingerprintTemplate("http://localhost/fingerprint/scan/f9t.txt", txtF9T);
        await getFingerprintTemplate("http://localhost/fingerprint/scan/f10t.txt", txtF10T);


        popupFingerprint.Hide();


        swal("Fingerprint Capturing Complete", "", "success");
    }
    else {
        swal("Please click scan fingerprint first before you capture fingerprints", "", "warning");
    }

    isCapturingFingerprint = false;


});


function StartFingerprintCapturing() {



    connection.invoke("StartFingerprintScanning")
        .then(function () {

            isCapturingFingerprint = true;
            popupFingerprint.Show();

        })
        .catch(function (err) {
            return console.error(err.toString());
        });

}

function CancelFingerprintCapturing() {



    connection.invoke("CancelFingerprintScanning")
        .then(function () {

            isCapturingFingerprint = false;
            popupFingerprint.Hide();
            swal("Fingerprint capturing cancelled", "", "warning");

        })
        .catch(function (err) {
            return console.error(err.toString());
        });




}


function formatDate(data) {
    //1993-05-19T00:00:00
    var arr1 = data.split("T");
    var arr2 = arr1[0].split("-");

    return new Date(arr2[0], arr2[1] - 1, arr2[2]);
}



async function getPassportDataJson(url = "") {
    // Default options are marked with *
    const data = await (await fetch(url, {
        method: "GET", // *GET, POST, PUT, DELETE, etc.
        mode: "cors", // no-cors, *cors, same-origin
        cache: "no-cache", // *default, no-cache, reload, force-cache, only-if-cached
        credentials: "same-origin", // include, *same-origin, omit
        headers: {
            "Content-Type": "application/json",
            // 'Content-Type': 'application/x-www-form-urlencoded',
        },
        redirect: "follow", // manual, *follow, error
        referrerPolicy: "origin-when-cross-origin", // no-referrer, *no-referrer-when-downgrade, origin, origin-when-cross-origin, same-origin, strict-origin, strict-origin-when-cross-origin, unsafe-url
        //body: JSON.stringify(data), // body data type must match "Content-Type" header
    })).json();

    debugger;

    txtSurname.SetValue(data.Surname);
    txtGivenName.SetValue(data.GivenName);
    txtMiddleName.SetValue(data.MiddleName);

    if (data.Sex == "M") {
        cboSex.SetValue("MALE");
    }
    else if (data.Sex == "F") {
        cboSex.SetValue("FEMALE");
    }
    else {
        cboSex.SetValue("X");
    }



    var dob = formatDate(data.BirthDate);

    dateDob.SetValue(dob);

    cboCitz.SetValue(data.Citizenship);

    txtPassportNumber.SetValue(data.DocNum);

    var expiry = formatDate(data.Expiry);
    dateExpiry.SetValue(expiry);

    cboIssuedAt.SetValue(data.IssuedAt);

    requirePassportDetails(data.DocNum);

}

async function getPassportImage(url, imgId, txtImg) {

    const f = await fetch(url);

    if (f.status == "200") {

        const blob = await f.blob();

        var reader = new FileReader();

        reader.readAsDataURL(blob);

        reader.onloadend = function () {
            document.getElementById(imgId).src = reader.result;
            txtImg.SetValue(reader.result);
        }
    }
}


async function getFingerprintImage(url, imgId, txtFinger) {

    const f = await fetch(url);

    if (f.status == "200") {

        const blob = await f.blob();

        var reader = new FileReader();

        reader.readAsDataURL(blob);

        reader.onloadend = function () {
            document.getElementById(imgId).src = reader.result;
            txtFinger.SetValue(reader.result);
        }
    }
}

async function getFingerprintTemplate(url, txtTemp) {

    const f = await fetch(url);

    if (f.status == "200") {
        const t = await f.text();
        txtTemp.SetValue(t);
    }
}



