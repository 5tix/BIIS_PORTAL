<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="cash_report_xor.aspx.cs" Inherits="BIIS_PORTAL.annualreport.cash_report_xor" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function openprint(s, e) {
            cbpshowprint.PerformCallback();
        }
        function showpopup() {
            ppcprintload.Show();
            var val0 = "reports/print_xor.aspx";
            var val3 = "?c=" + hfappdata.Get("date");
            
            let urlParams = val0.concat(val3);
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
                                            <ClientSideEvents Click="function() { cbdatefilter.PerformCallback(); gvmainlist.Refresh(); }" />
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
                    <dx:LayoutGroup Caption="Cancelled OR List">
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
                                                <dx:GridViewDataDateColumn FieldName="DATE_CANCELLED" Caption="Date Cancelled"></dx:GridViewDataDateColumn>
                                                <dx:GridViewDataDateColumn FieldName="OR_NO" Caption="OR No."></dx:GridViewDataDateColumn>
                                                <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="Remarks"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ASSESSOR" Caption="Assessor"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="CASHIER" Caption="Cashier"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OPS_DATE" Caption="Date OPS" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OR_DATE" Caption="Date OR" Visible="false"></dx:GridViewDataTextColumn>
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

    <asp:SqlDataSource ID="sqlmainlist" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT SUBSTR(A.REMARKS,  INSTR(A.REMARKS, '. ')+2, 17) AS OR_NO,  SUBSTR(A.REMARKS,  INSTR(A.REMARKS, ': ')+2) AS REMARKS, B.OPS_BY_FULLNAME AS ASSESSOR, B.OR_BY_FULLNAME AS CASHIER, B.OPS_DATE, B.OR_DATE, A.CREATED AS DATE_CANCELLED FROM APP_ACTIONS A INNER JOIN ARIS_DETAILS B ON A.APP_ID = B.APP_ID INNER JOIN APPS C ON A.APP_ID = C.ID WHERE A.ACT_TAKEN = 'CANCELLED OFFICIAL RECEIPT (OR)' AND TRUNC(A.CREATED) = TRUNC(:OR_DATE) AND C.OFFLOC_ID = :OFFLOC_ID ORDER BY OR_NO ASC">
        <SelectParameters>
            <asp:Parameter Name="OR_DATE" Type="DateTime" />
            <asp:SessionParameter Name="OFFLOC_ID" SessionField="USER_LOC_CODE"/>
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
