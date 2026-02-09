<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="spo-viewer.aspx.cs" Inherits="BIIS_PORTAL.spo.spo_viewer" %>

<%@ Register Assembly="DevExpress.Web.Bootstrap.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.Bootstrap" TagPrefix="dx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style type="text/css">
        .noBorders,
        tr.noBorders td.dxgv {
            border-top: 0 !important;
            border-left: 0 !important;
            border-right: 0 !important;
            box-shadow: none;
        }

        #ctl00_navTop {
            display: none;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <br />
    <div class=" container">
        <div class="row">
            <div class="col s6">
                <dx:ASPxRoundPanel runat="server" ID="rbshow1" ClientInstanceName="rbshow1" Width="100%" Font-Size="X-Large">
                    <PanelCollection>
                        <dx:PanelContent>
                            <br />
                            <div class="col s12">
                                <dx:BootstrapPieChart ID="bspc1" runat="server" DataSourceID="sqlbsc1" SettingsLegend-Position="Inside" Height="200px" CustomPalette="#10c469, #f9c851, #ff5b5b" Type="Donut">
                                    <SeriesCollection>
                                        <dx:BootstrapPieChartSeries ArgumentField="PERC_COMP" ValueField="SUMS">
                                            <Label Visible="false">
                                                <ArgumentFormat Type="Percent" />
                                            </Label>
                                        </dx:BootstrapPieChartSeries>
                                    </SeriesCollection>
                                </dx:BootstrapPieChart>
                                <asp:SqlDataSource ID="sqlbsc1" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient.ProviderName %>'
                                    SelectCommand="SELECT A.STATUS_NAME AS PERC_COMP, (CASE WHEN B.SUMS IS NULL THEN 0 ELSE B.SUMS END) AS SUMS FROM STATUS_LOOKUP A LEFT OUTER JOIN (SELECT PERC_COMP, COUNT(0) AS SUMS FROM (SELECT (CASE WHEN A.PERC_COMP = 100 THEN 'FINISHED' WHEN A.PERC_COMP < 100 AND A.COMMITTED_TIMELINE > SYSDATE THEN 'ONGOING' WHEN A.PERC_COMP < 100 AND A.COMMITTED_TIMELINE < SYSDATE THEN 'DELAYED'END) AS PERC_COMP  FROM STRAT_PLAN A WHERE A.PERC_COMP IS NOT NULL AND CLUSTER_ID = '201905230001') GROUP BY PERC_COMP ORDER BY PERC_COMP ASC) B ON A.STATUS_NAME = B.PERC_COMP ORDER BY A.STATUS_ID ASC"></asp:SqlDataSource>
                            </div>
                            <div class="col s12 center-align">
                                <br />
                                <div class="col s4">
                                    <dx:ASPxButton runat="server" ID="lbl1text1" ForeColor="#10c469" Text="&#xf05d; COMPLETED" AutoPostBack="false" Font-Bold="true" RenderMode="Link" Font-Size="Large">
                                        <ClientSideEvents Click='function(){ window.open("spo-viewer-cluster.aspx?c=" + rbshow1.GetHeaderText() + "&s=a", "_blank") }' />
                                    </dx:ASPxButton>
                                </div>
                                <div class="col s4">
                                    <dx:ASPxButton runat="server" ID="lbl1text2" ForeColor="#757575" Text="&#xf10c; ONGOING" AutoPostBack="false" Font-Bold="true" RenderMode="Link" Font-Size="Large">
                                        <ClientSideEvents Click='function(){ window.open("spo-viewer-cluster.aspx?c=" + rbshow1.GetHeaderText() + "&s=b", "_blank") }' />
                                    </dx:ASPxButton>
                                </div>
                                <div class="col s4">
                                    <dx:ASPxButton runat="server" ID="lbl1text3" ForeColor="#ff5b5b" Text="&#xf05c; DELAYED" AutoPostBack="false" Font-Bold="true" RenderMode="Link" Font-Size="Large">
                                        <ClientSideEvents Click='function(){ window.open("spo-viewer-cluster.aspx?c=" + rbshow1.GetHeaderText() + "&s=c", "_blank") }' />
                                    </dx:ASPxButton>
                                </div>
                                <br />
                                <br />
                            </div>
                            <dx:ASPxProgressBar runat="server" ID="pbshow1" Minimum="0" Maximum="100" Caption="" ShowPosition="false">
                                <CaptionSettings Position="Top" />
                            </dx:ASPxProgressBar>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxRoundPanel>
            </div>
            <div class="col s6">
                <dx:ASPxRoundPanel runat="server" ID="rbshow2" ClientInstanceName="rbshow2" Width="100%" Font-Size="X-Large">
                    <PanelCollection>
                        <dx:PanelContent>
                            <br />
                            <div class="col s12">
                                <dx:BootstrapPieChart ID="bspc2" runat="server" DataSourceID="sqlbsc2" SettingsLegend-Position="Inside" Height="200px" CustomPalette="#10c469, #f9c851, #ff5b5b" Type="Donut">
                                    <SeriesCollection>
                                        <dx:BootstrapPieChartSeries ArgumentField="PERC_COMP" ValueField="SUMS">
                                            <Label Visible="false">
                                                <ArgumentFormat Type="Percent" />
                                            </Label>
                                        </dx:BootstrapPieChartSeries>
                                    </SeriesCollection>
                                </dx:BootstrapPieChart>
                                <asp:SqlDataSource ID="sqlbsc2" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient.ProviderName %>'
                                    SelectCommand="SELECT A.STATUS_NAME AS PERC_COMP, (CASE WHEN B.SUMS IS NULL THEN 0 ELSE B.SUMS END) AS SUMS FROM STATUS_LOOKUP A LEFT OUTER JOIN (SELECT PERC_COMP, COUNT(0) AS SUMS FROM (SELECT (CASE WHEN A.PERC_COMP = 100 THEN 'FINISHED' WHEN A.PERC_COMP < 100 AND A.COMMITTED_TIMELINE > SYSDATE THEN 'ONGOING' WHEN A.PERC_COMP < 100 AND A.COMMITTED_TIMELINE < SYSDATE THEN 'DELAYED'END) AS PERC_COMP  FROM STRAT_PLAN A WHERE A.PERC_COMP IS NOT NULL AND CLUSTER_ID = '201905230002') GROUP BY PERC_COMP ORDER BY PERC_COMP ASC) B ON A.STATUS_NAME = B.PERC_COMP ORDER BY A.STATUS_ID ASC"></asp:SqlDataSource>
                            </div>
                            <div class="col s12 center-align">
                                <br />
                                <div class="col s4">
                                    <dx:ASPxButton runat="server" ID="lbl2text1" ForeColor="#10c469" Text="&#xf05d; COMPLETED" AutoPostBack="false" Font-Bold="true" RenderMode="Link" Font-Size="Large">
                                        <ClientSideEvents Click='function(){ window.open("spo-viewer-cluster.aspx?c=" + rbshow2.GetHeaderText() + "&s=a", "_blank") }' />
                                    </dx:ASPxButton>
                                </div>
                                <div class="col s4">
                                    <dx:ASPxButton runat="server" ID="lbl2text2" ForeColor="#757575" Text="&#xf10c; ONGOING" AutoPostBack="false" Font-Bold="true" RenderMode="Link" Font-Size="Large">
                                        <ClientSideEvents Click='function(){ window.open("spo-viewer-cluster.aspx?c=" + rbshow2.GetHeaderText() + "&s=b", "_blank") }' />
                                    </dx:ASPxButton>
                                </div>
                                <div class="col s4">
                                    <dx:ASPxButton runat="server" ID="lbl2text3" ForeColor="#ff5b5b" Text="&#xf05c; DELAYED" AutoPostBack="false" Font-Bold="true" RenderMode="Link" Font-Size="Large">
                                        <ClientSideEvents Click='function(){ window.open("spo-viewer-cluster.aspx?c=" + rbshow2.GetHeaderText() + "&s=c", "_blank") }' />
                                    </dx:ASPxButton>
                                </div>
                                <br />
                                <br />
                            </div>
                            <dx:ASPxProgressBar runat="server" ID="pbshow2" Minimum="0" Maximum="100" Caption="" ShowPosition="false">
                                <CaptionSettings Position="Top" />
                                <%--<IndicatorStyle BackColor="#35b8e0"></IndicatorStyle>--%>
                            </dx:ASPxProgressBar>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxRoundPanel>
            </div>
        </div>
        <div class="row">
            <div class="col s6">
                <dx:ASPxRoundPanel runat="server" ID="rbshow3" ClientInstanceName="rbshow3" Width="100%" Font-Size="X-Large">
                    <PanelCollection>
                        <dx:PanelContent>
                            <br />
                            <div class="col s12">
                                <dx:BootstrapPieChart ID="bspc3" runat="server" DataSourceID="sqlbsc3" SettingsLegend-Position="Inside" Height="200px" CustomPalette="#10c469, #f9c851, #ff5b5b" Type="Donut">
                                    <SeriesCollection>
                                        <dx:BootstrapPieChartSeries ArgumentField="PERC_COMP" ValueField="SUMS">
                                            <Label Visible="false">
                                                <ArgumentFormat Type="Percent" />
                                            </Label>
                                        </dx:BootstrapPieChartSeries>
                                    </SeriesCollection>
                                </dx:BootstrapPieChart>
                                <asp:SqlDataSource ID="sqlbsc3" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient.ProviderName %>'
                                    SelectCommand="SELECT A.STATUS_NAME AS PERC_COMP, (CASE WHEN B.SUMS IS NULL THEN 0 ELSE B.SUMS END) AS SUMS FROM STATUS_LOOKUP A LEFT OUTER JOIN (SELECT PERC_COMP, COUNT(0) AS SUMS FROM (SELECT (CASE WHEN A.PERC_COMP = 100 THEN 'FINISHED' WHEN A.PERC_COMP < 100 AND A.COMMITTED_TIMELINE > SYSDATE THEN 'ONGOING' WHEN A.PERC_COMP < 100 AND A.COMMITTED_TIMELINE < SYSDATE THEN 'DELAYED'END) AS PERC_COMP  FROM STRAT_PLAN A WHERE A.PERC_COMP IS NOT NULL AND CLUSTER_ID = '201905230003') GROUP BY PERC_COMP ORDER BY PERC_COMP ASC) B ON A.STATUS_NAME = B.PERC_COMP ORDER BY A.STATUS_ID ASC"></asp:SqlDataSource>
                            </div>
                            <div class="col s12 center-align">
                                <br />
                                <div class="col s4">
                                    <dx:ASPxButton runat="server" ID="lbl3text1" ForeColor="#10c469" Text="&#xf05d; COMPLETED" AutoPostBack="false" Font-Bold="true" RenderMode="Link" Font-Size="Large">
                                        <ClientSideEvents Click='function(){ window.open("spo-viewer-cluster.aspx?c=" + rbshow3.GetHeaderText() + "&s=a", "_blank") }' />
                                    </dx:ASPxButton>
                                </div>
                                <div class="col s4">
                                    <dx:ASPxButton runat="server" ID="lbl3text2" ForeColor="#757575" Text="&#xf10c; ONGOING" AutoPostBack="false" Font-Bold="true" RenderMode="Link" Font-Size="Large">
                                        <ClientSideEvents Click='function(){ window.open("spo-viewer-cluster.aspx?c=" + rbshow3.GetHeaderText() + "&s=b", "_blank") }' />
                                    </dx:ASPxButton>
                                </div>
                                <div class="col s4">
                                    <dx:ASPxButton runat="server" ID="lbl3text3" ForeColor="#ff5b5b" Text="&#xf05c; DELAYED" AutoPostBack="false" Font-Bold="true" RenderMode="Link" Font-Size="Large">
                                        <ClientSideEvents Click='function(){ window.open("spo-viewer-cluster.aspx?c=" + rbshow3.GetHeaderText() + "&s=c", "_blank") }' />
                                    </dx:ASPxButton>
                                </div>
                                <br />
                                <br />
                            </div>
                            <dx:ASPxProgressBar runat="server" ID="pbshow3" Minimum="0" Maximum="100" Caption="" ShowPosition="false">
                                <CaptionSettings Position="Top" />
                            </dx:ASPxProgressBar>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxRoundPanel>
            </div>
            <div class="col s6">
                <dx:ASPxRoundPanel runat="server" ID="rbshow4" ClientInstanceName="rbshow4" Width="100%" Font-Size="X-Large">
                    <PanelCollection>
                        <dx:PanelContent>
                            <br />
                            <div class="col s12">
                                <dx:BootstrapPieChart ID="bspc4" runat="server" DataSourceID="sqlbsc4" SettingsLegend-Position="Inside" Height="200px" CustomPalette="#10c469, #f9c851, #ff5b5b" Type="Donut">
                                    <SeriesCollection>
                                        <dx:BootstrapPieChartSeries ArgumentField="PERC_COMP" ValueField="SUMS">
                                            <Label Visible="false">
                                                <Format Type="Percent" />
                                            </Label>
                                        </dx:BootstrapPieChartSeries>
                                    </SeriesCollection>
                                </dx:BootstrapPieChart>
                                <asp:SqlDataSource ID="sqlbsc4" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient.ProviderName %>'
                                    SelectCommand="SELECT A.STATUS_NAME AS PERC_COMP, (CASE WHEN B.SUMS IS NULL THEN 0 ELSE B.SUMS END) AS SUMS FROM STATUS_LOOKUP A LEFT OUTER JOIN (SELECT PERC_COMP, COUNT(0) AS SUMS FROM (SELECT (CASE WHEN A.PERC_COMP = 100 THEN 'FINISHED' WHEN A.PERC_COMP < 100 AND A.COMMITTED_TIMELINE > SYSDATE THEN 'ONGOING' WHEN A.PERC_COMP < 100 AND A.COMMITTED_TIMELINE < SYSDATE THEN 'DELAYED'END) AS PERC_COMP  FROM STRAT_PLAN A WHERE A.PERC_COMP IS NOT NULL AND CLUSTER_ID = '201905230004') GROUP BY PERC_COMP ORDER BY PERC_COMP ASC) B ON A.STATUS_NAME = B.PERC_COMP ORDER BY A.STATUS_ID ASC"></asp:SqlDataSource>
                            </div>
                            <div class="col s12 center-align">
                                <br />
                                <div class="col s4">
                                    <dx:ASPxButton runat="server" ID="lbl4text1" ForeColor="#10c469" Text="&#xf05d; COMPLETED" AutoPostBack="false" Font-Bold="true" RenderMode="Link" Font-Size="Large">
                                        <ClientSideEvents Click='function(){ window.open("spo-viewer-cluster.aspx?c=" + rbshow4.GetHeaderText() + "&s=a", "_blank") }' />
                                    </dx:ASPxButton>
                                </div>
                                <div class="col s4">
                                    <dx:ASPxButton runat="server" ID="lbl4text2" ForeColor="#757575" Text="&#xf10c; ONGOING" AutoPostBack="false" Font-Bold="true" RenderMode="Link" Font-Size="Large">
                                        <ClientSideEvents Click='function(){ window.open("spo-viewer-cluster.aspx?c=" + rbshow4.GetHeaderText() + "&s=b", "_blank") }' />
                                    </dx:ASPxButton>
                                </div>
                                <div class="col s4">
                                    <dx:ASPxButton runat="server" ID="lbl4text3" ForeColor="#ff5b5b" Text="&#xf05c; DELAYED" AutoPostBack="false" Font-Bold="true" RenderMode="Link" Font-Size="Large">
                                        <ClientSideEvents Click='function(){ window.open("spo-viewer-cluster.aspx?c=" + rbshow4.GetHeaderText() + "&s=c", "_blank") }' />
                                    </dx:ASPxButton>
                                </div>
                                <br />
                                <br />
                            </div>
                            <dx:ASPxProgressBar runat="server" ID="pbshow4" Minimum="0" Maximum="100" Caption="" ShowPosition="false">
                                <CaptionSettings Position="Top" />
                            </dx:ASPxProgressBar>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxRoundPanel>
            </div>
        </div>
    </div>
    <br />
    <div class="container">
        <div class="row">
            <dx:ASPxPageControl runat="server" Width="100%" Font-Size="Large" Font-Bold="true" TabAlign="Center">
                <TabPages>
                    <dx:TabPage Text="Border Control Cluster">
                        <ContentCollection>
                            <dx:ContentControl>
                                <dx:BootstrapChart ID="bscbcc" runat="server" DataSourceID="sqlgvbcc" CustomPalette="#10c469, #f9c851, #ff5b5b" Height="400px" SettingsLegend-Position="Outside" Rotated="true" ArgumentAxis-Inverted="true">
                                    <SettingsCommonSeries ArgumentField="OFFICE_NAME">
                                        <Label Visible="true" />
                                    </SettingsCommonSeries>
                                    <SeriesCollection>
                                        <dx:BootstrapChartBarSeries ValueField="TOTAL_COMPLETED_STEPS" Name="FINISHED" />
                                        <dx:BootstrapChartBarSeries ValueField="TOTAL_ONGOING_STEPS" Name="ONGOING" />
                                        <dx:BootstrapChartBarSeries ValueField="TOTAL_DELAYED_STEPS" Name="DELAYED" />
                                    </SeriesCollection>
                                </dx:BootstrapChart>
                                <dx:ASPxGridView runat="server" ID="gvbcc" ClientInstanceName="gvbcc" DataSourceID="sqlgvbcc" OnHtmlDataCellPrepared="gv_HtmlDataCellPrepared" OnHtmlRowPrepared="gvbcc_HtmlRowPrepared" Font-Bold="true" Font-Size="Medium">
                                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20">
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
                                        <Table CssClass="noBorders"></Table>
                                        <Footer CssClass="noBorders"></Footer>
                                        <PagerBottomPanel CssClass="noBorders"></PagerBottomPanel>
                                        <Header CssClass="noBorders"></Header>
                                        <Row CssClass="noBorders"></Row>
                                    </Styles>
                                    <SettingsPager Mode="ShowAllRecords" PageSize="10">
                                        <PageSizeItemSettings ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="OFFICE_NAME" Caption="Division/Section/Unit/Office" SortIndex="1" SortOrder="Ascending" Width="55%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TOTAL_PLANS" Caption="Total Plans" CellStyle-HorizontalAlign="Center" Width="5%" Visible="false"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TOTAL_STEPS" Caption="Dev. Phases" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TOTAL_COMPLETED_STEPS" Caption="Completed" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TOTAL_ONGOING_STEPS" Caption="Ongoing" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TOTAL_DELAYED_STEPS" Caption="Delayed" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataProgressBarColumn FieldName="OVERALL_PROGRESS" Caption="Progress" SortIndex="0" SortOrder="Descending" Width="25%"></dx:GridViewDataProgressBarColumn>
                                    </Columns>
                                </dx:ASPxGridView>
                                <asp:SqlDataSource ID="sqlgvbcc" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient.ProviderName %>'
                                    SelectCommand="SELECT A.OFFICE_NAME, (CASE WHEN B.OVERALL_PROGRESS IS NULL THEN 0 ELSE B.OVERALL_PROGRESS END) AS OVERALL_PROGRESS, (CASE WHEN B.TOTAL_PLANS IS NULL THEN 0 ELSE B.TOTAL_PLANS END) AS TOTAL_PLANS, (CASE WHEN B.TOTAL_STEPS IS NULL THEN 0 ELSE B.TOTAL_STEPS END) AS TOTAL_STEPS, (CASE WHEN B.TOTAL_COMPLETED_STEPS IS NULL THEN 0 ELSE B.TOTAL_COMPLETED_STEPS END) AS TOTAL_COMPLETED_STEPS, (CASE WHEN B.TOTAL_ONGOING_STEPS IS NULL THEN 0 ELSE B.TOTAL_ONGOING_STEPS END) AS TOTAL_ONGOING_STEPS, (CASE WHEN B.TOTAL_DELAYED_STEPS IS NULL THEN 0 ELSE B.TOTAL_DELAYED_STEPS END) AS TOTAL_DELAYED_STEPS FROM OFFICE_LOOKUP A LEFT OUTER JOIN (SELECT OFFICE_ID, ROUND(AVG(PERC_COMP), 2) AS OVERALL_PROGRESS, SUM(CASE WHEN BI_PARENT IS NULL THEN 1 ELSE 0 END) AS TOTAL_PLANS, SUM(CASE WHEN (BI_PARENT IS NOT NULL AND PERC_COMP IS NOT NULL) THEN 1 ELSE 0 END) AS TOTAL_STEPS, SUM(CASE WHEN PERC_COMP = '100' THEN 1 ELSE 0 END) AS TOTAL_COMPLETED_STEPS, SUM(CASE WHEN (PERC_COMP < '100' AND TRUNC(COMMITTED_TIMELINE) > SYSDATE) THEN 1 ELSE 0 END) AS TOTAL_ONGOING_STEPS, SUM(CASE WHEN (PERC_COMP < '100' AND TRUNC(COMMITTED_TIMELINE) < SYSDATE) THEN 1 ELSE 0 END) AS TOTAL_DELAYED_STEPS FROM STRAT_PLAN GROUP BY OFFICE_ID) B ON A.OFFICE_ID = B.OFFICE_ID WHERE A.CLUSTER_PARENT = '201905230001' ORDER BY A.OFFICE_NAME ASC"></asp:SqlDataSource>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Text="Management Support Cluster">
                        <ContentCollection>
                            <dx:ContentControl>
                                <dx:BootstrapChart ID="bscmsc" runat="server" DataSourceID="sqlgvmsc" CustomPalette="#10c469, #f9c851, #ff5b5b" Height="400px" SettingsLegend-Position="Outside" Rotated="true" ArgumentAxis-Inverted="true">
                                    <SettingsCommonSeries ArgumentField="OFFICE_NAME">
                                        <Label Visible="true" />
                                    </SettingsCommonSeries>
                                    <SeriesCollection>
                                        <dx:BootstrapChartBarSeries ValueField="TOTAL_COMPLETED_STEPS" Name="FINISHED" />
                                        <dx:BootstrapChartBarSeries ValueField="TOTAL_ONGOING_STEPS" Name="ONGOING" />
                                        <dx:BootstrapChartBarSeries ValueField="TOTAL_DELAYED_STEPS" Name="DELAYED" />
                                    </SeriesCollection>
                                </dx:BootstrapChart>
                                <dx:ASPxGridView runat="server" ID="gvmsc" ClientInstanceName="gvmsc" DataSourceID="sqlgvmsc" OnHtmlDataCellPrepared="gv_HtmlDataCellPrepared" OnHtmlRowPrepared="gvmsc_HtmlRowPrepared" Font-Bold="true" Font-Size="Medium">
                                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20">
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
                                        <Table CssClass="noBorders"></Table>
                                        <Footer CssClass="noBorders"></Footer>
                                        <PagerBottomPanel CssClass="noBorders"></PagerBottomPanel>
                                        <Header CssClass="noBorders"></Header>
                                        <Row CssClass="noBorders"></Row>
                                    </Styles>
                                    <SettingsPager Mode="ShowAllRecords" PageSize="10">
                                        <PageSizeItemSettings ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="OFFICE_NAME" Caption="Division/Section/Unit/Office" SortIndex="1" SortOrder="Ascending" Width="55%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TOTAL_PLANS" Caption="Total Plans" CellStyle-HorizontalAlign="Center" Width="5%" Visible="false"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TOTAL_STEPS" Caption="Dev. Phases" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TOTAL_COMPLETED_STEPS" Caption="Completed" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TOTAL_ONGOING_STEPS" Caption="Ongoing" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TOTAL_DELAYED_STEPS" Caption="Delayed" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataProgressBarColumn FieldName="OVERALL_PROGRESS" Caption="Progress" SortIndex="0" SortOrder="Descending" Width="25%"></dx:GridViewDataProgressBarColumn>
                                    </Columns>
                                </dx:ASPxGridView>
                                <asp:SqlDataSource ID="sqlgvmsc" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient.ProviderName %>'
                                    SelectCommand="SELECT A.OFFICE_NAME, (CASE WHEN B.OVERALL_PROGRESS IS NULL THEN 0 ELSE B.OVERALL_PROGRESS END) AS OVERALL_PROGRESS, (CASE WHEN B.TOTAL_PLANS IS NULL THEN 0 ELSE B.TOTAL_PLANS END) AS TOTAL_PLANS, (CASE WHEN B.TOTAL_STEPS IS NULL THEN 0 ELSE B.TOTAL_STEPS END) AS TOTAL_STEPS, (CASE WHEN B.TOTAL_COMPLETED_STEPS IS NULL THEN 0 ELSE B.TOTAL_COMPLETED_STEPS END) AS TOTAL_COMPLETED_STEPS, (CASE WHEN B.TOTAL_ONGOING_STEPS IS NULL THEN 0 ELSE B.TOTAL_ONGOING_STEPS END) AS TOTAL_ONGOING_STEPS, (CASE WHEN B.TOTAL_DELAYED_STEPS IS NULL THEN 0 ELSE B.TOTAL_DELAYED_STEPS END) AS TOTAL_DELAYED_STEPS FROM OFFICE_LOOKUP A LEFT OUTER JOIN (SELECT OFFICE_ID, ROUND(AVG(PERC_COMP), 2) AS OVERALL_PROGRESS, SUM(CASE WHEN BI_PARENT IS NULL THEN 1 ELSE 0 END) AS TOTAL_PLANS, SUM(CASE WHEN (BI_PARENT IS NOT NULL AND PERC_COMP IS NOT NULL) THEN 1 ELSE 0 END) AS TOTAL_STEPS, SUM(CASE WHEN PERC_COMP = '100' THEN 1 ELSE 0 END) AS TOTAL_COMPLETED_STEPS, SUM(CASE WHEN (PERC_COMP < '100' AND TRUNC(COMMITTED_TIMELINE) > SYSDATE) THEN 1 ELSE 0 END) AS TOTAL_ONGOING_STEPS, SUM(CASE WHEN (PERC_COMP < '100' AND TRUNC(COMMITTED_TIMELINE) < SYSDATE) THEN 1 ELSE 0 END) AS TOTAL_DELAYED_STEPS FROM STRAT_PLAN GROUP BY OFFICE_ID) B ON A.OFFICE_ID = B.OFFICE_ID WHERE A.CLUSTER_PARENT = '201905230002' ORDER BY A.OFFICE_NAME ASC"></asp:SqlDataSource>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Text="Regulatory Cluster">
                        <ContentCollection>
                            <dx:ContentControl>
                                <dx:BootstrapChart ID="bscrc" runat="server" DataSourceID="sqlgvrc" CustomPalette="#10c469, #f9c851, #ff5b5b" Height="400px" SettingsLegend-Position="Outside" Rotated="true" ArgumentAxis-Inverted="true">
                                    <SettingsCommonSeries ArgumentField="OFFICE_NAME">
                                        <Label Visible="true" />
                                    </SettingsCommonSeries>
                                    <SeriesCollection>
                                        <dx:BootstrapChartBarSeries ValueField="TOTAL_COMPLETED_STEPS" Name="FINISHED" />
                                        <dx:BootstrapChartBarSeries ValueField="TOTAL_ONGOING_STEPS" Name="ONGOING" />
                                        <dx:BootstrapChartBarSeries ValueField="TOTAL_DELAYED_STEPS" Name="DELAYED" />
                                    </SeriesCollection>
                                </dx:BootstrapChart>
                                <dx:ASPxGridView runat="server" ID="gvrc" ClientInstanceName="gvrc" DataSourceID="sqlgvrc" OnHtmlDataCellPrepared="gv_HtmlDataCellPrepared" OnHtmlRowPrepared="gvrc_HtmlRowPrepared" Font-Bold="true" Font-Size="Medium">
                                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20">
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
                                        <Table CssClass="noBorders"></Table>
                                        <Footer CssClass="noBorders"></Footer>
                                        <PagerBottomPanel CssClass="noBorders"></PagerBottomPanel>
                                        <Header CssClass="noBorders"></Header>
                                        <Row CssClass="noBorders"></Row>
                                    </Styles>
                                    <SettingsPager Mode="ShowAllRecords" PageSize="10">
                                        <PageSizeItemSettings ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="OFFICE_NAME" Caption="Division/Section/Unit/Office" SortIndex="1" SortOrder="Ascending" Width="55%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TOTAL_PLANS" Caption="Total Plans" CellStyle-HorizontalAlign="Center" Width="5%" Visible="false"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TOTAL_STEPS" Caption="Dev. Phases" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TOTAL_COMPLETED_STEPS" Caption="Completed" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TOTAL_ONGOING_STEPS" Caption="Ongoing" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TOTAL_DELAYED_STEPS" Caption="Delayed" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataProgressBarColumn FieldName="OVERALL_PROGRESS" Caption="Progress" SortIndex="0" SortOrder="Descending" Width="25%"></dx:GridViewDataProgressBarColumn>
                                    </Columns>
                                </dx:ASPxGridView>
                                <asp:SqlDataSource ID="sqlgvrc" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient.ProviderName %>'
                                    SelectCommand="SELECT A.OFFICE_NAME, (CASE WHEN B.OVERALL_PROGRESS IS NULL THEN 0 ELSE B.OVERALL_PROGRESS END) AS OVERALL_PROGRESS, (CASE WHEN B.TOTAL_PLANS IS NULL THEN 0 ELSE B.TOTAL_PLANS END) AS TOTAL_PLANS, (CASE WHEN B.TOTAL_STEPS IS NULL THEN 0 ELSE B.TOTAL_STEPS END) AS TOTAL_STEPS, (CASE WHEN B.TOTAL_COMPLETED_STEPS IS NULL THEN 0 ELSE B.TOTAL_COMPLETED_STEPS END) AS TOTAL_COMPLETED_STEPS, (CASE WHEN B.TOTAL_ONGOING_STEPS IS NULL THEN 0 ELSE B.TOTAL_ONGOING_STEPS END) AS TOTAL_ONGOING_STEPS, (CASE WHEN B.TOTAL_DELAYED_STEPS IS NULL THEN 0 ELSE B.TOTAL_DELAYED_STEPS END) AS TOTAL_DELAYED_STEPS FROM OFFICE_LOOKUP A LEFT OUTER JOIN (SELECT OFFICE_ID, ROUND(AVG(PERC_COMP), 2) AS OVERALL_PROGRESS, SUM(CASE WHEN BI_PARENT IS NULL THEN 1 ELSE 0 END) AS TOTAL_PLANS, SUM(CASE WHEN (BI_PARENT IS NOT NULL AND PERC_COMP IS NOT NULL) THEN 1 ELSE 0 END) AS TOTAL_STEPS, SUM(CASE WHEN PERC_COMP = '100' THEN 1 ELSE 0 END) AS TOTAL_COMPLETED_STEPS, SUM(CASE WHEN (PERC_COMP < '100' AND TRUNC(COMMITTED_TIMELINE) > SYSDATE) THEN 1 ELSE 0 END) AS TOTAL_ONGOING_STEPS, SUM(CASE WHEN (PERC_COMP < '100' AND TRUNC(COMMITTED_TIMELINE) < SYSDATE) THEN 1 ELSE 0 END) AS TOTAL_DELAYED_STEPS FROM STRAT_PLAN GROUP BY OFFICE_ID) B ON A.OFFICE_ID = B.OFFICE_ID WHERE A.CLUSTER_PARENT = '201905230003' ORDER BY A.OFFICE_NAME ASC"></asp:SqlDataSource>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Text="Security Enforcement Cluster">
                        <ContentCollection>
                            <dx:ContentControl>
                                <dx:BootstrapChart ID="bscsec" runat="server" DataSourceID="sqlgvsec" CustomPalette="#10c469, #f9c851, #ff5b5b" Height="600px" SettingsLegend-Position="Outside" Rotated="true" ArgumentAxis-Inverted="true">
                                    <SettingsCommonSeries ArgumentField="OFFICE_NAME">
                                        <Label Visible="true" />
                                    </SettingsCommonSeries>
                                    <SeriesCollection>
                                        <dx:BootstrapChartBarSeries ValueField="TOTAL_COMPLETED_STEPS" Name="FINISHED" />
                                        <dx:BootstrapChartBarSeries ValueField="TOTAL_ONGOING_STEPS" Name="ONGOING" />
                                        <dx:BootstrapChartBarSeries ValueField="TOTAL_DELAYED_STEPS" Name="DELAYED" />
                                    </SeriesCollection>
                                </dx:BootstrapChart>
                                <dx:ASPxGridView runat="server" ID="gvsec" ClientInstanceName="gvsec" DataSourceID="sqlgvsec" OnHtmlDataCellPrepared="gv_HtmlDataCellPrepared" OnHtmlRowPrepared="gvsec_HtmlRowPrepared" Font-Bold="true" Font-Size="Medium">
                                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20">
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
                                        <Table CssClass="noBorders"></Table>
                                        <Footer CssClass="noBorders"></Footer>
                                        <PagerBottomPanel CssClass="noBorders"></PagerBottomPanel>
                                        <Header CssClass="noBorders"></Header>
                                        <Row CssClass="noBorders"></Row>
                                    </Styles>
                                    <SettingsPager Mode="ShowAllRecords" PageSize="10">
                                        <PageSizeItemSettings ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="OFFICE_NAME" Caption="Division/Section/Unit/Office" SortIndex="1" SortOrder="Ascending" Width="55%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TOTAL_PLANS" Caption="Total Plans" CellStyle-HorizontalAlign="Center" Width="5%" Visible="false"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TOTAL_STEPS" Caption="Dev. Phases" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TOTAL_COMPLETED_STEPS" Caption="Completed" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TOTAL_ONGOING_STEPS" Caption="Ongoing" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TOTAL_DELAYED_STEPS" Caption="Delayed" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataProgressBarColumn FieldName="OVERALL_PROGRESS" Caption="Progress" SortIndex="0" SortOrder="Descending" Width="25%"></dx:GridViewDataProgressBarColumn>
                                    </Columns>
                                </dx:ASPxGridView>
                                <asp:SqlDataSource ID="sqlgvsec" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient.ProviderName %>'
                                    SelectCommand="SELECT A.OFFICE_NAME, (CASE WHEN B.OVERALL_PROGRESS IS NULL THEN 0 ELSE B.OVERALL_PROGRESS END) AS OVERALL_PROGRESS, (CASE WHEN B.TOTAL_PLANS IS NULL THEN 0 ELSE B.TOTAL_PLANS END) AS TOTAL_PLANS, (CASE WHEN B.TOTAL_STEPS IS NULL THEN 0 ELSE B.TOTAL_STEPS END) AS TOTAL_STEPS, (CASE WHEN B.TOTAL_COMPLETED_STEPS IS NULL THEN 0 ELSE B.TOTAL_COMPLETED_STEPS END) AS TOTAL_COMPLETED_STEPS, (CASE WHEN B.TOTAL_ONGOING_STEPS IS NULL THEN 0 ELSE B.TOTAL_ONGOING_STEPS END) AS TOTAL_ONGOING_STEPS, (CASE WHEN B.TOTAL_DELAYED_STEPS IS NULL THEN 0 ELSE B.TOTAL_DELAYED_STEPS END) AS TOTAL_DELAYED_STEPS FROM OFFICE_LOOKUP A LEFT OUTER JOIN (SELECT OFFICE_ID, ROUND(AVG(PERC_COMP), 2) AS OVERALL_PROGRESS, SUM(CASE WHEN BI_PARENT IS NULL THEN 1 ELSE 0 END) AS TOTAL_PLANS, SUM(CASE WHEN (BI_PARENT IS NOT NULL AND PERC_COMP IS NOT NULL) THEN 1 ELSE 0 END) AS TOTAL_STEPS, SUM(CASE WHEN PERC_COMP = '100' THEN 1 ELSE 0 END) AS TOTAL_COMPLETED_STEPS, SUM(CASE WHEN (PERC_COMP < '100' AND TRUNC(COMMITTED_TIMELINE) > SYSDATE) THEN 1 ELSE 0 END) AS TOTAL_ONGOING_STEPS, SUM(CASE WHEN (PERC_COMP < '100' AND TRUNC(COMMITTED_TIMELINE) < SYSDATE) THEN 1 ELSE 0 END) AS TOTAL_DELAYED_STEPS FROM STRAT_PLAN GROUP BY OFFICE_ID) B ON A.OFFICE_ID = B.OFFICE_ID WHERE A.CLUSTER_PARENT = '201905230004' ORDER BY A.OFFICE_NAME ASC"></asp:SqlDataSource>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                </TabPages>
            </dx:ASPxPageControl>
        </div>
    </div>
</asp:Content>
