<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="items_repair.aspx.cs" Inherits="BIIS_PORTAL.inventory.items_repair" %>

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
     <dx:ASPxGridViewExporter ID="export_logs" GridViewID="grid_repair" FileName="ITEMS REPAIR" Landscape="true" ExportSelectedRowsOnly="true" runat="server"></dx:ASPxGridViewExporter>
    <dx:ASPxGridView runat="server" ID="grid_repair" Width="100%" DataSourceID="sql_repair" KeyFieldName="PROCESS_ID" ClientInstanceName="grid_repair" AutoGenerateColumns="False" OnToolbarItemClick="grid_repair_ToolbarItemClick" OnRowInserting="grid_repair_RowInserting" OnRowUpdating="grid_repair_RowUpdating">
        <Images>
            <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
        </Images>
        <EditFormLayoutProperties>
            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
            <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
        </EditFormLayoutProperties>
        <SettingsLoadingPanel ImagePosition="Top" />
        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
        <Settings ColumnMinWidth="90" />
         <ClientSideEvents ToolbarItemClick="toolbarclick" />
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
        <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
        <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
        </SettingsPager>
        <SettingsSearchPanel CustomEditorID="txtSearch" />
        <Styles>
            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
        </Styles>

        <Toolbars>
            <dx:GridViewToolbar   Visible="true">
                <Items>
                    <dx:GridViewToolbarItem>
                        <Template>
                            <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                        </Template>
                    </dx:GridViewToolbarItem>
                    <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="ImageWithText" />
                    <%-- <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />--%>
                    <%-- <dx:GridViewToolbarItem Command="Delete" Text="Delete" BeginGroup="true" DisplayMode="ImageWithText" />--%>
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
            <dx:GridViewCommandColumn SelectAllCheckboxMode="AllPages" ShowSelectCheckbox="true" VisibleIndex="0"></dx:GridViewCommandColumn>
            <dx:GridViewDataTextColumn Visible="false" FieldName="PROCESS_ID" Caption="PROCESS ID">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataComboBoxColumn FieldName="SERIAL_NO" Caption="SERIAL NO">
                <EditFormSettings />
                <PropertiesComboBox DataSourceID="cbx_search" ValueField="SERIAL_NO" TextField="SERIAL_NO" ValueType="System.String" DropDownStyle="DropDownList" TextFormatString="{0}">
                    <Columns>
                        <dx:ListBoxColumn FieldName="SERIAL_NO" Caption="Serial No" />
                        <dx:ListBoxColumn FieldName="ITEM_type" Caption="ITEM TYPE" />
                    </Columns>
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataTextColumn FieldName="PARTS_CHANGE" Caption="PARTS CHANGE">
                <EditFormSettings />
                <PropertiesTextEdit>
                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                        <RequiredField IsRequired="True" ErrorText="Required" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="PROCESS" Caption="PROCESS">
                <EditFormSettings />
                <PropertiesTextEdit>
                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                        <RequiredField IsRequired="True" ErrorText="Required" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataDateColumn FieldName="DATE_OF_PROCESS" Caption="DATE OF PROCESS">
                <EditFormSettings />
                <PropertiesDateEdit AllowMouseWheel="false" NullText="MM/DD/YYYY">
                </PropertiesDateEdit>
            </dx:GridViewDataDateColumn>
            <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="REMARKS">
                <EditFormSettings />
                <PropertiesTextEdit>
                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                        <RequiredField IsRequired="True" ErrorText="Required" />
                    </ValidationSettings>
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn Visible="false" FieldName="USER_ID" Caption="USER ID">
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn Visible="false" FieldName="USER_FULLNAME" Caption="USER FULLNAME">
            </dx:GridViewDataTextColumn>
        </Columns>
    </dx:ASPxGridView>
    <asp:SqlDataSource ID="cbx_search" runat="server" ConnectionString='<%$ ConnectionStrings:EMU_INVENTORY_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:EMU_INVENTORY_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "SERIAL_NO", "ITEM_TYPE" FROM "MISD_INVENTORY"'></asp:SqlDataSource>
    <asp:SqlDataSource ID="sql_repair" runat="server" ConnectionString='<%$ ConnectionStrings:EMU_INVENTORY_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:EMU_INVENTORY_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "MISD_ITEMS_MAINTENANCE"' InsertCommand="INSERT INTO  MISD_ITEMS_MAINTENANCE (PROCESS_ID, SERIAL_NO, PARTS_CHANGE, PROCESS , DATE_OF_PROCESS, REMARKS, USER_ID, USER_FULLNAME) VALUES (:PROCESS_ID, :SERIAL_NO, UPPER(:PARTS_CHANGE), UPPER(:PROCESS) , :DATE_OF_PROCESS, UPPER(:REMARKS), :USER_ID, :USER_FULLNAME)">
        <InsertParameters>
            <asp:Parameter Name="PROCESS_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="SERIAL_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="PARTS_CHANGE" Type="String"></asp:Parameter>
            <asp:Parameter Name="PROCESS" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_OF_PROCESS" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="REMARKS" Type="String"></asp:Parameter>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="USER_FULLNAME" Type="String"></asp:Parameter>
        </InsertParameters>
    </asp:SqlDataSource>
</asp:Content>
