<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="report-vims-old.aspx.cs" Inherits="BIIS_PORTAL.old_vimsreport.report_vims_old" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
   <%-- <script>
      
    </script>--%>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <h3 style="text-align: center">VISA Extension and Travel Details</h3>
    <div class="row">
        <div class="col l6 m4 s12">
            <dx:ASPxGridView runat="server" Settings-GridLines="Horizontal" OnInit="grid_travel_history_Init" Caption="TRAVEL HISTORY" ID="grid_travel_history" Width="100%" ClientInstanceName="grid_travel_history">
              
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
                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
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
                    <dx:GridViewDataTextColumn FieldName="PLUSTNAMEvisa" Caption="FULLNAME" VisibleIndex="0"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="BDATE" Caption="BIRTHDATE" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" VisibleIndex="1"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataDateColumn FieldName="TRAVEL_DATE" Caption="TRAVEL DATE" SortOrder="Descending" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" VisibleIndex="2"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="TRAVEL_TYPE" Caption="TRAVEL TYPE" VisibleIndex="3"></dx:GridViewDataTextColumn>
                </Columns>
                <Settings ShowFooter="true" />

            </dx:ASPxGridView>
        </div>
        <div class="col l6 m4 s12">
            <dx:ASPxGridView runat="server" Settings-GridLines="Horizontal" Caption="EXTENSION HISTORY" ID="gird_extension_history" DataSourceID="SQL_transactionAPP" Width="100%" ClientInstanceName="gird_extension_history">
              <%--  <ClientSideEvents ToolbarItemClick="toolbarclick" />
                <ClientSideEvents RowDblClick=" function(s, e) { cb_getpath_expr.PerformCallback(e.visibleIndex); LoadingPanel.Show(); } " />--%>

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
                    <%-- ---------------------------- --%>
                    <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC ID" VisibleIndex="0" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME"  VisibleIndex="1" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="BDATE" Caption="BDATE"  PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" VisibleIndex="2" ReadOnly="True" Visible="true">
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="CTRY_CITZ" Caption="CTRY_CITZ"  VisibleIndex="3" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                      <dx:GridViewDataDateColumn FieldName="DATERCVD" Caption="DATERCVD"  PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" SortOrder="Descending" VisibleIndex="4" ReadOnly="True" Visible="true">
                    </dx:GridViewDataDateColumn>
                       <dx:GridViewDataTextColumn FieldName="DAYSEXTEND" Caption="DAYSEXTEND"  VisibleIndex="5" ReadOnly="True" Visible="false"></dx:GridViewDataTextColumn>
                     <dx:GridViewDataDateColumn FieldName="VALIDUNTIL" Caption="VALID UNTIL"  PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" VisibleIndex="6" ReadOnly="True" Visible="true">
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="APPLIC_DESC" Caption="APPLIC DESC"  VisibleIndex="7" ReadOnly="True" Visible="true"></dx:GridViewDataTextColumn>
                </Columns>
                <Settings ShowFooter="true" />
              <%--  <TotalSummary>
                    <dx:ASPxSummaryItem FieldName="EORAMT" SummaryType="Sum" DisplayFormat="Total: {0:N}" />
                </TotalSummary>--%>
            </dx:ASPxGridView>
        </div>
    </div>
     <asp:SqlDataSource runat="server" ID="SQL_transactionAPP" ConnectionString='<%$ ConnectionStrings:BIVAIS_TEST_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_TEST_OracleDataAccessClient.ProviderName %>' SelectCommand=''></asp:SqlDataSource>
</asp:Content>
