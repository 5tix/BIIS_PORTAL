<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="obsMain.aspx.cs" Inherits="BIIS_PORTAL.obs_override.obsMain" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script>
        function print_ATBO(s, e) {
            cb_print_atbo.PerformCallback();
        }
        function print_implementation(s, e) {
            cb_print_implementation.PerformCallback();
        }

        function cb_print_atbo1(s, e) {

            var reportPath = 'print_transmittal.aspx'
            popup_atbo.Show();
            popup_atbo.SetContentUrl(reportPath);
            {
                popup_atbo.Hide();
            }
        }

        function Export(command) {
            return command == "ExportToPDF" || command == "ExportToXLSX" || command == "ExportToXLS";
        }
        function toolbarclick_implemented(s, e) {
            if (Export(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxCallback runat="server" ID="cb_updateStatus" ClientInstanceName="cb_updateStatus" OnCallback="cb_updateStatus_Callback">
        <ClientSideEvents CallbackComplete="function (s, e) { grid_implemmented.Refresh(); grid_update.Refresh();}" />
    </dx:ASPxCallback>
    <div class="row">
        <div class="col l8 m4 s10">
            <div>
            </div>
            <br />
            <br />
            <br />
            <%--  --%>
            <%--  --%>
            <div class="row ">
                <div class="col l3 m4 s6">
                    <dx:ASPxTextBox runat="server" ID="applic_txt" AutoPostBack="false" ClientInstanceName="applic_txt" Font-Bold="true" NullText="APPLIC NO....." Font-Size="Large" NullTextStyle-Font-Italic="true" Width="100%">
                    </dx:ASPxTextBox>
                </div>
                <div class="col l3 m4 s6">
                    <dx:ASPxButton runat="server" ID="cmdSearch" ClientInstanceName="cmdSearch" Height="60px" Text="SEARCH" Width="30%" AutoPostBack="false">
                        <ClientSideEvents Click=" function (s,e) { cb_getapplic.PerformCallback();}" />
                    </dx:ASPxButton>
                </div>
            </div>
            <dx:ASPxCallback ID="cb_print_atbo" runat="server" ClientInstanceName="cb_print_atbo" OnCallback="cb_print_atbo_Callback">
                <ClientSideEvents CallbackComplete="cb_print_atbo1" />
           
            </dx:ASPxCallback>
            <dx:ASPxCallback ID="cb_print_implementation" runat="server" ClientInstanceName="cb_print_implementation" OnCallback="cb_print_implementation_Callback">
                <ClientSideEvents CallbackComplete="cb_print_atbo1" />
             
            </dx:ASPxCallback>
            <dx:ASPxPopupControl HeaderText="PRINT ATBO" Font-Names="NewsCycle" CssClass="popup-panel" ScrollBars="None" Width="800" Height="700" AutoUpdatePosition="true" AllowResize="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ID="ASPxPopupControl1" ClientInstanceName="popup_atbo" runat="server" CloseAction="OuterMouseClick" ShowHeader="false" CloseOnEscape="true">
                <HeaderStyle CssClass="popup-header" />
            </dx:ASPxPopupControl>

            <dx:ASPxCallbackPanel runat="server" ID="cb_getapplic" ClientInstanceName="cb_getapplic" OnCallback="cb_getapplic_Callback">
                <PanelCollection>
                    <dx:PanelContent>
                        <%-- FIRST GRID --%>
                        <dx:ASPxGridView runat="server" ID="grid_update" Width="100%" DataSourceID="SQL_searchdate" OnRowUpdating="grid_update_RowUpdating" ClientInstanceName="grid_update" KeyFieldName="APPLIC_ID">
                            <ClientSideEvents CustomButtonClick="function(s, e) { cb_updateStatus.PerformCallback(); }" />
                            <Images>
                                <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                            </Images>
                            <Settings GridLines="Horizontal" />
                            <EditFormLayoutProperties>
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                            </EditFormLayoutProperties>
                            <SettingsLoadingPanel ImagePosition="Top" />
                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" EnableRowHotTrack="true" AllowFocusedRow="true" AllowSelectByRowClick="true" />
                            <Settings ColumnMinWidth="90" />
                            <SettingsEditing Mode="Batch">
                                <BatchEditSettings EditMode="Cell" StartEditAction="Click" />
                            </SettingsEditing>
                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="15">
                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                            </SettingsPager>
                            <SettingsDetail ShowDetailRow="true" ShowDetailButtons="true" AllowOnlyOneMasterRowExpanded="true" />
                            <Styles>
                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                            </Styles>
                            <Toolbars>
                                <dx:GridViewToolbar Visible="true">
                                    <Items>
                                        <dx:GridViewToolbarItem>
                                            <Template>
                                                <dx:ASPxButtonEdit ClientVisible="false" ID="misc_search" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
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
                                <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC ID" VisibleIndex="1" ReadOnly="True"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="APPLICANT_NAME" Caption="APPLICANT NAME" VisibleIndex="2" ReadOnly="True"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="BDATE" Caption="DATE OF BIRTH" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" SortOrder="Descending" ReadOnly="true" VisibleIndex="3"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataTextColumn FieldName="NATIONALITY" Caption="NATIONALITY" VisibleIndex="4" ReadOnly="True"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="AGENDA_DATE" Caption="AGENDA DATE" VisibleIndex="5" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" ReadOnly="true"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataDateColumn FieldName="VALIDITY" Caption="VALIDITY" VisibleIndex="6" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataDateColumn FieldName="VISA_TYPE" Caption="VISA TYPE" ReadOnly="true" Visible="false" VisibleIndex="7"></dx:GridViewDataDateColumn>
                                <dx:GridViewCommandColumn Caption="&#xf085;" VisibleIndex="8">
                                    <HeaderStyle HorizontalAlign="Center" />
                                    <CustomButtons>
                                        <dx:GridViewCommandColumnCustomButton ID="btnSEL" Text="&#xf164;">
                                            <Styles>
                                                <Style Font-Size="20px" ForeColor="ActiveCaptionText"></Style>
                                            </Styles>
                                        </dx:GridViewCommandColumnCustomButton>
                                    </CustomButtons>
                                </dx:GridViewCommandColumn>
                            </Columns>
                            <Templates>
                                <DetailRow>
                                    <%-- DETAILROW --%>
                                    <dx:ASPxGridView runat="server" ID="detail_OR" Width="100%" KeyFieldName="APPLIC_ID" DataSourceID="sql_detailrow_OR" ClientInstanceName="detail_OR" AutoGenerateColumns="False" OnBeforePerformDataSelect="detail_OR_BeforePerformDataSelect">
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
                                            <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC_ID" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="MORNO" Caption="MORNO" VisibleIndex="1" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="MORAMT" Caption="MORAMT" VisibleIndex="2" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="EORNO" Caption="EORNO" VisibleIndex="3" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="EORAMT" Caption="EORAMT" VisibleIndex="4" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="VISA_TYPE" Caption="VISA TYPE" VisibleIndex="5" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                                        </Columns>
                                    </dx:ASPxGridView>
                                </DetailRow>
                            </Templates>
                        </dx:ASPxGridView>
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>

            <dx:ASPxGridViewExporter ID="export_implemented" GridViewID="grid_implemmented" FileName="Implemented" ExportEmptyDetailGrid="false" Landscape="true" runat="server"></dx:ASPxGridViewExporter>

            <dx:ASPxGridView runat="server" ID="grid_implemmented" Width="100%" DataSourceID="sql_implemented" OnToolbarItemClick="grid_implemmented_ToolbarItemClick" KeyFieldName="APPLIC_ID" ClientInstanceName="grid_implemmented">

                <ClientSideEvents ToolbarItemClick="toolbarclick_implemented" />

                <Images>
                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <Settings GridLines="Horizontal" />
                <EditFormLayoutProperties>
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                    <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                </EditFormLayoutProperties>
                <SettingsLoadingPanel ImagePosition="Top" />
                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" EnableRowHotTrack="true" AllowFocusedRow="true" AllowSelectByRowClick="true" />
                <Settings ColumnMinWidth="90" />
                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="15">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <%-- <SettingsDetail ShowDetailRow="true" ShowDetailButtons="true" AllowOnlyOneMasterRowExpanded="true" />--%>
                <Styles>
                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                </Styles>
                <SettingsSearchPanel CustomEditorID="IMPL_search" />
                <Toolbars>
                    <dx:GridViewToolbar Visible="true">
                        <Items>
                            <dx:GridViewToolbarItem>
                                <Template>
                                    <dx:ASPxButtonEdit ClientVisible="true" ID="IMPL_search" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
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
                                    <dx:ASPxButton runat="server" AutoPostBack="false" CssClass="transparent" ForeColor="GrayText" Height="65px" Text="&#xf02f; Print Records">
                                        <ClientSideEvents Click="print_implementation" />
                                    </dx:ASPxButton>
                                </Template>
                            </dx:GridViewToolbarItem>
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <Columns>
                    <dx:GridViewCommandColumn Visible="true" SelectAllCheckboxMode="Page" ShowSelectCheckbox="true" VisibleIndex="0"></dx:GridViewCommandColumn>
                    <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC ID" VisibleIndex="1" ReadOnly="True"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="APPLICANT_NAME" Caption="APPLICANT NAME" VisibleIndex="2" ReadOnly="True"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="BDATE" Caption="DATE OF BIRTH" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" ReadOnly="true" VisibleIndex="3"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="NATIONALITY" Caption="NATIONALITY" VisibleIndex="4" ReadOnly="True">
                          <SettingsHeaderFilter Mode="CheckedList">
                        </SettingsHeaderFilter>
                        <Settings AllowHeaderFilter="True" />
                    </dx:GridViewDataTextColumn>
                     <dx:GridViewDataTextColumn FieldName="VISA_TYPE" Caption="VISA TYPE" VisibleIndex="5" ReadOnly="True">
                          <SettingsHeaderFilter Mode="CheckedList">
                        </SettingsHeaderFilter>
                        <Settings AllowHeaderFilter="True" />
                     </dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="AGENDA_DATE" Caption="AGENDA DATE" VisibleIndex="6" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" ReadOnly="true"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataDateColumn FieldName="VALIDITY" Caption="VALIDITY" VisibleIndex="7" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataDateColumn FieldName="DATE_IMP" Caption="DATE_IMP" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" VisibleIndex="7">
                        <SettingsHeaderFilter Mode="CheckedList">
                        </SettingsHeaderFilter>
                        <Settings AllowHeaderFilter="True" />
                    </dx:GridViewDataDateColumn>
                </Columns>
                <Templates>
                    <DetailRow>
                    </DetailRow>
                </Templates>
            </dx:ASPxGridView>
        </div>

        <%-- SECOND GRID --%>

        <div class="col l4 m4 s10">
            <%--<div class="row pull-left">--%>
               
            <%--</div>--%>
           
            <dx:ASPxCallbackPanel runat="server" ID="cb_list" ClientInstanceName="cb_list" OnCallback="cb_list_Callback">
                <PanelCollection>
                    <dx:PanelContent>

                     <br />
                        
                         <dx:ASPxFormLayout Font-Bold="true" runat="server" Width="100%">
                    <Items>
                        <dx:LayoutGroup Caption="" ColCount="3" GroupBoxStyle-Border-BorderStyle="None">
                            <Items>
                                <dx:LayoutItem Caption="">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxDateEdit ID="date_from" ClientInstanceName="date_from" DisplayFormatString="dd MMM yyyy" Width="140px" EditFormatString="MM/dd/yyyy" NullText=" FROM: MM/dd/yyyy" runat="server">
                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                <CaptionSettings Position="Top" VerticalAlign="Middle" />
                                            </dx:ASPxDateEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxDateEdit ID="date_to" ClientInstanceName="date_to" DateRangeSettings-StartDateEditID="date_from" Width="130px" runat="server" DisplayFormatString="dd MMM yyyy" EditFormatString="MM/dd/yyyy" NullText="TO: MM/dd/yyyy">
                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                <CaptionSettings Position="Top" VerticalAlign="Middle" />
                                            </dx:ASPxDateEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption=" ">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxButton runat="server" ID="btn_search" AutoPostBack="false" Height="60px" Text="SEARCH" Width="30%">
                                                <ClientSideEvents Click="function(s, e) {cb_list.PerformCallback();}" />
                                            </dx:ASPxButton>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>

                        <dx:ASPxGridView runat="server" ID="grid_listAplication" Width="100%" DataSourceID="sql_list_application" ClientInstanceName="grid_listAplication" KeyFieldName="APPLIC_ID">
                            <Images>
                                <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                            </Images>
                            <Settings GridLines="Horizontal" />
                            <EditFormLayoutProperties>
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                            </EditFormLayoutProperties>
                            <SettingsLoadingPanel ImagePosition="Top" />
                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" EnableRowHotTrack="true" AllowFocusedRow="true" AllowSelectByRowClick="true" />
                            <Settings ColumnMinWidth="90" />
                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                            </SettingsPager>
                            <Styles>
                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                            </Styles>
                            <SettingsSearchPanel CustomEditorID="LIST_search" />
                            <Toolbars>
                                <dx:GridViewToolbar Visible="true">
                                    <Items>
                                        <dx:GridViewToolbarItem>
                                            <Template>
                                                <dx:ASPxButtonEdit ID="LIST_search" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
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
                                                <dx:ASPxButton runat="server" AutoPostBack="false" CssClass="transparent" ForeColor="GrayText" Height="65px" Text="&#xf02f; Print Records">
                                                    <ClientSideEvents Click="print_ATBO" />
                                                </dx:ASPxButton>
                                            </Template>
                                        </dx:GridViewToolbarItem>
                                    </Items>
                                </dx:GridViewToolbar>
                            </Toolbars>
                            <Columns>
                                <dx:GridViewCommandColumn Visible="true" SelectAllCheckboxMode="Page" ShowSelectCheckbox="true" VisibleIndex="0"></dx:GridViewCommandColumn>
                                <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC ID" VisibleIndex="1" SortOrder="Descending" ReadOnly="True"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="APPLICANT_NAME" Caption="APPLICANT NAME" VisibleIndex="2" ReadOnly="True"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="BDATE" Caption="DATE OF BIRTH" SortOrder="Descending" ReadOnly="true" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" VisibleIndex="3"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataTextColumn FieldName="NATIONALITY" Caption="NATIONALITY" VisibleIndex="4" ReadOnly="True"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="VISA_TYPE" Caption="VISA TYPE" VisibleIndex="5" ReadOnly="True"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="AGENDA_DATE" Caption="AGENDA DATE" Visible="false" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" VisibleIndex="6"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataDateColumn FieldName="VALIDITY" Caption="VALIDITY" Visible="false" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" VisibleIndex="7"></dx:GridViewDataDateColumn>
                            </Columns>
                        </dx:ASPxGridView>
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>
        </div>
    </div>
    <asp:SqlDataSource ID="sql_list_application" runat="server" ConnectionString='<%$ ConnectionStrings:BIVAIS_DBA_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_DBA_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>

    <asp:SqlDataSource ID="sql_implemented" runat="server" ConnectionString='<%$ ConnectionStrings:BIVAIS_DBA_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_DBA_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT * FROM AGENDA_LIST_VIEW WHERE STATUS = '1'"></asp:SqlDataSource>
     <%--and TRUNC(DATE_IMP) = (SELECT TRUNC(SYSDATE) FROM DUAL)--%>

    <asp:SqlDataSource ID="SQL_searchdate" runat="server" ConnectionString='<%$ ConnectionStrings:BIVAIS_DBA_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_DBA_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT DISTINCT * FROM AGENDA_LIST_VIEW WHERE STATUS IS NULL AND APPLIC_ID = :APPLIC_ID">
        <SelectParameters>
            <asp:ControlParameter ControlID="applic_txt" PropertyName="Value" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <%-- SELECT ORMISC.APPLIC_ID, ORMISC.MORNO, ORMISC.MORAMT, OREXPR.EORNO, OREXPR.EORAMT , OREXPR.EORDATE  FROM ORMISC FULL OUTER JOIN OREXPR ON ORMISC.APPLIC_ID = OREXPR.APPLIC_ID WHERE ORMISC.APPLIC_ID --%>
    <asp:SqlDataSource runat="server" ID="sql_detailrow_OR" ConnectionString='<%$ ConnectionStrings:BIVAIS_DBA_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_DBA_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT DISTINCT * FROM AGENDA_LIST_VIEW WHERE STATUS IS NULL AND APPLIC_ID = :APPLIC_ID ">
        <SelectParameters>
            <asp:SessionParameter Name="APPLIC_ID" SessionField="OR_EXPAND" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>

</asp:Content>
