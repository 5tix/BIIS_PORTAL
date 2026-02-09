<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="rmain.aspx.cs" Inherits="BIIS_PORTAL.bidb.bidbmain" %>

<%@ Register Assembly="DevExpress.Dashboard.v23.2.Web.WebForms, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.DashboardWeb" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link href="dshbresources/styles.css" rel="stylesheet" />
    <script src="dshbresources/scripts.js" type="text/javascript"></script>
    <style type="text/css">
        * {
            font-family: Abel !important;
        }
        /*.body {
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
        }*/
    </style>
     <script type="text/javascript">
         function dashboardRefresh() {
             dshbrdmain.ReloadData();
         }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
     <dx:ASPxTimer ID="tToday" Interval="3000" ClientInstanceName="tToday" runat="server">
            <ClientSideEvents Tick="dashboardRefresh" />
        </dx:ASPxTimer>
    <div class="content">
        <dx:ASPxDashboard
            EnableCustomSql="true"
            ID="dshbrdmain" runat="server"
            ClientInstanceName="dshbrdmain"
            Height="100%"
            WorkingMode="Viewer"
            AllowExportDashboardItems="True"
            AllowExecutingCustomSql="true"
            IncludeDashboardIdToUrl="True"
            IncludeDashboardStateToUrl="True"
            OnDashboardLoading="dshbrdmain_DashboardLoading"
            OnDataLoading="dshbrdmain_DataLoading">
            <ClientSideEvents
                CustomizeMenuItems="onCustomizeMenuItems"
                BeforeRender="onBeforeRender"
                DashboardChanged="onDashboardChanged" />
        </dx:ASPxDashboard>
        <div id="popupContainer">
            <div id="textBoxContainer"></div>
        </div>
    </div>

    <script src="dshbresources/d3.v4.min.js"></script>
    <script src="dshbresources/d3-funnel.min.js"></script>
    <script src="dshbresources/funnel.min.js"></script>
    <script src="dshbresources/online-map-extension.min.js"></script>
    <script src="dshbresources/webpage-extension.min.js"></script>
    <script src="dshbresources/extension.js"></script>
    <script src="dshbresources/icons.js"></script>
    <script src="dshbresources/popup.js"></script>
</asp:Content>
