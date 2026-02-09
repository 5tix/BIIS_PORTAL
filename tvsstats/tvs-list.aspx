<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="tvs-list.aspx.cs" Inherits="BIIS_PORTAL.tvsstats.tvs_list" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function btncallback() {
            callbackchangedate.PerformCallback();
            gridmain.Refresh();
            gridassessor.Refresh();
            gridapproval.Refresh();
            gridimplementor.Refresh();
            gridreleased.Refresh();
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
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
    <%--//sqlmain--%>
    <dx:ASPxPageControl runat="server" Width="100%">
        <TabPages>
            <dx:TabPage Text="Production List">
                <ContentCollection>
                    <dx:ContentControl>
                        <dx:ASPxGridView runat="server" ID="gridmain" ClientInstanceName="gridmain" EnableRowsCache="true">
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
                                <dx:GridViewDataTextColumn FieldName="LASTNAME" Caption="LASTNAME"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="FIRSTNAME" Caption="FIRSTNAME"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="BDATE" Caption=" BIRTHDATE"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataDateColumn FieldName="IMPLDAT" Caption="IMPLEMENTATION DATE"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC NUMBER"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="MORNO" Caption="OR NUMBER"></dx:GridViewDataTextColumn>

                                <%--<dx:GridViewDataTextColumn FieldName="MORAMT" Caption="OR NUMBER"></dx:GridViewDataTextColumn>--%>
                                <%--<dx:GridViewDataTextColumn FieldName="EORAMT" Caption="OR NUMBER"></dx:GridViewDataTextColumn>--%>
                                <dx:GridViewDataTextColumn FieldName="TOTAL_AMT" Caption="TOTAL PAYMENT">
                                    <PropertiesTextEdit DisplayFormatString="#,###"></PropertiesTextEdit>
                                </dx:GridViewDataTextColumn>

                                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="IMPLEMENTATION OFFICER">
                                    <Settings AllowHeaderFilter="True" />
                                </dx:GridViewDataTextColumn>
                            </Columns>
                        </dx:ASPxGridView>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Text="Production Count">
                <ContentCollection>
                    <dx:ContentControl>
                        <dx:ASPxPageControl runat="server" Width="100%">
                            <TabPages>
                                <%--PER USER COUNT--%>
                                <dx:TabPage Text="ASSESSMENT">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <dx:ASPxGridView runat="server" ID="gridassessor" ClientInstanceName="gridassessor" EnableRowsCache="true">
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
                                <dx:TabPage Text="Approval">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <dx:ASPxGridView runat="server" ID="gridapproval" ClientInstanceName="gridapproval" EnableRowsCache="true">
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
                                                    <dx:GridViewDataTextColumn FieldName="VISA_SIGN_NAME" Caption="NAME" SortOrder="Ascending">
                                                        <Settings AllowHeaderFilter="True" />
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="TOTALCOUNT" Caption="COUNT"></dx:GridViewDataTextColumn>
                                                </Columns>
                                            </dx:ASPxGridView>
                                        </dx:ContentControl>
                                    </ContentCollection>
                                </dx:TabPage>
                                <dx:TabPage Text="IMPLEMENTAION">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <dx:ASPxGridView runat="server" ID="gridimplementor" ClientInstanceName="gridimplementor" EnableRowsCache="true">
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
                                <dx:TabPage Text="RELEASING">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <dx:ASPxGridView runat="server" ID="gridreleased" ClientInstanceName="gridreleased" EnableRowsCache="true">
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
                            </TabPages>
                        </dx:ASPxPageControl>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
        </TabPages>
    </dx:ASPxPageControl>


    <%-- <asp:SqlDataSource ID="sqlmain" runat="server" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:BI_TVS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_TVS_OracleDataAccessClient.ProviderName %>'
        SelectCommand="SELECT C.LASTNAME, C.FIRSTNAME, C.MIDDLENAME, BDATE, D.IMPLDAT, A.APPLIC_ID, B.MORNO, E.FULLNAME FROM APPLIC_MSTR A, ORMISC B, PROFILE_MSTR C, IMPLEMENTATION D, USER_MSTR E WHERE TRUNC(D.IMPLDAT) =  TRUNC(:IMPLEM_DATE) AND A.APPLIC_ID = D.APPLIC_ID AND A.APPLIC_ID = B.APPLIC_ID AND A.APPLIC_CODE IN ('110', '120', '130', '140') AND B.MORSTAT != 'CANCELLED' AND A.PROFILE_ID = C.PROFILE_ID AND E.USER_ID = D.IMPLBY">
        <SelectParameters>
            <asp:SessionParameter Name="IMPLEM_DATE" SessionField="TVS_IMPLEM_DATE" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>--%>

    <asp:SqlDataSource ID="sqlmain" runat="server" EnableCaching="true" ProviderName='<%$ ConnectionStrings:BI_TVS_OracleDataAccessClient.ProviderName %>'
        SelectCommand="SELECT C.LASTNAME, C.FIRSTNAME, C.MIDDLENAME, BDATE, D.IMPLDAT, A.APPLIC_ID, B.MORNO, E.FULLNAME, B.MORAMT, F.EORAMT, B.MORAMT + (CASE WHEN F.EORAMT IS NULL THEN 0 ELSE F.EORAMT END) AS TOTAL_AMT FROM APPLIC_MSTR A INNER JOIN ORMISC B ON A.APPLIC_ID = B.APPLIC_ID INNER JOIN PROFILE_MSTR C ON A.PROFILE_ID = C.PROFILE_ID INNER JOIN IMPLEMENTATION D ON A.APPLIC_ID = D.APPLIC_ID INNER JOIN USER_MSTR E ON E.USER_ID = D.IMPLBY LEFT OUTER JOIN OREXPR F ON A.APPLIC_ID = F.APPLIC_ID WHERE (TRUNC(D.IMPLDAT) BETWEEN TRUNC(:IMPLEM_DATE) AND TRUNC(:IMPLEM_DATE2)) AND A.APPLIC_CODE IN ('110', '120', '130', '140') AND B.MORSTAT != 'CANCELLED'">
        <SelectParameters>
            <asp:SessionParameter Name="IMPLEM_DATE" SessionField="TVS_IMPLEM_DATE" Type="DateTime" />
            <asp:SessionParameter Name="IMPLEM_DATE2" SessionField="TVS_IMPLEM_DATE2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="sqlassessor" runat="server" EnableCaching="true" ProviderName='<%$ ConnectionStrings:BI_TVS_OracleDataAccessClient.ProviderName %>'
        SelectCommand="SELECT B.ASSESSOR,A.FULLNAME, COUNT(1) AS TOTALCOUNT FROM USER_MSTR A, OPSMISC B, APPLIC_MSTR C WHERE C.APPLIC_CODE='110' AND (TRUNC(C.DATERCVD) BETWEEN TRUNC(:DATERCVD1) AND TRUNC(:DATERCVD2)) AND A.USER_ID=B.ASSESSOR AND B.APPLIC_ID=C.APPLIC_ID GROUP BY B.ASSESSOR,A.FULLNAME ORDER BY A.FULLNAME">
        <SelectParameters>
            <asp:SessionParameter Name="DATERCVD1" SessionField="TVS_IMPLEM_DATE" Type="DateTime" />
            <asp:SessionParameter Name="DATERCVD2" SessionField="TVS_IMPLEM_DATE2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="sqlapproval" runat="server" EnableCaching="true" ProviderName='<%$ ConnectionStrings:BI_TVS_OracleDataAccessClient.ProviderName %>'
        SelectCommand="SELECT C.VISA_SIGN_NAME, COUNT(1) AS TOTALCOUNT FROM APPROVAL A ,APPLIC_MSTR B,VISA_SIGN_MSTR C WHERE B.APPLIC_CODE='110' AND (TRUNC(A.DATEACTION) BETWEEN TRUNC(:DATEACTION1) AND TRUNC(:DATEACTION2)) AND A.APPRVD_BY=C.VISA_SIGN_ID AND A.APPLIC_ID=B.APPLIC_ID GROUP BY C.VISA_SIGN_NAME ORDER BY C.VISA_SIGN_NAME">
        <SelectParameters>
            <asp:SessionParameter Name="DATEACTION1" SessionField="TVS_IMPLEM_DATE" Type="DateTime" />
            <asp:SessionParameter Name="DATEACTION2" SessionField="TVS_IMPLEM_DATE2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>

    <%--<asp:SqlDataSource ID="sqlimplementor" runat="server" EnableCaching="true" ProviderName='<%$ ConnectionStrings:BI_TVS_OracleDataAccessClient.ProviderName %>'
        SelectCommand="SELECT E.FULLNAME, COUNT(0) AS TOTALCOUNT FROM APPLIC_MSTR A INNER JOIN ORMISC B ON A.APPLIC_ID = B.APPLIC_ID INNER JOIN IMPLEMENTATION D ON A.APPLIC_ID = D.APPLIC_ID INNER JOIN USER_MSTR E ON E.USER_ID = D.IMPLBY WHERE (TRUNC(D.IMPLDAT) BETWEEN TRUNC(:IMPLEM_DATE) AND TRUNC(:IMPLEM_DATE2)) AND A.APPLIC_CODE IN ('110', '120', '130', '140') AND B.MORSTAT != 'CANCELLED' GROUP BY FULLNAME">
        <SelectParameters>
            <asp:SessionParameter Name="IMPLEM_DATE" SessionField="TVS_IMPLEM_DATE" Type="DateTime" />
            <asp:SessionParameter Name="IMPLEM_DATE2" SessionField="TVS_IMPLEM_DATE2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>--%>

    <asp:SqlDataSource ID="sqlimplementor" runat="server" EnableCaching="true" ProviderName='<%$ ConnectionStrings:BI_TVS_OracleDataAccessClient.ProviderName %>'
        SelectCommand="SELECT B.IMPLBY,A.FULLNAME, COUNT(1) AS TOTALCOUNT FROM USER_MSTR A, IMPLEMENTATION B, APPLIC_MSTR C WHERE C.APPLIC_CODE='110' AND (TRUNC(B.IMPLDAT) BETWEEN TRUNC(:IMPLDAT1) AND TRUNC(:IMPLDAT2)) AND A.USER_ID=B.IMPLBY AND B.APPLIC_ID=C.APPLIC_ID GROUP BY B.IMPLBY,A.FULLNAME ORDER BY A.FULLNAME">
        <SelectParameters>
            <asp:SessionParameter Name="IMPLDAT1" SessionField="TVS_IMPLEM_DATE" Type="DateTime" />
            <asp:SessionParameter Name="IMPLDAT2" SessionField="TVS_IMPLEM_DATE2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="sqlreleased" runat="server" EnableCaching="true" ProviderName='<%$ ConnectionStrings:BI_TVS_OracleDataAccessClient.ProviderName %>'
        SelectCommand="SELECT A.FULLNAME, COUNT(1) AS TOTALCOUNT FROM USER_MSTR A, RELEASING B, APPLIC_MSTR C WHERE C.APPLIC_CODE='110' AND (TRUNC(B.DATERLSD) BETWEEN TRUNC(:DATERLSD1) AND TRUNC(:DATERLSD2)) AND A.USER_ID=B.USER_ID AND B.APPLIC_ID=C.APPLIC_ID GROUP BY A.FULLNAME ORDER BY A.FULLNAME">
        <SelectParameters>
            <asp:SessionParameter Name="DATERLSD1" SessionField="TVS_IMPLEM_DATE" Type="DateTime" />
            <asp:SessionParameter Name="DATERLSD2" SessionField="TVS_IMPLEM_DATE2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="sqlports" runat="server" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:BIVAIS_CONSO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_CONSO_OracleDataAccessClient.ProviderName %>'
        SelectCommand="SELECT LOCATION_NAME, IP_ADDRESS, USERNAME, PASSWORD FROM LOCATION_MSTR WHERE IP_ADDRESS IS NOT NULL AND USERNAME IS NOT NULL AND PASSWORD IS NOT NULL"></asp:SqlDataSource>

</asp:Content>
