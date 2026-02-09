<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ecc-printingreport.aspx.cs" Inherits="BIIS_PORTAL.ecc_approval.Approval.ecc_prntingreport" %>

<%@ Register Assembly="DevExpress.XtraReports.v23.2.Web.WebForms, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraReports.Web" TagPrefix="dx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        const queryString = window.location.search;
        const urlParams = new URLSearchParams(queryString);
        const Page_Type = urlParams.get('Page');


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
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <h4 style="color: black; text-align: center">EMIGRATION CLEARANCE CERTIFICATE</h4>
    <h5 style="color: black; text-align: center">REPORT PREVIEW</h5>
    <div class="container">
        <div class="row">
            <div class="col s12">
                <a href="#" onclick="onBackClick()" class="flow-text"><i class="fa fa-long-arrow-left" style="padding-left: 20px"></i>&nbsp;Back to Main</a>
                <dx:ASPxWebDocumentViewer ID="DocumentViewer" ClientInstanceName="DocumentViewer" runat="server" ViewStateMode="Inherit">
                    <ClientSideEvents CustomizeElements="DisableParameters" />
                </dx:ASPxWebDocumentViewer>
            </div>
        </div>
    </div>
</asp:Content>
