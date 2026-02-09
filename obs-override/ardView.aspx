<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ardView.aspx.cs" Inherits="BIIS_PORTAL.obs_override.ardView" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    
    <script>
        function Export(command) {
            return command == "ExportToPDF" || command == "ExportToXLSX" || command == "ExportToXLS";
        }
        function toolbarclick_approved(s, e) {
            if (Export(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }
        }
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
     <dx:ASPxCallback runat="server" ID="cb_updateStatus" ClientInstanceName="cb_updateStatus" OnCallback="cb_updateStatus_Callback">
                <ClientSideEvents EndCallback="function (s, e) { grid_cardprinting.Refresh();}" />
            </dx:ASPxCallback>
    <div class="row container">
        <div>
            <h3 style="text-align: center">For iCard Printing</h3>
        </div>
              <div class="row pull-right">
                <dx:ASPxFormLayout Font-Bold="true" runat="server" Width="50%" CssClass="right-align">
                    <Items>
                        <dx:LayoutGroup Caption="" ColCount="1" GroupBoxStyle-Border-BorderStyle="None">
                            <Items>
                                <dx:LayoutItem Caption="">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxDateEdit ID="date_from" Caption="FROM" ClientInstanceName="date_from" DisplayFormatString="dd MMM yyyy" EditFormatString="MM/dd/yyyy" NullText="MM/dd/yyyy" runat="server">
                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                <ClientSideEvents ValueChanged="function (s, e) {grid_cardprinting.PerformCallback(); }" />
                                            </dx:ASPxDateEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
            </div>
            <dx:ASPxGridView runat="server" ID="grid_cardprinting" Width="100%" DataSourceID="sql_cardprinting" KeyFieldName="APPLIC_ID" ClientInstanceName="grid_cardprinting">
                 <ClientSideEvents CustomButtonClick="function(s, e) { cb_updateStatus.PerformCallback(); }" />
                <ClientSideEvents EndCallback="function(s, e) { grid_print.Refresh(); }" />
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
              <SettingsSearchPanel CustomEditorID="ARD_search" />
                <Toolbars>
                    <dx:GridViewToolbar Visible="true">
                        <Items>
                            <dx:GridViewToolbarItem>
                                <Template>
                                    <dx:ASPxButtonEdit ClientVisible="true" ID="ARD_search" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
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
                                </Template>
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
                    <dx:GridViewDataDateColumn FieldName="DATE_IMP" Caption="DATE_IMP" ReadOnly="true" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" VisibleIndex="7"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="STATUS" Caption="STATUS" Visible="false" VisibleIndex="8" ReadOnly="True"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="VISA_TYPE" Caption="VISA_TYPE" VisibleIndex="4" ReadOnly="True"></dx:GridViewDataTextColumn>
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
            </dx:ASPxGridView>
        <div>
            <h3 style="text-align: center">For iCard Printing</h3>
        </div>
        <dx:ASPxGridViewExporter ID="export_approved" GridViewID="grid_print" FileName="ARD_APPROVED" ExportEmptyDetailGrid="false" Landscape="true" runat="server"></dx:ASPxGridViewExporter>
             <dx:ASPxGridView runat="server" ID="grid_print" Width="100%" DataSourceID="sql_printed" OnToolbarItemClick="grid_print_ToolbarItemClick" KeyFieldName="APPLIC_ID" ClientInstanceName="grid_print">
                <ClientSideEvents ToolbarItemClick="toolbarclick_approved" />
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
                <SettingsSearchPanel CustomEditorID="printed_search" />
                <Toolbars>
                    <dx:GridViewToolbar Visible="true">
                        <Items>
                            <dx:GridViewToolbarItem>
                                <Template>
                                    <dx:ASPxButtonEdit ClientVisible="true" ID="printed_search" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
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
                            <dx:GridViewToolbarItem BeginGroup="true">
                                <Template>
                                    <dx:ASPxButton runat="server" AutoPostBack="false" CssClass="transparent" ForeColor="GrayText" Height="65px" Text="&#xf02f; Print Records">
                                       <%-- <ClientSideEvents Click="print_implementation" />--%>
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
                    <dx:GridViewDataDateColumn FieldName="DATE_PRNT" Caption="DATE_PRNT" SortOrder="Descending" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" VisibleIndex="7">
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

    <asp:SqlDataSource ID="sql_printed" runat="server" ConnectionString='<%$ ConnectionStrings:BIVAIS_DBA_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_DBA_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT * FROM AGENDA_LIST_VIEW WHERE STATUS = '2'"></asp:SqlDataSource>

    <asp:SqlDataSource ID="sql_cardprinting" runat="server" ConnectionString='<%$ ConnectionStrings:BIVAIS_DBA_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_DBA_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>
</asp:Content>
