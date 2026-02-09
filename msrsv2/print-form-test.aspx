<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="print-form-test.aspx.cs" Inherits="BIIS_PORTAL.msrsv2.print_form_test" %>

<%@ Register Assembly="DevExpress.XtraReports.v23.2.Web.WebForms, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraReports.Web" TagPrefix="dx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <script type="text/javascript">  
        function PrintMe() { DocViewer.GetViewer().Print(); }
    </script>
</head>
<%--<body onload="PrintMe();">--%>
<body>
    <form id="form1" runat="server">
        <div>
            <div>
                <dx:ASPxDocumentViewer ID="ReportViewer1" runat="server" Width="100%" ClientInstanceName="DocViewer" OnCacheReportDocument="ReportViewer1_CacheReportDocument" OnRestoreReportDocumentFromCache="ReportViewer1_RestoreReportDocumentFromCache">
                </dx:ASPxDocumentViewer>
            </div>
        </div>
    </form>
</body>
</html>
