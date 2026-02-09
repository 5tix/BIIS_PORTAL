<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RequirementPreview.aspx.cs" Inherits="BIIS_PORTAL.bi_au.RequirementPreview" Async="true" %>
<%@ Register TagPrefix="custom" TagName="PdfViewerUserControl" Src="~/bi_au/PdfViewerUserControl.ascx" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <custom:PdfViewerUserControl ID="pdfViewer" runat="server" Width="100%" />
    </form>
</body>
</html>
