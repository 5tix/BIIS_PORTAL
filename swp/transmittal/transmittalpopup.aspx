<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="transmittalpopup.aspx.cs" Inherits="BIIS_PORTAL.swp.transmittal.transmittalpopup" %>

<%@ Register Assembly="DevExpress.XtraReports.v23.2.Web.WebForms, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraReports.Web" TagPrefix="dx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <dx:ASPxWebDocumentViewer Font-Names="FontAwesome" Width="100%" runat="server" ID="dvtrasmittal" ClientInstanceName="dvtrasmittal" ToolbarMode="None">
                <ClientSideEvents DocumentReady="function(s,e){ alert(); }"/>
            </dx:ASPxWebDocumentViewer>
        </div>
    </form>
</body>
</html>
