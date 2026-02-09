<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DocumentPreview.aspx.cs" Inherits="BIIS_PORTAL.bi_bsi.IHandler.DocumentPreview" Async="true" %>

<%@ Register TagPrefix="uc" TagName="PdfViewer" Src="~/bi_bsi/IHandler/PdfViewer.ascx" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <!--Import Google Icon Font-->
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet" />
    <!--Let browser know website is optimized for mobile-->
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons" />
    <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Roboto|Varela+Round" />
    <link rel="stylesheet" href="../Content/Css/application-evaluation.css" />
    <script type="text/javascript" src="../Content/Javascript/application.js"></script>
    <title></title>
</head>
<body onload="DocumanetCallback.PerformCallback()">
    <form id="form1" runat="server">
        <div class="1">
            <div class="row">
                <div class="col s12">
                    <dx:ASPxCallbackPanel ID="DocumentCallback" ClientInstanceName="DocumanetCallback" runat="server" OnCallback="DocumentCallback_Callback" Width="100%" Paddings-Padding="0">
                        <SettingsLoadingPanel Enabled="false" />
                        <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Loading Information.....'); LoadingPanel.Show();}" EndCallback="function(s,e){LoadingPanel.Hide();}" />
                        <PanelCollection>
                            <dx:PanelContent>
                                <div class="center-align" style="padding-left: 18px">
                                    <uc:PdfViewer ID="viewer" runat="server" Width="100%" />
                                    <dx:ASPxBinaryImage ID="BinaryImage" CssClass="responsive-img" runat="server" EnableServerResize="True" ShowLoadingImage="false" ImageSizeMode="FitProportional" >
                                    </dx:ASPxBinaryImage>
                                </div>
                            </dx:PanelContent>
                        </PanelCollection>
                    </dx:ASPxCallbackPanel>
                </div>
            </div>
        </div>
    </form>
    <dx:ASPxLoadingPanel ID="LoadingPanel" runat="server" ClientInstanceName="LoadingPanel" Modal="true" Width="10%" LoadingDivStyle-Opacity="50" ImagePosition="Left" ImageSpacing="10px" />
    <link rel="stylesheet" type="text/css" href="../Content/Css/materialize.min.css" media="screen" />
</body>
</html>
