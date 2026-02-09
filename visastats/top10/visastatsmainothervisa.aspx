<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="visastatsmainothervisa.aspx.cs" Inherits="BIIS_PORTAL.visastats.top10.visastatsmainothervisa" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="col s12 row">
        <dx:ASPxGridView runat="server" ID="gridmain" ClientInstanceName="gridmain" EnableRowsCache="true" DataSourceID="sqlmain">
            <Toolbars>
                <dx:GridViewToolbar ItemAlign="Left">
                    <Items>
                        <dx:GridViewToolbarItem BeginGroup="true">
                            <Template>
                                <div class="col s12 row">
                                    <div class="pull-left">
                                        <dx:ASPxButtonEdit runat="server" ID="tbToolbarSearch" ClientInstanceName="tbToolbarSearch" NullText="Search" Height="100%" Width="400px">
                                            <Buttons>
                                                <dx:SpinButtonExtended Image-IconID="find_find_16x16gray" />
                                            </Buttons>
                                        </dx:ASPxButtonEdit>
                                    </div>
                                </div>
                            </Template>
                        </dx:GridViewToolbarItem>
                    </Items>
                </dx:GridViewToolbar>
            </Toolbars>
            <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
            <Paddings Padding="19" />
            <SettingsEditing Mode="EditForm" EditFormColumnCount="3">
            </SettingsEditing>
            <EditFormLayoutProperties>
                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                <SettingsItemCaptions VerticalAlign="Middle" />
            </EditFormLayoutProperties>
            <SettingsLoadingPanel ImagePosition="Top" />
            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
            <SettingsBehavior AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" />

            <SettingsCommandButton>
                <EditButton Text="&#xf114;">
                    <Styles>
                        <Style ForeColor="Black" Font-Size="20px" Font-Names="FontAwesome"></Style>
                    </Styles>
                </EditButton>
            </SettingsCommandButton>
            <SettingsEditing EditFormColumnCount="1"></SettingsEditing>
            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10" ShowEmptyDataRows="true">
                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
            </SettingsPager>
            <SettingsSearchPanel Visible="true" />
            <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
            <Styles>
                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                <SearchPanel CssClass="col l4 s12"></SearchPanel>
            </Styles>
            <Columns>
                <dx:GridViewDataTextColumn FieldName="MORDATE" Caption="MORDATE(YEAR)"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="APPLIC_DESC" Caption="APPLIC DESCRIPTION"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="APPLIC_CODE" Caption="APPLIC CODE"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn FieldName="CTRY_NAME" Caption="COUNTRY"></dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn FieldName="VALID_UNTIL" Caption="VALID UNTIL"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="LOCATION_CODE" Caption="LOCATION_CODE"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="TOTAL_COUNT" Caption="COUNT"></dx:GridViewDataTextColumn>
            </Columns>
        </dx:ASPxGridView>
        <asp:SqlDataSource EnableCaching="true" ID="sqlmain" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VISASTATS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VISASTATS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT TO_CHAR(A.MORDATE,'YYYY') AS MORDATE, C.APPLIC_DESC, B.APPLIC_CODE, F.CTRY_NAME, TO_CHAR(G.VALIDUNTIL,'MM-YYYY') AS VALID_UNTIL, B.LOCATION_CODE, COUNT(0) AS TOTAL_COUNT FROM SUBPORT_ORMISC A,SUBPORT_APPLIC_MSTR B, APPLIC_TYPE C, SUBPORT_PROFILE_MSTR D, CITIZENSHIP F, SUBPORT_APPROVAL G WHERE A.APPLIC_ID = B.APPLIC_ID AND B.PROFILE_ID=D.PROFILE_ID AND A.APPLIC_ID=G.APPLIC_ID AND B.APPLIC_ID=G.APPLIC_ID AND B.APPLIC_CODE=C.APPLIC_CODE AND B.APPLIC_CODE NOT IN ('051','050','060','072','110') AND D.CTRY_CITZ=F.CTRY_CODE3 AND MORSTAT='RELEASED' AND ((TRUNC(G.VALIDUNTIL) >= TRUNC(SYSDATE)) OR (VALIDUNTIL IS NULL)) GROUP BY TO_CHAR(A.MORDATE,'YYYY'), C.APPLIC_DESC, F.CTRY_NAME, TO_CHAR(G.VALIDUNTIL,'MM-YYYY'), B.LOCATION_CODE, B.APPLIC_CODE"></asp:SqlDataSource>
    </div>
</asp:Content>
