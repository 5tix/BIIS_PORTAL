<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="POD-item-logs.aspx.cs" Inherits="BIIS_PORTAL.inventory.pod_inventory.POD_item_logs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function toolbarclick(s, e) {
            if (Export(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }
        }
        function Export(command) {
            return command == "ExportToPDF" || command == "ExportToXLSX" || command == "ExportToXLS";
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <dx:ASPxGridViewExporter ID="export_logs" GridViewID="item_inventory_logs" FileName="ITEM LOGS" ExportEmptyDetailGrid="false" Landscape="true" ExportSelectedRowsOnly="true" runat="server"></dx:ASPxGridViewExporter>
            <dx:ASPxGridView ID="item_inventory_logs" OnToolbarItemClick="item_inventory_logs_ToolbarItemClick" runat="server" Width="100%" DataSourceID="MisdInventoryLogs" KeyFieldName="SERIAL_NO" AutoGenerateColumns="False">
                <ClientSideEvents ToolbarItemClick="toolbarclick" />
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
                    <UpdateButton Text=" Save">
                        <Styles>
                            <Style CssClass="fa fa-save pull-right"></Style>
                        </Styles>
                    </UpdateButton>
                </SettingsCommandButton>
                <SettingsDataSecurity AllowDelete="false" AllowEdit="false" AllowInsert="false" />
                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <SettingsSearchPanel CustomEditorID="txtSearch" />
                <Columns>
                    <dx:GridViewCommandColumn SelectAllCheckboxMode="AllPages" ShowSelectCheckbox="true" VisibleIndex="0"></dx:GridViewCommandColumn>
                    <dx:GridViewDataTextColumn Caption="ITEM TYPE" FieldName="ITEM_TYPE" VisibleIndex="2"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn Caption="ITEM MODEL" FieldName="ITEM_MODEL" VisibleIndex="1"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn Caption="SERIAL NO" FieldName="SERIAL_NO" VisibleIndex="0"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn Caption="DATE ACQUIRED" FieldName="DATE_ACQUIRED" VisibleIndex="3"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataDateColumn Caption="DATE DEPLOYED" FieldName="DATE_DEPLOYED" VisibleIndex="4"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn Caption="DEPLOYED TO" FieldName="DEPLOYED_TO" VisibleIndex="5"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn Caption="DEPLOYED BY" FieldName="DEPLOYED_BY" VisibleIndex="6"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn Caption="ITEM LOCATION" FieldName="ITEM_LOCATION" VisibleIndex="7"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn Caption="USER ID" FieldName="USER_ID" VisibleIndex="8"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn Caption="USER FULLNAME" FieldName="USER_FULLNAME" VisibleIndex="9"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn Caption="DATE MODIFIED" FieldName="DATE_MODIFY" SortOrder="Descending" VisibleIndex="10"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn Caption="OPERATION" FieldName="OPERATION" VisibleIndex="13"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn Caption="ISSUED TO" FieldName="ISSUED_TO" VisibleIndex="12"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataDateColumn Caption="DATE ADDED" FieldName="DATE_TIME_ADDED" VisibleIndex="11"></dx:GridViewDataDateColumn>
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
                            <dx:GridViewToolbarItem Command="Refresh" Text="Refresh" BeginGroup="true" DisplayMode="ImageWithText" />
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <Columns>
                </Columns>
            </dx:ASPxGridView>
        </div>
    </div>
    <asp:SqlDataSource ID="MisdInventoryLogs" runat="server" ConnectionString='<%$ ConnectionStrings:EMU_INVENTORY_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:EMU_INVENTORY_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM MISD_INVENTORY_LOGS WHERE ITEM_TYPE IN (SELECT ITEM_TYPE FROM POD_ITEM_TYPE) ORDER BY DATE_MODIFY DESC'></asp:SqlDataSource>
</asp:Content>
