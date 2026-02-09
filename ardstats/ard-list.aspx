<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ard-list.aspx.cs" Inherits="BIIS_PORTAL.ardstats.ard_list" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function btncallback() {
            callbackchangedate.PerformCallback();
            gridall.Refresh();
            gridannual.Refresh();
            gridecc.Refresh();
            gridrenewal.Refresh();
            gridcancellation.Refresh();
            gridreentry.Refresh();
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container">
        <%--PAGE FILTER--%>
        <dx:ASPxCallback runat="server" ID="callbackchangedate" ClientInstanceName="callbackchangedate"></dx:ASPxCallback>
        <br />
        <div class="col s12 row">
            <div class="col s5">
            </div>
            <div class="col s2">
                <div class="pull-right" style="width: 100%">
                    <dx:ASPxComboBox Caption="Office" Width="100%" runat="server" ID="comboboxportselect" ClientInstanceName="comboboxportselect" DataSourceID="sqlports" ValueField="LOCATION_NAME" SelectedIndex="0">
                        <CaptionSettings Position="Top" />
                    </dx:ASPxComboBox>
                </div>
            </div>
            <div class="col s2">
                <dx:ASPxDateEdit Caption="From" Width="100%" runat="server" ID="dateeditmain" ClientInstanceName="dateeditmain">
                    <CaptionSettings Position="Top" />
                </dx:ASPxDateEdit>
            </div>
            <div class="col s2">
                <dx:ASPxDateEdit Caption="To" Width="100%" runat="server" ID="dateeditmain2" ClientInstanceName="dateeditmain2">
                    <DateRangeSettings StartDateEditID="dateeditmain" />
                    <CaptionSettings Position="Top" />
                </dx:ASPxDateEdit>
            </div>
            <div class="col s1" style="margin-top: 39px">
                <dx:ASPxButton Height="57px" runat="server" ID="buttonmain" ClientInstanceName="buttonmain" Text="&#xf058;" AutoPostBack="false" Font-Size="X-Large">
                    <ClientSideEvents Click="btncallback" />
                </dx:ASPxButton>
            </div>
        </div>
        <%--MAIN PAGE--%>
        <dx:ASPxPageControl runat="server" Width="100%">
            <TabPages>
                <dx:TabPage Text="All">
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:ASPxGridView runat="server" ID="gridall" ClientInstanceName="gridall" EnableRowsCache="true" OnCustomColumnDisplayText="gridall_CustomColumnDisplayText">
                                <Toolbars>
                                    <dx:GridViewToolbar ItemAlign="Left">
                                        <Items>
                                            <dx:GridViewToolbarItem Command="ExportToXls" />
                                            <dx:GridViewToolbarItem Command="ExportToXlsx" />
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                                <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                                <SettingsSearchPanel CustomEditorID="tbToolbarSearchList" />
                                <Paddings Padding="19" />
                                <SettingsEditing Mode="EditForm" EditFormColumnCount="3">
                                </SettingsEditing>
                                <EditFormLayoutProperties>
                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                    <SettingsItemCaptions VerticalAlign="Middle" />
                                </EditFormLayoutProperties>
                                <SettingsLoadingPanel ImagePosition="Top" />
                                <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                <SettingsBehavior AutoExpandAllGroups="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />

                                <SettingsCommandButton>
                                    <EditButton Text="&#xf114;">
                                        <Styles>
                                            <Style ForeColor="Black" Font-Size="20px" Font-Names="FontAwesome"></Style>
                                        </Styles>
                                    </EditButton>
                                </SettingsCommandButton>
                                <SettingsEditing EditFormColumnCount="1"></SettingsEditing>
                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20" ShowEmptyDataRows="false">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsSearchPanel Visible="true" />
                                <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                    <GroupRow Font-Bold="true" Font-Size="Large"></GroupRow>
                                </Styles>

                                <Settings ShowFooter="true" />
                                <TotalSummary>
                                    <dx:ASPxSummaryItem FieldName="TOTAL_AMT" ShowInColumn="TOTAL_AMT" SummaryType="Sum" DisplayFormat="#,###" />
                                </TotalSummary>
                                <Settings GroupFormat="{1}" ShowColumnHeaders="true" />
                               
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="NAME" SortOrder="Ascending" GroupIndex="1" GroupFooterCellStyle-Font-Bold="true">
                                        <Settings AllowHeaderFilter="True" />
                                    </dx:GridViewDataTextColumn>

                                    <dx:GridViewDataTextColumn FieldName="TRANS_TYPE" Caption="TRANSACTION" SortOrder="Ascending"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="TOTALCOUNT" Caption="COUNT"></dx:GridViewDataTextColumn>
                                </Columns>
                            </dx:ASPxGridView>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:TabPage>
                <%--<dx:TabPage Text="Annual Report">
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:ASPxGridView runat="server" ID="gridannual" ClientInstanceName="gridannual" EnableRowsCache="true">
                                <Toolbars>
                                    <dx:GridViewToolbar ItemAlign="Left">
                                        <Items>
                                            <dx:GridViewToolbarItem Command="ExportToXls" />
                                            <dx:GridViewToolbarItem Command="ExportToXlsx" />
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                                <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                                <SettingsSearchPanel CustomEditorID="tbToolbarSearchList" />
                                <Paddings Padding="19" />
                                <SettingsEditing Mode="EditForm" EditFormColumnCount="3">
                                </SettingsEditing>
                                <EditFormLayoutProperties>
                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                    <SettingsItemCaptions VerticalAlign="Middle" />
                                </EditFormLayoutProperties>
                                <SettingsLoadingPanel ImagePosition="Top" />
                                <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                <SettingsBehavior AutoExpandAllGroups="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />

                                <SettingsCommandButton>
                                    <EditButton Text="&#xf114;">
                                        <Styles>
                                            <Style ForeColor="Black" Font-Size="20px" Font-Names="FontAwesome"></Style>
                                        </Styles>
                                    </EditButton>
                                </SettingsCommandButton>
                                <SettingsEditing EditFormColumnCount="1"></SettingsEditing>
                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20" ShowEmptyDataRows="false">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsSearchPanel Visible="true" />
                                <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                </Styles>

                                <Settings ShowFooter="true" />
                                <TotalSummary>
                                    <dx:ASPxSummaryItem FieldName="TOTAL_AMT" ShowInColumn="TOTAL_AMT" SummaryType="Sum" DisplayFormat="#,###" />
                                </TotalSummary>
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="NAME" SortOrder="Ascending">
                                        <Settings AllowHeaderFilter="True" />
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="TOTALCOUNT" Caption="COUNT"></dx:GridViewDataTextColumn>
                                </Columns>
                            </dx:ASPxGridView>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:TabPage>
                    <dx:TabPage Text="Emigration Clearance Certificate (ECC)">
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:ASPxGridView runat="server" ID="gridecc" ClientInstanceName="gridecc" EnableRowsCache="true">
                                <Toolbars>
                                    <dx:GridViewToolbar ItemAlign="Left">
                                        <Items>
                                            <dx:GridViewToolbarItem Command="ExportToXls" />
                                            <dx:GridViewToolbarItem Command="ExportToXlsx" />
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                                <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                                <SettingsSearchPanel CustomEditorID="tbToolbarSearchList" />
                                <Paddings Padding="19" />
                                <SettingsEditing Mode="EditForm" EditFormColumnCount="3">
                                </SettingsEditing>
                                <EditFormLayoutProperties>
                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                    <SettingsItemCaptions VerticalAlign="Middle" />
                                </EditFormLayoutProperties>
                                <SettingsLoadingPanel ImagePosition="Top" />
                                <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                <SettingsBehavior AutoExpandAllGroups="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />

                                <SettingsCommandButton>
                                    <EditButton Text="&#xf114;">
                                        <Styles>
                                            <Style ForeColor="Black" Font-Size="20px" Font-Names="FontAwesome"></Style>
                                        </Styles>
                                    </EditButton>
                                </SettingsCommandButton>
                                <SettingsEditing EditFormColumnCount="1"></SettingsEditing>
                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20" ShowEmptyDataRows="false">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsSearchPanel Visible="true" />
                                <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                </Styles>

                                <Settings ShowFooter="true" />
                                <TotalSummary>
                                    <dx:ASPxSummaryItem FieldName="TOTAL_AMT" ShowInColumn="TOTAL_AMT" SummaryType="Sum" DisplayFormat="#,###" />
                                </TotalSummary>
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="IMPLEMENTATION OFFICER" SortOrder="Ascending">
                                        <Settings AllowHeaderFilter="True" />
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="TOTALCOUNT" Caption="COUNT"></dx:GridViewDataTextColumn>
                                </Columns>
                            </dx:ASPxGridView>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:TabPage>
                <dx:TabPage Text="ACR I-Card Renewal">
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:ASPxGridView runat="server" ID="gridrenewal" ClientInstanceName="gridrenewal" EnableRowsCache="true">
                                <Toolbars>
                                    <dx:GridViewToolbar ItemAlign="Left">
                                        <Items>
                                            <dx:GridViewToolbarItem Command="ExportToXls" />
                                            <dx:GridViewToolbarItem Command="ExportToXlsx" />
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                                <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                                <SettingsSearchPanel CustomEditorID="tbToolbarSearchList" />
                                <Paddings Padding="19" />
                                <SettingsEditing Mode="EditForm" EditFormColumnCount="3">
                                </SettingsEditing>
                                <EditFormLayoutProperties>
                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                    <SettingsItemCaptions VerticalAlign="Middle" />
                                </EditFormLayoutProperties>
                                <SettingsLoadingPanel ImagePosition="Top" />
                                <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                <SettingsBehavior AutoExpandAllGroups="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />

                                <SettingsCommandButton>
                                    <EditButton Text="&#xf114;">
                                        <Styles>
                                            <Style ForeColor="Black" Font-Size="20px" Font-Names="FontAwesome"></Style>
                                        </Styles>
                                    </EditButton>
                                </SettingsCommandButton>
                                <SettingsEditing EditFormColumnCount="1"></SettingsEditing>
                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20" ShowEmptyDataRows="false">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsSearchPanel Visible="true" />
                                <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                </Styles>

                                <Settings ShowFooter="true" />
                                <TotalSummary>
                                    <dx:ASPxSummaryItem FieldName="TOTAL_AMT" ShowInColumn="TOTAL_AMT" SummaryType="Sum" DisplayFormat="#,###" />
                                </TotalSummary>
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="NAME" SortOrder="Ascending">
                                        <Settings AllowHeaderFilter="True" />
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="TOTALCOUNT" Caption="COUNT"></dx:GridViewDataTextColumn>
                                </Columns>
                            </dx:ASPxGridView>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:TabPage>
                <dx:TabPage Text="Cancellation of ACR">
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:ASPxGridView runat="server" ID="gridcancellation" ClientInstanceName="gridcancellation" EnableRowsCache="true">
                                <Toolbars>
                                    <dx:GridViewToolbar ItemAlign="Left">
                                        <Items>
                                            <dx:GridViewToolbarItem Command="ExportToXls" />
                                            <dx:GridViewToolbarItem Command="ExportToXlsx" />
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                                <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                                <SettingsSearchPanel CustomEditorID="tbToolbarSearchList" />
                                <Paddings Padding="19" />
                                <SettingsEditing Mode="EditForm" EditFormColumnCount="3">
                                </SettingsEditing>
                                <EditFormLayoutProperties>
                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                    <SettingsItemCaptions VerticalAlign="Middle" />
                                </EditFormLayoutProperties>
                                <SettingsLoadingPanel ImagePosition="Top" />
                                <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                <SettingsBehavior AutoExpandAllGroups="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />

                                <SettingsCommandButton>
                                    <EditButton Text="&#xf114;">
                                        <Styles>
                                            <Style ForeColor="Black" Font-Size="20px" Font-Names="FontAwesome"></Style>
                                        </Styles>
                                    </EditButton>
                                </SettingsCommandButton>
                                <SettingsEditing EditFormColumnCount="1"></SettingsEditing>
                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20" ShowEmptyDataRows="false">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsSearchPanel Visible="true" />
                                <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                </Styles>

                                <Settings ShowFooter="true" />
                                <TotalSummary>
                                    <dx:ASPxSummaryItem FieldName="TOTAL_AMT" ShowInColumn="TOTAL_AMT" SummaryType="Sum" DisplayFormat="#,###" />
                                </TotalSummary>
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="NAME" SortOrder="Ascending">
                                        <Settings AllowHeaderFilter="True" />
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="TOTALCOUNT" Caption="COUNT"></dx:GridViewDataTextColumn>
                                </Columns>
                            </dx:ASPxGridView>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:TabPage>
                <dx:TabPage Text="Re-Entry Permit/ Special Return Certificate">
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:ASPxGridView runat="server" ID="gridreentry" ClientInstanceName="gridreentry" EnableRowsCache="true">
                                <Toolbars>
                                    <dx:GridViewToolbar ItemAlign="Left">
                                        <Items>
                                            <dx:GridViewToolbarItem Command="ExportToXls" />
                                            <dx:GridViewToolbarItem Command="ExportToXlsx" />
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                                <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                                <SettingsSearchPanel CustomEditorID="tbToolbarSearchList" />
                                <Paddings Padding="19" />
                                <SettingsEditing Mode="EditForm" EditFormColumnCount="3">
                                </SettingsEditing>
                                <EditFormLayoutProperties>
                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                    <SettingsItemCaptions VerticalAlign="Middle" />
                                </EditFormLayoutProperties>
                                <SettingsLoadingPanel ImagePosition="Top" />
                                <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                <SettingsBehavior AutoExpandAllGroups="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />

                                <SettingsCommandButton>
                                    <EditButton Text="&#xf114;">
                                        <Styles>
                                            <Style ForeColor="Black" Font-Size="20px" Font-Names="FontAwesome"></Style>
                                        </Styles>
                                    </EditButton>
                                </SettingsCommandButton>
                                <SettingsEditing EditFormColumnCount="1"></SettingsEditing>
                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20" ShowEmptyDataRows="false">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsSearchPanel Visible="true" />
                                <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                </Styles>

                                <Settings ShowFooter="true" />
                                <TotalSummary>
                                    <dx:ASPxSummaryItem FieldName="TOTAL_AMT" ShowInColumn="TOTAL_AMT" SummaryType="Sum" DisplayFormat="#,###" />
                                </TotalSummary>
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="NAME" SortOrder="Ascending">
                                        <Settings AllowHeaderFilter="True" />
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="TOTALCOUNT" Caption="COUNT"></dx:GridViewDataTextColumn>
                                </Columns>
                            </dx:ASPxGridView>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:TabPage>--%>
            </TabPages>
        </dx:ASPxPageControl>
        <%--CONNECTION STRINGS--%>
        <asp:SqlDataSource ID="sqlports" runat="server" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:BIVAIS_CONSO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_CONSO_OracleDataAccessClient.ProviderName %>'
            SelectCommand="SELECT LOCATION_NAME, IP_ADDRESS, USERNAME, PASSWORD FROM LOCATION_MSTR WHERE IP_ADDRESS IS NOT NULL AND USERNAME IS NOT NULL AND PASSWORD IS NOT NULL"></asp:SqlDataSource>

        <asp:SqlDataSource ID="sqlall" runat="server" EnableCaching="true" ProviderName='<%$ ConnectionStrings:BI_TVS_OracleDataAccessClient.ProviderName %>'
            SelectCommand="SELECT C.FULLNAME, COUNT(0) AS TOTALCOUNT, 'ANNUAL' AS TRANS_TYPE FROM ORMISC A INNER JOIN APPLIC_MSTR B ON A.APPLIC_ID = B.APPLIC_ID INNER JOIN USER_MSTR C ON A.TELLER = C.USERNAME INNER JOIN PAYMENT_TYPE D ON A.TRANS_ID = D.TRANS_ID WHERE TRUNC(A.MORDATE) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) AND A.TRANS_ID IN('0340','0427') AND A.MORSTAT='RELEASED' GROUP BY FULLNAME UNION SELECT D.FULLNAME, COUNT(0) AS TOTALCOUNT, 'ECC' AS TRANS_TYPE FROM APPLIC_MSTR A INNER JOIN ORMISC B ON A.APPLIC_ID = B.APPLIC_ID INNER JOIN PAYMENT_TYPE C ON B.TRANS_ID = C.TRANS_ID INNER JOIN USER_MSTR D ON B.TELLER = D.USERNAME WHERE TRUNC(A.DATERCVD) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) AND B.TRANS_ID IN('0355','0356','0352','0354') GROUP BY FULLNAME UNION SELECT D.FULLNAME, COUNT(0) AS TOTALCOUNT, 'RENEWAL' AS TRANS_TYPE FROM APPLIC_MSTR A INNER JOIN ORMISC B ON A.APPLIC_ID = B.APPLIC_ID INNER JOIN PAYMENT_TYPE C ON B.TRANS_ID = C.TRANS_ID INNER JOIN USER_MSTR D ON B.TELLER = D.USERNAME WHERE TRUNC(A.DATERCVD) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) AND B.TRANS_ID IN('0382','0381') GROUP BY FULLNAME UNION SELECT D.FULLNAME, COUNT(0) AS TOTALCOUNT, 'CANCELLATION' AS TRANS_TYPE FROM APPLIC_MSTR A INNER JOIN ORMISC B ON A.APPLIC_ID = B.APPLIC_ID INNER JOIN PAYMENT_TYPE C ON B.TRANS_ID = C.TRANS_ID INNER JOIN USER_MSTR D ON B.TELLER = D.USERNAME WHERE TRUNC(A.DATERCVD) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) AND B.TRANS_ID IN('0341') GROUP BY FULLNAME UNION SELECT D.FULLNAME, COUNT(0) AS TOTALCOUNT, 'REENTRY' AS TRANS_TYPE FROM APPLIC_MSTR A INNER JOIN ORMISC B ON A.APPLIC_ID = B.APPLIC_ID INNER JOIN PAYMENT_TYPE C ON B.TRANS_ID = C.TRANS_ID INNER JOIN USER_MSTR D ON B.TELLER = D.USERNAME WHERE TRUNC(A.DATERCVD) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) AND B.TRANS_ID IN('0411','0412','0413','0414','0415','0416','0417','0418','0349','0378','0379','0385','0386','0387','0388','0389','0390') GROUP BY FULLNAME UNION SELECT C.FULLNAME, COUNT(0) AS TOTALCOUNT, 'DOWNGRADING' AS TRANS_TYPE FROM APPLIC_MSTR A INNER JOIN ORMISC B ON A.APPLIC_ID = B.APPLIC_ID INNER JOIN USER_MSTR C ON B.TELLER = C.USERNAME WHERE TRUNC(A.DATERCVD) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) AND A.APPLIC_CODE IN('150','130','102','103','104') GROUP BY FULLNAME UNION SELECT C.FULLNAME, COUNT(0) AS TOTAL_COUNT, 'TVS' AS TRANS_TYPE FROM APPLIC_MSTR A INNER JOIN ORMISC B ON A.APPLIC_ID = B.APPLIC_ID INNER JOIN USER_MSTR C ON B.TELLER = C.USERNAME WHERE A.APPLIC_CODE IN('110') AND TRUNC(A.DATERCVD) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) GROUP BY FULLNAME">
            <SelectParameters>
                <asp:SessionParameter Name="DATE1" SessionField="DATE1" Type="DateTime" />
                <asp:SessionParameter Name="DATE2" SessionField="DATE2" Type="DateTime" />
            </SelectParameters>
        </asp:SqlDataSource>

        <%-- <asp:SqlDataSource ID="sqlannual" runat="server" EnableCaching="true" ProviderName='<%$ ConnectionStrings:BI_TVS_OracleDataAccessClient.ProviderName %>'
            SelectCommand="SELECT C.FULLNAME, COUNT(0) AS TOTALCOUNT FROM ORMISC A INNER JOIN APPLIC_MSTR B ON A.APPLIC_ID = B.APPLIC_ID INNER JOIN USER_MSTR C ON A.TELLER = C.USERNAME INNER JOIN PAYMENT_TYPE D ON A.TRANS_ID = D.TRANS_ID WHERE TRUNC(A.MORDATE) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) AND A.TRANS_ID IN('0340','0427') AND A.MORSTAT='RELEASED' GROUP BY FULLNAME">
            <SelectParameters>
                <asp:SessionParameter Name="DATE1" SessionField="DATE1" Type="DateTime" />
                <asp:SessionParameter Name="DATE2" SessionField="DATE2" Type="DateTime" />
            </SelectParameters>
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="sqlecc" runat="server" EnableCaching="true" ProviderName='<%$ ConnectionStrings:BI_TVS_OracleDataAccessClient.ProviderName %>'
            SelectCommand="SELECT D.FULLNAME, COUNT(0) AS TOTALCOUNT FROM APPLIC_MSTR A INNER JOIN ORMISC B ON A.APPLIC_ID = B.APPLIC_ID INNER JOIN PAYMENT_TYPE C ON B.TRANS_ID = C.TRANS_ID INNER JOIN USER_MSTR D ON B.TELLER = D.USERNAME WHERE TRUNC(A.DATERCVD) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) AND B.TRANS_ID IN('0355','0356','0352','0354') GROUP BY FULLNAME">
            <SelectParameters>
                <asp:SessionParameter Name="DATE1" SessionField="DATE1" Type="DateTime" />
                <asp:SessionParameter Name="DATE2" SessionField="DATE2" Type="DateTime" />
            </SelectParameters>
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="sqlrenewal" runat="server" EnableCaching="true" ProviderName='<%$ ConnectionStrings:BI_TVS_OracleDataAccessClient.ProviderName %>'
            SelectCommand="SELECT D.FULLNAME, COUNT(0) AS TOTALCOUNT FROM APPLIC_MSTR A INNER JOIN ORMISC B ON A.APPLIC_ID = B.APPLIC_ID INNER JOIN PAYMENT_TYPE C ON B.TRANS_ID = C.TRANS_ID INNER JOIN USER_MSTR D ON B.TELLER = D.USERNAME WHERE TRUNC(A.DATERCVD) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) AND B.TRANS_ID IN('0382','0381') GROUP BY FULLNAME">
            <SelectParameters>
                <asp:SessionParameter Name="DATE1" SessionField="DATE1" Type="DateTime" />
                <asp:SessionParameter Name="DATE2" SessionField="DATE2" Type="DateTime" />
            </SelectParameters>
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="sqlcancellation" runat="server" EnableCaching="true" ProviderName='<%$ ConnectionStrings:BI_TVS_OracleDataAccessClient.ProviderName %>'
            SelectCommand="SELECT D.FULLNAME, COUNT(0) AS TOTALCOUNT FROM APPLIC_MSTR A INNER JOIN ORMISC B ON A.APPLIC_ID = B.APPLIC_ID INNER JOIN PAYMENT_TYPE C ON B.TRANS_ID = C.TRANS_ID INNER JOIN USER_MSTR D ON B.TELLER = D.USERNAME WHERE TRUNC(A.DATERCVD) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) AND B.TRANS_ID IN('0341') GROUP BY FULLNAME">
            <SelectParameters>
                <asp:SessionParameter Name="DATE1" SessionField="DATE1" Type="DateTime" />
                <asp:SessionParameter Name="DATE2" SessionField="DATE2" Type="DateTime" />
            </SelectParameters>
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="sqlreentry" runat="server" EnableCaching="true" ProviderName='<%$ ConnectionStrings:BI_TVS_OracleDataAccessClient.ProviderName %>'
            SelectCommand="SELECT D.FULLNAME, COUNT(0) AS TOTALCOUNT FROM APPLIC_MSTR A INNER JOIN ORMISC B ON A.APPLIC_ID = B.APPLIC_ID INNER JOIN PAYMENT_TYPE C ON B.TRANS_ID = C.TRANS_ID INNER JOIN USER_MSTR D ON B.TELLER = D.USERNAME WHERE TRUNC(A.DATERCVD) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) AND B.TRANS_ID IN('0411','0412','0413','0414','0415','0416','0417','0418','0349','0378','0379','0385','0386','0387','0388','0389','0390') GROUP BY FULLNAME">
            <SelectParameters>
                <asp:SessionParameter Name="DATE1" SessionField="DATE1" Type="DateTime" />
                <asp:SessionParameter Name="DATE2" SessionField="DATE2" Type="DateTime" />
            </SelectParameters>
        </asp:SqlDataSource>--%>
    </div>
</asp:Content>
