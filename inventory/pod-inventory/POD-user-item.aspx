<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="POD-user-item.aspx.cs" Inherits="BIIS_PORTAL.inventory.pod_inventory.POD_user_item" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function toolbarclick(s, e) {
            if (Export(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }
        }
        function _printed(s, e) {
            var reportPath = '../print-barcode.aspx' 

            popup.Show();
            popup.SetContentUrl(reportPath);
            {
                popup.Hide();
            }
        }
        function Export(command) {
            return command == "ExportToPDF" || command == "ExportToXLSX" || command == "ExportToXLS";
        }
        function get_serial_barcode(s, e) {
            var i = e.visibleIndex;
            var btnId2 = e.buttonID;
            grid_items.GetRowValues(i, 'SERIAL_NO', function OnGetRowValues(values) {
            });
            cb_printbarcode.PerformCallback();
        }
        function print_ATBO(s, e) {
            if (ASPxClientEdit.ValidateGroup('txtbring')) {
                cb_print_atbo.PerformCallback();
            }
        }
        function cb_print_atbo(s, e) {
            var reportPath = 'print_authority.aspx'
            popup_atbo.Show();
            popup_atbo.SetContentUrl(reportPath);
            {
                popup_atbo.Hide();
            }
        }
        function clear_atbo(s, e) {
            popup_first_atbo.Hide();
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <dx:ASPxCallback runat="server" ID="cb_printbarcode" ClientInstanceName="cb_printbarcode" OnCallback="cb_printbarcode_Callback">
                <ClientSideEvents CallbackComplete="_printed" />
            </dx:ASPxCallback>

            <dx:ASPxCallback ID="cb_print_atbo" runat="server" ClientInstanceName="cb_print_atbo" OnCallback="cb_print_atbo_Callback">
                <ClientSideEvents CallbackComplete="cb_print_atbo" />
                <ClientSideEvents EndCallback="function(s, e) { popup_first_atbo.Hide(); }" />
            </dx:ASPxCallback>

            <dx:ASPxPopupControl HeaderText="PRINT BARCODE" Font-Names="NewsCycle" CssClass="popup-panel" ScrollBars="None" Width="500" Height="300" AutoUpdatePosition="true" AllowResize="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ID="ASPxPopupControl2" ClientInstanceName="popup" runat="server" CloseAction="OuterMouseClick" ShowHeader="false" CloseOnEscape="true">
                <HeaderStyle CssClass="popup-header" />
            </dx:ASPxPopupControl>

            <dx:ASPxPopupControl HeaderText="PRINT ATBO" Font-Names="NewsCycle" CssClass="popup-panel" ScrollBars="None" Width="800" Height="700" AutoUpdatePosition="true" AllowResize="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ID="ASPxPopupControl1" ClientInstanceName="popup_atbo" runat="server" CloseAction="OuterMouseClick" ShowHeader="false" CloseOnEscape="true">
                <HeaderStyle CssClass="popup-header" />
            </dx:ASPxPopupControl>
            <dx:ASPxGridViewExporter ID="export_items" GridViewID="grid_items" FileName="ITEM LIST" ExportEmptyDetailGrid="false" Landscape="true" ExportSelectedRowsOnly="true" runat="server"></dx:ASPxGridViewExporter>
            <dx:ASPxGridView runat="server" ID="grid_items" Width="100%" DataSourceID="SQL_misd_inventory" KeyFieldName="SERIAL_NO" ClientInstanceName="grid_items" AutoGenerateColumns="False" OnToolbarItemClick="grid_items_ToolbarItemClick" OnRowInserting="grid_items_RowInserting" OnRowDeleting="grid_items_RowDeleting" OnRowUpdating="grid_items_RowUpdating">
                <ClientSideEvents ToolbarItemClick="toolbarclick" />
                <ClientSideEvents CustomButtonClick="get_serial_barcode" />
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
                          <%--  <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="ImageWithText" />--%>
                            <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                          <%--  <dx:GridViewToolbarItem Command="Delete" Text="Delete" BeginGroup="true" DisplayMode="ImageWithText" />--%>
                            <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                <Items>
                                    <dx:GridViewToolbarItem Name="ExportToPDF" Text="&#xf1c1; PDF" DisplayMode="Text" />
                                    <dx:GridViewToolbarItem Name="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                    <dx:GridViewToolbarItem Name="ExportToXLS" Text="&#xf1c3; XLS" />
                                </Items>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Command="Refresh" Text="Refresh" BeginGroup="true" DisplayMode="ImageWithText" />
                            <dx:GridViewToolbarItem BeginGroup="true">
                                <Template>
                                    <%-- <dx:ASPxButton runat="server" AutoPostBack="false" CssClass="transparent" ForeColor="GrayText" Height="65px" Text="&#xf02f; ATBO">
                                        <ClientSideEvents Click=" function(s, e) { popup_first_atbo.Show(); }" />
                                    </dx:ASPxButton>--%>
                                </Template>
                            </dx:GridViewToolbarItem>
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <Columns>
                    <dx:GridViewCommandColumn SelectAllCheckboxMode="AllPages" ShowSelectCheckbox="true" VisibleIndex="0"></dx:GridViewCommandColumn>
                    <dx:GridViewDataTextColumn FieldName="SERIAL_NO" Caption="STAMP NO">
                        <EditFormSettings />
                        <PropertiesTextEdit>
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="ITEM_TYPE" Caption="ITEM TYPE">
                        <EditFormSettings />
                        <PropertiesComboBox DataSourceID="POD_ITEM_TYPE" ValueField="ITEM_TYPE" TextField="ITEM_TYPE" ValueType="System.String" DropDownStyle="DropDownList" TextFormatString="{1}">
                            <Columns>
                                <dx:ListBoxColumn FieldName="ITEM_ID" Caption="ITEM ID" />
                                <dx:ListBoxColumn FieldName="ITEM_TYPE" Caption="ITEM TYPE" />
                            </Columns>
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>
                    <%--   <dx:GridViewDataTextColumn FieldName="ITEM_TYPE" Caption="ITEM TYPE">
                        <EditFormSettings />
                        <PropertiesTextEdit>
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>--%>
                    <dx:GridViewDataTextColumn FieldName="ITEM_MODEL" Caption="ITEM DESC">
                        <EditFormSettings />
                        <PropertiesTextEdit>
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="DATE_ACQUIRED" Caption="DATE ACQUIRED">
                        <EditFormSettings />
                        <PropertiesDateEdit AllowMouseWheel="false" NullText="MM/DD/YYYY">
                        </PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataDateColumn FieldName="DATE_DEPLOYED" Caption="DATE DEPLOYED">
                        <EditFormSettings />
                        <PropertiesDateEdit AllowMouseWheel="false" NullText="MM/DD/YYYY">
                        </PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="DEPLOYED_TO" Caption="RECEIVED BY">
                        <EditFormSettings />
                        <PropertiesComboBox DataSourceID="cbxempfullname" ValueField="FULLNAME" TextField="FULLNAME">
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="DEPLOYED_BY" Caption="DEPLOYED BY">
                        <EditFormSettings />
                        <PropertiesComboBox DataSourceID="cbxempfullname" ValueField="FULLNAME" TextField="FULLNAME">
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="ITEM_LOCATION" Caption="ITEM LOCATION (Destination)">
                        <EditFormSettings />
                        <PropertiesComboBox DataSourceID="cbxclustername" ValueField="CLUSTER_NAME" TextField="CLUSTER_NAME">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="ISSUED_TO" Caption="ISSUED TO">
                        <EditFormSettings />
                        <PropertiesComboBox DataSourceID="cbxempfullname" ValueField="FULLNAME" TextField="FULLNAME">
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataDateColumn Visible="false" FieldName="DATE_TIME_ADDED" Caption="DATE ADDED">
                        <EditFormSettings />
                        <PropertiesDateEdit AllowMouseWheel="false" NullText="MM/DD/YYYY">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn Visible="false" FieldName="USER_ID" Caption="USER ID">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn Visible="false" FieldName="USER_FULLNAME" Caption="USER FULLNAME">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="ITEM_STATUS" Caption="ITEM STATUS">
                        <EditFormSettings />
                        <PropertiesComboBox DataSourceID="STATUS_ITEM" ValueField="ITEM_STATUS" TextField="ITEM_STATUS" ValueType="System.String" DropDownStyle="DropDownList" TextFormatString="{1}">
                            <Columns>
                                <dx:ListBoxColumn FieldName="STATUS_ID" Caption="STATUS ID" />
                                <dx:ListBoxColumn FieldName="ITEM_STATUS" Caption="ITEM STATUS" />
                            </Columns>
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewCommandColumn Caption="&#xf085;">
                        <HeaderStyle HorizontalAlign="Center" />
                        <CustomButtons>
                            <dx:GridViewCommandColumnCustomButton ID="btnSEL" Text="&#xf02a;">
                                <Styles>
                                    <Style Font-Size="20px" ForeColor="ActiveCaptionText"></Style>
                                </Styles>
                            </dx:GridViewCommandColumnCustomButton>
                        </CustomButtons>
                    </dx:GridViewCommandColumn>
                </Columns>
            </dx:ASPxGridView>
        </div>
    </div>
    <dx:ASPxPopupControl ID="popup_first_atbo" runat="server" Modal="True" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="popup_first_atbo" EnableViewState="False" HeaderText="Details" HeaderStyle-Font-Size="25px" HeaderStyle-HorizontalAlign="Center" Height="100%" Width="400px" ShowHeader="True" CloseAction="None" AutoUpdatePosition="True" ShowCloseButton="False" EnableCallbackAnimation="True" ShowOnPageLoad="False" CssClass="popup-panel" ModalBackgroundStyle-Opacity="-1">
        <HeaderStyle CssClass="popup-header" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <div id="ASASA"></div>
                <dx:ASPxFormLayout ID="layout_atbo" ClientInstanceName="layout_atbo" Width="100%" runat="server">
                    <Styles>
                        <LayoutItem CssClass="layout-item-md">
                            <NestedControlCell>
                                <Paddings PaddingLeft="5" />
                            </NestedControlCell>
                            <Caption Font-Bold="true"></Caption>
                        </LayoutItem>
                        <LayoutGroupBox>
                            <Caption CssClass="layout-group-box-md">
                            </Caption>
                        </LayoutGroupBox>
                    </Styles>
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="650" />
                    <Items>
                        <dx:LayoutItem Caption="Name" CaptionSettings-Location="Left" CaptionSettings-VerticalAlign="Middle">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <dx:ASPxTextBox runat="server" Width="100%" ID="bring_name" ClientInstanceName="bring_name" AutoPostBack="false">
                                        <ValidationSettings Display="Dynamic" ValidationGroup="txtbring" SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Right">
                                            <RequiredField IsRequired="true" ErrorText="" />
                                        </ValidationSettings>
                                    </dx:ASPxTextBox>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem Caption="Purpose" CaptionSettings-Location="Left" CaptionSettings-VerticalAlign="Middle">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <dx:ASPxTextBox runat="server" Width="100%" ID="purpose_txt" ClientInstanceName="purpose_txt" AutoPostBack="false">
                                        <ValidationSettings Display="Dynamic" ValidationGroup="txtbring" SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Right">
                                            <RequiredField IsRequired="true" ErrorText="" />
                                        </ValidationSettings>
                                    </dx:ASPxTextBox>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem Caption=" " CaptionSettings-Location="Left">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <dx:ASPxButton runat="server" AutoPostBack="false" Width="49%" ID="bring_out" ClientInstanceName="bring_out" Text="&#xf02f; PRINT">
                                        <ClientSideEvents Click="print_ATBO" />
                                    </dx:ASPxButton>
                                    <dx:ASPxButton ID="popup_close" runat="server" Width="49%" ClientInstanceName="popup_close" Text="&#xf00d; CANCEL" AutoPostBack="False">
                                        <ClientSideEvents Click="clear_atbo" />
                                    </dx:ASPxButton>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                    </Items>
                </dx:ASPxFormLayout>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
    <asp:SqlDataSource runat="server" ID="SQL_misd_inventory" EnableCaching="true" CacheDuration="20" CacheExpirationPolicy="Sliding" ConnectionString='<%$ ConnectionStrings:EMU_INVENTORY_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:EMU_INVENTORY_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM MISD_INVENTORY WHERE ITEM_TYPE IN (SELECT ITEM_TYPE FROM POD_ITEM_TYPE) AND DEPLOYED_TO = :FILTER_FULLNAME  ORDER BY DATE_TIME_ADDED DESC' InsertCommand='INSERT INTO MISD_INVENTORY (ITEM_TYPE, ITEM_MODEL, SERIAL_NO, DATE_ACQUIRED, DATE_DEPLOYED, DEPLOYED_TO, DEPLOYED_BY, ITEM_LOCATION, DATE_TIME_ADDED, ITEM_STATUS, USER_ID, USER_FULLNAME, ISSUED_TO) VALUES (UPPER(:ITEM_TYPE), :ITEM_MODEL, :SERIAL_NO, :DATE_ACQUIRED, :DATE_DEPLOYED, UPPER(:DEPLOYED_TO), UPPER(:DEPLOYED_BY), UPPER(:ITEM_LOCATION), :DATE_TIME_ADDED, :ITEM_STATUS, :USER_ID, :USER_FULLNAME, UPPER(:ISSUED_TO))' UpdateCommand='UPDATE MISD_INVENTORY SET ITEM_TYPE = UPPER(:ITEM_TYPE), ITEM_MODEL = :ITEM_MODEL, DATE_ACQUIRED = :DATE_ACQUIRED, DATE_DEPLOYED = :DATE_DEPLOYED, DEPLOYED_BY = UPPER(:DEPLOYED_BY), DEPLOYED_TO = UPPER(:DEPLOYED_TO), ITEM_LOCATION = UPPER(:ITEM_LOCATION), DATE_TIME_ADDED = :DATE_TIME_ADDED, ITEM_STATUS = :ITEM_STATUS, ISSUED_TO = UPPER(:ISSUED_TO) WHERE SERIAL_NO = :SERIAL_NO' DeleteCommand='DELETE FROM MISD_INVENTORY WHERE SERIAL_NO = :SERIAL_NO'>
        <InsertParameters>
            <asp:Parameter Name="ITEM_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="ITEM_MODEL" Type="String"></asp:Parameter>
            <asp:Parameter Name="SERIAL_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_ACQUIRED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_DEPLOYED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DEPLOYED_TO" Type="String"></asp:Parameter>
            <asp:Parameter Name="DEPLOYED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="ITEM_LOCATION" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_TIME_ADDED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="ITEM_STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="USER_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISSUED_TO" Type="String"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="ITEM_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="ITEM_MODEL" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_ACQUIRED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_DEPLOYED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DEPLOYED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="DEPLOYED_TO" Type="String"></asp:Parameter>
            <asp:Parameter Name="ITEM_LOCATION" Type="String"></asp:Parameter>
            <asp:Parameter Name="SERIAL_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_TIME_ADDED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="ITEM_STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISSUED_TO" Type="String"></asp:Parameter>
        </UpdateParameters>
        <DeleteParameters>
            <asp:Parameter Name="SERIAL_NO" Type="String"></asp:Parameter>
        </DeleteParameters>
          <SelectParameters>
            <asp:SessionParameter Name="FILTER_FULLNAME" SessionField="FLTER_FULLNAME" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="cbxclustername" runat="server" EnableCaching="true" CacheDuration="20" CacheExpirationPolicy="Sliding" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "ID", "CLUSTER_NAME" FROM "DIVISION_CLUSTER"'></asp:SqlDataSource>
    <asp:SqlDataSource ID="cbxempfullname" runat="server" EnableCaching="true" CacheDuration="20" CacheExpirationPolicy="Sliding" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "USER_ID", "FULLNAME" FROM "EMP_INFO"'></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="STATUS_ITEM" EnableCaching="true" CacheDuration="20" CacheExpirationPolicy="Sliding" ConnectionString='<%$ ConnectionStrings:EMU_INVENTORY_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:EMU_INVENTORY_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM MISD_ITEMS_STATUS'></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="POD_ITEM_TYPE" EnableCaching="true" CacheDuration="20" CacheExpirationPolicy="Sliding" ConnectionString='<%$ ConnectionStrings:EMU_INVENTORY_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:EMU_INVENTORY_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM POD_ITEM_TYPE'></asp:SqlDataSource>

</asp:Content>
