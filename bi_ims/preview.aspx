<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="preview.aspx.cs" Inherits="BIIS_PORTAL.bi_ims.preview" Async="true" %>
<%@ Register TagPrefix="customControl" TagName="PdfViewer" Src="~/bi_ims/pdfviewer.ascx" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <customControl:PdfViewer ID="pdfViewer" runat="server" Width="100%" />
    </form>
</body>
</html>
