<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="dero_batch_stats.aspx.cs" Inherits="BIIS_PORTAL.batchdero.dero_batch_stats" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

    <script>

        function print_ATBO(s, e) {
            cb_print_atbo.PerformCallback();
        }
        function cb_print_atbo1(s, e) {

            var reportPath = 'print_list.aspx'
            popup_atbo.Show();
            popup_atbo.SetContentUrl(reportPath);
            {
                popup_atbo.Hide();
            }
        }

    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <dx:ASPxPopupControl HeaderText="PRINT ATBO" Font-Names="NewsCycle" CssClass="popup-panel" ScrollBars="None" Width="800" Height="700" AutoUpdatePosition="true" AllowResize="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ID="ASPxPopupControl1" ClientInstanceName="popup_atbo" runat="server" CloseAction="OuterMouseClick" ShowHeader="false" CloseOnEscape="true">
                <HeaderStyle CssClass="popup-header" />
            </dx:ASPxPopupControl>

     <dx:ASPxCallback ID="cb_print_atbo" runat="server" ClientInstanceName="cb_print_atbo" OnCallback="cb_print_atbo_Callback">
                <ClientSideEvents CallbackComplete="cb_print_atbo1" />
           
            </dx:ASPxCallback>

    <div class="row">
        <div class="col s12 m6 l4">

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
                                                <ClientSideEvents Click="function(s, e) {grid_details.Refresh();}" />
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

    <dx:ASPxGridView runat="server" ID="grid_details" Width="100%" DataSourceID=""  KeyFieldName="ID" ClientInstanceName="grid_details">

                <Images>
                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <Settings GridLines="Horizontal" />
                <EditFormLayoutProperties>
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                    <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                </EditFormLayoutProperties>
        <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG"></SettingsExport>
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
                                                <dx:ASPxButtonEdit ID="LIST_search" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                            </Template>
                                        </dx:GridViewToolbarItem>
                                        <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true" Command="ExportToXlsx">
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
                 <%--   <dx:GridViewCommandColumn Visible="true" SelectAllCheckboxMode="Page" ShowSelectCheckbox="true" VisibleIndex="0"></dx:GridViewCommandColumn>--%>
                    <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" VisibleIndex="1" Visible="false" ReadOnly="True"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="FLIGHT_NO" Caption="FLIGHT_NO" VisibleIndex="2" ReadOnly="True"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="SURNAME" Caption="SURNAME"  ReadOnly="true" VisibleIndex="3"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="FIRSTNAME" Caption="FIRSTNAME" VisibleIndex="4" ReadOnly="True">
                     
                    </dx:GridViewDataTextColumn>
                     <dx:GridViewDataTextColumn FieldName="MIDDLENAME" Caption="MIDDLENAME" VisibleIndex="5" ReadOnly="True">
                        
                     </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="PASSPORT_NO" Caption="PASSPORT_NO" VisibleIndex="6"  ReadOnly="true"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DERO_TYPE" Caption="DERO TYPE" VisibleIndex="7" ></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DERO_REFERENCE" Caption="DERO_REFERENCE" VisibleIndex="8" ></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DERO_NAME" Caption="DERO_NAME"  VisibleIndex="9"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DERO_DOB" Caption="DERO_DOB"  VisibleIndex="10"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DEP_DATE" Caption="DEP_DATE"  VisibleIndex="11"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DATE_CREATED" Caption="DATE_CREATED"  VisibleIndex="12"></dx:GridViewDataTextColumn>
                </Columns>
              
            </dx:ASPxGridView>
       
    <asp:SqlDataSource ID="sql_list_application" runat="server" ConnectionString='<%$ ConnectionStrings:BI_APPLIC_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_APPLIC_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>
</asp:Content>
