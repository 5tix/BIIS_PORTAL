<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="document_viewer.aspx.cs" Inherits="BIIS_PORTAL.cash.document_viewer" Async="true" %>

<%@ Register Assembly="DevExpress.XtraReports.v23.2.Web.WebForms, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraReports.Web" TagPrefix="dx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <dx:ASPxWebDocumentViewer ID="documentViewer" ClientInstanceName="documentViewer" Width="100%" runat="server"></dx:ASPxWebDocumentViewer>
    </form>
</body>
</html>
