<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="DocumentICDependent.aspx.cs" Inherits="BIIS_PORTAL.bi_bsi.IHandler.DocumentICDependent" Async="true" %>

<%@ Register Assembly="DevExpress.XtraReports.v23.2.Web.WebForms, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraReports.Web" TagPrefix="dx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function DisableParameters(s, e) {
            var rightpanelPart = e.GetById(DocumentViewer);
            var index = e.Elements.indexOf(rightpanelPart);
            e.Elements.splice(index, 1);
        }
        function onBackClick() {
            if (Page_Type == "Resend")
                window.open('/ecc-approval/approval/ecc-printing-form.aspx', '_self');
            else
                window.open('/ecc-approval/approval/ecc-approval-form.aspx', '_self');
        }
    </script>
    <style>
        .dx-menu-item-popout {
            visibility: hidden;
        }

        .dx-dropdowneditor-icon {
            visibility: hidden;
        }

        .dx-shadow dxd-border-secondary dxrd-tab-panel-wrapper dxrd-tab-panel-right {
            visibility: hidden;
        }
           .dxrd-designer-wrapper .dx-shadow.dxrd-tab-panel-right {
            right: 0;
            z-index: 1;
            display: none;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <h4 style="color: black; text-align: center">RA 9225 CERTFICATE OF RETENTION</h4>
    <h5 style="color: black; text-align: center">REPORT PREVIEW</h5>
    <div class="container">
        <div class="row">
            <div class="col s12">
                <a href="#" onclick="onBackClick()" class="flow-text"><i class="fa fa-long-arrow-left" style="padding-left: 20px"></i>&nbsp;Back to Main</a>
                <dx:ASPxWebDocumentViewer ID="ReportViewer" runat="server" Width="100%" ClientInstanceName="DocViewer">
                </dx:ASPxWebDocumentViewer>
            </div>
        </div>
    </div>
</asp:Content>
