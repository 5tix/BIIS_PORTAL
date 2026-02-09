<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="encoding-records.aspx.cs" Inherits="BIIS_PORTAL.msrsv2.encoding_records" %>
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
            gvencoding.Refresh();
            gvclosed.Refresh();
            gvcancelled.Refresh();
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
            <dx:TabPage Text="INDIVIDUAL ENCODING RECORDS">
                <ContentCollection>
                    <dx:ContentControl>
                        <div class="container">
                            <dx:ASPxGridView Width="100%" runat="server" ID="gvencoding" ClientInstanceName="gvencoding" DataSourceID="sqlencodingcount" AutoGenerateColumns="false">
                                <Toolbars>
                                    <dx:GridViewToolbar ItemAlign="Left">
                                        <Items>
                                            <dx:GridViewToolbarItem BeginGroup="true">
                                                <Template>
                                                    <dx:ASPxLabel runat="server" Text="Total Encoded" Font-Size="XX-Large"></dx:ASPxLabel>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                           <%-- <dx:GridViewToolbarItem BeginGroup="true">
                                                <Template>
                                                    <dx:ASPxButtonEdit runat="server" ID="tbToolbarSearch1" ClientInstanceName="tbToolbarSearch1" NullText="Search" Height="100%" Width="400px">
                                                        <Buttons>
                                                            <dx:SpinButtonExtended Image-IconID="find_find_16x16gray" />
                                                        </Buttons>
                                                    </dx:ASPxButtonEdit>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem Name="ExportToXLS" BeginGroup="true" Command="ExportToXls" />
                                            <dx:GridViewToolbarItem Name="ExportToXLSX" Command="ExportToXlsx" />--%>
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
                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="" SortIndex="1" SortOrder="Ascending"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="TOTAL"></dx:GridViewDataTextColumn>
                                </Columns>
                            </dx:ASPxGridView>

                            <dx:ASPxGridView Width="100%" runat="server" ID="gvclosed" ClientInstanceName="gvclosed" DataSourceID="sqlclosedcount" AutoGenerateColumns="false">
                                <Toolbars>
                                    <dx:GridViewToolbar ItemAlign="Left">
                                        <Items>
                                            <dx:GridViewToolbarItem BeginGroup="true">
                                                <Template>
                                                    <dx:ASPxLabel runat="server" Text="Total Closed" Font-Size="XX-Large"></dx:ASPxLabel>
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
                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="" SortIndex="1" SortOrder="Ascending"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="TOTAL"></dx:GridViewDataTextColumn>
                                </Columns>
                            </dx:ASPxGridView>

                            <dx:ASPxGridView Width="100%" runat="server" ID="gvcancelled" ClientInstanceName="gvcancelled" DataSourceID="sqlcancelledcount" AutoGenerateColumns="false">
                                 <Toolbars>
                                    <dx:GridViewToolbar ItemAlign="Left">
                                        <Items>
                                            <dx:GridViewToolbarItem BeginGroup="true">
                                                <Template>
                                                    <dx:ASPxLabel runat="server" Text="Total Cancelled" Font-Size="XX-Large"></dx:ASPxLabel>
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
                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="" SortIndex="1" SortOrder="Ascending"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="TOTAL"></dx:GridViewDataTextColumn>
                                </Columns>
                            </dx:ASPxGridView>
                        </div>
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
    <asp:SqlDataSource ID="sqlencodingcount" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT RECEIVER_NAME AS FULLNAME, COUNT(0) AS TOTAL FROM REQUEST_MAIN WHERE TICKET_STATUS_ID = '4' AND ASSISTANT_UNIT IN ('1', '2', '3', '4') AND FULLNAME IS NOT NULL AND TRUNC(DATETIME_RECEIVED) BETWEEN TRUNC(:DATETIME1) AND TRUNC(:DATETIME2) AND RECEIVER_NAME != 'AGUSTIN, JAKE C.' GROUP BY RECEIVER_NAME">
        <SelectParameters>
            <asp:Parameter Name="DATETIME1" Type="DateTime" />
            <asp:Parameter Name="DATETIME2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>

     <asp:SqlDataSource ID="sqlclosedcount" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT CLOSED_BY_NAME AS FULLNAME, COUNT(0) AS TOTAL FROM REQUEST_MAIN WHERE TICKET_STATUS_ID = '4' AND ASSISTANT_UNIT IN ('1', '2', '3', '4') AND FULLNAME IS NOT NULL AND TRUNC(DATETIME_RECEIVED) BETWEEN TRUNC(:DATETIME1) AND TRUNC(:DATETIME2) AND RECEIVER_NAME != 'AGUSTIN, JAKE C.' GROUP BY CLOSED_BY_NAME">
        <SelectParameters>
            <asp:Parameter Name="DATETIME1" Type="DateTime" />
            <asp:Parameter Name="DATETIME2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="sqlcancelledcount" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT CANCELLED_BY_NAME AS FULLNAME, COUNT(0) AS TOTAL FROM REQUEST_MAIN WHERE TICKET_STATUS_ID = '6' AND ASSISTANT_UNIT IN ('1', '2', '3', '4') AND FULLNAME IS NOT NULL AND TRUNC(DATETIME_RECEIVED) BETWEEN TRUNC(:DATETIME1) AND TRUNC(:DATETIME2) AND RECEIVER_NAME != 'AGUSTIN, JAKE C.' GROUP BY CANCELLED_BY_NAME">
        <SelectParameters>
            <asp:Parameter Name="DATETIME1" Type="DateTime" />
            <asp:Parameter Name="DATETIME2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
