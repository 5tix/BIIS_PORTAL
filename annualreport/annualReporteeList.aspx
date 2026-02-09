<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="annualReporteeList.aspx.cs" Inherits="BIIS_PORTAL.annualreport.annualReporteeList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function openprint(s, e) {
            cbpshowprint.PerformCallback();
        }
        function showpopup() {
            ppcprintload.Show();
            var val0 = "reports/print_arreportees.aspx";
            var val1 = "?a=" + hfappdata.Get("date1");
            var val2 = "&b=" + hfappdata.Get("date2");
            let urlParams = val0.concat(val1, val2);
            document.getElementById("FrameToPrint").src = urlParams;
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxCallback runat="server" ID="cbdatefilter" ClientInstanceName="cbdatefilter" OnCallback="cbdatefilter_Callback"></dx:ASPxCallback>
    <dx:ASPxCallbackPanel runat="server" ID="cbpshowprint" ClientInstanceName="cbpshowprint" OnCallback="cbpshowprint_Callback">
        <ClientSideEvents EndCallback="showpopup" />
        <PanelCollection>
            <dx:PanelContent>
                <dx:ASPxHiddenField runat="server" ID="hfappdata" ClientInstanceName="hfappdata"></dx:ASPxHiddenField>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
    <div class="row container">
        <div class="col s12">
            <dx:ASPxFormLayout runat="server" ID="fldetails" ClientInstanceName="fldetails" Width="100%" ColumnCount="1">
                <Styles>
                    <LayoutItem>
                        <Caption Font-Size="Large"></Caption>
                    </LayoutItem>
                </Styles>
                <Items>
                    <%-- report details --%>
                    <dx:LayoutGroup Caption="" ColumnCount="5">
                        <Items>
                            <dx:LayoutItem Caption="" ColumnSpan="5" HorizontalAlign="Center">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxLabel runat="server" ID="lblofficename" ClientInstanceName="lblofficename" Font-Bold="true" Font-Size="XX-Large" ForeColor="#008b6b"></dx:ASPxLabel>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:EmptyLayoutItem Width="30%"></dx:EmptyLayoutItem>
                            <dx:LayoutItem Caption="From" CaptionSettings-Location="Top" CaptionStyle-Font-Size="Medium">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxDateEdit runat="server" ID="destartdate" ClientInstanceName="destartdate" Width="100%"></dx:ASPxDateEdit>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem Caption="To" CaptionSettings-Location="Top" CaptionStyle-Font-Size="Medium">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxDateEdit runat="server" ID="deenddate" ClientInstanceName="deenddate" Width="100%">
                                            <DateRangeSettings StartDateEditID="destartdate" />
                                        </dx:ASPxDateEdit>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem Caption="" CaptionSettings-Location="Top" CaptionStyle-Font-Size="Medium" Width="10%" Paddings-PaddingTop="18px">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxButton runat="server" AutoPostBack="false" Text="&#xf00c;" Width="50px" Height="50px">
                                            <ClientSideEvents Click="function() { cbdatefilter.PerformCallback(); gvmainlist.Refresh();}" />
                                        </dx:ASPxButton>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:EmptyLayoutItem Width="20%"></dx:EmptyLayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                    <%-- summary --%>
                </Items>
            </dx:ASPxFormLayout>
        </div>
        <div class="col s12">
            <dx:ASPxFormLayout runat="server" Width="100%">
                <Items>
                    <%-- item details --%>
                    <dx:LayoutGroup Caption="ANNUAL REPORT REPORTEES">
                        <GroupBoxStyle>
                            <Caption Font-Bold="true" Font-Size="Large"></Caption>
                        </GroupBoxStyle>
                        <SettingsItemCaptions Location="Top" />
                        <Items>
                            <dx:LayoutItem Caption="" ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxGridView runat="server" ID="gvmainlist" ClientInstanceName="gvmainlist" DataSourceID="sqlmainlist">
                                            <ClientSideEvents ToolbarItemClick="openprint" />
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
                                                <Footer Font-Bold="true" Font-Size="Large"></Footer>
                                            </Styles>
                                            <SettingsPager Mode="ShowPager">
                                                <PageSizeItemSettings ShowAllItem="true"></PageSizeItemSettings>
                                            </SettingsPager>
                                            <Settings GroupFormat="{1}" ShowColumnHeaders="true" />
                                            <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="Default" />
                                            <SettingsDetail ShowDetailRow="false" />
                                            <Toolbars>
                                                <dx:GridViewToolbar Visible="true">
                                                    <Items>
                                                        <dx:GridViewToolbarItem>
                                                            <Template>
                                                                <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002;  Search here..." Height="68px" Width="500px"></dx:ASPxButtonEdit>
                                                            </Template>
                                                        </dx:GridViewToolbarItem>
                                                        <dx:GridViewToolbarItem Name="ExportToXLSX" Alignment="Right" BeginGroup="true" Text="&#xf02f; Print" />
                                                    </Items>
                                                </dx:GridViewToolbar>
                                            </Toolbars>
                                            <Columns>
                                                <dx:GridViewDataDateColumn FieldName="FULLNAME" Caption="NAME"></dx:GridViewDataDateColumn>
                                                <dx:GridViewDataTextColumn FieldName="CITIZENSHIP" Caption="NATIONALITY"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="VISA_TYPE" Caption="VISA TYPE"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ICARD_NO" Caption="ACR NO."></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OR_ID" Caption="OR NO." SortIndex="0" SortOrder="Ascending"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OR_DATE" Caption="DATE OF PAYMENT"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="TOTAL_AMOUNT" Caption="AMOUNT PAID"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:ASPxGridView>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                </Items>
            </dx:ASPxFormLayout>
        </div>
    </div>

    <dx:ASPxPopupControl ClientInstanceName="ppcprintload" runat="server" ShowOnPageLoad="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="&#xf02f; Loading" Modal="true" Width="450px" Height="150px">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <div style="padding-left: 20px">
                    <dx:ASPxLabel runat="server" Text="Please wait for the print preview." Font-Size="XX-Large"></dx:ASPxLabel>
                </div>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <dx:ASPxPopupControl runat="server" ShowOnPageLoad="false">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <iframe id="FrameToPrint" name="PrintingFrame" style="position: center; display: block; height: 0px; width: 0px"></iframe>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <asp:SqlDataSource ID="sqlmainlist" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT DISTINCT B.LASTNAME || ' ' || B.FIRSTNAME || ' ' || B.MIDDLENAME AS FULLNAME, C.CITIZENSHIP, D.VISA_TYPE, A.ICARD_NO, (CASE WHEN A.OR_ID IS NULL THEN 'EXEMPTED' ELSE A.OR_ID END) AS OR_ID, (CASE WHEN E.OR_DATE IS NULL THEN E.OPS_DATE ELSE E.OR_DATE END) AS OR_DATE, (CASE WHEN F.TOTAL_AMOUNT IS NULL THEN 0 ELSE F.TOTAL_AMOUNT END) AS TOTAL_AMOUNT FROM APPS A INNER JOIN APP_PROFILES B ON A.PROFILE_ID = B.PROFILE_ID INNER JOIN COUNTRIES C ON B.CITZ = C.ALPHA_CODE_3 INNER JOIN ARIS_PROFILE D ON A.REGISTRATION_ID = D.REG_ID INNER JOIN ARIS_DETAILS E ON A.ID = E.APP_ID LEFT OUTER JOIN (SELECT APP_ID, SUM(QTY * ITEM_FEE) AS TOTAL_AMOUNT FROM APP_FEES WHERE STATUS = 'PAID' GROUP BY APP_ID) F ON A.ID = F.APP_ID WHERE A.STATUS = '9' AND A.OFFLOC_ID = :OFFLOC_ID AND TRUNC((CASE WHEN E.PAYMENT_TYPE = 'EXEMPTED' THEN E.OPS_DATE ELSE E.OR_DATE END)) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2)">
        <SelectParameters>
            <asp:Parameter Name="OFFLOC_ID" />
            <asp:Parameter Name="DATE1" Type="DateTime" />
            <asp:Parameter Name="DATE2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
