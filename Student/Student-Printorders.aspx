<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Student-Printorders.aspx.cs" Inherits="BIIS_PORTAL.Student.Student_Printorders" %>

<%@ Register Assembly="DevExpress.XtraReports.v23.2.Web.WebForms, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraReports.Web" TagPrefix="dx" %>
<!DOCTYPE html>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <dx:ASPxDocumentViewer ID="ASPxDocumentViewer1" runat="server">
                <%--<ClientSideEvents Init="function(s,e){ ASPxDocumentViewer1.SaveToWindow('PDF');}" />--%>
            </dx:ASPxDocumentViewer>
        </div>
    </form>
</body>
</html>
