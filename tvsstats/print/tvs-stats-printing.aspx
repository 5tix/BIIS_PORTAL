<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="tvs-stats-printing.aspx.cs" Inherits="BIIS_PORTAL.tvsstats.print.tvs_stats_printing" %>

<%@ Register Assembly="DevExpress.XtraReports.v23.2.Web.WebForms, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraReports.Web" TagPrefix="dx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
              <dx:ASPxButton runat="server" ID="btn_print" Theme="Moderno" Text="Send To Printer" AutoPostBack="false" Width="100%">
                <ClientSideEvents Click="function(s,e){ dv_msr.Print(); }" />
            </dx:ASPxButton>
            <%-- <dx:ASPxDocumentViewer Width="100%" runat="server" ID="dv_msr" ClientInstanceName="dv_msr" ToolbarMode="None">
    </dx:ASPxDocumentViewer>--%>
            <dx:ASPxWebDocumentViewer Width="100%" runat="server" ID="dv_msr" ClientInstanceName="dv_msr" ToolbarMode="None"></dx:ASPxWebDocumentViewer>
        </div>
    </form>
</body>
</html>
