function startVideo(src) {

    if (navigator.mediaDevices && navigator.mediaDevices.getUserMedia)
    {

        navigator.mediaDevices.getUserMedia({ video: { width: { min: 720, ideal: 1920 }, height: { min: 400, ideal: 1080 } } }).then(function (stream)
        {
            let video = document.getElementById(src);

            if ("srcObject" in video) {
                video.srcObject = stream;
            } else {
                video.src = window.URL.createObjectURL(stream);
            }
            video.onloadedmetadata = function (e) {
                video.play();
            };

            
            
            //mirror image
          //  video.style.webkitTransform = "scaleX(-1)";
          //  video.style.transform = "scaleX(-1)";

            var c = document.getElementById('currentFrame');
            c.width = stream.videoWidth;
            c.height = stream.videoHeight;

            alert(stream.videoWidth);
            
        });
    }
}

function getFrame(src, dest, dotNetHelper) {
    let video = document.getElementById(src);
    let canvas = document.getElementById(dest);
    canvas.getContext('2d').drawImage(video, 0, 0, 320, 240);
   
    let dataUrl = canvas.toDataURL("image/jpeg");
    dotNetHelper.invokeMethodAsync('ProcessImage', dataUrl);
}

function getFrame(src, dest) {
    let video = document.getElementById(src);
    let canvas = document.getElementById(dest);

    video.style.webkitTransform = "scaleX(-1)";
    video.style.transform = "scaleX(-1)";

    canvas.getContext('2d').drawImage(video, 0, 0, 320, 240);

    //let dataUrl = canvas.toDataURL("image/jpeg");
}

function stopVideo(src) {
    let video = document.getElementById(src);
    if (video && "srcObject" in video) {
        const stream = video.srcObject;
        if (stream) {
            const tracks = stream.getTracks();
            tracks.forEach(track => track.stop());
        }
        video.srcObject = null;
    }
}


function clear(frame) {
    let canvas = document.getElementById(frame);
    canvas.getContext('2d').clearRect(0, 0, canvas.width, canvas.height)
}

function Capture(videoName, canvasName) {

    let video = document.getElementById(videoName);
    let canvas = document.getElementById(canvasName);

    canvas.width = 1920;
    canvas.height = 1080;

    let ctx = canvas.getContext('2d');
    ctx.drawImage(video, 0, 0, canvas.width, canvas.height);

    let image = canvas.toDataURL('image/jpeg');


    return image;
 
}