<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="camera-old.aspx.cs" Inherits="BIIS_PORTAL.IntelDivision.camera" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Camera</title>

    <script src="webcam.js"></script>

    <style>
       
        #footer {
            position: fixed;
            bottom: 0;
            width: 100%;
            height: 50px;
        }

        videoContainer {
            position: absolute;
            height: 100%;
            width: 100%;
            overflow: hidden;
        }
    </style>
</head>
<body>

    <div class="videoContainer">
        <video id="videoFeed" width="100%" height="auto" />
    </div>







    <footer id="footer">
        <div>
            <button style="width: 100%" onclick="TakePhoto()">Take Photo</button>
        </div>
    </footer>

    <div  style="width: 100%; display: block ">
        <canvas class="d-none" id="currentFrame"></canvas>
    </div>

    <script>
        // init();
        startVideo('videoFeed');


        function TakePhoto() {
            var image = Capture('videoFeed', 'currentFrame');

            window.opener.CapturePhoto(image);

            //close();
        }


    </script>

</body>
</html>
