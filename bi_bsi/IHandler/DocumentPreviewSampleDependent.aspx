<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DocumentPreviewSampleDependent.aspx.cs" Inherits="BIIS_PORTAL.bi_bsi.IHandler.DocumentPreviewSampleDependent" Async="true" %>

<%@ Register Assembly="DevExpress.XtraReports.v23.2.Web.WebForms, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraReports.Web" TagPrefix="dx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link rel="stylesheet" href="assets/css/materialize.min.css" type="text/css" />
    <link rel="stylesheet" href="assets/css/font-awesome.min.css" type="text/css" />
    <link rel="stylesheet" href="assets/css/main.css" type="text/css" />
    <script src="/assets/js/jquery-3.1.1.min.js"></script>
    <script src="/assets/js/materialize.min.js"></script>
    <script type="text/javascript">

</script>
    <style>
        .dx-menu-item-popout {
            visibility: hidden;
        }

        .dx-dropdowneditor-icon {
            visibility: hidden;
        }

        .dx-shadow dxd-border-secondary dxrd-tab-panel-wrapper dxrd-tab-panel-right {
            visibility: hidden;
        }

        #ctl00_navTop {
            display: none;
        }

        .dx-designer-viewport .dxd-back-contrast .dxd-back-highlighted.dxd-state-active, .dx-designer-viewport .dxd-back-contrast .dxd-back-highlighted.dxd-state-active:hover, .dx-designer-viewport .dxd-back-contrast .dxd-back-highlighted:hover {
            display: none;
        }

        .dxrd-designer-wrapper .dx-shadow.dxrd-tab-panel-right {
            right: 0;
            z-index: 1;
            display: none;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h4 style="color: black; text-align: center">RA 9225 CERTFICATE OF RETENTION</h4>
            <h5 style="color: black; text-align: center">REPORT PREVIEW</h5>
            <dx:ASPxWebDocumentViewer ID="ReportViewer" runat="server" Width="100%" ClientInstanceName="DocViewer">
            </dx:ASPxWebDocumentViewer>
        </div>
    </form>
</body>
</html>
