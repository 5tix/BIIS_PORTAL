<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="visastatsmain.aspx.cs" Inherits="BIIS_PORTAL.visastats.visastatsmain" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="col s12 row">
        <dx:ASPxPageControl runat="server" Width="100%">
            <TabPages>
                <dx:TabPage Text="LIST OF POSITIONS (WITH ADDRESS, PETITIONER)">
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:ASPxGridView runat="server" ID="gridmainpetitioner" ClientInstanceName="gridmainpetitioner" EnableRowsCache="true" DataSourceID="sqlmainpetitioner">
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
                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20" ShowEmptyDataRows="true">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsSearchPanel Visible="true" />
                                <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                </Styles>
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="PET_NAME" Caption="PETITIONER"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="PET_ADDRESS" Caption="ADDRESS"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="POSITION" Caption="POSITION"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="CITIZENSHIP" Caption="CITIZENSHIP">
                                        <Settings AllowHeaderFilter="True" />
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="TOTAL_COUNT" Caption="COUNT"></dx:GridViewDataTextColumn>
                                </Columns>
                            </dx:ASPxGridView>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:TabPage>
                <dx:TabPage Text="LIST OF POSITIONS (PER COMPANY)">
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:ASPxPageControl runat="server" Width="100%">
                                <TabPages>
                                    <dx:TabPage Text="S.W.P.">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <dx:ASPxGridView runat="server" ID="gridmainpositionswp" ClientInstanceName="gridmainpositionswp" EnableRowsCache="true" DataSourceID="sqlmainpositionswp">
                                                    <Toolbars>
                                                        <dx:GridViewToolbar ItemAlign="Left">
                                                            <Items>
                                                                <dx:GridViewToolbarItem BeginGroup="true">
                                                                    <Template>
                                                                        <div class="col s12 row">
                                                                            <div class="pull-left">
                                                                                <dx:ASPxButtonEdit runat="server" ID="tbToolbarSearch1" ClientInstanceName="tbToolbarSearch1" NullText="Search" Height="100%" Width="400px">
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
                                                    <SettingsSearchPanel CustomEditorID="tbToolbarSearch1" />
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
                                                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20" ShowEmptyDataRows="true">
                                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                    </SettingsPager>
                                                    <SettingsSearchPanel Visible="true" />
                                                    <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                                                    <Styles>
                                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                        <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                    </Styles>
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn FieldName="PET_NAME" Caption="PETITIONER"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="POSITION" Caption="POSITION"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="CITIZENSHIP" Caption="CITIZENSHIP">
                                                            <Settings AllowHeaderFilter="True" />
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="TOTAL_COUNT" Caption="COUNT"></dx:GridViewDataTextColumn>
                                                    </Columns>
                                                </dx:ASPxGridView>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>
                                    <dx:TabPage Text="P.W.P.">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <dx:ASPxGridView runat="server" ID="gridmainpositionpwp" ClientInstanceName="gridmainpositionpwp" EnableRowsCache="true" DataSourceID="sqlmainpositionpwp">
                                                    <Toolbars>
                                                        <dx:GridViewToolbar ItemAlign="Left">
                                                            <Items>
                                                                <dx:GridViewToolbarItem BeginGroup="true">
                                                                    <Template>
                                                                        <div class="col s12 row">
                                                                            <div class="pull-left">
                                                                                <dx:ASPxButtonEdit runat="server" ID="tbToolbarSearch2" ClientInstanceName="tbToolbarSearch2" NullText="Search" Height="100%" Width="400px">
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
                                                    <SettingsSearchPanel CustomEditorID="tbToolbarSearch2" />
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
                                                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20" ShowEmptyDataRows="true">
                                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                    </SettingsPager>
                                                    <SettingsSearchPanel Visible="true" />
                                                    <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                                                    <Styles>
                                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                        <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                    </Styles>
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn FieldName="PET_NAME" Caption="PETITIONER"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="POSITION" Caption="POSITION"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="CITIZENSHIP" Caption="CITIZENSHIP">
                                                            <Settings AllowHeaderFilter="True" />
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="TOTAL_COUNT" Caption="COUNT"></dx:GridViewDataTextColumn>
                                                    </Columns>
                                                </dx:ASPxGridView>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>
                                    <dx:TabPage Text="OTHER VISAS">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <dx:ASPxGridView runat="server" ID="gridmainpositionother" ClientInstanceName="gridmainpositionother" EnableRowsCache="true" DataSourceID="sqlmainpositionother">
                                                    <Toolbars>
                                                        <dx:GridViewToolbar ItemAlign="Left">
                                                            <Items>
                                                                <dx:GridViewToolbarItem BeginGroup="true">
                                                                    <Template>
                                                                        <div class="col s12 row">
                                                                            <div class="pull-left">
                                                                                <dx:ASPxButtonEdit runat="server" ID="tbToolbarSearch3" ClientInstanceName="tbToolbarSearch3" NullText="Search" Height="100%" Width="400px">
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
                                                    <SettingsSearchPanel CustomEditorID="tbToolbarSearch3" />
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
                                                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20" ShowEmptyDataRows="true">
                                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                    </SettingsPager>
                                                    <SettingsSearchPanel Visible="true" />
                                                    <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                                                    <Styles>
                                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                        <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                    </Styles>
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn FieldName="PET_NAME" Caption="PETITIONER"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="POSITION" Caption="POSITION"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="CITIZENSHIP" Caption="CITIZENSHIP">
                                                            <Settings AllowHeaderFilter="True" />
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="TOTAL_COUNT" Caption="COUNT"></dx:GridViewDataTextColumn>
                                                    </Columns>
                                                </dx:ASPxGridView>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>
                                </TabPages>
                            </dx:ASPxPageControl>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:TabPage>
            </TabPages>
        </dx:ASPxPageControl>
    </div>
    <asp:SqlDataSource EnableCaching="true" ID="sqlmainpetitioner" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VISASTATS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VISASTATS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT E.PET_NAME, E.PET_ADDRESS, E.POSITION, D.CTRY_CITZ AS CITIZENSHIP, COUNT(1) AS TOTAL_COUNT FROM SUBPORT_APPLIC_MSTR B , CITIZENSHIP C, SUBPORT_PROFILE_MSTR D, SUBPORT_PETITIONER E, SUBPORT_APPROVAL G, APPLIC_TYPE H WHERE C.CTRY_CODE3=D.CTRY_CITZ AND B.APPLIC_CODE=H.APPLIC_CODE AND B.APPLIC_CODE NOT IN ('110') AND D.CTRY_CITZ NOT IN ('PH','PHL') AND B.PROFILE_ID=D.PROFILE_ID AND B.APPLIC_ID=E.APPLIC_ID AND B.APPLIC_ID=G.APPLIC_ID AND ((TRUNC(G.VALIDUNTIL) >= TRUNC(SYSDATE)) OR (VALIDUNTIL IS NULL)) GROUP BY E.PET_NAME, E.POSITION, D.CTRY_CITZ, C.CTRY_NAME , E.PET_ADDRESS ORDER BY E.PET_NAME"></asp:SqlDataSource>
    <asp:SqlDataSource EnableCaching="true" ID="sqlmainpositionswp" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VISASTATS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VISASTATS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT E.PET_NAME, E.POSITION, D.CTRY_CITZ AS CITIZENSHIP, COUNT(1) AS TOTAL_COUNT FROM SUBPORT_APPLIC_MSTR B , CITIZENSHIP C, SUBPORT_PROFILE_MSTR D, SUBPORT_PETITIONER E, SUBPORT_APPROVAL G, APPLIC_TYPE H WHERE C.CTRY_CODE3=D.CTRY_CITZ AND B.APPLIC_CODE=H.APPLIC_CODE AND B.APPLIC_CODE IN ('051','050','060') AND D.CTRY_CITZ NOT IN ('PH','PHL') AND B.PROFILE_ID=D.PROFILE_ID AND B.APPLIC_ID=E.APPLIC_ID AND B.APPLIC_ID=G.APPLIC_ID AND ((TRUNC(G.VALIDUNTIL) >= TRUNC(SYSDATE)) OR (VALIDUNTIL IS NULL)) GROUP BY E.PET_NAME, E.POSITION, D.CTRY_CITZ, C.CTRY_NAME ORDER BY PET_NAME, E.POSITION"></asp:SqlDataSource>
    <asp:SqlDataSource EnableCaching="true" ID="sqlmainpositionpwp" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VISASTATS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VISASTATS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT E.PET_NAME, E.POSITION, D.CTRY_CITZ AS CITIZENSHIP, COUNT(1) AS TOTAL_COUNT FROM SUBPORT_APPLIC_MSTR B , CITIZENSHIP C, SUBPORT_PROFILE_MSTR D, SUBPORT_PETITIONER E, SUBPORT_APPROVAL G, APPLIC_TYPE H WHERE C.CTRY_CODE3=D.CTRY_CITZ AND B.APPLIC_CODE=H.APPLIC_CODE AND B.APPLIC_CODE IN ('072') AND D.CTRY_CITZ NOT IN ('PH','PHL') AND B.PROFILE_ID=D.PROFILE_ID  AND B.APPLIC_ID=E.APPLIC_ID  AND B.APPLIC_ID=G.APPLIC_ID  AND ((TRUNC(G.VALIDUNTIL) >= TRUNC(SYSDATE)) OR (VALIDUNTIL IS NULL)) GROUP BY E.PET_NAME, E.POSITION, D.CTRY_CITZ, C.CTRY_NAME ORDER BY PET_NAME, E.POSITION"></asp:SqlDataSource>
    <asp:SqlDataSource EnableCaching="true" ID="sqlmainpositionother" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VISASTATS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VISASTATS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT E.PET_NAME, E.POSITION, D.CTRY_CITZ AS CITIZENSHIP, COUNT(1) AS TOTAL_COUNT FROM SUBPORT_APPLIC_MSTR B , CITIZENSHIP C, SUBPORT_PROFILE_MSTR D, SUBPORT_PETITIONER E, SUBPORT_APPROVAL G, APPLIC_TYPE H WHERE C.CTRY_CODE3=D.CTRY_CITZ AND B.APPLIC_CODE=H.APPLIC_CODE AND B.APPLIC_CODE NOT IN ('051','050','060','072','110') AND D.CTRY_CITZ NOT IN ('PH','PHL') AND B.PROFILE_ID=D.PROFILE_ID AND B.APPLIC_ID=E.APPLIC_ID AND B.APPLIC_ID=G.APPLIC_ID AND ((TRUNC(G.VALIDUNTIL) >= TRUNC(SYSDATE)) OR (VALIDUNTIL IS NULL)) GROUP BY E.PET_NAME, E.POSITION, D.CTRY_CITZ, C.CTRY_NAME ORDER BY PET_NAME, E.POSITION"></asp:SqlDataSource>
</asp:Content>
