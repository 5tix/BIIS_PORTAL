<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="cash_collection.aspx.cs" Inherits="BIIS_PORTAL.cash.cash_collection" %>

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
        function toolbarclick_MISC_APPLIC(s, e) {
            if (Export(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }
        }
        function toolbarclick_EXPR_APPLIC(s, e) {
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
        function print_MISC(s, e) {
            print_misc.PerformCallback();
        }
        function cb_print_misc(s, e) {
            var reportPath = 'print_misc.aspx'
            popup.Show();
            popup.SetContentUrl(reportPath);
            {
                popup.Hide();
            }
        }

        ////////////////////////////////////expr
        function print_EXPR(s, e) {
            print_expr.PerformCallback();
        }
        function cb_print_expr(s, e) {
            var reportPath = 'print_collection_expr.aspx'
            popup.Show();
            popup.SetContentUrl(reportPath);
            {
                popup.Hide();
            }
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
                                        <dx:ASPxComboBox runat="server" AutoPostBack="false" ID="office_location" Caption="OFFICE LOCATION" AllowNull="true" Width="400px" ClientInstanceName="office_location" DataSourceID="SQL_OFFICE_LOCATION" ValueField="LOCATION_NAME" TextField="LOCATION_NAME" SelectedIndex="0">
                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                        </dx:ASPxComboBox>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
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
    <dx:ASPxCallback ID="print_misc" runat="server" ClientInstanceName="print_misc" OnCallback="print_misc_Callback">
        <ClientSideEvents CallbackComplete="cb_print_misc" />
    </dx:ASPxCallback>
     <dx:ASPxCallback ID="print_expr" runat="server" ClientInstanceName="print_expr" OnCallback="print_expr_Callback" >
        <ClientSideEvents CallbackComplete="cb_print_expr" />
    </dx:ASPxCallback>
    <dx:ASPxPopupControl HeaderText="PRINT MISC" Font-Names="NewsCycle" CssClass="popup-panel" ScrollBars="None" Width="500" Height="300" AutoUpdatePosition="true" AllowResize="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ID="popup" ClientInstanceName="popup" runat="server" CloseAction="OuterMouseClick" ShowHeader="false" CloseOnEscape="true">
        <HeaderStyle CssClass="popup-header" />
    </dx:ASPxPopupControl>
    <dx:ASPxCallbackPanel runat="server" ID="cb_search_data" ClientInstanceName="cb_search_data" OnCallback="cb_search_data_Callback">
        <PanelCollection>
            <dx:PanelContent>
                <div class="row">
                    <div class="col l6 m4 s12">
                        <dx:ASPxGridViewExporter ID="expo_misc_offices" GridViewID="misc_offices" FileName="OFFICE MISC COLLECTION" ExportEmptyDetailGrid="false" runat="server"></dx:ASPxGridViewExporter>

                        <dx:ASPxGridView runat="server" EnableRowsCache="true" Settings-GridLines="Horizontal" Caption="MISC" OnToolbarItemClick="misc_offices_ToolbarItemClick" ID="misc_offices" Width="100%" KeyFieldName="LOCATION_NAME" DataSourceID="sql_location_total_misc" ClientInstanceName="misc_offices">
                            <ClientSideEvents ToolbarItemClick="toolbarclick_offices_misc" />
                            <ClientSideEvents RowDblClick=" function(s, e) { cb_getpath_misc.PerformCallback();} " />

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
                                <PageSizeItemSettings Position="Right" Visible="true"  ShowAllItem="true"></PageSizeItemSettings>
                            </SettingsPager>
                            <SettingsSearchPanel CustomEditorID="misc_search" />
                            <Styles>
                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                <Footer Font-Bold="true" Font-Names="Tahoma" Font-Size="Large"></Footer>
                            </Styles>
                            <Toolbars>
                                <dx:GridViewToolbar   Visible="true">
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
                            <Settings ShowFooter="true" />
                            <TotalSummary>
                                <dx:ASPxSummaryItem  FieldName="MORAMT" SummaryType="Sum"  DisplayFormat="Total: {0:N}" /> 
                            </TotalSummary>
                        </dx:ASPxGridView>
                    </div>
                    <div class="col l6 m4 s12">
                        <dx:ASPxGridViewExporter ID="export_items" GridViewID="grid_loc_misc_data" FileName="OFFICE EXPR COLLECTION" ExportEmptyDetailGrid="false" Landscape="true" runat="server"></dx:ASPxGridViewExporter>

                        <dx:ASPxGridView runat="server" EnableRowsCache="true" Settings-GridLines="Horizontal" Caption="EXPR" OnToolbarItemClick="grid_loc_misc_data_ToolbarItemClick" ID="grid_loc_misc_data" Width="100%" KeyFieldName="LOCATION_NAME" DataSourceID="sql_location_total_expr" ClientInstanceName="grid_loc_misc_data">
                            <ClientSideEvents ToolbarItemClick="toolbarclick" />
                            <ClientSideEvents RowDblClick=" function(s, e) { cb_getpath_expr.PerformCallback(e.visibleIndex); LoadingPanel.Show(); } " />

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
                                <dx:GridViewToolbar   Visible="true">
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
                                <%-- ---------------------------- --%>
                                <dx:GridViewDataTextColumn FieldName="LOCATION_CODE" Caption="OFFICE ID" VisibleIndex="0" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="LOCATION_NAME" Caption="OFFICE LOCATION" SortOrder="Ascending" VisibleIndex="1" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="EORAMT" Caption="SUBTOTAL" VisibleIndex="2" ReadOnly="True" Visible="true">
                                    <PropertiesTextEdit DisplayFormatString="{0:N}"></PropertiesTextEdit>
                                </dx:GridViewDataTextColumn>
                            </Columns>
                            <Settings ShowFooter="true" />
                            <TotalSummary>
                                <dx:ASPxSummaryItem FieldName="EORAMT"  SummaryType="Sum" DisplayFormat="Total: {0:N}" />
                            </TotalSummary>
                        </dx:ASPxGridView>
                    </div>
                </div>
                <dx:ASPxCallback ID="cb_getpath_expr" ClientInstanceName="cb_getpath_expr" OnCallback="cb_getpath_expr_Callback" runat="server">
                    <ClientSideEvents CallbackComplete="function(s, e) { grid_expr_data.Refresh();  popup_expr_applic_collection.Show(); }" />
                    <ClientSideEvents EndCallback="function(s, e) {LoadingPanel.Hide(); }" />
                </dx:ASPxCallback>
                <dx:ASPxPopupControl ID="popup_expr_applic_collection" runat="server" Modal="True" ScrollBars="Vertical" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="popup_expr_applic_collection" EnableViewState="False" HeaderText="EXPR APPLICATION COLLECTION" HeaderStyle-Font-Size="25px" HeaderStyle-HorizontalAlign="Center" Height="700px" Width="1400px" ShowHeader="True" CloseAction="OuterMouseClick" AutoUpdatePosition="True" ShowCloseButton="False" EnableCallbackAnimation="True" ShowOnPageLoad="False" CssClass="popup-panel" ModalBackgroundStyle-Opacity="-1">

                    <HeaderStyle CssClass="popup-header" />
                    <ContentCollection>
                        <dx:PopupControlContentControl runat="server">


                            <dx:ASPxGridViewExporter ID="export_expapplic" GridViewID="grid_expr_data" FileName="OFFICE EXPR COLLECTION" ExportEmptyDetailGrid="false" Landscape="true" runat="server"></dx:ASPxGridViewExporter>

                            <dx:ASPxGridView EnableRowsCache="true" runat="server" Settings-GridLines="Horizontal" OnToolbarItemClick="grid_expr_data_ToolbarItemClick" ID="grid_expr_data" Width="100%" KeyFieldName="APPLIC_ID" DataSourceID="SQL_GRID_EXPR" ClientInstanceName="grid_expr_data">
                                <ClientSideEvents ToolbarItemClick="toolbarclick_EXPR_APPLIC" />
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
                                <SettingsDetail AllowOnlyOneMasterRowExpanded="true" />
                                <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsSearchPanel CustomEditorID="expr_search1" />
                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                    <Footer Font-Bold="true" Font-Names="Tahoma" Font-Size="Large"></Footer>
                                </Styles>
                                <Toolbars>
                                    <dx:GridViewToolbar   Visible="true">
                                        <Items>
                                            <dx:GridViewToolbarItem>
                                                <Template>
                                                    <dx:ASPxButtonEdit ID="expr_search1" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                </Template>

                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                                <Items>
                                                    <dx:GridViewToolbarItem Name="ExportToPDF" Text="&#xf1c1; PDF" DisplayMode="Text" />
                                                    <dx:GridViewToolbarItem Name="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                                    <dx:GridViewToolbarItem Name="ExportToXLS" Text="&#xf1c3; XLS" />
                                                </Items>
                                            </dx:GridViewToolbarItem>
                                             <dx:GridViewToolbarItem BeginGroup="true">
                                                <Template>
                                                    <dx:ASPxButton runat="server" AutoPostBack="false" CssClass="transparent" ForeColor="GrayText" Height="65px" Text="&#xf02f; PRINT EXPR">
                                                        <ClientSideEvents Click="print_EXPR" />
                                                    </dx:ASPxButton>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                        </Items>
                                    </dx:GridViewToolbar>

                                </Toolbars>
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLICATION NO." VisibleIndex="1" Visible="true"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="ORNO" Caption="OR NO." VisibleIndex="2" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="OPSNO" Caption="OPS NO." VisibleIndex="3" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="ORDATE" Caption="OR DATE" VisibleIndex="4" ReadOnly="True" Visible="true" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy"></dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="TELLER" Caption="TELLER" Settings-AllowHeaderFilter="True" SettingsHeaderFilter-Mode="List" VisibleIndex="5" Visible="true"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="ORSTAT" Caption="OR STATUS" VisibleIndex="5" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="ORAMT" VisibleIndex="7" Caption="SUBTOTAL">
                                        <PropertiesTextEdit DisplayFormatString="{0:N}"></PropertiesTextEdit>
                                    </dx:GridViewDataTextColumn>
                                </Columns>

                                <Settings ShowFooter="true" />
                                <TotalSummary>
                                    <dx:ASPxSummaryItem FieldName="EORAMT" SummaryType="Sum" DisplayFormat="Total: {0:N}" />
                                </TotalSummary>

                            </dx:ASPxGridView>
                        </dx:PopupControlContentControl>
                    </ContentCollection>
                </dx:ASPxPopupControl>

                <dx:ASPxCallback ID="cb_getpath_misc" ClientInstanceName="cb_getpath_misc" OnCallback="cb_getpath_Callback" runat="server">
                    <ClientSideEvents CallbackComplete="function(s, e) { popup_misc_applic_collection.Show(); grid_misc_data.Refresh();}" />
                    <ClientSideEvents EndCallback="function(s, e) {LoadingPanel.Hide();}" />
                </dx:ASPxCallback>
                <dx:ASPxLoadingPanel ID="LoadingPanel" LoadingDivStyle-BackColor="Transparent" Font-Size="Medium" runat="server" Text="Loading Collections..." ClientInstanceName="LoadingPanel" Modal="True">
                    <LoadingDivStyle BackColor="Transparent"></LoadingDivStyle>
                </dx:ASPxLoadingPanel>

                <dx:ASPxPopupControl ID="popup_misc_applic_collection" runat="server" Modal="True" ScrollBars="Vertical" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="popup_misc_applic_collection" EnableViewState="False" HeaderText="MISC APPLICATION COLLECTION" HeaderStyle-Font-Size="25px" HeaderStyle-HorizontalAlign="Center" Height="700px" Width="1400px" ShowHeader="True" CloseAction="OuterMouseClick" AutoUpdatePosition="True" ShowCloseButton="False" EnableCallbackAnimation="True" ShowOnPageLoad="False" CssClass="popup-panel" ModalBackgroundStyle-Opacity="-1">
                    <HeaderStyle CssClass="popup-header" />
                    <ContentCollection>
                        <dx:PopupControlContentControl runat="server">
                            <dx:ASPxGridViewExporter ID="export_miscapplic" GridViewID="grid_misc_data" FileName="OFFICE MISC COLLECTION" ExportEmptyDetailGrid="false" Landscape="true" runat="server"></dx:ASPxGridViewExporter>

                            <dx:ASPxGridView runat="server" ID="grid_misc_data" Images-LoadingPanel-Width="50px" Width="100%" OnToolbarItemClick="grid_misc_data_ToolbarItemClick" KeyFieldName="APPLIC_ID" DataSourceID="SQL_GRID_MISC" ClientInstanceName="grid_misc_data">
                                <ClientSideEvents ToolbarItemClick="toolbarclick_MISC_APPLIC" />
                                <EditFormLayoutProperties>
                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                    <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                </EditFormLayoutProperties>
                                <SettingsLoadingPanel Mode="Disabled" ShowImage="false" />
                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                <Settings GridLines="Horizontal" ColumnMinWidth="90" />
                                <SettingsLoadingPanel ShowImage="true" Mode="ShowAsPopup" ImagePosition="Top" />
                                <Images>
                                    <LoadingPanel Url="../assets/images/rolling.svg">
                                    </LoadingPanel>
                                </Images>
                                <SettingsCommandButton>
                                    <CancelButton Text="Cancel">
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
                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsSearchPanel CustomEditorID="txtSearch" />
                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                    <Footer Font-Bold="true" Font-Names="Tahoma" Font-Size="Large"></Footer>
                                </Styles>
                                <SettingsDetail ShowDetailRow="true" ShowDetailButtons="true" AllowOnlyOneMasterRowExpanded="true" />
                                <Toolbars>
                                    <dx:GridViewToolbar   Visible="true">
                                        <Items>
                                            <dx:GridViewToolbarItem>
                                                <Template>
                                                    <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                                <Items>
                                                    <dx:GridViewToolbarItem Name="ExportToPDF" Text="&#xf1c1; PDF" DisplayMode="Text" />
                                                    <dx:GridViewToolbarItem Name="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                                    <dx:GridViewToolbarItem Name="ExportToXLS" Text="&#xf1c3; XLS" />
                                                </Items>
                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem BeginGroup="true">
                                                <Template>
                                                    <dx:ASPxButton runat="server" AutoPostBack="false" CssClass="transparent" ForeColor="GrayText" Height="65px" Text="&#xf02f; PRINT MISC">
                                                        <ClientSideEvents Click="print_MISC" />
                                                    </dx:ASPxButton>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLICATION NO." VisibleIndex="1" Visible="true"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="ORNO" Caption="OR NO." VisibleIndex="2" Visible="true"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="OPSNO" Caption="OPS NO." VisibleIndex="3" Visible="true"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="ORDATE" Caption="OR DATE" VisibleIndex="4" Visible="true" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy"></dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="TELLER" Caption="TELLER" Settings-AllowHeaderFilter="True" SettingsHeaderFilter-Mode="List" VisibleIndex="5" Visible="true"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="ORSTAT" Caption="OR STATUS" VisibleIndex="5" Visible="true"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="ORAMT" VisibleIndex="7" Caption="SUBTOTAL">
                                        <PropertiesTextEdit DisplayFormatString="{0:N}"></PropertiesTextEdit>
                                    </dx:GridViewDataTextColumn>
                                </Columns>
                                <Templates>
                                    <DetailRow>
                                        <%-- detailrow --%>

                                        <dx:ASPxGridView runat="server" ID="detail_expr" Width="100%" KeyFieldName="APPLIC_ID" DataSourceID="sql_detailrow_expr" ClientInstanceName="detail_expr" AutoGenerateColumns="False" OnBeforePerformDataSelect="detail_expr_BeforePerformDataSelect">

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
                                            <SettingsSearchPanel CustomEditorID="txtSearch" />
                                            <Styles>
                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            </Styles>

                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC_ID" VisibleIndex="0" Visible="true"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ITEM_DESC" Caption="ITEM_DESC" VisibleIndex="0" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ITEM_QTY" Caption="ITEM_QTY" VisibleIndex="1" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ITEM_FEE" Caption="ITEM_FEE" VisibleIndex="1" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="AMOUNT" Caption="SUBTOTAL" VisibleIndex="2" ReadOnly="True" Visible="true">

                                                    <PropertiesTextEdit DisplayFormatString="{0:N}"></PropertiesTextEdit>
                                                </dx:GridViewDataTextColumn>
                                            </Columns>
                                            <Settings ShowFooter="true" />
                                            <TotalSummary>
                                                <dx:ASPxSummaryItem FieldName="AMOUNT" SummaryType="Sum" DisplayFormat="Total: {0:N}" />
                                            </TotalSummary>

                                        </dx:ASPxGridView>
                                        <%-- detailrow --%>
                                    </DetailRow>
                                </Templates>
                                <Settings ShowFooter="true" />
                                <TotalSummary>
                                    <dx:ASPxSummaryItem FieldName="MORAMT" SummaryType="Sum" DisplayFormat="Total: {0:N}" />
                                </TotalSummary>
                            </dx:ASPxGridView>
                        </dx:PopupControlContentControl>
                    </ContentCollection>
                </dx:ASPxPopupControl>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
    <asp:SqlDataSource runat="server" ID="SQL_OFFICE_LOCATION" EnableCaching="true" CacheDuration="20" CacheExpirationPolicy="Sliding" ConnectionString='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM LOCATION_MSTR ORDER BY LOCATION_NAME'></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="SQL_GRID_MISC" EnableCaching="true" CacheDuration="20" CacheExpirationPolicy="Sliding" ConnectionString='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="SQL_GRID_EXPR" EnableCaching="true" CacheDuration="20" CacheExpirationPolicy="Sliding" ConnectionString='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="sql_location_total_expr" EnableCaching="true" CacheDuration="20" CacheExpirationPolicy="Sliding" ConnectionString='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="sql_location_total_misc" EnableCaching="true" CacheDuration="20" CacheExpirationPolicy="Sliding" ConnectionString='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>



    <asp:SqlDataSource runat="server" ID="sql_detailrow_expr" EnableCaching="true" CacheDuration="20" CacheExpirationPolicy="Sliding" ConnectionString='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT * FROM subport_OR_details WHERE APPLIC_ID =  :APPLIC_ID ">
        <SelectParameters>
            <asp:SessionParameter Name="APPLIC_ID" SessionField="EXPAND" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>


</asp:Content>


