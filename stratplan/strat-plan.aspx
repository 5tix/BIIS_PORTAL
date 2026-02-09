<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="strat-plan.aspx.cs" Inherits="BIIS_PORTAL.stratplan.strat_plan" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style type="text/css">
        /*hide stop nav*/
         #ctl00_navTop {
            display: none;
        }
        /*change wallpaper*/
        body {
            display: flex;
            min-height: 100vh;
            flex-direction: column;
            background-color: #fcfcfc;
            background-image: url(../assets/images/stratplan.png);
            background-repeat: no-repeat;
            background-attachment: fixed;
        }
        /*remove dots*/
        td, th {
            border-radius: 0px;
        }
        /*remove table border*/
        .dxgvTable_MaterialCompact {
            border-width: 0px;
        }
        /*edit cell border*/
        .dxgvEditFormDisplayRow_MaterialCompact td.dxgv, .dxgvDetailCell_MaterialCompact td.dxgv, .dxgvDataRow_MaterialCompact td.dxgv, .dxgvDetailRow_MaterialCompact.dxgvADR td.dxgvAIC {
            border-right: 1px solid #ffbc00;
            border-bottom: 1px solid #ffbc00 !important;
            background-color: rgba(0, 0, 0, 0.5);
            font-family: TisaSans !important;
        }
        .dxgvEditFormDisplayRow_MaterialCompact:last-child td.dxgv, .dxgvDetailCell_MaterialCompact:last-child td.dxgv, .dxgvDataRow_MaterialCompact:last-child td.dxgv, .dxgvDetailRow_MaterialCompact.dxgvADR:last-child td.dxgvAIC {
            border-bottom: 1px solid #ffbc00 !important;
        }
        /*remove group block*/
        .dxgvGroupRow_MaterialCompact td.dxgvIndentCell {
            background-color: rgba(0, 0, 0, 0.5);
            border-bottom: 1px solid #DFDFDF !important;
        }
        /*add indent cell border*/
        .dxgvDataRow_MaterialCompact td.dxgvIndentCell {
            background-color: rgba(0, 0, 0, 0.5);
            border-bottom: 0px solid #DFDFDF !important;
            border-right: 0px solid #DFDFDF !important;
        }
        /*add group row bg color*/
        .dxgvGroupRow_MaterialCompact td.dxgv, .dxgvFocusedGroupRow_MaterialCompact td.dxgv, .dxgvBatchEditChangesPreviewGroupRow_MaterialCompact td.dxgv {
            border: 0 none;
            vertical-align: middle;
            border-bottom: 0px solid #DFDFDF !important;
            padding: 30px 10px 30px;
            background-color: rgba(0, 0, 0, 0.5);
        }
        /*change footer style*/
        .page-footer .footer-copyright {
            color: #ffffff !important;
            background-color: rgba(0, 0, 0, 0.5);
        }
        /*change selected tab size*/
        .dxtcLite_MaterialCompact.dxtc-top > .dxtc-stripContainer .dxtc-activeTab {
            border-bottom: 10px solid #ffbc00;
        }
        /*change table header style*/
        .dxgvHeader_MaterialCompact {
            border: 0px solid #DFDFDF;
            border-bottom: 1px solid #ffbc00 !important;
            background-color:  rgba(0, 0, 0, 0.5);;
            color: #ffffff;
        }
        /*change all fonts to oswald*/
        * {
            font-family: Oswald, FontAwesome !important;
        }
    </style>
    <script>
        function tabchange(s, e) {
            var filterstatus = "";
            if (tcstatus.GetActiveTab().name != "s01") {
                if (tcstatus.GetActiveTab().name == "s02") {
                    filterstatus = "[STATUS_NAME] == 'COMPLETE'";
                } else if (tcstatus.GetActiveTab().name == "s03") {
                    filterstatus = "[STATUS_NAME] == 'ONGOING'";
                } else if (tcstatus.GetActiveTab().name == "s04") {
                    filterstatus = "[STATUS_NAME] == 'DELAYED'";
                } else if (tcstatus.GetActiveTab().name == "s05") {
                    filterstatus = "[STATUS_NAME] == 'FOR IMPLEM'";
                } else if (tcstatus.GetActiveTab().name == "s06") {
                    filterstatus = "[STATUS_NAME] == 'CANCELLED'";
                }
            }
            gvstratplan.ApplyFilter(filterstatus);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <br />
            <br />
            <dx:ASPxLabel runat="server" ID="clusterlabel" ClientInstanceName="clusterlabel" Font-Size="50px" Font-Bold="true" ForeColor="#ffbc00"></dx:ASPxLabel>
        </div>
        <div class="col s12">
            <dx:ASPxLabel runat="server" ID="sectionlabel" ClientInstanceName="sectionlabel" Font-Size="40px" Font-Bold="true" ForeColor="#ffffff"></dx:ASPxLabel>
            <br />
            <br />
            <br />
            <br />
            <br />
            <br />
        </div>
    </div>
    <div class="row">
    </div>
    <div class="row">
        <div class="col s12">
            <%--TAB CONTROL--%>
            <dx:ASPxTabControl runat="server" ID="tcstatus" ClientInstanceName="tcstatus" Font-Size="X-Large" TabStyle-Font-Bold="false" Width="100%">
                <ClientSideEvents ActiveTabChanged="tabchange" />
                <Tabs>
                    <dx:Tab Name="s01" Text="All">
                        <TabStyle ForeColor="#ffffff"></TabStyle>
                    </dx:Tab>
                    <dx:Tab Name="s02" Text="Accomplished">
                        <TabStyle ForeColor="#019801"></TabStyle>
                    </dx:Tab>
                    <dx:Tab Name="s03" Text="Ongoing">
                        <TabStyle ForeColor="#F9C851"></TabStyle>
                    </dx:Tab>
                    <dx:Tab Name="s04" Text="Delayed">
                        <TabStyle ForeColor="#CC0000"></TabStyle>
                    </dx:Tab>
                    <dx:Tab Name="s05" Text="For Implementation">
                        <TabStyle ForeColor="#ffffff"></TabStyle>
                    </dx:Tab>
                    <dx:Tab Name="s06" Text="Cancelled">
                        <TabStyle ForeColor="#aaaaaa"></TabStyle>
                    </dx:Tab>
                </Tabs>
            </dx:ASPxTabControl>
            <%--GRID VIEW--%>
            <dx:ASPxGridView Styles-Header-Font-Size="X-Large" runat="server" ID="gvstratplan" ClientInstanceName="gvstratplan" DataSourceID="sqlstratplan" KeyFieldName="STRAT_ID" Styles-GroupRow-BackColor="White" OnHtmlDataCellPrepared="gvstratplan_HtmlDataCellPrepared">
                <ClientSideEvents Init="tabchange" />
                <Images>
                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <SettingsLoadingPanel ImagePosition="Top" />
                <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                <SettingsBehavior AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" EnableRowHotTrack="false" AutoExpandAllGroups="true" />
                <SettingsSearchPanel CustomEditorID="txtSearch1" />
                <Styles>
                    <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderWidth="0px"></Header>
                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                    <GroupRow Font-Size="XX-Large" Font-Bold="true" ForeColor="#ffbc00" BackColor="Transparent"></GroupRow>
                    <Row Font-Size="X-Large" Font-Bold="true" Font-Italic="true" ForeColor="White"></Row>
                    <Cell HorizontalAlign="Justify" VerticalAlign="Top" Paddings-PaddingBottom="20px"></Cell>
                </Styles>
                <SettingsPager Mode="ShowAllRecords">
                    <PageSizeItemSettings ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <Settings GroupFormat="{1}" ShowColumnHeaders="true" />
                <%-- <Toolbars>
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
                </Toolbars>--%>
                <Columns>
                    <dx:GridViewDataTextColumn FieldName="SI1" Visible="false" SortIndex="0" SortOrder="Ascending"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="STRAT_ID" Visible="false" SortIndex="1" SortOrder="Ascending"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="STRAT_PLAN" Caption="DOJ STRATEGY" GroupIndex="0"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="STRAT_SUB" Caption="SUB" GroupIndex="0"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="BI_PARENT" Caption="BI PLAN" Settings-AllowCellMerge="True">
                        <CellStyle Font-Bold="true" Font-Italic="false"></CellStyle>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="ACTION_STEP" Caption="ACTION STEP"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="TARGET_RESULT" Caption="TARGET RESULT"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="OFFICE_RESPONSIBLE" Caption="OFFICE/S RESPONSIBLE"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="DEADLINE" Caption="COMMITTED TIMELINE"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="PERC_COMP" Caption="STATUS" CellStyle-HorizontalAlign="Center" CellStyle-Font-Italic="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="REMARKS"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="OFFICE_ID" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="STATUS_2" Visible="false"></dx:GridViewDataTextColumn>
                </Columns>
            </dx:ASPxGridView>
        </div>
    </div>

    <br />
    <br />
    <br />
    <br />
    <br />
    <br />
    <br />
    <br />

    <%--DATA SOURCES--%>
    <asp:SqlDataSource ID="sqlstratplan" runat="server" ConnectionString='<%$ ConnectionStrings:BI_STRATPLAN %>' ProviderName='<%$ ConnectionStrings:BI_STRATPLAN.ProviderName %>'
        SelectCommand="SELECT (CASE WHEN (A.PERC_COMP = 100 AND STATUS_2 != 2) THEN 'COMPLETE' WHEN (A.PERC_COMP < 100 AND TRUNC(A.DEADLINE) > TRUNC(SYSDATE) AND A.STATUS_2 = 1) THEN 'FOR IMPLEM' WHEN (PERC_COMP < 100 AND TRUNC(DEADLINE) > TRUNC(SYSDATE) AND STATUS_2 = 0) THEN 'ONGOING' WHEN (PERC_COMP < 100 AND TRUNC(DEADLINE) < TRUNC(SYSDATE) AND STATUS_2 != 2) THEN 'DELAYED' WHEN (STATUS_2 = 2) THEN 'CANCELLED' END) AS STATUS_NAME, A.STRAT_ID, B.STRAT_ID AS SI1, C.STRAT_ID || ' ' || C.STRAT_NAME AS STRAT_PLAN, D.STRAT_ID AS STRAT_SUB_ID, D.STRAT_PARENT || D.STRAT_SEQ || ' ' ||  D.STRAT_NAME AS STRAT_SUB, B.BI_PLAN AS BI_PARENT, A.ACTION_STEP, A.TARGET_RESULT, A.OFFICE_RESPONSIBLE, A.DEADLINE, A.PERC_COMP, A.STATUS_2, A.REMARKS, A.FILE_ATTACHMENT, A.OFFICE_ID FROM ACTION_STEPS A INNER JOIN BI_PLAN B ON A.BI_PARENT = B.STRAT_ID INNER JOIN SECTION_LKP E ON A.OFFICE_ID = E.SECTION_ID INNER JOIN DOJ_STRAT_LKP C ON B.STRAT_PARENT = C.STRAT_ID INNER JOIN DOJ_STRAT_SUB_LKP D ON B.STRAT_PARENT_SUB = D.STRAT_ID WHERE A.OFFICE_ID = :OFFICE_ID AND TRUNC(DEADLINE, 'YEAR') = TRUNC(TO_DATE(:STRAT_YEAR, 'MM-dd-yyyy'), 'YEAR')">
        <SelectParameters>
            <asp:Parameter Name="OFFICE_ID" Type="String"></asp:Parameter>
            <asp:SessionParameter Name="STRAT_YEAR" Type="String" SessionField="STRATYEAR" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
