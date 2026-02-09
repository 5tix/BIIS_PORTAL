<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="index-report.aspx.cs" Inherits="BIIS_PORTAL.Index_Digitization.Admin.index_report" Async="true" %>

<%@ Register Assembly="DevExpress.XtraReports.v23.2.Web.WebForms, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraReports.Web" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        const queryString = window.location.search;
        const urlParams = new URLSearchParams(queryString);
        const Page_Type = urlParams.get('Page');
        const ProfileID = urlParams.get('ReportID');
        const Generate = urlParams.get('Generate');

        (function () {
            var param = 'ParentID';
            var ProfileID = 'ReportID';
            var PageType = 'Page';
            var Generate = 'Generate';
            if (location.search.indexOf(ProfileID + '=') !== -1) {
                var replace = '';
                try {
                    var url = new URL(location);
                    url.searchParams.delete(ProfileID);
                    replace = url.href;
                } catch (ex) {
                    var regExp = new RegExp('[?&]' + ProfileID + '=.*$');
                    replace = location.search.replace(regExp, '');
                    replace = location.pathname + replace + location.hash;
                }
                history.replaceState(null, '', replace);
            }
            if (location.search.indexOf(PageType + '=') !== -1) {
                var replace = '';
                try {
                    var url = new URL(location);
                    url.searchParams.delete(PageType);
                    replace = url.href;
                } catch (ex) {
                    var regExp = new RegExp('[?&]' + PageType + '=.*$');
                    replace = location.search.replace(regExp, '');
                    replace = location.pathname + replace + location.hash;
                }
                history.replaceState(null, '', replace);
            }
            if (location.search.indexOf(Generate + '=') !== -1) {
                var replace = '';
                try {
                    var url = new URL(location);
                    url.searchParams.delete(Generate);
                    replace = url.href;
                } catch (ex) {
                    var regExp = new RegExp('[?&]' + Generate + '=.*$');
                    replace = location.search.replace(regExp, '');
                    replace = location.pathname + replace + location.hash;
                }
                history.replaceState(null, '', replace);
            }


        })();
        function DisableParameters(s, e) {
            var rightpanelPart = e.GetById(DocumentViewer);
            var index = e.Elements.indexOf(rightpanelPart);
            e.Elements.splice(index, 1);
        }
        function onBackClick() {
            if (Page_Type == "User")
                window.open('/index-digitization/user/index-user.aspx', '_self');
            if (Page_Type == "Report")
                window.open('/index-digitization/admin/index-report-generate.aspx', '_self');
            else
                window.open('/index-digitization/user/index-user.aspx', '_self');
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
    <h4 style="color: black; text-align: center">BUREAU OF IMMIGRATION</h4>
    <h5 style="color: black; text-align: center">REPORT PREVIEW</h5>
    <div class="container">
        <div class="row">
            <div class="col s12">
                <dx:ASPxWebDocumentViewer ID="DocumentViewer" ClientInstanceName="DocumentViewer" runat="server" ViewStateMode="Inherit">
                    <ClientSideEvents CustomizeElements="DisableParameters" />
                </dx:ASPxWebDocumentViewer>
            </div>
        </div>
    </div>
</asp:Content>
