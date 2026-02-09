<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="generate-report.aspx.cs" Inherits="BIIS_PORTAL.payroll.generate_report" %>

<%@ Register Assembly="DevExpress.XtraReports.v23.2.Web.WebForms, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraReports.Web" TagPrefix="dx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style>
        #ctl00_navTop, .page-footer {
            display: none;
        }

        body {
            background: transparent;
        }

        * {
            font-family: Abel !important;
        }
        .dx-designer .dx-texteditor:not(.dx-multiline):not(.dx-textarea) .dx-texteditor-input {
            font-size: 12px;
            margin: -10px 0 0 10px;
        }
    </style>
    <script type="text/javascript">
        function OnToolbarItemClick(s, e) {
            if (IsExportToolbarCommand(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }
        }
        function IsExportToolbarCommand(command) {
            return command == "ExportToPDF" || command == "ExportToXLSX" || command == "ExportToXLS";
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxWebDocumentViewer ID="webdocvwrPayrollReport" runat="server"></dx:ASPxWebDocumentViewer>
    <dx:ASPxGridView ID="grdvwGSISRemit" ClientInstanceName="grdvwGSISRemit" runat="server" Width="100%" AutoGenerateColumns="true" KeyFieldName="ID" OnToolbarItemClick="grdvwGSISRemit_ToolbarItemClick" Visible="false" DataSourceID="datasrcGSISRemit">
        <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" />
        <Images>
            <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
        </Images>
        <EditFormLayoutProperties>
            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
            <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
        </EditFormLayoutProperties>
        <SettingsLoadingPanel ImagePosition="Top" />
        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" />
        <Settings  HorizontalScrollBarMode="Visible" />
        <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
        </SettingsPager>
        <SettingsSearchPanel Visible="false" />
        <Styles>
            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
        </Styles>
        <Toolbars>
            <dx:GridViewToolbar   Visible="true" ItemAlign="Right">
                <Items>
                    <dx:GridViewToolbarItem Text="Export" BeginGroup="true">
                        <Items>
                            <dx:GridViewToolbarItem Name="ExportToPDF" Text="PDF" />
                            <dx:GridViewToolbarItem Name="ExportToXLSX" Text="XLSX" />
                            <dx:GridViewToolbarItem Name="ExportToXLS" Text="XLS" />
                        </Items>
                    </dx:GridViewToolbarItem>
                </Items>
            </dx:GridViewToolbar>
        </Toolbars>        
    </dx:ASPxGridView>
    <dx:ASPxGridViewExporter ID="xportr" ExportEmptyDetailGrid="true" Landscape="true" ExportSelectedRowsOnly="false" runat="server"></dx:ASPxGridViewExporter>
    <asp:SqlDataSource ID="datasrcGSISRemit" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' ></asp:SqlDataSource>
</asp:Content>
