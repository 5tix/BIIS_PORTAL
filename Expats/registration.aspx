<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="registration.aspx.cs" Inherits="BIIS_PORTAL.Expats.registration" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">


    <style>
        input:not([type]), input[type=text], input[type=password], input[type=email], input[type=url], input[type=time], input[type=date], input[type=datetime], input[type=datetime-local], input[type=tel], input[type=number], input[type=search], textarea.materialize-textarea {
            height: 1rem !important;
        }


        .dxpcLite_MaterialCompact .dxpc-content, .dxdpLite_MaterialCompact .dxpc-content {
            padding: 0 0 0 0 !important;
        }

        .dxeRequiredMark_MaterialCompact {
            color: red !important;
        }
    </style>

    <script>
        var isPassportPictureOnly = false;

        var NoFaceDetectedCount = 2;

        var NoFaceDetected = false;

        function SetLocalStorageValue(field, value) {
            localStorage.setItem(field, value);
        }


        function pagecontrol_Init(s, e) {
            //HidePassportDetails();
        }


        function opencamera() {
            window.open('camera.html', 'null', 'width = 900, height = 520, toolbar = no, scrollbars = no, location = no, resizable = yes');
        }

        function opencamera_passport() {
            isPassportPictureOnly = true;
            window.open('camera.html', 'null', 'width = 900, height = 520, toolbar = no, scrollbars = no, location = no, resizable = yes');
        }

        async function CapturePhoto(img) {
            if (isPassportPictureOnly) {

                var r = await resizeBase64Image(img, 379, 270);
                document.getElementById("imgVisPage").setAttribute("src", img);
            }
            else {
                debugger;
                captureOrigPhoto = img;

                var faces = JSON.parse(await DetectFace(img));

                if (faces.length == 1) {
                    // success
                    HideNoFaceDetectedWarning();
                    NoFaceDetectedCount = 0; // reset
                    captureCroppedPhoto = "data:image/png;base64," + faces[0];
                    document.getElementById("photo").setAttribute("src", captureCroppedPhoto);
                    txtSubjectPhoto.SetValue(captureCroppedPhoto);
                    ValidatePhoto();
                    NoFaceDetected = false;
                }
                else if (faces.length > 1) {
                    swal("Multiple face detected", "Please take another photo", "info");
                    NoFaceDetectedCount = 0;
                }
                else {
                    NoFaceDetectedCount++;

                    await swal("No face detected", "Detection failed count: " + NoFaceDetectedCount + ". Please take another photo.", "info");

                    if (NoFaceDetectedCount >= 3) {
                        // allow override - this function will allow user to enroll subject even you cannot detect the face

                        swal({
                            title: "Face Detection Override",
                            text: "Would you like to override the face detection? Overriding face detection will disable the face matching capability of the system. ",
                            icon: "warning",
                            buttons: true,
                            dangerMode: true,
                        })
                            .then((istrue) => {
                                if (istrue) {
                                    NoFaceDetectedCount = 0; // reset
                                    captureCroppedPhoto = null;
                                    document.getElementById("photo").setAttribute("src", captureOrigPhoto);
                                    txtSubjectPhoto.SetValue(captureOrigPhoto);
                                    ValidatePhoto();
                                    ShowNoFaceDetectedWarning();
                                    NoFaceDetected = true;
                                } else {

                                }
                            });

                    }

                }
            }
        }

        async function DetectFace(img) {
            let formData = new FormData();
            formData.append('photo', img);

            const response = await fetch("PostDetectFace.ashx", {
                method: "POST",
                body: formData,
            });

            return await response.text();
        }

        function ShowNoFaceDetectedWarning() {
            var div = document.getElementById("divPhotoNoFaceDetected");
            div.classList.remove("hiddendiv");
        }

        function HideNoFaceDetectedWarning() {
            var div = document.getElementById("divPhotoNoFaceDetected");
            div.classList.add("hiddendiv");
        }

        function resizeBase64Image(base64, width, height) {
            return new Promise((resolve) => {
                let img = new Image();
                img.src = base64;
                img.onload = () => {
                    let canvas = document.createElement('canvas');
                    const MAX_WIDTH = width;
                    const MAX_HEIGHT = height;
                    let w = img.width;
                    let h = img.height;
                    if (w > h) {
                        if (w > MAX_WIDTH) {
                            h *= MAX_WIDTH / w;
                            w = MAX_WIDTH;
                        }
                    } else {
                        if (h > MAX_HEIGHT) {
                            w *= MAX_HEIGHT / h;
                            h = MAX_HEIGHT;
                        }
                    }
                    canvas.width = w;
                    canvas.height = h;
                    let ctx = canvas.getContext('2d');
                    ctx.drawImage(img, 0, 0, w, h);
                    resolve(canvas.toDataURL());
                };
            });
        }


        function Verify() {
            ASPxClientEditor.ValidateEditorsInContainer();
        }

        function ValidateEditorsInContainerById(containerId) {
            return ASPxClientEdit.ValidateEditorsInContainerById(containerId)
        }


        function GoToEncoding() {
            pagecontrol.SetActiveTabIndex(0);
            scroll(0, 0);
            return;
        }

        function GoToVerification() {
            const validation = [ValidateEditorsInContainerById('validationGroupEncoding'), ValidatePhoto(), ValidateFingerprints()];

            if (validation.some(s => !s)) {
                scroll(0, 0);
                swal("Please check your inputs", "One or more validation errors occured.", "info");

                return;
            }


            pagecontrol.SetActiveTabIndex(1);
            scroll(0, 0);

            gridARPS.PerformCallback();
        }



        function ValidatePhoto() {
            var imgPhoto = document.getElementById("photo");
            var divMessage = document.getElementById("divPhotoMessage");
            if (imgPhoto.src.indexOf("/null") > 0 || imgPhoto.src == "") {
                divMessage.classList.remove("hiddendiv");
                return false;
            }

            divMessage.classList.add("hiddendiv");
            return true;
        }


        function ValidateFingerprints() {

            var isValid = true;
            debugger;
            var divFingers = [
                "divFingerF1", "divFingerF2", "divFingerF3", "divFingerF4", "divFingerF5", "divFingerF6", "divFingerF7", "divFingerF8", "divFingerF9", "divFingerF10"];


            var imgFingersIds = ["f1", "f2", "f3", "f4", "f5", "f6", "f7", "f8", "f9", "f10"];

            for (let i = 0; i < imgFingersIds.length; i++) {

                var img = document.getElementById(imgFingersIds[i]);
                var divMessage = document.getElementById(divFingers[i]);

                if (img.src.indexOf("/null") > 0 || img.src == "") {
                    isValid = false;
                    divMessage.classList.remove("hiddendiv");
                }
                else {
                    divMessage.classList.add("hiddendiv");
                }
            }

            return isValid;
        }

        function ValidateSingleFingerImg(imgId) {

            var divFingers = [
                "divFingerF1", "divFingerF2", "divFingerF3", "divFingerF4", "divFingerF5", "divFingerF6", "divFingerF7", "divFingerF8", "divFingerF9", "divFingerF10"];


            var imgFingersIds = ["f1", "f2", "f3", "f4", "f5", "f6", "f7", "f8", "f9", "f10"];



            var img = document.getElementById(imgId);



            var div = document.getElementById(divFingers.find(f => f.toLowerCase().indexOf(imgId) > 0));



            if (img.src.indexOf("/null") > 0 || img.src == "") {
                isValid = false;
                div.classList.remove("hiddendiv");
            }
            else {
                div.classList.add("hiddendiv");
            }

        }


        function SetMinYear(ctrl, yearMinus) {
            var d = new Date();
            d.setFullYear(d.getFullYear() - yearMinus);
            ctrl.SetMinDate(d);
        }

        async function SetFingerprint_NOINFO(imgId, txtFinger, txttmp) {

            const img = document.getElementById(imgId);
            const noinfo = localStorage.getItem('noinfo');



            img.src = noinfo;
            txttmp.SetValue(null);
            txtFinger.SetValue(noinfo);


            ValidateSingleFingerImg(imgId);
        }

        async function SetFingerprint_AMPUTEE(imgId, txtFinger, txttmp) {
            const img = document.getElementById(imgId);
            const amputee = localStorage.getItem('amputee');

            img.src = amputee;
            txttmp.SetValue(null);
            txtFinger.SetValue(amputee);

            ValidateSingleFingerImg(imgId);
        }

        function cboCity_SelectedIndexChanged(s, e) {
            var cityId = s.GetValue();
            cboBrgy.ClearItems();
            var ds = barangayds.filter(brgy => brgy.CITYID == cityId);
            for (const x of ds) {
                cboBrgy.AddItem(x.BRGY, x.BRGYID);
            }
        }

        function txtPassportNumber_ValueChanged(s, e) {
            requirePassportDetails(s.GetText());
        }

        function requirePassportDetails(passportNo) {
            if (passportNo == "" || passportNo == null) {
                cboIssuedAt.SetVisible(false);
                dateExpiry.SetVisible(false);
            }
            else {
                cboIssuedAt.SetVisible(true);
                dateExpiry.SetVisible(true);
            }
        }



    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">


    <div class="container">

        <h3 class="center">Expanded Program for Alien Typing System</h3>
        <h4 class="center">REGISTRATION</h4>
        <h5 class="center">
            <i class="fa fa-user ">&nbsp;</i> <%= Session["FULLNAME"] %> &nbsp;
            <i class="fa fa-globe">&nbsp;</i> <%= Session["USER_LOC_NAME"] %> (<%= Session["USER_LOC_CODE"] %>) &nbsp;
        </h5>





        <h6 class="center">
            <div class="right">
                <span class="fa fa-server">&nbsp;</span>&nbsp;<span id="statusSignalR"></span>
            </div>
        </h6>


        <dx:ASPxRoundPanel runat="server" AllowCollapsingByHeaderClick="true" Collapsed="true" HeaderText="Important reminders" ShowCollapseButton="true">
            <HeaderStyle CssClass=" blue darken-4 white-text" Font-Size="XX-Large" />
            <HeaderTemplate>
                <h5><i class="fa fa-exclamation-circle"></i>&nbsp;Important reminders
                                            <div class="right"><i class="fa fa-chevron-circle-down"></i>&nbsp;</div>
                </h5>
            </HeaderTemplate>
            <PanelCollection>
                <dx:PanelContent>
                    <div class="" style="font-size: x-large">
                        <div>
                            <i class="fa fa-chevron-right"></i>&nbsp;Make sure your system location <i class="fa fa-globe"></i>&nbsp;is correct.
                        </div>
                        <div>
                            <i class="fa fa-chevron-right"></i>&nbsp;Use passport or travel document personal information.
                        </div>
                        <div>
                            <i class="fa fa-chevron-right"></i>&nbsp;Use passport reader or manually type to fill out the forms.
                        </div>
                        <div>
                            <i class="fa fa-chevron-right"></i>&nbsp;For best photo capturing take picture within 20 inches and align the face at the center of the camera.
                        </div>
                        <div>
                            <i class="fa fa-chevron-right"></i>&nbsp;Use hypen (-) if the subject has no surname or first name.
                        </div>
                    </div>

                </dx:PanelContent>
            </PanelCollection>
        </dx:ASPxRoundPanel>



        <dx:ASPxPageControl runat="server" ClientInstanceName="pagecontrol" Width="100%" ActiveTabIndex="0">
            <ClientSideEvents Init="pagecontrol_Init" />
            <TabPages>
                <dx:TabPage Name="tabEncoding" Text="Encoding >>">
                    <TabTextTemplate>
                        <span>ENCODING</span> <i class="fa fa-chevron-right"></i><i class="fa fa-chevron-right"></i>
                    </TabTextTemplate>
                    <ContentCollection>
                        <dx:ContentControl>
                            <div id="validationGroupEncoding">
                                <div id="validationPassportGroup" class="row">
                                    <div class="col s12">
                                        <div class="card grey lighten-4">
                                            <div class="card-content ">

                                                <%-- <dx:ASPxButton runat="server" AutoPostBack="false" CausesValidation="false" UseSubmitBehavior="false" Text="Take Picture">
                                                    <ClientSideEvents Click="opencamera_passport" />
                                                </dx:ASPxButton>--%>

                                                <%--  <span class="card-title">Passport Details</span>
                                                <hr />--%>
                                                <div class="row">
                                                    <div class="col s12">
                                                        <%-- BIOPAGE --%>

                                                        <div class="col m4 s12 mb-4">
                                                            <div style="font-weight: 800; font-size: large">BIOPAGE</div>
                                                            <div style="min-height: 270px; border: 3px dotted #555;">
                                                                <img id="imgVisPage" height="270" width="100%" alt="Image will appear here" />
                                                            </div>
                                                            <br />
                                                        </div>


                                                        <%-- CROPPED --%>

                                                        <div class="col m4 s12 mb-4">
                                                            <div style="font-weight: 800; font-size: large">CROPPED</div>
                                                            <div style="min-height: 270px; border: 3px dotted #555;">
                                                                <img id="imgPassportCroppedPhoto" height="270" width="100%" alt="Image will appear here" />
                                                            </div>
                                                            <br />
                                                        </div>


                                                        <%-- RFID --%>

                                                        <div class="col m4 s12 mb-4">
                                                            <div style="font-weight: 800; font-size: large">RFID</div>
                                                            <div style="min-height: 270px; border: 3px dotted #555;">
                                                                <img id="imgPassportPhoto" height="270" width="100%" alt="Image will appear here" />
                                                            </div>
                                                            <br />
                                                        </div>

                                                    </div>
                                                </div>

                                                <div class="row">
                                                    <div class="col m8 s12">
                                                        <div class="row">
                                                            <div class="col m3 s12">
                                                                <dx:ASPxTextBox runat="server" ID="txtPassportNumber" ClientInstanceName="txtPassportNumber" Caption="PassportNumber" Width="100%">
                                                                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                                                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                                                    <ValidationSettings ErrorTextPosition="Bottom" Display="Dynamic">
                                                                        <RequiredField IsRequired="false" ErrorText="Required Field" />
                                                                    </ValidationSettings>
                                                                    <InvalidStyle Border-BorderColor="red"></InvalidStyle>

                                                                    <ClientSideEvents ValueChanged="txtPassportNumber_ValueChanged" />

                                                                </dx:ASPxTextBox>
                                                            </div>
                                                            <div class="col m3 s12">
                                                                <dx:ASPxDateEdit runat="server" ID="dateExpiry" ClientVisible="false" UseMaskBehavior="true"
                                                                    NullTextDisplayMode="UnfocusedAndFocused" NullText="dd . MM . yyyy" DisplayFormatString="dd MMMM (MM), yyyy" EditFormatString="dd . MM . yyyy" ClientInstanceName="dateExpiry" Caption="Expiry" Width="100%">
                                                                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                                                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                                                    <ValidationSettings ErrorTextPosition="Bottom" Display="Dynamic">
                                                                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                                                                    </ValidationSettings>
                                                                    <InvalidStyle Border-BorderColor="red"></InvalidStyle>

                                                                </dx:ASPxDateEdit>
                                                            </div>
                                                            <div class="col m6 s12">
                                                                <dx:ASPxComboBox runat="server" ID="cboIssuedAt" ClientVisible="false" ClientInstanceName="cboIssuedAt" Caption="Issued At" Width="100%" DataSourceID="" ValueField="ALPHA3CODE" TextField="COUNTRY">
                                                                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                                                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                                                    <ValidationSettings ErrorTextPosition="Bottom" Display="Dynamic">
                                                                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                                                                    </ValidationSettings>
                                                                    <InvalidStyle Border-BorderColor="red"></InvalidStyle>
                                                                </dx:ASPxComboBox>
                                                            </div>
                                                        </div>
                                                        <div class="row">
                                                            <div class="col m6 s12">
                                                                <dx:ASPxTextBox runat="server" ID="txtSurname" ClientInstanceName="txtSurname" Caption="Surname" Width="100%">
                                                                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                                                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                                                    <ValidationSettings ErrorTextPosition="Bottom" Display="Dynamic">
                                                                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                                                                    </ValidationSettings>
                                                                    <InvalidStyle Border-BorderColor="red"></InvalidStyle>
                                                                </dx:ASPxTextBox>
                                                            </div>
                                                            <div class="col m6 s12">
                                                                <dx:ASPxTextBox runat="server" ID="txtGivenName" ClientInstanceName="txtGivenName" Caption="First Name" Width="100%">
                                                                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                                                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                                                    <ValidationSettings ErrorTextPosition="Bottom" Display="Dynamic">
                                                                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                                                                    </ValidationSettings>
                                                                    <InvalidStyle Border-BorderColor="red"></InvalidStyle>
                                                                </dx:ASPxTextBox>
                                                            </div>
                                                        </div>
                                                        <div class="row">
                                                            <div class="col m3 s12">
                                                                <dx:ASPxDateEdit runat="server" ID="dateDob" ClientInstanceName="dateDob" Caption="Birth Date" Width="100%" UseMaskBehavior="true"
                                                                    NullTextDisplayMode="UnfocusedAndFocused" NullText="dd . MM . yyyy" DisplayFormatString="dd MMMM (MM), yyyy" EditFormatString="dd . MM . yyyy" CalendarProperties-ShowClearButton="false">
                                                                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                                                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                                                    <ValidationSettings ErrorTextPosition="Bottom" Display="Dynamic">
                                                                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                                                                    </ValidationSettings>
                                                                    <InvalidStyle Border-BorderColor="red"></InvalidStyle>
                                                                    <ClientSideEvents Init="function(s,e) { s.SetMaxDate(new Date()); SetMinYear(s, 120);  }" />
                                                                    <%--maxdate today--%>
                                                                </dx:ASPxDateEdit>
                                                            </div>
                                                            <div class="col m3 s12">
                                                                <dx:ASPxComboBox runat="server" ID="cboSex" ClientInstanceName="cboSex" Caption="Sex" Width="100%">
                                                                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                                                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                                                    <ValidationSettings ErrorTextPosition="Bottom" Display="Dynamic">
                                                                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                                                                    </ValidationSettings>
                                                                    <InvalidStyle Border-BorderColor="red"></InvalidStyle>
                                                                    <Items>
                                                                        <dx:ListEditItem Text="FEMALE" Value="FEMALE" />
                                                                        <dx:ListEditItem Text="MALE" Value="MALE" />
                                                                        <dx:ListEditItem Text="X" Value="X" />
                                                                    </Items>
                                                                </dx:ASPxComboBox>
                                                            </div>
                                                            <div class="col m3 s12">
                                                                <dx:ASPxComboBox runat="server" ID="cboCitz" ClientInstanceName="cboCitz" Caption="Citizenship" Width="100%" DataSourceID="" ValueField="ALPHA3CODE" TextField="COUNTRY">
                                                                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                                                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                                                    <ValidationSettings ErrorTextPosition="Bottom" Display="Dynamic">
                                                                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                                                                    </ValidationSettings>
                                                                    <InvalidStyle Border-BorderColor="red"></InvalidStyle>

                                                                </dx:ASPxComboBox>
                                                            </div>
                                                            <div class="col m3 s12">
                                                                <dx:ASPxComboBox runat="server" ID="cboCivilStatus" ClientInstanceName="cboCivilStatus" Caption="Civil Status" Width="100%">
                                                                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                                                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                                                    <ValidationSettings ErrorTextPosition="Bottom" Display="Dynamic">
                                                                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                                                                    </ValidationSettings>
                                                                    <InvalidStyle Border-BorderColor="red"></InvalidStyle>
                                                                    <Items>

                                                                        <dx:ListEditItem Text="ANNULLED" Value="ANNULLED" />
                                                                        <dx:ListEditItem Text="DIVORCED" Value="DIVORCED" />
                                                                        <dx:ListEditItem Text="MARRIED" Value="MARRIED" />
                                                                        <dx:ListEditItem Text="SEPARATED" Value="SEPARATED" />
                                                                        <dx:ListEditItem Text="SINGLE" Value="SINGLE" />
                                                                        <dx:ListEditItem Text="WIDOWED" Value="WIDOWED" />
                                                                    </Items>
                                                                </dx:ASPxComboBox>
                                                            </div>
                                                        </div>
                                                      
                                                        <div class="row">
                                                            <div class="col m4 s12">
                                                                <dx:ASPxComboBox runat="server" ID="cboCity" ClientInstanceName="cboCity" Caption="City" Width="100%" DataSourceID="" ValueField="CITYID" TextField="CITY">
                                                                   <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                                                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                                                    <ValidationSettings ErrorTextPosition="Bottom" Display="Dynamic">
                                                                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                                                                    </ValidationSettings>
                                                                    <InvalidStyle Border-BorderColor="red"></InvalidStyle>
                                                                    <ClientSideEvents SelectedIndexChanged="cboCity_SelectedIndexChanged" />
                                                                </dx:ASPxComboBox>
                                                            </div>
                                                            <div class="col m4 s12">
                                                                <dx:ASPxComboBox runat="server" ID="cboBrgy" ClientInstanceName="cboBrgy" Caption="Barangay" Width="100%" DataSourceID="" ValueField="BRGYID" TextField="BRGY">
                                                                   <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                                                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                                                    <ValidationSettings ErrorTextPosition="Bottom" Display="Dynamic">
                                                                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                                                                    </ValidationSettings>
                                                                    <InvalidStyle Border-BorderColor="red"></InvalidStyle>

                                                                </dx:ASPxComboBox>
                                                            </div>
                                                            <div class="col m12 s12">
                                                                <dx:ASPxTextBox runat="server" ID="txtAddress" ClientInstanceName="txtAddress" Caption="Address" Width="100%">
                                                                   <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                                                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                                                    <ValidationSettings ErrorTextPosition="Bottom" Display="Dynamic">
                                                                        <RequiredField IsRequired="true" ErrorText="Required Field" />
                                                                    </ValidationSettings>
                                                                    <InvalidStyle Border-BorderColor="red"></InvalidStyle>
                                                                </dx:ASPxTextBox>
                                                            </div>
                                                            
                                                        </div>
                                                          <div class="row">
                                                            <div class="col m6 s12">
                                                                <dx:ASPxTextBox runat="server" ID="txtMiddleName" ClientInstanceName="txtMiddleName" Caption="Middle Name" Width="100%">
                                                                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                                                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                                                    <ValidationSettings ErrorTextPosition="Bottom" Display="Dynamic">
                                                                        <RequiredField IsRequired="false" ErrorText="Required Field" />
                                                                    </ValidationSettings>
                                                                    <InvalidStyle Border-BorderColor="red"></InvalidStyle>
                                                                </dx:ASPxTextBox>
                                                            </div>
                                                            <div class="col m6 s12">
                                                                <dx:ASPxTextBox runat="server" ID="txtSuffix" ClientInstanceName="txtSuffix" Caption="Suffix" Width="100%">
                                                                    <CaptionStyle Font-Bold="true" Font-Size="13" ForeColor="black"></CaptionStyle>
                                                                    <CaptionSettings HorizontalAlign="Left" VerticalAlign="Bottom" Position="Top" />
                                                                    <ValidationSettings ErrorTextPosition="Bottom" Display="Dynamic">
                                                                        <RequiredField IsRequired="false" ErrorText="Required Field" />
                                                                    </ValidationSettings>
                                                                    <InvalidStyle Border-BorderColor="red"></InvalidStyle>
                                                                </dx:ASPxTextBox>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <div class="col m4 s12">
                                                        <div class="col s12">
                                                            <dx:ASPxButton runat="server" CssClass="right" AutoPostBack="false" CausesValidation="false" UseSubmitBehavior="false" Text="Camera">
                                                                <ClientSideEvents Click="opencamera" />
                                                            </dx:ASPxButton>
                                                        </div>
                                                        <div class="col m12 s12">
                                                            <div style="font-weight: 800; font-size: large">PHOTO</div>
                                                            <div style="border: 3px dotted #555; min-height: 300px">
                                                                <div class="col s2"></div>
                                                                <div class="col s8">
                                                                    <img id="photo" width="100%" height="294" alt="Image will appear here" />
                                                                </div>
                                                                <div class="col s2"></div>
                                                            </div>

                                                            <div id="divPhotoMessage" class="red hiddendiv">
                                                                <span class="white-text" style="font-size: Large">Please take subject's photo</span>
                                                            </div>
                                                            <div id="divPhotoNoFaceDetected" class="red hiddendiv">
                                                                <span class="white-text" style="font-size: Large">&nbsp;<span class="fa fa-warning"></span> NO FACIAL FEATURE DETECTED</span>
                                                            </div>
                                                        </div>
                                                    </div>

                                                </div>
                                                <div class="row">
                                                    <h5 class="center">Left Hand</h5>
                                                    <div class="row mb-4 ">
                                                        <div class="col m1 s12"></div>
                                                        <div class="col m2 s12">
                                                            <div style="font-weight: 800; font-size: large">Little</div>
                                                            <div style="min-height: 200px; border: 3px dotted #555;">
                                                                <img id="f1" height="200" width="100%" alt="Image will appear here" />
                                                            </div>
                                                            <div id="divFingerF1" class="red hiddendiv">
                                                                <span class="white-text" style="font-size: Large">Scan fingerprint</span>
                                                            </div>
                                                            <br />
                                                            <div class="center">
                                                                <dx:ASPxButton runat="server" CssClass="transparent" AllowFocus="false" AutoPostBack="false" CausesValidation="false" UseSubmitBehavior="false" Width="25%" Text="">
                                                                    <Image Url="assets/noinfo.png" Width="24" Height="24"></Image>
                                                                    <ClientSideEvents Click="function(s,e){ SetFingerprint_NOINFO('f1', txtF1, txtF1T); }" />
                                                                </dx:ASPxButton>

                                                                <dx:ASPxButton runat="server" CssClass="transparent" AllowFocus="false" AutoPostBack="false" Width="25%" CausesValidation="false" UseSubmitBehavior="false" Text="">
                                                                    <Image Url="assets/amputee.png" Width="24" Height="24"></Image>
                                                                    <ClientSideEvents Click="function(s,e){ SetFingerprint_AMPUTEE('f1', txtF1, txtF1T);  }" />
                                                                </dx:ASPxButton>
                                                            </div>

                                                        </div>
                                                        <div class="col m2 s12">
                                                            <div style="font-weight: 800; font-size: large">Ring</div>
                                                            <div style="min-height: 200px; border: 3px dotted #555;">
                                                                <img id="f2" height="200" width="100%" alt="Image will appear here" />
                                                            </div>
                                                            <div id="divFingerF2" class="red hiddendiv">
                                                                <span class="white-text" style="font-size: Large">Scan fingerprint</span>
                                                            </div>
                                                            <br />

                                                            <div class="center">
                                                                <dx:ASPxButton runat="server" CssClass="transparent" AllowFocus="false" AutoPostBack="false" CausesValidation="false" UseSubmitBehavior="false" Width="25%" Text="">
                                                                    <Image Url="assets/noinfo.png" Width="24" Height="24"></Image>
                                                                    <ClientSideEvents Click="function(s,e){ SetFingerprint_NOINFO('f2', txtF2, txtF2T); }" />
                                                                </dx:ASPxButton>

                                                                <dx:ASPxButton runat="server" CssClass="transparent" AllowFocus="false" AutoPostBack="false" Width="25%" CausesValidation="false" UseSubmitBehavior="false" Text="">
                                                                    <Image Url="assets/amputee.png" Width="24" Height="24"></Image>
                                                                    <ClientSideEvents Click="function(s,e){ SetFingerprint_AMPUTEE('f2', txtF2, txtF2T);  }" />
                                                                </dx:ASPxButton>
                                                            </div>
                                                        </div>
                                                        <div class="col m2 s12">
                                                            <div style="font-weight: 800; font-size: large">Middle</div>
                                                            <div style="min-height: 200px; border: 3px dotted #555;">
                                                                <img id="f3" height="200" width="100%" alt="Image will appear here" />
                                                            </div>
                                                            <div id="divFingerF3" class="red hiddendiv">
                                                                <span class="white-text" style="font-size: Large">Scan fingerprint</span>
                                                            </div>
                                                            <br />

                                                            <div class="center">
                                                                <dx:ASPxButton runat="server" CssClass="transparent" AllowFocus="false" AutoPostBack="false" CausesValidation="false" UseSubmitBehavior="false" Width="25%" Text="">
                                                                    <Image Url="assets/noinfo.png" Width="24" Height="24"></Image>
                                                                    <ClientSideEvents Click="function(s,e){ SetFingerprint_NOINFO('f3', txtF3, txtF3T); }" />
                                                                </dx:ASPxButton>

                                                                <dx:ASPxButton runat="server" CssClass="transparent" AllowFocus="false" AutoPostBack="false" Width="25%" CausesValidation="false" UseSubmitBehavior="false" Text="">
                                                                    <Image Url="assets/amputee.png" Width="24" Height="24"></Image>
                                                                    <ClientSideEvents Click="function(s,e){ SetFingerprint_AMPUTEE('f3', txtF3, txtF3T);  }" />
                                                                </dx:ASPxButton>
                                                            </div>
                                                        </div>
                                                        <div class="col m2 s12">
                                                            <div style="font-weight: 800; font-size: large">Index</div>
                                                            <div style="min-height: 200px; border: 3px dotted #555;">
                                                                <img id="f4" height="200" width="100%" alt="Image will appear here" />
                                                            </div>
                                                            <div id="divFingerF4" class="red hiddendiv">
                                                                <span class="white-text" style="font-size: Large">Scan fingerprint</span>
                                                            </div>
                                                            <br />

                                                            <div class="center">
                                                                <dx:ASPxButton runat="server" CssClass="transparent" AllowFocus="false" AutoPostBack="false" CausesValidation="false" UseSubmitBehavior="false" Width="25%" Text="">
                                                                    <Image Url="assets/noinfo.png" Width="24" Height="24"></Image>
                                                                    <ClientSideEvents Click="function(s,e){ SetFingerprint_NOINFO('f4', txtF4, txtF4T); }" />
                                                                </dx:ASPxButton>

                                                                <dx:ASPxButton runat="server" CssClass="transparent" AllowFocus="false" AutoPostBack="false" Width="25%" CausesValidation="false" UseSubmitBehavior="false" Text="">
                                                                    <Image Url="assets/amputee.png" Width="24" Height="24"></Image>
                                                                    <ClientSideEvents Click="function(s,e){ SetFingerprint_AMPUTEE('f4', txtF4, txtF4T);  }" />
                                                                </dx:ASPxButton>
                                                            </div>
                                                        </div>
                                                        <div class="col m2 s12">
                                                            <div style="font-weight: 800; font-size: large">Thumb</div>
                                                            <div style="min-height: 200px; border: 3px dotted #555;">
                                                                <img id="f5" height="200" width="100%" alt="Image will appear here" />
                                                            </div>
                                                            <div id="divFingerF5" class="red hiddendiv">
                                                                <span class="white-text" style="font-size: Large">Scan fingerprint</span>
                                                            </div>
                                                            <br />

                                                            <div class="center">
                                                                <dx:ASPxButton runat="server" CssClass="transparent" AllowFocus="false" AutoPostBack="false" CausesValidation="false" UseSubmitBehavior="false" Width="25%" Text="">
                                                                    <Image Url="assets/noinfo.png" Width="24" Height="24"></Image>
                                                                    <ClientSideEvents Click="function(s,e){ SetFingerprint_NOINFO('f5', txtF5, txtF5T); }" />
                                                                </dx:ASPxButton>

                                                                <dx:ASPxButton runat="server" CssClass="transparent" AllowFocus="false" AutoPostBack="false" Width="25%" CausesValidation="false" UseSubmitBehavior="false" Text="">
                                                                    <Image Url="assets/amputee.png" Width="24" Height="24"></Image>
                                                                    <ClientSideEvents Click="function(s,e){ SetFingerprint_AMPUTEE('f5', txtF5, txtF5T);  }" />
                                                                </dx:ASPxButton>
                                                            </div>
                                                        </div>
                                                        <div class="col m1 s12"></div>
                                                    </div>

                                                    <h5 class="center">Right Hand</h5>
                                                    <div class="row mb-4 ">
                                                        <div class="col m1 s12"></div>
                                                        <div class="col m2 s12">
                                                            <div style="font-weight: 800; font-size: large">Thumb</div>
                                                            <div style="min-height: 200px; border: 3px dotted #555;">
                                                                <img id="f6" height="200" width="100%" alt="Image will appear here" />
                                                            </div>
                                                            <div id="divFingerF6" class="red hiddendiv">
                                                                <span class="white-text" style="font-size: Large">Scan fingerprint</span>
                                                            </div>
                                                            <br />

                                                            <div class="center">
                                                                <dx:ASPxButton runat="server" CssClass="transparent" AllowFocus="false" AutoPostBack="false" CausesValidation="false" UseSubmitBehavior="false" Width="25%" Text="">
                                                                    <Image Url="assets/noinfo.png" Width="24" Height="24"></Image>
                                                                    <ClientSideEvents Click="function(s,e){ SetFingerprint_NOINFO('f6', txtF6, txtF6T); }" />
                                                                </dx:ASPxButton>

                                                                <dx:ASPxButton runat="server" CssClass="transparent" AllowFocus="false" AutoPostBack="false" Width="25%" CausesValidation="false" UseSubmitBehavior="false" Text="">
                                                                    <Image Url="assets/amputee.png" Width="24" Height="24"></Image>
                                                                    <ClientSideEvents Click="function(s,e){ SetFingerprint_AMPUTEE('f6', txtF6, txtF6T);  }" />
                                                                </dx:ASPxButton>
                                                            </div>
                                                        </div>
                                                        <div class="col m2 s12">
                                                            <div style="font-weight: 800; font-size: large">Index</div>
                                                            <div style="min-height: 200px; border: 3px dotted #555;">
                                                                <img id="f7" height="200" width="100%" alt="Image will appear here" />
                                                            </div>
                                                            <div id="divFingerF7" class="red hiddendiv">
                                                                <span class="white-text" style="font-size: Large">Scan fingerprint</span>
                                                            </div>
                                                            <br />

                                                            <div class="center">
                                                                <dx:ASPxButton runat="server" CssClass="transparent" AllowFocus="false" AutoPostBack="false" CausesValidation="false" UseSubmitBehavior="false" Width="25%" Text="">
                                                                    <Image Url="assets/noinfo.png" Width="24" Height="24"></Image>
                                                                    <ClientSideEvents Click="function(s,e){ SetFingerprint_NOINFO('f7', txtF7, txtF7T); }" />
                                                                </dx:ASPxButton>

                                                                <dx:ASPxButton runat="server" CssClass="transparent" AllowFocus="false" AutoPostBack="false" Width="25%" CausesValidation="false" UseSubmitBehavior="false" Text="">
                                                                    <Image Url="assets/amputee.png" Width="24" Height="24"></Image>
                                                                    <ClientSideEvents Click="function(s,e){ SetFingerprint_AMPUTEE('f7', txtF7, txtF7T);  }" />
                                                                </dx:ASPxButton>
                                                            </div>
                                                        </div>
                                                        <div class="col m2 s12">
                                                            <div style="font-weight: 800; font-size: large">Middle</div>
                                                            <div style="min-height: 200px; border: 3px dotted #555;">
                                                                <img id="f8" height="200" width="100%" alt="Image will appear here" />
                                                            </div>
                                                            <div id="divFingerF8" class="red hiddendiv">
                                                                <span class="white-text" style="font-size: Large">Scan fingerprint</span>
                                                            </div>
                                                            <br />

                                                            <div class="center">
                                                                <dx:ASPxButton runat="server" CssClass="transparent" AllowFocus="false" AutoPostBack="false" CausesValidation="false" UseSubmitBehavior="false" Width="25%" Text="">
                                                                    <Image Url="assets/noinfo.png" Width="24" Height="24"></Image>
                                                                    <ClientSideEvents Click="function(s,e){ SetFingerprint_NOINFO('f8', txtF8, txtF8T); }" />
                                                                </dx:ASPxButton>

                                                                <dx:ASPxButton runat="server" CssClass="transparent" AllowFocus="false" AutoPostBack="false" Width="25%" CausesValidation="false" UseSubmitBehavior="false" Text="">
                                                                    <Image Url="assets/amputee.png" Width="24" Height="24"></Image>
                                                                    <ClientSideEvents Click="function(s,e){ SetFingerprint_AMPUTEE('f8', txtF8, txtF8T);  }" />
                                                                </dx:ASPxButton>
                                                            </div>
                                                        </div>
                                                        <div class="col m2 s12">
                                                            <div style="font-weight: 800; font-size: large">Ring</div>
                                                            <div style="min-height: 200px; border: 3px dotted #555;">
                                                                <img id="f9" height="200" width="100%" alt="Image will appear here" />
                                                            </div>
                                                            <div id="divFingerF9" class="red hiddendiv">
                                                                <span class="white-text" style="font-size: Large">Scan fingerprint</span>
                                                            </div>
                                                            <br />

                                                            <div class="center">
                                                                <dx:ASPxButton runat="server" CssClass="transparent" AllowFocus="false" AutoPostBack="false" CausesValidation="false" UseSubmitBehavior="false" Width="25%" Text="">
                                                                    <Image Url="assets/noinfo.png" Width="24" Height="24"></Image>
                                                                    <ClientSideEvents Click="function(s,e){ SetFingerprint_NOINFO('f9', txtF9, txtF9T); }" />
                                                                </dx:ASPxButton>

                                                                <dx:ASPxButton runat="server" CssClass="transparent" AllowFocus="false" AutoPostBack="false" Width="25%" CausesValidation="false" UseSubmitBehavior="false" Text="">
                                                                    <Image Url="assets/amputee.png" Width="24" Height="24"></Image>
                                                                    <ClientSideEvents Click="function(s,e){ SetFingerprint_AMPUTEE('f9', txtF9, txtF9T);  }" />
                                                                </dx:ASPxButton>
                                                            </div>
                                                        </div>
                                                        <div class="col m2 s12">
                                                            <div style="font-weight: 800; font-size: large">Little</div>
                                                            <div style="min-height: 200px; border: 3px dotted #555;">
                                                                <img id="f10" height="200" width="100%" alt="Image will appear here" />
                                                            </div>
                                                            <div id="divFingerF10" class="red hiddendiv">
                                                                <span class="white-text" style="font-size: Large">Scan fingerprint</span>
                                                            </div>
                                                            <br />

                                                            <div class="center">
                                                                <dx:ASPxButton runat="server" CssClass="transparent" AllowFocus="false" AutoPostBack="false" CausesValidation="false" UseSubmitBehavior="false" Width="25%" Text="">
                                                                    <Image Url="assets/noinfo.png" Width="24" Height="24"></Image>
                                                                    <ClientSideEvents Click="function(s,e){ SetFingerprint_NOINFO('f10', txtF10, txtF10T); }" />
                                                                </dx:ASPxButton>

                                                                <dx:ASPxButton runat="server" CssClass="transparent" AllowFocus="false" AutoPostBack="false" Width="25%" CausesValidation="false" UseSubmitBehavior="false" Text="">
                                                                    <Image Url="assets/amputee.png" Width="24" Height="24"></Image>
                                                                    <ClientSideEvents Click="function(s,e){ SetFingerprint_AMPUTEE('f10', txtF10, txtF10T);  }" />
                                                                </dx:ASPxButton>
                                                            </div>
                                                        </div>
                                                    </div>


                                                    <div class="row">
                                                        <div class="col s12 m6 offset-m3">
                                                            <dx:ASPxButton runat="server" AutoPostBack="false" CausesValidation="false" UseSubmitBehavior="false" Text="NEXT" Width="100%">
                                                                <ClientSideEvents Click="function(s,e) { GoToVerification(); }" />
                                                            </dx:ASPxButton>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <div id="validationBasicInfoGroup" class="hiddendiv">

                                        <div class="col s12">
                                            <div class="card grey lighten-4">
                                                <div class="card-content ">
                                                    <div class="row">
                                                        <div class="col m8 s12">
                                                            <span class="card-title">Basic Information</span>
                                                            <hr />
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:TabPage>
                <dx:TabPage Name="tabVerification" Text="tabVerification">
                    <TabTextTemplate>
                        <span>Verification</span> <i class="fa fa-chevron-right"></i><i class="fa fa-chevron-right"></i>
                    </TabTextTemplate>
                    <ContentCollection>
                        <dx:ContentControl>

                            <div class="row">
                                <div class="col s12 m3">
                                </div>
                                <div class="col s12 m9">
                                    <dx:ASPxPageControl runat="server" ClientInstanceName="pageControlVerification" TabPosition="Left" Width="100%" ActiveTabIndex="0">
                                        <TabPages>
                                            <dx:TabPage Name="tabARPSVerification" Text="ARPS Verification">
                                                <ContentCollection>
                                                    <dx:ContentControl>
                                                        <dx:ASPxGridView Width="100%" runat="server" ID="gridARPS" ClientInstanceName="gridARPS" AutoGenerateColumns="False" OnCustomCallback="gridARPS_CustomCallback">
                                                            <Images>
                                                                <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
                                                            </Images>
                                                            <SettingsLoadingPanel ImagePosition="Top" />

                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                            <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />
                                                            <SettingsPager Position="Top" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                            </SettingsPager>
                                                            <Styles>
                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                            </Styles>
                                                            <Columns></Columns>
                                                        </dx:ASPxGridView>
                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:TabPage>
                                        </TabPages>
                                    </dx:ASPxPageControl>
                                </div>
                            </div>









                        </dx:ContentControl>
                    </ContentCollection>
                </dx:TabPage>
                <dx:TabPage Name="tabAddInfo" Text="Additional Info">
                    <TabTextTemplate>
                        <span>ADDITIONAL INFO</span> <i class="fa fa-chevron-right"></i><i class="fa fa-chevron-right"></i>
                    </TabTextTemplate>
                    <ContentCollection>
                        <dx:ContentControl>

                            <div id="validationSubjectPhoto" class="row">
                                <div class="col s4">
                                    <div class="card grey lighten-4">
                                        <div class="card-content ">

                                            <span class="card-title">Photo Capturing

                                                

                                            </span>
                                            <hr />
                                            <div class="row">
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>


                            <%--<div id="validationFingerprintsGroup" class="row">
                                <div class="col s12">
                                    <div class="card grey lighten-4">
                                        <div class="card-content ">

                                            <span class="card-title">Fingerprint Capturing
                                                 <dx:ASPxButton runat="server" CssClass="" AutoPostBack="false" CausesValidation="false" AllowFocus="false" UseSubmitBehavior="false" Text="Scan Fingerprints">
                                                     <ClientSideEvents Click="function(s,e) { StartFingerprintCapturing(); }" />
                                                 </dx:ASPxButton>

                                            </span>
                                            <hr />

                                            <div class="row">
                                                <div class="col s12">
                                                </div>
                                            </div>


                                           
                                                <div class="col m1 s12"></div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>--%>


                            <div id="validationPHAddressGroup" class="row">
                                <div class="col s12">
                                    <div class="card grey lighten-4">
                                        <div class="card-content ">

                                            <span class="card-title">Philippine Address</span>
                                            <hr />
                                            <div class="row">
                                                <div class="col s12">
                                                    <div class=" ">
                                                    </div>
                                                </div>

                                            </div>


                                        </div>
                                    </div>
                                </div>
                            </div>

                        </dx:ContentControl>
                    </ContentCollection>
                </dx:TabPage>
            </TabPages>
        </dx:ASPxPageControl>




    </div>

    <dx:ASPxPopupControl runat="server" ID="popupFingerprint" Width="300" ClientInstanceName="popupFingerprint" ShowCloseButton="false" AutoUpdatePosition="true" PopupAction="None" PopupAlignCorrection="Auto" Modal="true" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" CloseAction="None" HeaderText="Loading. Please wait..." ShowHeader="false">

        <ContentCollection>
            <dx:PopupControlContentControl>

                <br />

                <div class="row">
                    <div class="col s12">
                        <h6 class="center text-darken-4">Please capture the fingerprint.
                        </h6>
                    </div>
                </div>

                <div class="row">
                    <div class="col s12">
                        <div class="center">
                            <dx:ASPxImage runat="server" CssClass="center" ImageUrl="../assets/images/rolling.svg" Width="80" Height="80"></dx:ASPxImage>
                        </div>

                    </div>
                </div>

                <div class="row">
                    <div class="col s12">
                        <dx:ASPxButton runat="server" Width="100%" AutoPostBack="false" CssClass="right orange white-text" AllowFocus="false" CausesValidation="false" UseSubmitBehavior="false" Text="Cancel">
                            <ClientSideEvents Click="function(s,e) { CancelFingerprintCapturing(); }" />
                        </dx:ASPxButton>
                    </div>
                </div>




            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <div class="container row hiddendiv">

        <div class="col s12">
            <%-- PASSPORT IMAGE VALUE --%>
            <dx:ASPxTextBox runat="server" ID="txtBiopage" Caption="txtBiopage" CaptionSettings-Position="Top" ClientInstanceName="txtBiopage"></dx:ASPxTextBox>
            <dx:ASPxTextBox runat="server" ID="txtCroppedPhoto" Caption="txtCroppedPhoto" CaptionSettings-Position="Top" ClientInstanceName="txtCroppedPhoto"></dx:ASPxTextBox>
            <dx:ASPxTextBox runat="server" ID="txtRfidPhoto" Caption="txtRfidPhoto" ClientInstanceName="txtRfidPhoto" CaptionSettings-Position="Top"></dx:ASPxTextBox>


            <%-- SUBJECT PHOTO VALUE --%>
            <dx:ASPxTextBox runat="server" ID="txtSubjectPhoto" Caption="txtSubjectPhoto" ClientInstanceName="txtSubjectPhoto" CaptionSettings-Position="Top"></dx:ASPxTextBox>

            <%-- FINGER IMAGE VALUE --%>
            <dx:ASPxTextBox runat="server" ID="txtF1" Caption="txtF1" ClientInstanceName="txtF1" CaptionSettings-Position="Top"></dx:ASPxTextBox>
            <dx:ASPxTextBox runat="server" ID="txtF2" Caption="txtF2" ClientInstanceName="txtF2" CaptionSettings-Position="Top"></dx:ASPxTextBox>
            <dx:ASPxTextBox runat="server" ID="txtF3" Caption="txtF3" ClientInstanceName="txtF3" CaptionSettings-Position="Top"></dx:ASPxTextBox>
            <dx:ASPxTextBox runat="server" ID="txtF4" Caption="txtF4" ClientInstanceName="txtF4" CaptionSettings-Position="Top"></dx:ASPxTextBox>
            <dx:ASPxTextBox runat="server" ID="txtF5" Caption="txtF5" ClientInstanceName="txtF5" CaptionSettings-Position="Top"></dx:ASPxTextBox>
            <dx:ASPxTextBox runat="server" ID="txtF6" Caption="txtF6" ClientInstanceName="txtF6" CaptionSettings-Position="Top"></dx:ASPxTextBox>
            <dx:ASPxTextBox runat="server" ID="txtF7" Caption="txtF7" ClientInstanceName="txtF7" CaptionSettings-Position="Top"></dx:ASPxTextBox>
            <dx:ASPxTextBox runat="server" ID="txtF8" Caption="txtF8" ClientInstanceName="txtF8" CaptionSettings-Position="Top"></dx:ASPxTextBox>
            <dx:ASPxTextBox runat="server" ID="txtF9" Caption="txtF9" ClientInstanceName="txtF9" CaptionSettings-Position="Top"></dx:ASPxTextBox>
            <dx:ASPxTextBox runat="server" ID="txtF10" Caption="txtF10" ClientInstanceName="txtF10" CaptionSettings-Position="Top"></dx:ASPxTextBox>

            <%-- FINGER TEMPLATE VALUE --%>
            <dx:ASPxTextBox runat="server" ID="txtF1T" Caption="txtF1T" ClientInstanceName="txtF1T" CaptionSettings-Position="Top"></dx:ASPxTextBox>
            <dx:ASPxTextBox runat="server" ID="txtF2T" Caption="txtF2T" ClientInstanceName="txtF2T" CaptionSettings-Position="Top"></dx:ASPxTextBox>
            <dx:ASPxTextBox runat="server" ID="txtF3T" Caption="txtF3T" ClientInstanceName="txtF3T" CaptionSettings-Position="Top"></dx:ASPxTextBox>
            <dx:ASPxTextBox runat="server" ID="txtF4T" Caption="txtF4T" ClientInstanceName="txtF4T" CaptionSettings-Position="Top"></dx:ASPxTextBox>
            <dx:ASPxTextBox runat="server" ID="txtF5T" Caption="txtF5T" ClientInstanceName="txtF5T" CaptionSettings-Position="Top"></dx:ASPxTextBox>
            <dx:ASPxTextBox runat="server" ID="txtF6T" Caption="txtF6T" ClientInstanceName="txtF6T" CaptionSettings-Position="Top"></dx:ASPxTextBox>
            <dx:ASPxTextBox runat="server" ID="txtF7T" Caption="txtF7T" ClientInstanceName="txtF7T" CaptionSettings-Position="Top"></dx:ASPxTextBox>
            <dx:ASPxTextBox runat="server" ID="txtF8T" Caption="txtF8T" ClientInstanceName="txtF8T" CaptionSettings-Position="Top"></dx:ASPxTextBox>
            <dx:ASPxTextBox runat="server" ID="txtF9T" Caption="txtF9T" ClientInstanceName="txtF9T" CaptionSettings-Position="Top"></dx:ASPxTextBox>
            <dx:ASPxTextBox runat="server" ID="txtF10T" Caption="txtF10T" ClientInstanceName="txtF10T" CaptionSettings-Position="Top"></dx:ASPxTextBox>
        </div>


    </div>






    <asp:SqlDataSource runat="server" ID="dsCitizenship" ConnectionString='<%$ ConnectionStrings:CONN_EXPATS %>' ProviderName='<%$ ConnectionStrings:CONN_EXPATS.ProviderName %>' SelectCommand='SELECT "Alpha3Code", UPPER("Country") as Country FROM "LkCountries" ORDER BY "Country"'></asp:SqlDataSource>




    <script src="../assets/js/signalr/dist/browser/signalr.js"></script>
    <script src="js/registration_signalr.js"></script>
    <script src="../assets/sweetalert/sweetalert.min.js"></script>


    <script>



        // trigger to download


        function InitializeValuesFromLocalStorage() {
            // alert(localStorage.getItem('PassportNumber'));
            txtPassportNumber.SetValue(localStorage.getItem('PassportNumber'));
        }
        async function GetCountries() {
            debugger;
            var countries = localStorage.getItem('countries');
            if (countries == null) {
                const f = await fetch("GetCountries.ashx");
                if (f.status == "200") {
                    countries = await f.text();
                    localStorage.setItem("countries", countries);
                }
            }
            var ds = JSON.parse(countries);
            for (const x of ds) {
                cboCitz.AddItem("(" + x.ALPHA3CODE + ") " + x.COUNTRY, x.COUNTRY);
                cboIssuedAt.AddItem("(" + x.ALPHA3CODE + ") " + x.COUNTRY, x.COUNTRY);
            }
        }
        async function GetCities() {
            var cities = localStorage.getItem('cities');
            if (cities == null) {
                const f = await fetch("GetCities.ashx");
                if (f.status == "200") {
                    cities = await f.text();
                    localStorage.setItem("cities", cities);
                }
            }
            var ds = JSON.parse(cities);
            for (const x of ds) {
                cboCity.AddItem("(" + x.PROVINCE + ") " + x.CITY, x.CITYID);
            }
        }
        async function GetBarangay() {
            var barangay = localStorage.getItem('barangay');
            if (barangay == null) {
                const f = await fetch("GetBarangay.ashx");
                if (f.status == "200") {
                    barangay = await f.text();
                    localStorage.setItem("barangay", barangay);
                }
            }
            var ds = JSON.parse(barangay);

            barangayds = ds;
        }
        async function GetImageNoInfoAndAmputee() {

            var noinfo = localStorage.getItem('noinfo');
            if (noinfo == null) {
                const f = await fetch("assets/noinfo.png");
                if (f.status == "200") {
                    const blob = await f.blob();
                    var reader = new FileReader();
                    reader.readAsDataURL(blob);
                    reader.onloadend = function () {
                        localStorage.setItem("noinfo", reader.result);
                    }
                }
            }

            var amputee = localStorage.getItem('amputee');
            if (amputee == null) {
                const f = await fetch("assets/amputee.png");
                if (f.status == "200") {
                    const blob = await f.blob();
                    var reader = new FileReader();
                    reader.readAsDataURL(blob);
                    reader.onloadend = function () {
                        localStorage.setItem("amputee", reader.result);
                    }
                }
            }

        }
        //InitializeValuesFromLocalStorage();

        GetCountries();
        GetCities();
        GetBarangay();

        GetImageNoInfoAndAmputee();

        var barangayds;

        var captureOrigPhoto;
        var captureCroppedPhoto;

    </script>

</asp:Content>
