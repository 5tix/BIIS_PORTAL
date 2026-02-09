<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="cash_report_all.aspx.cs" Inherits="BIIS_PORTAL.annualreport.cash_report_all" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function setfilter() {
            cbsetfilter.PerformCallback();
            gvmisc.Refresh();
            gvexpr.Refresh();
            gvcount.Refresh();
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxCallback runat="server" ID="cbsetfilter" ClientInstanceName="cbsetfilter"></dx:ASPxCallback>
    <div class="container">
        <div class="row col s12">
            <div class="col s5">
                <dx:ASPxComboBox Caption="OFFICE LOCATION" Width="100%" runat="server" ID="cmboffloc" ClientInstanceName="cmboffloc" DataSourceID="sqloffloc" TextField="LOCATION_NAME" ValueField="LOCATION_CODE" AllowNull="false">
                    <CaptionStyle Font-Size="Medium" Font-Bold="true"></CaptionStyle>
                    <CaptionSettings Position="Top" />
                </dx:ASPxComboBox>
            </div>
            <div class="col s3">
                <dx:ASPxDateEdit Caption="START DATE" Width="100%" runat="server" ID="destart" ClientInstanceName="deend" AllowNull="false">
                    <CaptionStyle Font-Size="Medium" Font-Bold="true"></CaptionStyle>
                    <CaptionSettings Position="Top" />
                </dx:ASPxDateEdit>
            </div>
            <div class="col s3">
                <dx:ASPxDateEdit Caption="END DATE" Width="100%" runat="server" ID="deend" ClientInstanceName="deend" AllowNull="false">
                    <CaptionStyle Font-Size="Medium" Font-Bold="true"></CaptionStyle>
                    <CaptionSettings Position="Top" />
                    <DateRangeSettings StartDateEditID="destart" />
                </dx:ASPxDateEdit>
            </div>
            <div class="col s1" style="padding-top: 39px">
                <dx:ASPxButton runat="server" AutoPostBack="false" Text="&#xf00c;" Width="100%" Font-Size="Large" Height="58px">
                    <ClientSideEvents Click="setfilter" />
                </dx:ASPxButton>
            </div>
        </div>
        <div class="row col s12">
            <dx:ASPxPageControl runat="server" Width="100%" TabAlign="Justify">
                <TabStyle Font-Size="Large" Font-Bold="true"></TabStyle>
                <TabPages>
                    <dx:TabPage Text="List Per Office">
                        <ContentCollection>
                            <dx:ContentControl>
                                <dx:ASPxPageControl runat="server" Width="100%">
                                    <TabStyle Font-Size="Large" Font-Bold="true"></TabStyle>
                                    <TabPages>
                                        <dx:TabPage Text="Miscellaneous">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <dx:ASPxGridView runat="server" ID="gvmisc" ClientInstanceName="gvmisc" DataSourceID="sqlmisclist" KeyFieldName="ID">
                                                        <Paddings Padding="19" />
                                                        <Images>
                                                            <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                                        </Images>
                                                        <SettingsLoadingPanel ImagePosition="Top" Mode="ShowOnStatusBar" />
                                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                        <SettingsBehavior AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AutoExpandAllGroups="true" />
                                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10" ShowEmptyDataRows="false">
                                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                        </SettingsPager>
                                                        <SettingsPopup>
                                                            <HeaderFilter Height="350" Width="250" />
                                                        </SettingsPopup>
                                                        <SettingsSearchPanel CustomEditorID="txtSearch" />
                                                        <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                                                        <Styles>
                                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                            <GroupRow CssClass="lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                            <Footer Font-Bold="true" Font-Size="X-Large"></Footer>
                                                        </Styles>
                                                        <SettingsPager Mode="ShowPager">
                                                            <PageSizeItemSettings ShowAllItem="true"></PageSizeItemSettings>
                                                        </SettingsPager>
                                                        <Settings GroupFormat="{1}" ShowColumnHeaders="true" ShowFooter="true" />
                                                        <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="Default" />
                                                        <TotalSummary>
                                                            <dx:ASPxSummaryItem Tag="TOTAL" FieldName="TOTAL_VAL" ShowInColumn="TOTAL_VAL" SummaryType="Sum" DisplayFormat="TOTAL = #,#.##" />
                                                        </TotalSummary>
                                                        <SettingsDetail ShowDetailRow="false" />
                                                        <Toolbars>
                                                            <dx:GridViewToolbar Visible="true">
                                                                <Items>
                                                                    <dx:GridViewToolbarItem>
                                                                        <Template>
                                                                            <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002;  Search here..." Height="68px" Width="500px"></dx:ASPxButtonEdit>
                                                                        </Template>
                                                                    </dx:GridViewToolbarItem>
                                                                    <dx:GridViewToolbarItem Name="ExportToXLS" Alignment="Right" BeginGroup="true" Command="ExportToXls" />
                                                                    <dx:GridViewToolbarItem Name="ExportToXLSX" Alignment="Right" Command="ExportToXlsx" />
                                                                </Items>
                                                            </dx:GridViewToolbar>

                                                        </Toolbars>
                                                        <Columns>
                                                            <dx:GridViewDataTextColumn FieldName="ID" Caption="Applic ID"></dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="OPS_ID" Caption="OPS No."></dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="OR_ID" Caption="OR No."></dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="OR_BY_FULLNAME" Caption="Teller" Settings-AllowHeaderFilter="True"></dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="OR_DATE" Caption="OR Date"></dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="TOTAL_VAL" Caption="Total"></dx:GridViewDataTextColumn>
                                                        </Columns>
                                                    </dx:ASPxGridView>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:TabPage>
                                        <dx:TabPage Text="EXPRESS">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <dx:ASPxGridView runat="server" ID="gvexpr" ClientInstanceName="gvexpr" DataSourceID="sqlexplist" KeyFieldName="ID">
                                                        <Paddings Padding="19" />
                                                        <Images>
                                                            <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                                        </Images>
                                                        <SettingsLoadingPanel ImagePosition="Top" Mode="ShowOnStatusBar" />
                                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                        <SettingsBehavior AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AutoExpandAllGroups="true" />
                                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10" ShowEmptyDataRows="false">
                                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                        </SettingsPager>
                                                        <SettingsPopup>
                                                            <HeaderFilter Height="350" Width="250" />
                                                        </SettingsPopup>
                                                        <SettingsSearchPanel CustomEditorID="txtSearch" />
                                                        <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                                                        <Styles>
                                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                            <GroupRow CssClass="lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                            <Footer Font-Bold="true" Font-Size="X-Large"></Footer>
                                                        </Styles>
                                                        <SettingsPager Mode="ShowPager">
                                                            <PageSizeItemSettings ShowAllItem="true"></PageSizeItemSettings>
                                                        </SettingsPager>
                                                        <Settings GroupFormat="{1}" ShowColumnHeaders="true" ShowFooter="true" />
                                                        <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="Default" />
                                                        <TotalSummary>
                                                            <dx:ASPxSummaryItem Tag="TOTAL" FieldName="TOTAL_VAL" ShowInColumn="TOTAL_VAL" SummaryType="Sum" DisplayFormat="TOTAL = #,#.##" />
                                                        </TotalSummary>
                                                        <SettingsDetail ShowDetailRow="false" />
                                                        <Toolbars>
                                                            <dx:GridViewToolbar Visible="true">
                                                                <Items>
                                                                    <dx:GridViewToolbarItem>
                                                                        <Template>
                                                                            <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002;  Search here..." Height="68px" Width="500px"></dx:ASPxButtonEdit>
                                                                        </Template>
                                                                    </dx:GridViewToolbarItem>
                                                                    <dx:GridViewToolbarItem Name="ExportToXLS" Alignment="Right" BeginGroup="true" Command="ExportToXls" />
                                                                    <dx:GridViewToolbarItem Name="ExportToXLSX" Alignment="Right" Command="ExportToXlsx" />
                                                                </Items>
                                                            </dx:GridViewToolbar>

                                                        </Toolbars>
                                                        <Columns>
                                                            <dx:GridViewDataTextColumn FieldName="ID" Caption="Applic ID"></dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="OPS_ID" Caption="OPS No."></dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="EOR_ID" Caption="EOR No."></dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="OR_BY_FULLNAME" Caption="Teller" Settings-AllowHeaderFilter="True"></dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="OR_DATE" Caption="OR Date"></dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="TOTAL_VAL" Caption="Total"></dx:GridViewDataTextColumn>
                                                        </Columns>
                                                    </dx:ASPxGridView>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:TabPage>
                                    </TabPages>
                                </dx:ASPxPageControl>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Text="Count Per Office">
                        <ContentCollection>
                            <dx:ContentControl>
                                <dx:ASPxGridView runat="server" ID="gvcount" ClientInstanceName="gvcount" DataSourceID="sqlcount">
                                    <Paddings Padding="19" />
                                    <Images>
                                        <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                    </Images>
                                    <SettingsLoadingPanel ImagePosition="Top" Mode="ShowOnStatusBar" />
                                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                    <SettingsBehavior AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AutoExpandAllGroups="true" />
                                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10" ShowEmptyDataRows="false">
                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <SettingsPopup>
                                        <HeaderFilter Height="350" Width="250" />
                                    </SettingsPopup>
                                    <SettingsSearchPanel CustomEditorID="txtSearch" />
                                    <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                                    <Styles>
                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        <GroupRow CssClass="lighten-3 black-text" Font-Bold="true"></GroupRow>
                                        <Footer Font-Bold="true" Font-Size="X-Large"></Footer>
                                    </Styles>
                                    <SettingsPager Mode="ShowAllRecords">
                                        <PageSizeItemSettings ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <Settings GroupFormat="{1}" ShowColumnHeaders="true" ShowFooter="true" />
                                    <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="Default" />
                                    <TotalSummary>
                                        <dx:ASPxSummaryItem Tag="TOTAL" FieldName="MISC" ShowInColumn="MISC" SummaryType="Sum" DisplayFormat="#,#.##" />
                                        <dx:ASPxSummaryItem Tag="TOTAL" FieldName="EXPR" ShowInColumn="EXPR" SummaryType="Sum" DisplayFormat="#,#.##" />
                                        <dx:ASPxSummaryItem Tag="TOTAL" FieldName="TOTAL_COUNT" ShowInColumn="TOTAL_COUNT" SummaryType="Sum" DisplayFormat="#,#.##" />
                                    </TotalSummary>
                                    <SettingsDetail ShowDetailRow="false" />
                                    <Toolbars>
                                        <dx:GridViewToolbar Visible="true">
                                            <Items>
                                                <dx:GridViewToolbarItem>
                                                    <Template>
                                                        <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002;  Search here..." Height="68px" Width="500px"></dx:ASPxButtonEdit>
                                                    </Template>
                                                </dx:GridViewToolbarItem>
                                                <dx:GridViewToolbarItem Name="ExportToXLS" Alignment="Right" BeginGroup="true" Command="ExportToXls" />
                                                <dx:GridViewToolbarItem Name="ExportToXLSX" Alignment="Right" Command="ExportToXlsx" />
                                            </Items>
                                        </dx:GridViewToolbar>
                                    </Toolbars>
                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="LOCATION_NAME" Caption="Applic ID"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="MISC" Caption="Miscellaneous"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="EXPR" Caption="Express"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TOTAL_COUNT" Caption="# of Transactions"></dx:GridViewDataTextColumn>
                                    </Columns>
                                </dx:ASPxGridView>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                </TabPages>
            </dx:ASPxPageControl>
        </div>
    </div>

    <asp:SqlDataSource ID="sqloffloc" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT LOCATION_CODE, LOCATION_NAME FROM BI_PORTAL.LOCATION ORDER BY LOCATION_NAME ASC"></asp:SqlDataSource>

    <asp:SqlDataSource ID="sqlmisclist" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT A.ID, A.OPS_ID, A.OR_ID, B.OR_BY_FULLNAME, B.OR_DATE, C.TOTAL_VAL FROM APPS A INNER JOIN ARIS_DETAILS B ON A.ID = B.APP_ID INNER JOIN (SELECT APP_ID, SUM(QTY*ITEM_FEE) AS TOTAL_VAL FROM APP_FEES WHERE STATUS = 'PAID' AND ITMFEE_ID != '88888' GROUP BY APP_ID) C ON A.ID = C.APP_ID WHERE A.ACR_PAPER_BASED = '0' AND A.STATUS = '9' AND A.OFFLOC_ID = :OFFLOC_ID AND TRUNC(B.OR_DATE) BETWEEN TRUNC(:OR_DATE1) AND TRUNC(:OR_DATE2) ORDER BY OR_BY_FULLNAME ASC, OR_ID ASC">
        <SelectParameters>
            <asp:Parameter Name="OFFLOC_ID" />
            <asp:Parameter Name="OR_DATE1" Type="DateTime" />
            <asp:Parameter Name="OR_DATE2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="sqlexplist" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT A.ID, A.OPS_ID, A.EOR_ID, B.OR_BY_FULLNAME, B.OR_DATE, C.TOTAL_VAL FROM APPS A INNER JOIN ARIS_DETAILS B ON A.ID = B.APP_ID INNER JOIN (SELECT APP_ID, SUM(QTY*ITEM_FEE) AS TOTAL_VAL FROM APP_FEES WHERE STATUS = 'PAID' AND ITMFEE_ID = '88888' GROUP BY APP_ID) C ON A.ID = C.APP_ID WHERE A.ACR_PAPER_BASED = '0' AND A.STATUS = '9' AND A.OFFLOC_ID = :OFFLOC_ID AND TRUNC(B.OR_DATE) BETWEEN TRUNC(:OR_DATE1) AND TRUNC(:OR_DATE2) ORDER BY OR_BY_FULLNAME, OR_ID ASC">
        <SelectParameters>
            <asp:Parameter Name="OFFLOC_ID" />
            <asp:Parameter Name="OR_DATE1" Type="DateTime" />
            <asp:Parameter Name="OR_DATE2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="sqlcount" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT D.LOCATION_NAME, SUM(C.TOTAL_MISC) AS MISC, SUM(C.TOTAL_EXPR) AS EXPR, COUNT(0) AS TOTAL_COUNT FROM APPS A INNER JOIN ARIS_DETAILS B ON A.ID = B.APP_ID INNER JOIN (SELECT APP_ID, SUM(CASE WHEN ITMFEE_ID != '88888' THEN QTY*ITEM_FEE ELSE 0 END) AS TOTAL_MISC, SUM(CASE WHEN ITMFEE_ID = '88888' THEN QTY*ITEM_FEE ELSE 0 END) AS TOTAL_EXPR FROM APP_FEES WHERE STATUS = 'PAID' GROUP BY APP_ID) C ON A.ID = C.APP_ID INNER JOIN BI_PORTAL.LOCATION D ON A.OFFLOC_ID = D.LOCATION_CODE WHERE A.ACR_PAPER_BASED = '0' AND A.STATUS = '9' AND TRUNC(B.OR_DATE) BETWEEN TRUNC(:OR_DATE1) AND TRUNC(:OR_DATE2) GROUP BY LOCATION_NAME ORDER BY LOCATION_NAME ASC">
        <SelectParameters>
            <asp:Parameter Name="OR_DATE1" Type="DateTime" />
            <asp:Parameter Name="OR_DATE2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
