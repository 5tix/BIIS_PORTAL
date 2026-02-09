<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="cash_collection_airports.aspx.cs" Inherits="BIIS_PORTAL.cash.cash_collection_airports" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function cb_end(s, e) {
            cb_search_data.PerformCallback();
        }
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
        function toolbarclick_AIRPORT_MISC(s, e) {
            if (Export(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }
        }
        function toolbarclick_AIRPORT_EXPR(s, e) {
            if (Export(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }
        }
        function Export(command) {
            return command == "ExportToPDF" || command == "ExportToXLSX" || command == "ExportToXLS";
        }
        function print_MISC_airport(s, e) {
            print_misc_airport.PerformCallback();
        }
        function cb_print_misc_airport(s, e) {
            var reportPath = 'print_airport_misc.aspx'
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
                                        <dx:ASPxComboBox runat="server" AutoPostBack="false" ID="airport_location" Caption="AIRPORT LOCATION" AllowNull="true" Width="400px" ClientInstanceName="airport_location" DataSourceID="SQL_AIRPORT_LOCATION" ValueField="PORT_NAME" TextField="PORT_ID" TextFormatString="{0}">
                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                            <Columns>
                                                <dx:ListBoxColumn FieldName="PORT_ID" Width="20%"></dx:ListBoxColumn>
                                                <dx:ListBoxColumn FieldName="PORT_NAME" Width="80%"></dx:ListBoxColumn>
                                            </Columns>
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
    <dx:ASPxCallbackPanel runat="server" ID="cb_search_data" ClientInstanceName="cb_search_data" OnCallback="cb_search_data_Callback">
        <PanelCollection>
            <dx:PanelContent>
                <div class="row">
                    <div class="col l6 m4 s12">
                        <dx:ASPxGridViewExporter ID="EPORT_MISC" GridViewID="airport_misc_collection" FileName="AIRPORT COLLECTION MISC" ExportEmptyDetailGrid="false" Landscape="false" runat="server"></dx:ASPxGridViewExporter>

                        <dx:ASPxGridView runat="server" EnableRowsCache="true" Settings-GridLines="Horizontal" Caption="AIRPORT MISC" ID="airport_misc_collection" Width="100%" KeyFieldName="LOCATION" DataSourceID="SQL_AIRPORT_MISC" ClientInstanceName="airport_misc_collection" OnToolbarItemClick="airport_misc_collection_ToolbarItemClick">
                            <ClientSideEvents ToolbarItemClick="toolbarclick_offices_misc" />
                            <ClientSideEvents RowDblClick="function(s, e) { cb_getpath_misc.PerformCallback(e.visibleIndex); LoadingPanel.Show(); }" />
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
                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager">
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
                                <dx:GridViewDataTextColumn FieldName="PORT_ID" Caption="PORT ID" VisibleIndex="0" Visible="true"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="LOCATION" Caption="AIRPORT NAME" SortOrder="Ascending" VisibleIndex="1" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="OR_AMOUNT" Caption="SUBTOTAL" VisibleIndex="2" ReadOnly="True" Visible="true">
                                    <PropertiesTextEdit DisplayFormatString="{0:N}"></PropertiesTextEdit>
                                </dx:GridViewDataTextColumn>
                            </Columns>
                            <Settings ShowFooter="true" />
                            <TotalSummary>
                                <dx:ASPxSummaryItem FieldName="OR_AMOUNT" SummaryType="Sum" DisplayFormat="Total: {0:N}" />
                            </TotalSummary>
                        </dx:ASPxGridView>
                    </div>
                    <div class="col l6 m4 s12">



                        <dx:ASPxGridViewExporter ID="export_airport_expr" GridViewID="airport_expr_cillection" FileName="AIRPORT COLLECTION EXPR" ExportEmptyDetailGrid="false" Landscape="false" runat="server"></dx:ASPxGridViewExporter>



                        <dx:ASPxGridView runat="server" EnableRowsCache="true" Settings-GridLines="Horizontal" Caption="AIRPORT EXPR" ID="airport_expr_cillection" Width="100%" KeyFieldName="LOCATION" DataSourceID="SQL_AIPORT_EXPR" ClientInstanceName="airport_expr_cillection" OnToolbarItemClick="airport_expr_cillection_ToolbarItemClick">
                            <ClientSideEvents ToolbarItemClick="toolbarclick" />
                            <ClientSideEvents RowDblClick="function(s, e) { cb_getpath_expr.PerformCallback(e.visibleIndex); LoadingPanel.Show(); }" />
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
                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager">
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
                                <dx:GridViewDataTextColumn FieldName="PORT_ID" Caption="PORT ID" VisibleIndex="0" Visible="true"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="LOCATION" Caption="AIRPORT NAME" SortOrder="Ascending" VisibleIndex="1" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="OR_AMOUNT" Caption="SUBTOTAL" VisibleIndex="2" ReadOnly="True" Visible="true">
                                    <PropertiesTextEdit DisplayFormatString="{0:N}"></PropertiesTextEdit>
                                </dx:GridViewDataTextColumn>
                            </Columns>
                            <Settings ShowFooter="true" />
                            <TotalSummary>
                                <dx:ASPxSummaryItem FieldName="OR_AMOUNT" SummaryType="Sum" DisplayFormat="Total: {0:N}" />
                            </TotalSummary>
                        </dx:ASPxGridView>
                    </div>
                </div>
                <dx:ASPxCallback ID="cb_getpath_expr" ClientInstanceName="cb_getpath_expr" OnCallback="cb_getpath_expr_Callback" runat="server">
                    <ClientSideEvents CallbackComplete="function(s, e) { AIRPORT_EXPR_DATA.Refresh();  popup_expr_airport.Show(); }" />
                    <ClientSideEvents EndCallback="function(s, e) {LoadingPanel.Hide(); }" />
                </dx:ASPxCallback>


                 <dx:ASPxPopupControl HeaderText="PRINT MISC airport" Font-Names="NewsCycle" CssClass="popup-panel" ScrollBars="None" Width="500" Height="300" AutoUpdatePosition="true" AllowResize="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ID="popup" ClientInstanceName="popup" runat="server" CloseAction="OuterMouseClick" ShowHeader="false" CloseOnEscape="true">
        <HeaderStyle CssClass="popup-header" />
    </dx:ASPxPopupControl>


                <dx:ASPxPopupControl ID="popup_expr_airport" runat="server" Modal="True" ScrollBars="Vertical" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="popup_expr_airport" EnableViewState="False" HeaderText="MISC APPLICATION COLLECTION" HeaderStyle-Font-Size="25px" HeaderStyle-HorizontalAlign="Center" Height="900px" Width="1500px" ShowHeader="True" CloseAction="OuterMouseClick" AutoUpdatePosition="True" ShowCloseButton="False" EnableCallbackAnimation="True" ShowOnPageLoad="False" CssClass="popup-panel" ModalBackgroundStyle-Opacity="-1">
                    <HeaderStyle CssClass="popup-header" />
                    <ContentCollection>
                        <dx:PopupControlContentControl runat="server">
                            <dx:ASPxGridViewExporter ID="EXPORT_EXPR_APPLIC" GridViewID="AIRPORT_EXPR_DATA" FileName="AIRPORT COLLECTION MISC" ExportEmptyDetailGrid="false" Landscape="false" runat="server"></dx:ASPxGridViewExporter>
                            <dx:ASPxGridView runat="server" EnableRowsCache="true" Settings-GridLines="Horizontal" Caption="MISC COLLECTION REPORT" ID="AIRPORT_EXPR_DATA" Width="100%" KeyFieldName="APPLIC_ID" DataSourceID="SQL_GRID_TRANSACTION_EXPR" OnToolbarItemClick="AIRPORT_EXPR_DATA_ToolbarItemClick" ClientInstanceName="AIRPORT_EXPR_DATA">
                                <ClientSideEvents ToolbarItemClick="toolbarclick_AIRPORT_EXPR" />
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
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLICATION NO." VisibleIndex="1" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="FULLNAME1" Caption="FULLNAME" VisibleIndex="2" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="OR_NO" Caption="OR NO." VisibleIndex="2" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="ORDATE" Caption="OR DATE" VisibleIndex="4" ReadOnly="True" Visible="true" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy"></dx:GridViewDataDateColumn>
                               
                                    <dx:GridViewDataTextColumn FieldName="ORSTAT" Caption="OR STATUS" VisibleIndex="6" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="OR_AMOUNT" VisibleIndex="7" Caption="SUBTOTAL">
                                        <PropertiesTextEdit DisplayFormatString="{0:N}"></PropertiesTextEdit>
                                    </dx:GridViewDataTextColumn>
                                </Columns>
                                <Settings ShowFooter="true" />
                                <TotalSummary>
                                    <dx:ASPxSummaryItem FieldName="OR_AMOUNT" SummaryType="Sum" DisplayFormat="Total: {0:N}" />
                                </TotalSummary>
                            </dx:ASPxGridView>
                        </dx:PopupControlContentControl>
                    </ContentCollection>
                </dx:ASPxPopupControl>
                <dx:ASPxCallback ID="cb_getpath_misc" ClientInstanceName="cb_getpath_misc" OnCallback="cb_getpath_misc_Callback" runat="server">
                    <ClientSideEvents CallbackComplete="function(s, e) { AIRPORT_MISC_DATA.Refresh();  popup_misc_airport.Show(); }" />
                    <ClientSideEvents EndCallback="function(s, e) {LoadingPanel.Hide(); }" />
                </dx:ASPxCallback>
                <dx:ASPxLoadingPanel ID="LoadingPanel" LoadingDivStyle-BackColor="Transparent" Font-Size="Medium" runat="server" Text="Loading Collections..." ClientInstanceName="LoadingPanel" Modal="True">
                    <LoadingDivStyle BackColor="Transparent"></LoadingDivStyle>
                </dx:ASPxLoadingPanel>




                <dx:ASPxCallback ID="print_misc_airport" runat="server" ClientInstanceName="print_misc_airport" OnCallback="print_misc_airport_Callback">
        <ClientSideEvents CallbackComplete="cb_print_misc_airport" />
    </dx:ASPxCallback>


                <dx:ASPxPopupControl ID="popup_misc_airport" runat="server" Modal="True" ScrollBars="Vertical" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="popup_misc_airport" EnableViewState="False" HeaderText="MISC APPLICATION COLLECTION" HeaderStyle-Font-Size="25px" HeaderStyle-HorizontalAlign="Center" Height="900px" Width="1500px" ShowHeader="True" CloseAction="OuterMouseClick" AutoUpdatePosition="True" ShowCloseButton="False" EnableCallbackAnimation="True" ShowOnPageLoad="False" CssClass="popup-panel" ModalBackgroundStyle-Opacity="-1">
                    <HeaderStyle CssClass="popup-header" />
                    <ContentCollection>
                        <dx:PopupControlContentControl runat="server">

                            <dx:ASPxGridViewExporter ID="EXPORT_MISC_APPLIC" GridViewID="AIRPORT_MISC_DATA" FileName="AIRPORT COLLECTION MISC" ExportEmptyDetailGrid="false" Landscape="false" runat="server"></dx:ASPxGridViewExporter>
                            <dx:ASPxGridView runat="server" EnableRowsCache="true" Settings-GridLines="Horizontal" Caption="MISC COLLECTION REPORT" ID="AIRPORT_MISC_DATA" Width="100%" KeyFieldName="APPLIC_ID" DataSourceID="SQL_GRID_TRANSACTION_MISC" OnToolbarItemClick="AIRPORT_MISC_DATA_ToolbarItemClick" ClientInstanceName="AIRPORT_MISC_DATA">
                                <ClientSideEvents ToolbarItemClick="toolbarclick_AIRPORT_MISC" />
                                <Images>
                                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                </Images>
                                <EditFormLayoutProperties>
                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                    <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                </EditFormLayoutProperties>
                                <SettingsDetail ShowDetailRow="true" ShowDetailButtons="true" AllowOnlyOneMasterRowExpanded="true" />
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
                                                    <dx:ASPxButton runat="server" AutoPostBack="false" CssClass="transparent" ForeColor="GrayText" Height="65px" Text="&#xf02f; PRINT MISC">
                                                        <ClientSideEvents Click="print_MISC_airport" />
                                                    </dx:ASPxButton>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLICATION NO." VisibleIndex="1" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="FULLNAME1" Caption="FULLNAME" VisibleIndex="2" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="OR_NO" Caption="OR NO." VisibleIndex="2" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="ORDATE" Caption="OR DATE" VisibleIndex="4" ReadOnly="True" Visible="true" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy"></dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="USERNAME" Caption="TELLER" VisibleIndex="5"  Settings-AllowHeaderFilter="True" SettingsHeaderFilter-Mode="List" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="ORSTAT" Caption="OR STATUS" VisibleIndex="5" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="OR_AMOUNT" VisibleIndex="7" Caption="SUBTOTAL">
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
                                                <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC ID" VisibleIndex="0" Visible="true"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ITEM_DESC" Caption="ITEM DESC" VisibleIndex="0" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ITEM_QTY" Caption="ITEM QTY" VisibleIndex="1" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ITEM_FEE" Caption="ITEM FEE" VisibleIndex="1" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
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
                                    <dx:ASPxSummaryItem FieldName="OR_AMOUNT" SummaryType="Sum" DisplayFormat="Total: {0:N}" />
                                </TotalSummary>
                            </dx:ASPxGridView>
                        </dx:PopupControlContentControl>
                    </ContentCollection>
                </dx:ASPxPopupControl>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>


    <asp:SqlDataSource runat="server" ID="SQL_AIRPORT_LOCATION" ConnectionString='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT PORT_ID, PORT_NAME FROM AIRPORT_LOCATION ORDER BY PORT_NAME'></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="SQL_AIRPORT_MISC" EnableCaching="true" CacheDuration="20" CacheExpirationPolicy="Sliding" ConnectionString='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="SQL_AIPORT_EXPR" EnableCaching="true" CacheDuration="20" CacheExpirationPolicy="Sliding" ConnectionString='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="SQL_GRID_TRANSACTION_MISC" EnableCaching="true" CacheDuration="20" CacheExpirationPolicy="Sliding" ConnectionString='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="SQL_GRID_TRANSACTION_EXPR" EnableCaching="true" CacheDuration="20" CacheExpirationPolicy="Sliding" ConnectionString='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="sql_detailrow_expr" EnableCaching="true" CacheDuration="20" CacheExpirationPolicy="Sliding" ConnectionString='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT * FROM airports_payment_details WHERE APPLIC_ID =  :APPLIC_ID ">
        <SelectParameters>
            <asp:SessionParameter Name="APPLIC_ID" SessionField="EXPAND" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
