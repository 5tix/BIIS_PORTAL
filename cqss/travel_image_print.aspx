<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="travel_image_print.aspx.cs" Inherits="BIIS_PORTAL.cqss.travel_image_print" %>
<%@ Register Assembly="DevExpress.XtraReports.v23.2.Web.WebForms, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraReports.Web" TagPrefix="dx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>


            <div class="container">
          <dx:ASPxDocumentViewer  ID="ASPxDocumentViewer1" ClientInstanceName="ASPxDocumentViewer1"  runat="server">
      <%--  <ClientSideEvents Init="function(s,e){ ASPxDocumentViewer1.SaveToWindow('PDF');}" />--%>
                </dx:ASPxDocumentViewer>
    </div>

        </div>
    </form>
</body>
</html>
