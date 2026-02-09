<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="spo-viewer-cluster.aspx.cs" Inherits="BIIS_PORTAL.spo.spo_viewer_cluster" %>

<%@ Register Assembly="DevExpress.Web.Bootstrap.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.Bootstrap" TagPrefix="dx" %>

<%@ Register Assembly="DevExpress.Dashboard.v23.2.Web.WebForms, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.DashboardWeb" TagPrefix="dx" %>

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

        .dxgvGroupRow_Material td.dxgvIndentCell {
            background-color: #dfdfdf;
            border-bottom: 1px solid #dfdfdf !important;
        }
    </style>
    <script type="text/javascript">
        function openhyperlink(s, e, index) {
            window.open("attachments/" + s.GetText(), '_blank');
        }

        function tabchange(s, e) {

            var filteroffice = "";
            var filterstatus = "";
            var filterand = "";

            if (tccluster.GetActiveTab().name != "00") {
                filteroffice = "[OFFICE_ID] == " + tccluster.GetActiveTab().name;
            }

            if (tcstatus.GetActiveTab().name != "s01") {
                if (tcstatus.GetActiveTab().name == "s02") {
                    filterstatus = "[STEP_STATUS] == 'FINISHED'";
                } else if (tcstatus.GetActiveTab().name == "s03") {
                    filterstatus = "[STEP_STATUS] == 'ONGOING'";
                } else if (tcstatus.GetActiveTab().name == "s04") {
                    filterstatus = "[STEP_STATUS] == 'DELAYED'";
                }
            }

            if (filteroffice != "" && filterstatus != "") {
                filterand = " && ";
            }

            spogv1.ApplyFilter(filteroffice + filterand + filterstatus);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <br />
    <div style="padding-left: 20px;">
        <a href="#" onclick="window.close();" class="flow-text"><i class="fa fa-long-arrow-left"></i>Back</a>
    </div>
    <div style="padding: 30px 30px 30px 30px;">
        <dx:ASPxRoundPanel runat="server" ID="rpcontainer">
            <HeaderStyle Font-Size="X-Large" Font-Bold="true"/>
            <PanelCollection>
                <dx:PanelContent>
                    <br />
                    <div class="col s12">
                        <div class="row">
                            <div class="col s4">
                                <dx:ASPxTabControl runat="server" ID="tccluster" ClientInstanceName="tccluster" TabPosition="Left" Font-Size="Large" Font-Bold="true" Width="100%">
                                    <TabStyle HorizontalAlign="left"></TabStyle>
                                    <ClientSideEvents ActiveTabChanged="tabchange" />
                                    <Tabs>
                                    </Tabs>
                                </dx:ASPxTabControl>
                            </div>

                            <div class="col s8">
                                <dx:ASPxPageControl runat="server" Width="100%" Height="100%">
                                    <TabPages>
                                        <dx:TabPage Text="&#xf200;">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <dx:BootstrapPieChart ID="PieChartSeries" runat="server" DataSourceID="sqlbsc" TitleSettings-Text="Countries in the world by population (2017)" Type="Pie">
                                                        <SeriesCollection>
                                                            <dx:BootstrapPieChartSeries ArgumentField="OFFICE_NAME" ValueField="TOTAL_STEPS">
                                                                <Label Visible="true">
                                                                    <ArgumentFormat Type="Percent" />
                                                                </Label>
                                                            </dx:BootstrapPieChartSeries>
                                                        </SeriesCollection>
                                                    </dx:BootstrapPieChart>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:TabPage>
                                        <dx:TabPage Text="&#xf080;">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <dx:BootstrapChart ID="BootstrapChart1" runat="server" DataSourceID="sqlbsc" CustomPalette="#10c469, #f9c851, #ff5b5b" Height="400px" SettingsLegend-Position="Outside" Rotated="true" ArgumentAxis-Inverted="true">
                                                        <SettingsCommonSeries ArgumentField="OFFICE_NAME">
                                                            <Label Visible="true" />
                                                        </SettingsCommonSeries>
                                                        <SeriesCollection>
                                                            <dx:BootstrapChartBarSeries ValueField="TOTAL_COMPLETED_STEPS" Name="FINISHED" />
                                                            <dx:BootstrapChartBarSeries ValueField="TOTAL_ONGOING_STEPS" Name="ONGOING" />
                                                            <dx:BootstrapChartBarSeries ValueField="TOTAL_DELAYED_STEPS" Name="DELAYED" />
                                                        </SeriesCollection>
                                                    </dx:BootstrapChart>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:TabPage>
                                    </TabPages>
                                </dx:ASPxPageControl>
                            </div>
                        </div>

                        <br />
                        <br />


                        <div class="row">
                            <div class="col s12">
                                <dx:ASPxTabControl runat="server" ID="tcstatus" ClientInstanceName="tcstatus" Font-Size="Large" Font-Bold="true" Width="100%">
                                    <ClientSideEvents ActiveTabChanged="tabchange" />
                                    <Tabs>
                                        <dx:Tab Name="s01" Text="&#xf056; All"></dx:Tab>
                                        <dx:Tab Name="s02" Text="&#xf05d; Completed">
                                            <TabStyle ForeColor="#019801"></TabStyle>
                                        </dx:Tab>
                                        <dx:Tab Name="s03" Text="&#xf10c; Ongoing">
                                            <TabStyle ForeColor="#757575"></TabStyle>
                                        </dx:Tab>
                                        <dx:Tab Name="s04" Text="&#xf05c; Delayed">
                                            <TabStyle ForeColor="#CC0000"></TabStyle>
                                        </dx:Tab>
                                    </Tabs>
                                </dx:ASPxTabControl>

                                <dx:ASPxGridView Styles-GroupRow-BackColor="White" runat="server" ID="spogv1" ClientInstanceName="spogv1" DataSourceID="sqlgv1" KeyFieldName="STRAT_ID" OnCustomColumnDisplayText="spogv_CustomColumnDisplayText" OnHtmlRowPrepared="spogv1_HtmlRowPrepared" OnHtmlDataCellPrepared="spogv1_HtmlDataCellPrepared">
                                    <ClientSideEvents Init="tabchange" />
                                    <Images>
                                        <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                    </Images>
                                    <EditFormLayoutProperties>
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                        <SettingsItemCaptions VerticalAlign="Middle" />
                                    </EditFormLayoutProperties>
                                    <SettingsLoadingPanel ImagePosition="Top" />
                                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                    <SettingsBehavior AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" EnableRowHotTrack="true" AutoExpandAllGroups="true" />
                                    <SettingsCommandButton>
                                        <CancelButton Text=" Cancel">
                                            <Styles>
                                                <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                            </Styles>
                                        </CancelButton>
                                        <DeleteButton Text="&#xf056;">
                                            <Styles>
                                                <Style CssClass="red-text" Font-Size="Large"></Style>
                                            </Styles>
                                        </DeleteButton>
                                        <EditButton Text="&#xf044;">
                                            <Styles>
                                                <Style Font-Size="Large"></Style>
                                            </Styles>
                                        </EditButton>
                                        <NewButton Text=" ">
                                            <Styles>
                                                <Style CssClass="fa fa-2x fa-plus-square"></Style>
                                            </Styles>
                                        </NewButton>
                                        <UpdateButton Text=" Save">
                                            <Styles>
                                                <Style CssClass="fa fa-save pull-right"></Style>
                                            </Styles>
                                        </UpdateButton>
                                    </SettingsCommandButton>
                                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20">
                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <SettingsPopup>
                                        <HeaderFilter Height="350" Width="250" />
                                    </SettingsPopup>
                                    <SettingsSearchPanel CustomEditorID="txtSearch1" />
                                    <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                                    <Styles>
                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        <GroupRow CssClass="lighten-3 black-text" Font-Bold="true"></GroupRow>
                                    </Styles>
                                    <SettingsPager Mode="ShowAllRecords">
                                        <PageSizeItemSettings ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <Settings GroupFormat="{1}" ShowColumnHeaders="true" />
                                    <Toolbars>
                                        <dx:GridViewToolbar   Visible="true">
                                            <Items>
                                                <dx:GridViewToolbarItem>
                                                    <Template>
                                                        <dx:ASPxButtonEdit ID="txtSearch1" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..." Height="68px"></dx:ASPxButtonEdit>
                                                    </Template>
                                                </dx:GridViewToolbarItem>
                                                <dx:GridViewToolbarItem Command="FullExpand" BeginGroup="true" DisplayMode="Image" />
                                                <dx:GridViewToolbarItem Command="FullCollapse" DisplayMode="Image" />
                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                            </Items>
                                        </dx:GridViewToolbar>
                                    </Toolbars>
                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="DOJ_PARENT" Caption="DOJ Strategy" GroupIndex="0" SortIndex="0" SortOrder="Ascending"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="DOJ_SUB_PARENT" Caption="DOJ Strategy" GroupIndex="1" SortIndex="1" SortOrder="Ascending"></dx:GridViewDataTextColumn>

                                        <dx:GridViewDataTextColumn FieldName="BI_PARENT" Caption="BI Plan" Settings-AllowCellMerge="True" SortIndex="2" SortOrder="Ascending"></dx:GridViewDataTextColumn>

                                        <dx:GridViewDataTextColumn FieldName="STRAT_TEXT" Caption="Action Step" SortIndex="2" SortOrder="Ascending"></dx:GridViewDataTextColumn>

                                        <dx:GridViewDataTextColumn FieldName="PERC_COMP" Caption="Status"></dx:GridViewDataTextColumn>

                                         <dx:GridViewDataTextColumn FieldName="JUSTIFICATION_OF" Caption="Justification"></dx:GridViewDataTextColumn>

                                        <dx:GridViewDataTextColumn FieldName="JUSTIFICATION" Caption="Attached File">
                                            <DataItemTemplate>
                                                <dx:ASPxHyperLink runat="server" ID="JUSTLINK" Target="_blank" Text='<%# Eval("JUSTIFICATION") %>' Cursor="pointer" OnInit="JUSTLINK_Init">
                                                </dx:ASPxHyperLink>
                                            </DataItemTemplate>
                                        </dx:GridViewDataTextColumn>

                                        <dx:GridViewDataTextColumn FieldName="TARGET_RESULT" Caption="Target of the Action Step"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="OFFICE_RESPONSIBLE" Caption="Office/s Responsible"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataDateColumn FieldName="COMMITTED_TIMELINE" Caption="Committed Timeline" Settings-AllowHeaderFilter="True"></dx:GridViewDataDateColumn>
                                    </Columns>
                                </dx:ASPxGridView>
                            </div>
                        </div>
                    </div>
                </dx:PanelContent>
            </PanelCollection>
        </dx:ASPxRoundPanel>
    </div>


    <dx:ASPxCallback runat="server" ID="cbmain" ClientInstanceName="cbmain">
        <ClientSideEvents CallbackComplete="function(){ spogv1.Refresh(); spogv2.Refresh(); spogv3.Refresh(); spogv4.Refresh(); }" />
    </dx:ASPxCallback>

    <asp:SqlDataSource ID="sqlgv1" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient.ProviderName %>'
        SelectCommand="SELECT A.STRAT_ID, B.STRAT_ID || ' ' || B.STRAT_NAME AS DOJ_PARENT, C.STRAT_PARENT || UPPER(C.STRAT_SEQ) || ' ' || C.STRAT_NAME AS DOJ_SUB_PARENT, D.STRAT_TEXT || ' - ' || E.OFFICE_NAME AS BI_PARENT, A.STRAT_TEXT, (CASE WHEN A.PERC_COMP = 100 THEN 'FINISHED' WHEN A.PERC_COMP < 100 AND A.COMMITTED_TIMELINE > SYSDATE THEN 'ONGOING' WHEN A.PERC_COMP < 100 AND A.COMMITTED_TIMELINE < SYSDATE THEN 'DELAYED'END) AS STEP_STATUS, A.PERC_COMP, A.JUSTIFICATION, A.JUSTIFICATION_OF, A.TARGET_RESULT, A.OFFICE_RESPONSIBLE, A.COMMITTED_TIMELINE, A.OFFICE_ID FROM STRAT_PLAN A INNER JOIN DOJ_STRAT B ON A.DOJ_PARENT = B.STRAT_ID INNER JOIN DOJ_SUB_STRAT C ON A.DOJ_SUB_PARENT = C.STRAT_ID LEFT OUTER JOIN STRAT_PLAN D ON A.BI_PARENT = D.STRAT_ID INNER JOIN OFFICE_LOOKUP E ON A.OFFICE_ID = E.OFFICE_ID WHERE A.CLUSTER_ID = :CLUSTER_ID AND A.BI_PARENT IS NOT NULL">
        <SelectParameters>
            <asp:Parameter Name="CLUSTER_ID" Type="String"></asp:Parameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="sqlbsc" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient.ProviderName %>'
        SelectCommand="SELECT A.OFFICE_NAME, (CASE WHEN B.OVERALL_PROGRESS IS NULL THEN 0 ELSE B.OVERALL_PROGRESS END) AS OVERALL_PROGRESS, (CASE WHEN B.TOTAL_PLANS IS NULL THEN 0 ELSE B.TOTAL_PLANS END) AS TOTAL_PLANS, (CASE WHEN B.TOTAL_STEPS IS NULL THEN 0 ELSE B.TOTAL_STEPS END) AS TOTAL_STEPS, (CASE WHEN B.TOTAL_COMPLETED_STEPS IS NULL THEN 0 ELSE B.TOTAL_COMPLETED_STEPS END) AS TOTAL_COMPLETED_STEPS, (CASE WHEN B.TOTAL_ONGOING_STEPS IS NULL THEN 0 ELSE B.TOTAL_ONGOING_STEPS END) AS TOTAL_ONGOING_STEPS, (CASE WHEN B.TOTAL_DELAYED_STEPS IS NULL THEN 0 ELSE B.TOTAL_DELAYED_STEPS END) AS TOTAL_DELAYED_STEPS FROM OFFICE_LOOKUP A LEFT OUTER JOIN (SELECT OFFICE_ID, ROUND((AVG(PERC_COMP) * 100), 2) AS OVERALL_PROGRESS, SUM(CASE WHEN BI_PARENT IS NULL THEN 1 ELSE 0 END) AS TOTAL_PLANS, SUM(CASE WHEN (BI_PARENT IS NOT NULL AND PERC_COMP IS NOT NULL) THEN 1 ELSE 0 END) AS TOTAL_STEPS, SUM(CASE WHEN PERC_COMP = '1' THEN 1 ELSE 0 END) AS TOTAL_COMPLETED_STEPS, SUM(CASE WHEN (PERC_COMP = '0' AND TRUNC(COMMITTED_TIMELINE) > SYSDATE) THEN 1 ELSE 0 END) AS TOTAL_ONGOING_STEPS, SUM(CASE WHEN (PERC_COMP = '0' AND TRUNC(COMMITTED_TIMELINE) < SYSDATE) THEN 1 ELSE 0 END) AS TOTAL_DELAYED_STEPS FROM STRAT_PLAN GROUP BY OFFICE_ID) B ON A.OFFICE_ID = B.OFFICE_ID WHERE A.CLUSTER_PARENT = :CLUSTER_PARENT">
        <SelectParameters>
            <asp:Parameter Name="CLUSTER_PARENT" Type="String"></asp:Parameter>
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
