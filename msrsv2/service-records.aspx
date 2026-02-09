<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="service-records.aspx.cs" Inherits="BIIS_PORTAL.msrsv2.service_records" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style>
        .dxflGroup_MaterialCompact .dxflChildInFirstRowSys.dxflGroupCell_MaterialCompact > .dxflGroupBox_MaterialCompact, .dxflGroup_MaterialCompact .dxflChildInFirstRowSys > .dxflGroupCell_MaterialCompact > .dxflGroupBox_MaterialCompact {
            margin-top: 13px;
            border-style: none;
        }
    </style>
    <script type="text/javascript">
        function btnclickdate() {
            ppcsettings.Show();
        }

        function btncallback() {
            cbchangedate.PerformCallback();
            gvcount.Refresh();
            gvlist.Refresh();
            gvaverage.Refresh();
            ppcsettings.Hide();
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <%--callbacks--%>
    <dx:ASPxCallback runat="server" ID="cbchangedate" ClientInstanceName="cbchangedate"></dx:ASPxCallback>

    <%--main controls--%>
    <dx:ASPxPageControl runat="server" ID="pcdetails" ClientInstanceName="pcdetails" Width="100%">
        <TabPages>
            <dx:TabPage Text="INDIVIDUAL SERVICE COUNT">
                <ContentCollection>
                    <dx:ContentControl>
                        <div class="container">
                            <dx:ASPxGridView Width="100%" runat="server" ID="gvcount" ClientInstanceName="gvcount" DataSourceID="sqlservicecount" AutoGenerateColumns="false">
                                <Toolbars>
                                    <dx:GridViewToolbar ItemAlign="Left">
                                        <Items>
                                            <dx:GridViewToolbarItem BeginGroup="true">
                                                <Template>
                                                    <dx:ASPxButtonEdit runat="server" ID="tbToolbarSearch1" ClientInstanceName="tbToolbarSearch1" NullText="Search" Height="100%" Width="400px">
                                                        <Buttons>
                                                            <dx:SpinButtonExtended Image-IconID="find_find_16x16gray" />
                                                        </Buttons>
                                                    </dx:ASPxButtonEdit>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem Name="ExportToXLS" BeginGroup="true" Command="ExportToXls" />
                                            <dx:GridViewToolbarItem Name="ExportToXLSX" Command="ExportToXlsx" />
                                            <dx:GridViewToolbarItem BeginGroup="true" Alignment="Right">
                                                <Template>
                                                    <dx:ASPxButton runat="server" Text="&#xf073; Date Range" AutoPostBack="false">
                                                        <ClientSideEvents Click="btnclickdate" />
                                                    </dx:ASPxButton>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                                <SettingsSearchPanel CustomEditorID="tbToolbarSearch1" />
                                <Settings ShowFooter="true" />
                                <TotalSummary>
                                    <dx:ASPxSummaryItem FieldName="TOTAL" ShowInColumn="TOTAL" SummaryType="Sum" DisplayFormat="TOTAL = #,###" />
                                </TotalSummary>
                                <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                                <SettingsLoadingPanel Mode="ShowAsPopup" />
                                <Paddings Padding="19" />
                                <SettingsEditing Mode="EditForm">
                                </SettingsEditing>
                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowAllRecords" PageSize="20" ShowEmptyDataRows="false">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="UNIT_NAME" Caption="UNIT" Width="250px" Settings-AllowHeaderFilter="True" Settings-AllowCellMerge="True" SortIndex="0" SortOrder="Ascending"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" SortIndex="1" SortOrder="Ascending"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="TOTAL"></dx:GridViewDataTextColumn>
                                </Columns>
                            </dx:ASPxGridView>
                        </div>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Text="LIST OF SERVICES">
                <ContentCollection>
                    <dx:ContentControl>
                        <dx:ASPxGridView Width="100%" runat="server" ID="gvlist" ClientInstanceName="gvlist" DataSourceID="sqlservicelist" KeyFieldName="REQUEST_ID" AutoGenerateColumns="false">
                            <Toolbars>
                                <dx:GridViewToolbar ItemAlign="Left">
                                    <Items>
                                        <dx:GridViewToolbarItem BeginGroup="true">
                                            <Template>
                                                <dx:ASPxButtonEdit runat="server" ID="tbToolbarSearch2" ClientInstanceName="tbToolbarSearch2" NullText="Search" Height="100%" Width="400px">
                                                    <Buttons>
                                                        <dx:SpinButtonExtended Image-IconID="find_find_16x16gray" />
                                                    </Buttons>
                                                </dx:ASPxButtonEdit>
                                            </Template>
                                        </dx:GridViewToolbarItem>
                                        <dx:GridViewToolbarItem Name="ExportToXLS" BeginGroup="true" Command="ExportToXls" />
                                        <dx:GridViewToolbarItem Name="ExportToXLSX" Command="ExportToXlsx" />
                                        <dx:GridViewToolbarItem BeginGroup="true" Alignment="Right">
                                            <Template>
                                                <dx:ASPxButton runat="server" Text="&#xf073; Date Range" AutoPostBack="false">
                                                    <ClientSideEvents Click="btnclickdate" />
                                                </dx:ASPxButton>
                                            </Template>
                                        </dx:GridViewToolbarItem>
                                    </Items>
                                </dx:GridViewToolbar>
                            </Toolbars>
                            <SettingsSearchPanel CustomEditorID="tbToolbarSearch2" />
                            <Settings ShowFooter="true" />
                            <TotalSummary>
                                <dx:ASPxSummaryItem FieldName="WORKMANSHIP" ShowInColumn="WORKMANSHIP" SummaryType="Average" DisplayFormat="WORKMANSHIP = #.##" />
                                <dx:ASPxSummaryItem FieldName="CLEANLINESS" ShowInColumn="CLEANLINESS" SummaryType="Average" DisplayFormat="CLEANLINESS = #.##" />
                                <dx:ASPxSummaryItem FieldName="RESPONSE_TIME" ShowInColumn="RESPONSE_TIME" SummaryType="Average" DisplayFormat="RESPONSE TIME = #.##" />
                                <dx:ASPxSummaryItem FieldName="COURTESY" ShowInColumn="COURTESY" SummaryType="Average" DisplayFormat="COURTESY = #.##" />
                            </TotalSummary>
                            <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="Default" />
                            <SettingsLoadingPanel Mode="Disabled" />
                            <Paddings Padding="19" />
                            <SettingsEditing Mode="EditForm">
                            </SettingsEditing>
                            <Columns>
                                <dx:GridViewDataTextColumn FieldName="REQUEST_ID" Caption="SERVICE ID"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="DATETIME_RECEIVED" Caption="DATETIME REQUESTED" SortIndex="0" SortOrder="Descending"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="RECEIVER_NAME" Caption="ENCODED BY" SortIndex="0" SortOrder="Descending"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="REQUESTER_OFFICE" Caption="OFFICE"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="UNIT_NAME" Caption="UNIT" Settings-AllowHeaderFilter="True"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="PERSONNEL ASSIGNED" Settings-AllowHeaderFilter="True"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="CONCERN_TYPE_NAME" Caption="CONCERN"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="CONCERN_DETAILS" Caption="DETAILS"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="DATETIME_CLOSED" Caption="DATETIME CLOSED"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="WORKMANSHIP"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="CLEANLINESS"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="RESPONSE_TIME" Caption="RESPONSE TIME"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="COURTESY"></dx:GridViewDataTextColumn>
                            </Columns>
                        </dx:ASPxGridView>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Text="FEEDBACK AVERAGE">
                <ContentCollection>
                    <dx:ContentControl>
                        <dx:ASPxGridView Width="100%" runat="server" ID="gvaverage" ClientInstanceName="gvaverage" DataSourceID="sqlfeedbackaverage" KeyFieldName="REQUEST_ID" AutoGenerateColumns="false">
                            <Toolbars>
                                <dx:GridViewToolbar ItemAlign="Left">
                                    <Items>
                                        <dx:GridViewToolbarItem BeginGroup="true">
                                            <Template>
                                                <dx:ASPxButtonEdit runat="server" ID="tbToolbarSearch3" ClientInstanceName="tbToolbarSearch3" NullText="Search" Height="100%" Width="400px">
                                                    <Buttons>
                                                        <dx:SpinButtonExtended Image-IconID="find_find_16x16gray" />
                                                    </Buttons>
                                                </dx:ASPxButtonEdit>
                                            </Template>
                                        </dx:GridViewToolbarItem>
                                        <dx:GridViewToolbarItem Name="ExportToXLS" BeginGroup="true" Command="ExportToXls" />
                                        <dx:GridViewToolbarItem Name="ExportToXLSX" Command="ExportToXlsx" />
                                        <dx:GridViewToolbarItem BeginGroup="true" Alignment="Right">
                                            <Template>
                                                <dx:ASPxButton runat="server" Text="&#xf073; Date Range" AutoPostBack="false">
                                                    <ClientSideEvents Click="btnclickdate" />
                                                </dx:ASPxButton>
                                            </Template>
                                        </dx:GridViewToolbarItem>
                                    </Items>
                                </dx:GridViewToolbar>
                            </Toolbars>
                            <SettingsSearchPanel CustomEditorID="tbToolbarSearch3" />
                            <Settings ShowFooter="true" />
                            <TotalSummary>
                                <dx:ASPxSummaryItem FieldName="WORKMANSHIP" ShowInColumn="WORKMANSHIP" SummaryType="Average" DisplayFormat="WORKMANSHIP = #.##" />
                                <dx:ASPxSummaryItem FieldName="CLEANLINESS" ShowInColumn="CLEANLINESS" SummaryType="Average" DisplayFormat="CLEANLINESS = #.##" />
                                <dx:ASPxSummaryItem FieldName="RESPONSE_TIME" ShowInColumn="RESPONSE_TIME" SummaryType="Average" DisplayFormat="RESPONSE TIME = #.##" />
                                <dx:ASPxSummaryItem FieldName="COURTESY" ShowInColumn="COURTESY" SummaryType="Average" DisplayFormat="COURTESY = #.##" />
                            </TotalSummary>
                            <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="Default" />
                            <SettingsLoadingPanel Mode="Disabled" />
                            <Paddings Padding="19" />
                            <SettingsEditing Mode="EditForm">
                            </SettingsEditing>
                            <Columns>
                                <dx:GridViewDataTextColumn FieldName="UNIT_NAME" Caption="UNIT" Settings-AllowHeaderFilter="True"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="WORKMANSHIP"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="CLEANLINESS"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="RESPONSE_TIME" Caption="RESPONSE TIME"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="COURTESY"></dx:GridViewDataTextColumn>
                            </Columns>
                        </dx:ASPxGridView>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
        </TabPages>
    </dx:ASPxPageControl>
    <%--popup--%>
    <dx:ASPxPopupControl runat="server" ID="ppcsettings" ClientInstanceName="ppcsettings" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowOnPageLoad="true" HeaderText="&#xf073; Date Range" Width="500px" ShowCloseButton="true">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxFormLayout runat="server" ID="fldetails" ClientInstanceName="fldetails" Width="100%">
                    <Items>
                        <dx:LayoutGroup ColumnCount="2" Caption="">
                            <SettingsItemCaptions Location="Top" />
                            <Items>
                                <dx:LayoutItem Caption="FROM">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxDateEdit runat="server" ID="date1" ClientInstanceName="date1" Width="100%"></dx:ASPxDateEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="TO">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxDateEdit DateRangeSettings-StartDateEditID="date1" runat="server" ID="date2" ClientInstanceName="date2" Width="100%"></dx:ASPxDateEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:EmptyLayoutItem ColumnSpan="2"></dx:EmptyLayoutItem>
                                <dx:LayoutItem Caption="" ColumnSpan="2">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="pull-right">
                                                <dx:ASPxButton runat="server" Text="&#xf274; OK" AutoPostBack="false">
                                                    <ClientSideEvents Click="btncallback" />
                                                </dx:ASPxButton>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
                <br />
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <%--main sql--%>
    <asp:SqlDataSource ID="sqlservicecount" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT UNIT_NAME, FULLNAME, COUNT(0) AS TOTAL FROM REQUEST_MAIN WHERE TICKET_STATUS_ID = '4' AND FULLNAME IS NOT NULL AND TRUNC(DATETIME_RECEIVED) BETWEEN TRUNC(:DATETIME1) AND TRUNC(:DATETIME2) GROUP BY UNIT_NAME, FULLNAME">
        <SelectParameters>
            <asp:Parameter Name="DATETIME1" Type="DateTime" />
            <asp:Parameter Name="DATETIME2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="sqlservicelist" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT A.REQUEST_ID, A.DATETIME_RECEIVED, A.RECEIVER_NAME, A.REQUESTER_OFFICE, A.UNIT_NAME, A.FULLNAME, B.CONCERN_TYPE_NAME, A.CONCERN_DETAILS, A.DATETIME_CLOSED, A.WORKMANSHIP, A.CLEANLINESS, A.RESPONSE_TIME, A.COURTESY FROM REQUEST_MAIN A INNER JOIN CONCERN_TYPE_TABLE B ON A.CONCERN_TYPE_ID = B.CONCERN_TYPE_ID WHERE TICKET_STATUS_ID = '4' AND FULLNAME IS NOT NULL AND TRUNC(DATETIME_RECEIVED) BETWEEN TRUNC(:DATETIME1) AND TRUNC(:DATETIME2)">
        <SelectParameters>
            <asp:Parameter Name="DATETIME1" Type="DateTime" />
            <asp:Parameter Name="DATETIME2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="sqlfeedbackaverage" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT UNIT_NAME, ROUND(AVG(WORKMANSHIP), 2) AS WORKMANSHIP,  ROUND(AVG(CLEANLINESS), 2) AS CLEANLINESS,  ROUND(AVG(RESPONSE_TIME), 2) AS RESPONSE_TIME,  ROUND(AVG(COURTESY), 2) AS COURTESY FROM REQUEST_MAIN WHERE TICKET_STATUS_ID = '4' AND FULLNAME IS NOT NULL AND TRUNC(DATETIME_RECEIVED) BETWEEN TRUNC(:DATETIME1) AND TRUNC(:DATETIME2) GROUP BY UNIT_NAME">
        <SelectParameters>
            <asp:Parameter Name="DATETIME1" Type="DateTime" />
            <asp:Parameter Name="DATETIME2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
