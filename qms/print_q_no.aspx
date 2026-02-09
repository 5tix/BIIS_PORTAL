<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="print_q_no.aspx.cs" Inherits="BIIS_PORTAL.qms.print_q_no" %>
<%@ Register Assembly="DevExpress.XtraReports.v23.2.Web.WebForms, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraReports.Web" TagPrefix="dx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
          <%--  <dx:ASPxCallbackPanel runat="server" ID="PRINTTAT" ClientInstanceName="PRINTTAT" OnCallback="PRINTTAT_Callback"> </dx:ASPxCallbackPanel>--%>
              <dx:ASPxDocumentViewer ID="ASPxDocumentViewer1" runat="server" ClientInstanceName="ASPxDocumentViewer1">
            <ClientSideEvents Init="function(s,e){ ASPxDocumentViewer1.SaveToWindow('PDF');}" />

                 <%-- <ClientSideEvents EndCallback="function(s,e){ PRINTTAT_Callback.PerformCallback();}" />--%>
            </dx:ASPxDocumentViewer>

            
        </div>
    </form>
</body>
</html>
