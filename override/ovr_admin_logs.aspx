<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ovr_admin_logs.aspx.cs" Inherits="BIIS_PORTAL.OVERIDE.ovr_admin_logs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="row">
        <div class="col s12">
            <dx:ASPxCallback runat="server" ID="cb_admin_serch" ClientInstanceName="cb_admin_serch" OnCallback="cb_admin_serch_Callback">
                <ClientSideEvents EndCallback="function (s, e) {grid_vaislogs.Refresh();}" />
            </dx:ASPxCallback>
            <dx:ASPxGridView ID="grid_vais_adminlogs" ClientInstanceName="grid_vais_adminlogs" runat="server" Width="100%" DataSourceID="sql_vais_adminlogs" AutoGenerateColumns="False">
                <Images>
                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <SettingsLoadingPanel ImagePosition="Top" />
                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" EnableRowHotTrack="true" />
                <Settings ColumnMinWidth="90" />
                <SettingsCommandButton>
                    <CancelButton Text=" Cancel">
                        <Styles>
                            <Style CssClass="fa fa-times orange-text pull-right"></Style>
                        </Styles>
                    </CancelButton>
                    <UpdateButton Text="Save">
                        <Styles>
                            <Style CssClass="fa fa-save pull-right"></Style>
                        </Styles>
                    </UpdateButton>
                </SettingsCommandButton>
                <SettingsDataSecurity AllowDelete="false" AllowEdit="false" AllowInsert="false" />
                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" PageSize="10" Mode="ShowPager">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <SettingsSearchPanel CustomEditorID="txtSearch" />
                <Columns>
                    <dx:GridViewDataTextColumn FieldName="APPLIC_ID" VisibleIndex="0"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="OLD_VALUES" VisibleIndex="1"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="TABLE_NAME" VisibleIndex="2"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="LOCATION_ID" VisibleIndex="3"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DATE_UPDATED" SortOrder="Descending" VisibleIndex="4"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false" VisibleIndex="5"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="USERNAME" VisibleIndex="6"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="WORKSTATION_NAME" VisibleIndex="7"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="WORKSTATION_IP" VisibleIndex="8"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="ACTION" VisibleIndex="9"></dx:GridViewDataTextColumn>
                </Columns>
                <Styles>
                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                </Styles>
                <Toolbars>
                    <dx:GridViewToolbar   Visible="true">
                        <Items>
                            <dx:GridViewToolbarItem>
                                <Template>
                                    <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..." Width="300px"></dx:ASPxButtonEdit>
                                </Template>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                <Items>
                                    <dx:GridViewToolbarItem Name="ExportToPDF" Text="&#xf1c1; PDF" DisplayMode="Text" />
                                    <dx:GridViewToolbarItem Name="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                    <dx:GridViewToolbarItem Name="ExportToXLS" Text="&#xf1c3; XLS" />
                                </Items>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <Columns>
                </Columns>
            </dx:ASPxGridView>
        </div>
    </div>
    <asp:SqlDataSource ID="sql_vais_adminlogs" runat="server" ConnectionString='<%$ ConnectionStrings:BIVAIS_TEST_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_TEST_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT * FROM BIVAIS_LOGS ">
        <%--  <SelectParameters>
         <asp:SessionParameter SessionField="USER_ID" Name="USER_ID" DefaultValue="1" />
    </SelectParameters>--%>
    </asp:SqlDataSource>
</asp:Content>
