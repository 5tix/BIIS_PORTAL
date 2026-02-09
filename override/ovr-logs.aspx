<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ovr-logs.aspx.cs" Inherits="BIIS_PORTAL.OVERIDE.override_logs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="row container">
        <div class="col s12">

            <%--<dx:ASPxComboBox runat="server" AutoPostBack="false" ID="user_fullname" Caption="USER NAMES" AllowNull="true" Width="30%" ClientInstanceName="user_fullname" DataSourceID="sql_fullname" ValueField="USERNAME" TextField="USERNAME">
                <ClientSideEvents ValueChanged="function (s, e) {cb_serch.PerformCallback();}"/>
                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                            <Columns>
                                                <dx:ListBoxColumn FieldName="USERNAME" Width="100%"></dx:ListBoxColumn>
                                            </Columns>
                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                        </dx:ASPxComboBox>--%>
            <dx:ASPxCallback runat="server" ID="cb_serch" ClientInstanceName="cb_serch" OnCallback="cb_serch_Callback">
                <ClientSideEvents EndCallback="function (s, e) {grid_vaislogs.Refresh();}" />
            </dx:ASPxCallback>
            <dx:ASPxGridView ID="grid_vaislogs" ClientInstanceName="grid_vaislogs" runat="server" Width="100%" DataSourceID="sql_vaislogs" AutoGenerateColumns="False">
                <Images>
                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <SettingsLoadingPanel ImagePosition="Top" />
                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" EnableRowHotTrack="true" />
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
                <SettingsDataSecurity AllowDelete="false" AllowEdit="false" AllowInsert="false" />
                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <SettingsSearchPanel CustomEditorID="txtSearch" />
                <Columns>
                    <dx:GridViewDataTextColumn FieldName="APPLIC_ID" VisibleIndex="0"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="OLD_VALUES" VisibleIndex="1"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="TABLE_NAME" VisibleIndex="2"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="LOCATION_ID" VisibleIndex="3"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="DATE_UPDATED" VisibleIndex="4"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="USER_ID" VisibleIndex="5"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="USERNAME" VisibleIndex="6"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="WORKSTATION_NAME" VisibleIndex="7"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="WORKSTATION_IP" VisibleIndex="8"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="ACTION" VisibleIndex="9"></dx:GridViewDataTextColumn>
                </Columns>
                <Styles>
                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                </Styles>
                <Toolbars>
                    <dx:GridViewToolbar   Visible="true">
                        <Items>
                            <dx:GridViewToolbarItem>
                                <Template>
                                    <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..." Width="300px"></dx:ASPxButtonEdit>
                                </Template>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                <Items>
                                    <dx:GridViewToolbarItem Name="ExportToPDF" Text="&#xf1c1; PDF" DisplayMode="Text" />
                                    <dx:GridViewToolbarItem Name="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                    <dx:GridViewToolbarItem Name="ExportToXLS" Text="&#xf1c3; XLS" />
                                </Items>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <Columns>
                </Columns>
            </dx:ASPxGridView>
        </div>
    </div>
    <asp:SqlDataSource ID="sql_vaislogs" runat="server" ConnectionString='<%$ ConnectionStrings:BIVAIS_TEST_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_TEST_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT * FROM BIVAIS_LOGS WHERE USER_ID = :USER_ID">
    <SelectParameters>
         <asp:SessionParameter SessionField="USER_ID" Name="USER_ID" DefaultValue="1" />
    </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="sql_fullname" runat="server" ConnectionString='<%$ ConnectionStrings:BIVAIS_TEST_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_TEST_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT DISTINCT USERNAME FROM "BIVAIS_LOGS"'></asp:SqlDataSource>
</asp:Content>
