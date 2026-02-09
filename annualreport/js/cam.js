let image_url = null;
let image_url_final = null;

function AddTakePhotoClick() {
    $("#hidAssessmentAction").val("startCapturePhoto");
    cbpAssessmentAction.PerformCallback();
}

function Reset() {
    Webcam.reset();
    Webcam.on('live', function () {  });

    Webcam.set({
        width: 320,
        height: 240,
        dest_width: 320,
        dest_height: 240,
        image_format: 'jpeg',
        jpeg_quality: 90,
        force_flash: false,
        flip_horiz: true,
        fps: 60
    });
    Webcam.attach('#CamImage');
    document.getElementById("camCaptured").innerHTML = "";
    
}

function SnapShot(s, e) {
    Webcam.snap(function (data_uri) {
        document.getElementById('camCaptured').innerHTML = '<img src="' + data_uri + '"/>';
        image_url = data_uri;
    });
}

function SaveShot() {

    //$.ajax({
    //    type: "POST",
    //    url: "evaluation.aspx/CameraMethod",
    //    data: '{imageUrl: "' + image_url + '" }',
    //    contentType: "application/json; charset=utf-8",
    //    dataType: "json",
    //    success: function (response) {
    //        alert("Photo Saved!");
    //    }
    //});
    //imgSave.SetImageUrl(image_url);
    $("#hidCapturedImg").val(image_url);
    //alert(image_url);
    image_url_final = image_url;
    closeCapturePhotoPopup();
}

function closeCapturePhotoPopup(s, e) {
    /*Webcam.off('live');*/
    popupCapturePhoto.Hide();
    showConfirmedPhoto();
}

function showConfirmedPhoto() {
    ImageCaptured.SetImageUrl(image_url_final);
}