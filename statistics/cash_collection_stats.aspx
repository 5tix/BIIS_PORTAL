<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="cash_collection_stats.aspx.cs" Inherits="BIIS_PORTAL.statistics.cash_collection_stats" %>

<%@ Register Assembly="DevExpress.Web.ASPxPivotGrid.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.ASPxPivotGrid" TagPrefix="dx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function toolbarclick(s, e) {
            if (Export(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }
        }
        function toolbarclick_offices_misc(s, e) {
            if (Export(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }
        }
       
        function Export(command) {
            return command == "ExportToPDF" || command == "ExportToXLSX" || command == "ExportToXLS";
        }
        function cb_end(s, e) {
            cb_search_data.PerformCallback();
        }
       
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12 m6 l4">
            <dx:ASPxFormLayout Font-Bold="true" runat="server" Width="100%" CssClass="center-block">
                <Items>
                    <dx:LayoutGroup Caption="" ColCount="4" GroupBoxStyle-Border-BorderStyle="None">
                        <Items>
                            <dx:LayoutItem Caption=" ">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxDateEdit ID="date_from" Caption="DATE FROM" ClientInstanceName="date_from" DisplayFormatString="dd MMM yyyy" EditFormatString="MM/dd/yyyy" NullText="MM/dd/yyyy" runat="server">
                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                        </dx:ASPxDateEdit>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem Caption=" ">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxDateEdit ID="date_to" Caption="DATE TO" ClientInstanceName="date_to" DateRangeSettings-StartDateEditID="date_from" runat="server" DisplayFormatString="dd MMM yyyy" EditFormatString="MM/dd/yyyy" NullText="MM/dd/yyyy">
                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                        </dx:ASPxDateEdit>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem Caption=" ">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxButton runat="server" ID="btn_search" AutoPostBack="false" Text="SEARCH">
                                            <ClientSideEvents Click="cb_end" />
                                        </dx:ASPxButton>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                </Items>
            </dx:ASPxFormLayout>
        </div>
    </div>
    <dx:ASPxCallbackPanel runat="server" ID="cb_search_data" ClientInstanceName="cb_search_data" OnCallback="cb_search_data_Callback">
        <PanelCollection>
            <dx:PanelContent>
                <div class="row">
                    <div class="col l6 m4 s12">
                        <dx:ASPxGridViewExporter ID="expo_misc_offices" GridViewID="misc_offices" FileName="OFFICE MISC COLLECTION" ExportEmptyDetailGrid="false" runat="server"></dx:ASPxGridViewExporter>
                        <dx:ASPxGridView runat="server" EnableRowsCache="true" Settings-GridLines="Horizontal" Caption="MISC" OnToolbarItemClick="misc_offices_ToolbarItemClick" ID="misc_offices" Width="100%" KeyFieldName="LOCATION_CODE" DataSourceID="sql_location_total_misc" ClientInstanceName="misc_offices">
                            <ClientSideEvents ToolbarItemClick="toolbarclick_offices_misc" />
                            <EditFormLayoutProperties>
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                            </EditFormLayoutProperties>

                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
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
                            <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                            <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                            <SettingsPager Position="Bottom" AlwaysShowPager="true" PageSize="100" Mode="ShowPager">
                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                            </SettingsPager>
                            <SettingsDetail ShowDetailRow="true" ShowDetailButtons="true" AllowOnlyOneMasterRowExpanded="true" />
                            <SettingsSearchPanel CustomEditorID="misc_search" />
                            <Styles>
                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                <Footer Font-Bold="true" Font-Names="Tahoma" Font-Size="Large"></Footer>
                            </Styles>
                            <Toolbars>
                                <dx:GridViewToolbar Visible="true">
                                    <Items>
                                        <dx:GridViewToolbarItem>
                                            <Template>
                                                <dx:ASPxButtonEdit ID="misc_search" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                            </Template>
                                        </dx:GridViewToolbarItem>
                                        <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                            <Items>
                                                <dx:GridViewToolbarItem Name="ExportToPDF" Text="&#xf1c1; PDF" DisplayMode="Text" />
                                                <dx:GridViewToolbarItem Name="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                                <dx:GridViewToolbarItem Name="ExportToXLS" Text="&#xf1c3; XLS" />
                                            </Items>
                                        </dx:GridViewToolbarItem>
                                    </Items>
                                </dx:GridViewToolbar>
                            </Toolbars>
                            <Columns>
                                <dx:GridViewDataTextColumn FieldName="LOCATION_CODE" Caption="OFFICE ID" VisibleIndex="0" Visible="true"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="LOCATION_NAME" Caption="OFFICE LOCATION" SortOrder="Ascending" VisibleIndex="1" Visible="true"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="MORAMT" Caption="SUBTOTAL" VisibleIndex="2" ReadOnly="True" Visible="true">
                                    <PropertiesTextEdit DisplayFormatString="{0:N}"></PropertiesTextEdit>
                                </dx:GridViewDataTextColumn>
                            </Columns>
                            <Templates>
                                <DetailRow>
                                    
                                    <dx:ASPxGridView runat="server" ID="detail_OR" Width="100%" KeyFieldName="LOCATION_CODE" DataSourceID="sql_detailrow_expr" ClientInstanceName="detail_OR" AutoGenerateColumns="False" OnBeforePerformDataSelect="detail_OR_BeforePerformDataSelect">
                                        <Images>
                                            <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <EditFormLayoutProperties>
                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                            <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                        </EditFormLayoutProperties>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
                                        <Settings ColumnMinWidth="90" />

                                        <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                        <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                      
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        </Styles>
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="LOCATION_NAME" Caption="LOCATION_CODE" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="TRANS_DESC" Caption="TRANSACTION" VisibleIndex="1" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ITEM_COUNT" Caption="ITEM_COUNT" VisibleIndex="2" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                        </Columns>
                                    </dx:ASPxGridView>
                               
                                </DetailRow>
                            </Templates>
                            <Settings ShowFooter="true" />
                            <TotalSummary>
                                <dx:ASPxSummaryItem FieldName="MORAMT" SummaryType="Sum" DisplayFormat="Total: {0:N}" />
                            </TotalSummary>
                        </dx:ASPxGridView>
                    </div>
                    <div class="col l6 m4 s12">
                        <dx:ASPxGridViewExporter ID="export_items" GridViewID="grid_loc_misc_data" FileName="OFFICE EXPR COLLECTION" ExportEmptyDetailGrid="false" Landscape="true" runat="server"></dx:ASPxGridViewExporter>

                        <dx:ASPxGridView runat="server" EnableRowsCache="true" Settings-GridLines="Horizontal" Caption="EXPR" OnToolbarItemClick="grid_loc_misc_data_ToolbarItemClick" ID="grid_loc_misc_data" Width="100%" KeyFieldName="LOCATION_NAME" DataSourceID="sql_location_total_expr" ClientInstanceName="grid_loc_misc_data">
                            <ClientSideEvents ToolbarItemClick="toolbarclick" />
                            <EditFormLayoutProperties>
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                            </EditFormLayoutProperties>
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
                            <SettingsPager Position="Bottom" AlwaysShowPager="true" PageSize="100" Mode="ShowPager">
                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                            </SettingsPager>
                            <SettingsSearchPanel CustomEditorID="expr_search" />
                            <Styles>
                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                <Footer Font-Bold="true" Font-Names="Tahoma" Font-Size="Large"></Footer>
                            </Styles>
                            <Toolbars>
                                <dx:GridViewToolbar Visible="true">
                                    <Items>
                                        <dx:GridViewToolbarItem>
                                            <Template>
                                                <dx:ASPxButtonEdit ID="expr_search" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                            </Template>
                                        </dx:GridViewToolbarItem>
                                        <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                            <Items>
                                                <dx:GridViewToolbarItem Name="ExportToPDF" Text="&#xf1c1; PDF" DisplayMode="Text" />
                                                <dx:GridViewToolbarItem Name="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                                <dx:GridViewToolbarItem Name="ExportToXLS" Text="&#xf1c3; XLS" />
                                            </Items>
                                        </dx:GridViewToolbarItem>
                                    </Items>
                                </dx:GridViewToolbar>
                            </Toolbars>
                            <Columns>
                                <dx:GridViewDataTextColumn FieldName="LOCATION_CODE" Caption="OFFICE ID" VisibleIndex="0" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="LOCATION_NAME" Caption="OFFICE LOCATION" SortOrder="Ascending" VisibleIndex="1" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="EORAMT" Caption="SUBTOTAL" VisibleIndex="2" ReadOnly="True" Visible="true">
                                    <PropertiesTextEdit DisplayFormatString="{0:N}"></PropertiesTextEdit>
                                </dx:GridViewDataTextColumn>
                            </Columns>
                            <Settings ShowFooter="true" />
                            <TotalSummary>
                                <dx:ASPxSummaryItem FieldName="EORAMT" SummaryType="Sum" DisplayFormat="Total: {0:N}" />
                            </TotalSummary>
                        </dx:ASPxGridView>
                    </div>
                </div>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
    <asp:SqlDataSource runat="server" ID="sql_location_total_expr" EnableCaching="true" CacheDuration="20" CacheExpirationPolicy="Sliding" ConnectionString='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="sql_location_total_misc" EnableCaching="true" CacheDuration="20" CacheExpirationPolicy="Sliding" ConnectionString='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="sql_detailrow_expr" CacheExpirationPolicy="Sliding" ConnectionString='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient.ProviderName %>' SelectCommand="">
        <SelectParameters>
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>


