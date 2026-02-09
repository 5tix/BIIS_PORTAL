<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="swp_stats.aspx.cs" Inherits="BIIS_PORTAL.SWP.swp_stats" %>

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
                                            <ClientSideEvents Click="function (s, e) {cb_getdata.PerformCallback();  }" />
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
    <div class="row">
        <div class="col s12 ">
            <dx:ASPxCallbackPanel runat="server" ID="cb_getdata" ClientInstanceName="cb_getdata" OnCallback="cb_getdata_Callback">
                <PanelCollection>
                    <dx:PanelContent>

                        <dx:ASPxGridViewExporter ID="expo_swp_stats" GridViewID="swp_grid" FileName="SWP STATS" ExportEmptyDetailGrid="false" runat="server"></dx:ASPxGridViewExporter>

                        <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="swp_grid" Width="100%" DataSourceID="SQL_swp" ClientInstanceName="swp_grid" AutoGenerateColumns="false" OnToolbarItemClick="swp_grid_ToolbarItemClick">
                            <ClientSideEvents ToolbarItemClick="toolbarclick" />
                            <Images>
                                <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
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
                                <%-- <dx:GridViewCommandColumn SelectAllCheckboxMode="AllPages" ShowSelectCheckbox="true" ButtonRenderMode="Button" VisibleIndex="0"></dx:GridViewCommandColumn>
                    <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC ID" SortOrder="Descending" VisibleIndex="1" ReadOnly="True"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="2" ReadOnly="True"></dx:GridViewDataTextColumn>

                    <dx:GridViewDataTextColumn FieldName="APPLIC_DESC" Caption="APPLICATION DESC" VisibleIndex="3" ReadOnly="True"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="BDATE" Caption="DATE OF BIRTH" VisibleIndex="4" ReadOnly="True"></dx:GridViewDataDateColumn>--%>
                                <dx:GridViewDataTextColumn FieldName="APPLIC_DESC" Caption="APPLICATION DESC" VisibleIndex="0" ReadOnly="True"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="YEAR" Caption="YEAR" VisibleIndex="1" ReadOnly="True"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="COUNT" Caption="RECORDS COUNT" VisibleIndex="2" ReadOnly="True"></dx:GridViewDataTextColumn>
                            </Columns>
                        </dx:ASPxGridView>
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>
        </div>
    </div>
    <asp:SqlDataSource runat="server" EnableCaching="true" ID="SQL_swp" ConnectionString='<%$ ConnectionStrings:BIVAIS_CONSO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_CONSO_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>

</asp:Content>
