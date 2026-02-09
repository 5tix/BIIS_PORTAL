<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="fullscreen-mode.aspx.cs" Inherits="BIIS_PORTAL.drsc.fullscreen_mode" %>

<%@ Register Assembly="DevExpress.Dashboard.v23.2.Web.WebForms, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.DashboardWeb" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link href="dshbresources/styles.css" rel="stylesheet" />
    <script src="dshbresources/scripts.js" type="text/javascript"></script>
    <style type="text/css">
        .body {
            font-family: Abel !important;
        }

        .dx-dashboard-widget-container .dx-dashboard-surface {
            position: absolute;
            left: 80px;
            top: 0;
            right: 0;
            bottom: 0;
            background-color: #6d6d6d;
        }

        .dx-dashboard-title .dx-dashboard-title-text {
            overflow: hidden;
            -ms-text-overflow: ellipsis;
            text-overflow: ellipsis;
            white-space: nowrap;
            display: inline-block;
            float: left;
            color: white;
        }

        .dx-dashboard-widget-container .dx-dashboard-surface .dx-layout-item-wrapper .dx-layout-item-container {
            overflow: hidden;
            border-color: #525252;
        }

        .dx-dashboard-item-header {
            background: #5a5a5a;
            border-bottom: 1px solid #e1e1e1;
            font-family: 'Segoe UI', Helvetica, 'Droid Sans', Tahoma, Geneva, sans-serif;
        }

            .dx-dashboard-item-header .dx-dashboard-item-header-text {
                color: white;
            }

        .dx-datagrid-headers {
            color: #ffffff;
            background-color: #5a5a5a;
            font-weight: normal;
            -ms-touch-action: pinch-zoom;
            touch-action: pinch-zoom;
        }

        * {
            font-family: Abel !important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="content">
         <dx:ASPxDashboard runat="server" ID="dshbrdmain" WorkingMode="ViewerOnly" Width="100%" Height="100%">
            </dx:ASPxDashboard>

         <dx:ASPxLabel runat="server" Text=""></dx:ASPxLabel>
        <div class="col s12 row">
           
        </div>
        <div class="col s12 row">
           
        </div>

    </div>

</asp:Content>
