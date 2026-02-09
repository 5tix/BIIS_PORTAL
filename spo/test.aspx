<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="test.aspx.cs" Inherits="BIIS_PORTAL.spo.test" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <dx:ASPxLabel runat="server" ID="tess"></dx:ASPxLabel>
            <dx:ASPxGridView runat="server" ID="spogv1" ClientInstanceName="spogv1" DataSourceID="sqlgv1" KeyFieldName="STRAT_ID">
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
                    <Table CssClass="noBorders"></Table>
                    <Footer CssClass="noBorders"></Footer>
                    <PagerBottomPanel CssClass="noBorders"></PagerBottomPanel>
                    <Header CssClass="noBorders"></Header>
                    <Row CssClass="noBorders"></Row>
                </Styles>
                <SettingsPager Mode="ShowAllRecords">
                    <PageSizeItemSettings ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <Settings ShowColumnHeaders="false" />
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
                    <dx:GridViewDataTextColumn FieldName="DOJ_PARENT" Caption="DOJ Strategy" GroupIndex="0" SortIndex="0" SortOrder="Ascending">
                        <EditFormSettings Visible="False" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DOJ_SUB_PARENT" Caption="DOJ Strategy" GroupIndex="1" SortIndex="1" SortOrder="Ascending">
                        <EditFormSettings Visible="False" />
                    </dx:GridViewDataTextColumn>

                    <dx:GridViewDataTextColumn FieldName="BI_PARENT" Caption="BI Plan" GroupIndex="2">
                        <EditFormSettings Visible="False" />
                    </dx:GridViewDataTextColumn>

                    <dx:GridViewDataTextColumn FieldName="STRAT_TEXT" Caption="BI Plan" SortIndex="2" SortOrder="Ascending"></dx:GridViewDataTextColumn>

                    <dx:GridViewDataTextColumn FieldName="PERC_COMP" Caption="Status"></dx:GridViewDataTextColumn>

                    <dx:GridViewDataTextColumn FieldName="JUSTIFICATION" Caption="Justification">
                        <DataItemTemplate>
                            <dx:ASPxHyperLink runat="server" ID="JUSTLINK" Target="_blank" Text='<%# Eval("JUSTIFICATION") %>' Cursor="pointer">
                            </dx:ASPxHyperLink>
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>

                    <dx:GridViewDataTextColumn FieldName="TARGET_RESULT" Caption="Target of the Action Step"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="OFFICE_RESPONSIBLE" Caption="Office/s Responsible"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="COMMITTED_TIMELINE" Caption="Committed Timeline"></dx:GridViewDataDateColumn>
                </Columns>
            </dx:ASPxGridView>
        </div>
          <asp:SqlDataSource ID="sqlgv1" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient.ProviderName %>'
        SelectCommand="SELECT A.STRAT_ID, B.STRAT_ID || ' ' || B.STRAT_NAME AS DOJ_PARENT, C.STRAT_PARENT || UPPER(C.STRAT_SEQ) || ' ' || C.STRAT_NAME AS DOJ_SUB_PARENT, D.STRAT_TEXT || ' - ' || E.OFFICE_NAME AS BI_PARENT, A.STRAT_TEXT, A.PERC_COMP, A.JUSTIFICATION, A.TARGET_RESULT, A.OFFICE_RESPONSIBLE, A.COMMITTED_TIMELINE FROM STRAT_PLAN A INNER JOIN DOJ_STRAT B ON A.DOJ_PARENT = B.STRAT_ID INNER JOIN DOJ_SUB_STRAT C ON A.DOJ_SUB_PARENT = C.STRAT_ID LEFT OUTER JOIN STRAT_PLAN D ON A.BI_PARENT = D.STRAT_ID INNER JOIN OFFICE_LOOKUP E ON A.OFFICE_ID = E.OFFICE_ID WHERE A.CLUSTER_ID = :CLUSTER_ID AND A.BI_PARENT IS NOT NULL">
        <SelectParameters>
            <asp:Parameter Name="CLUSTER_ID" Type="String" DefaultValue="201905230002"></asp:Parameter>
        </SelectParameters>
    </asp:SqlDataSource>
    </form>
</body>
</html>
