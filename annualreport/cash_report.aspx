<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="cash_report.aspx.cs" Inherits="BIIS_PORTAL.annualreport.cash_report" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function openprint(s, e) {
            cbpshowprint.PerformCallback();
        }
        function showpopup() {
            ppcprintload.Show();
            var val0 = "reports/print_roc.aspx";
            var val1 = "?a=" + hfappdata.Get("cashierid");
            var val2 = "&b=" + hfappdata.Get("cashiername");
            var val3 = "&c=" + hfappdata.Get("date");

            var val4 = "&d=" + hfappdata.Get("sm1");
            var val5 = "&e=" + hfappdata.Get("sm2");
            var val6 = "&f=" + hfappdata.Get("sm3");
            var val7 = "&g=" + hfappdata.Get("sm4");

            let urlParams = val0.concat(val1, val2, val3, val4, val5, val6, val7);
            document.getElementById("FrameToPrint").src = urlParams;
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxCallback runat="server" ID="cbdatefilter" ClientInstanceName="cbdatefilter"></dx:ASPxCallback>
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
                            <dx:LayoutItem Caption="Cashier" CaptionSettings-Location="Top" CaptionStyle-Font-Size="Medium">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                       <dx:ASPxComboBox runat="server" ID="cmbcashierlist" ClientInstanceName="cmbcashierlist" TextField="FULLNAME" ValueField="USER_ID" DataSourceID="sqlcashierlist"></dx:ASPxComboBox>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem Caption="Date" CaptionSettings-Location="Top" CaptionStyle-Font-Size="Medium">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxDateEdit runat="server" ID="destartdate" ClientInstanceName="destartdate" Width="100%"></dx:ASPxDateEdit>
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
                    <dx:LayoutGroup Caption="Transaction List">
                        <GroupBoxStyle>
                            <Caption Font-Bold="true" Font-Size="Large"></Caption>
                        </GroupBoxStyle>
                        <SettingsItemCaptions Location="Top" />
                        <Items>
                            <dx:LayoutItem Caption="" ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxGridView runat="server" ID="gvmainlist" ClientInstanceName="gvmainlist" DataSourceID="sqlmainlist" KeyFieldName="ID">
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
                                            <Settings GroupFormat="{1}" ShowColumnHeaders="true" ShowFooter="true" />
                                            <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="Default" />
                                            <TotalSummary>
                                                <dx:ASPxSummaryItem Tag="OTHERS" FieldName="OTHERS" ShowInColumn="OTHERS" SummaryType="Sum" DisplayFormat="#,#.##" />
                                                <dx:ASPxSummaryItem Tag="FINES" FieldName="FINES" ShowInColumn="FINES" SummaryType="Sum" DisplayFormat="#,#.##" />
                                                <dx:ASPxSummaryItem Tag="LRF" FieldName="LRF" ShowInColumn="LRF" SummaryType="Sum" DisplayFormat="#,#.##" />
                                                <dx:ASPxSummaryItem Tag="TOTAL" FieldName="TOTAL" ShowInColumn="TOTAL" SummaryType="Sum" DisplayFormat="#,#.##" />
                                                <%--<dx:ASPxSummaryItem FieldName="EXPRESS" ShowInColumn="EXPRESS" SummaryType="Sum" DisplayFormat="#,#.##" />--%>
                                                <%--<dx:ASPxSummaryItem FieldName="TOTALW_EXPRESS" ShowInColumn="TOTALW_EXPRESS" SummaryType="Sum" DisplayFormat="#,#.##" />--%>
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
                                                        <dx:GridViewToolbarItem Name="ExportToXLSX" Alignment="Right" BeginGroup="true" Text="&#xf02f; Print" />
                                                    </Items>
                                                </dx:GridViewToolbar>
                                            </Toolbars>
                                            <Columns>
                                                <dx:GridViewDataDateColumn FieldName="OR_DATE" Caption="OR Date"></dx:GridViewDataDateColumn>
                                                <%--<dx:GridViewDataTextColumn FieldName="OR_BY_FULLNAME" Caption="Cashier" Settings-AllowHeaderFilter="True"></dx:GridViewDataTextColumn>--%>
                                                <dx:GridViewDataTextColumn FieldName="OR_ID" Caption="OR No."></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="PAYOR_FULLNAME" Caption="Payor"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OTHERS" Caption="Others"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="FINES" Caption="Fines"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="LRF" Caption="LRF"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="TOTAL" Caption="Total"></dx:GridViewDataTextColumn>
                                                <%--<dx:GridViewDataTextColumn FieldName="EXPRESS" Caption="Express Fee"></dx:GridViewDataTextColumn>--%>
                                                <%--<dx:GridViewDataTextColumn FieldName="TOTALW_EXPRESS" Caption="Total w/ Express"></dx:GridViewDataTextColumn>--%>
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

    <asp:SqlDataSource ID="sqlmainlist" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT A.OR_ID, D.PAYOR_FULLNAME, C.OTHERS, C.FINES, C.LRF, (C.OTHERS + C.FINES + C.LRF) AS TOTAL, C.EXPRESS, (C.OTHERS + C.FINES + C.LRF + C.EXPRESS) AS TOTALW_EXPRESS, D.OR_BY_FULLNAME, D.OR_DATE FROM APPS A INNER JOIN (SELECT APP_ID, SUM(QTY *(CASE WHEN ITMFEE_ID !='88888' AND ITMFEE_ID !='20018' AND ITMFEE_ID !='0010' THEN ITEM_FEE ELSE 0 END)) AS OTHERS, SUM(QTY *(CASE WHEN ITMFEE_ID ='20018' THEN ITEM_FEE ELSE 0 END)) AS FINES, SUM(QTY *(CASE WHEN ITMFEE_ID ='0010' THEN ITEM_FEE ELSE 0 END)) AS LRF, SUM(QTY *(CASE WHEN ITMFEE_ID ='88888' THEN ITEM_FEE ELSE 0 END)) AS EXPRESS FROM APP_FEES WHERE STATUS = 'PAID' GROUP BY APP_ID) C ON A.ID = C.APP_ID INNER JOIN ARIS_DETAILS D ON A.ID = D.APP_ID WHERE A.STATUS = '9' AND A.OR_ID IS NOT NULL AND A.OFFLOC_ID = :OFFLOC_ID AND D.OR_BY = :OR_BY AND TRUNC(OR_DATE) = TRUNC(:DATE1) ORDER BY A.OR_ID ASC">
        <SelectParameters>
            <asp:Parameter Name="OFFLOC_ID"/>
            <asp:Parameter Name="OR_BY"/>
            <asp:Parameter Name="DATE1" Type="DateTime"/>
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="sqlcashierlist" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT USER_ID, FULLNAME FROM EMP_INFO WHERE ASSIGNED_LOC = :ASSIGNED_LOC AND TELLER_CODE_ARIS IS NOT NULL">
        <SelectParameters>
            <asp:Parameter Name="OFFLOC_ID"/>
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
