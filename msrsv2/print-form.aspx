<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="print-form.aspx.cs" Inherits="BIIS_PORTAL.msrsv2.print_form" %>

<%@ Register Assembly="DevExpress.XtraReports.v23.2.Web.WebForms, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraReports.Web" TagPrefix="dx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <div>
                <dx:ASPxButton runat="server" ID="btn_print" Theme="Moderno" Text="Send To Printer" AutoPostBack="false" Width="100%">
                    <ClientSideEvents Click="function(s,e){ dv_msr.Print(); }" />
                </dx:ASPxButton>
                <dx:ASPxWebDocumentViewer Width="100%" runat="server" ID="dv_msr" ClientInstanceName="dv_msr" ToolbarMode="None"></dx:ASPxWebDocumentViewer>
            </div>
        </div>
    </form>
</body>
</html>
