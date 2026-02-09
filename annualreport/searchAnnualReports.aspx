<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="searchAnnualReports.aspx.cs" Inherits="BIIS_PORTAL.annualreport.searchAnnualReports" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxCallback runat="server" ClientInstanceName="refreshGrid">
        <ClientSideEvents CallbackComplete="function(){ gvmain.Refresh(); }" />
    </dx:ASPxCallback>
    <br />
    <br />
    <div class="container">
        <div class="row">
            <div class="col s5">
                <dx:ASPxTextBox runat="server" ID="tbSearchParam" ClientInstanceName="tbSearchParam" Width="100%" NullText="&#xf002; Search using Applic, Reference, OPS, OR, Express, or Passport Number"></dx:ASPxTextBox>
            </div>
            <div class="col s1">
                <dx:ASPxButton runat="server" Text="&#xf002; Search" Height="58px" BackColor="#194569">
                    <ClientSideEvents Click="function(){ refreshGrid.PerformCallback(); }" />
                </dx:ASPxButton>
            </div>
            <div class="col s6">
            </div>
        </div>
    </div>
    <dx:ASPxGridView runat="server" ID="gvmain" DataSourceID="sqlmainlist" ClientInstanceName="gvmain" OnCustomColumnDisplayText="gvmain_CustomColumnDisplayText" KeyFieldName="ID" EnableRowsCache="true">
        <Paddings Padding="19" />
        <Images>
            <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
        </Images>
        <SettingsLoadingPanel ImagePosition="Top" Mode="ShowOnStatusBar" />
        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
        <SettingsBehavior AllowFocusedRow="true" EnableRowHotTrack="true" />
        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20" ShowEmptyDataRows="false"></SettingsPager>
        <SettingsSearchPanel CustomEditorID="txtSearch" />
        <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
         <SettingsDetail ShowDetailRow="true" ShowDetailButtons="true" AllowOnlyOneMasterRowExpanded="true" />
        <Styles>
            <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
            <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
            <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>

        </Styles>
        <Columns>
            <dx:GridViewDataTextColumn FieldName="LOCATION_NAME" Caption="OFFICE"></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLIC NO."></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="REF_NO" Caption="REF. NO."></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME"></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="GENDER" Caption="GENDER"></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="ICARD_NO" Caption="ICARD NO."></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="PASSPORT_NO" Caption="PASSPORT NO."></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="OPS_ID" Caption="OPS NO."></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="OPS_BY_USERNAME" Caption="ASSESSOR"></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="OR_ID" Caption="OR NO."></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="EOR_ID" Caption="EXPRESS NO."></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="OR_BY_FULLNAME" Caption="TELLER"></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="STATUS" Caption="STATUS"></dx:GridViewDataTextColumn>
        </Columns>
         <Templates>
            <DetailRow>
                                        <%-- detailrow --%>

                                        <dx:ASPxGridView runat="server" ID="detail_prof" Width="100%" KeyFieldName="APP_ID" DataSourceID="sql_detailrow_expr" ClientInstanceName="detail_prof" AutoGenerateColumns="False" OnBeforePerformDataSelect="detail_prof_BeforePerformDataSelect">

                                            <Images>
                                                <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                            </Images>
                                            <EditFormLayoutProperties>
                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                            </EditFormLayoutProperties>
                                            <SettingsLoadingPanel ImagePosition="Top" />
                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
                                            <Settings ColumnMinWidth="90" />

                                            <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                            <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager">
                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                            </SettingsPager>
                                            <SettingsSearchPanel CustomEditorID="txtSearch" />
                                            <Styles>
                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            </Styles>

                                            <Columns>
                                          
                                                <dx:GridViewDataTextColumn FieldName="ACT_TAKEN" Caption="ACTION TAKEN" VisibleIndex="8" ReadOnly="True" Visible="true"> </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="REMARKS" VisibleIndex="9" ReadOnly="True" Visible="true"> </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="CREATED" Caption="CREATED" VisibleIndex="10" ReadOnly="True" Visible="true"> </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="USER_FULLNAME" Caption="USER FULLNAME" VisibleIndex="10" ReadOnly="True" Visible="true"> </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataBinaryImageColumn FieldName="CAPTURED_IMAGE" Caption="CAPTURED IMAGE" PropertiesBinaryImage-ImageHeight="100px" PropertiesBinaryImage-ImageWidth="100px" VisibleIndex="11" ReadOnly="true"></dx:GridViewDataBinaryImageColumn>
                                            </Columns>
                                            <Settings ShowFooter="true" />
                                         

                                        </dx:ASPxGridView>
                                        <%-- detailrow SelectCommand="SELECT * FROM APP_ACTIONS WHERE APP_ID =  :APP_ID"
                                            SELECT APP_PROFILES.APP_ID, APP_PROFILES.PROFILE_ID_DS, APP_PROFILES.PASSPORT_NO, APP_PROFILES.LASTNAME, APP_PROFILES.FIRSTNAME, APP_PROFILES.MIDDLENAME, APP_PROFILES.DOB, APP_PROFILES.CITZ, APP_ACTIONS.ACT_TAKEN, APP_ACTIONS.REMARKS,  APP_ACTIONS.USER_FULLNAME, APP_ACTION_CAPTURE.CAPTURED_IMAGE FROM APP_PROFILES FULL OUTER JOIN APP_ACTION_CAPTURE ON APP_PROFILES.APP_ID = APP_ACTION_CAPTURE.APP_ID FULL OUTER JOIN APP_ACTIONS ON APP_PROFILES.APP_ID = APP_ACTIONS.APP_ID WHERE APP_ACTIONS.APP_ID = :APP_ID--%>
                                    </DetailRow>
                </Templates>
    </dx:ASPxGridView>
    <asp:SqlDataSource ID="sqlmainlist" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT DISTINCT A.ID, A.REF_NO, B.LAST_NAME || ' ' || B.FIRST_NAME || ' ' || B.MIDDLE_NAME AS FULLNAME, B.GENDER, A.ICARD_NO, D.PASSPORT_NO, A.OPS_ID, C.OPS_BY_FULLNAME AS OPS_BY_USERNAME, A.OR_ID, A.EOR_ID, C.OR_BY_FULLNAME, E.LOCATION_NAME, A.STATUS FROM APPS A INNER JOIN (SELECT DISTINCT(PROFILE_ID) AS REG_ID, LASTNAME AS LAST_NAME, FIRSTNAME AS FIRST_NAME, MIDDLENAME AS MIDDLE_NAME, DOB, (CASE WHEN SEX = 'M' THEN 'MALE' WHEN SEX = 'F' THEN 'FEMALE' END) AS GENDER FROM APP_PROFILES UNION ALL SELECT REG_ID, LAST_NAME, FIRST_NAME, MIDDLE_NAME, DOB, GENDER FROM ARIS_PROFILE) B ON A.PROFILE_ID = B.REG_ID INNER JOIN ARIS_DETAILS C ON A.ID = C.APP_ID INNER JOIN ARIS_PASSPORT_DETAILS D ON A.REGISTRATION_ID = D.REG_ID INNER JOIN BI_PORTAL.LOCATION E ON A.OFFLOC_ID = E.LOCATION_CODE WHERE :SEARCHPARAM IN (A.ID, A.REF_NO, A.ICARD_NO, D.PASSPORT_NO, A.OPS_ID, A.OR_ID, A.EOR_ID)">
        <SelectParameters>
            <asp:Parameter Name="SEARCHPARAM" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="sql_detailrow_expr" EnableCaching="true" CacheDuration="20" CacheExpirationPolicy="Sliding" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT APP_ACTIONS.ACT_TAKEN, APP_ACTIONS.REMARKS, APP_ACTIONS.CREATED, APP_ACTIONS.USER_FULLNAME, APP_ACTION_CAPTURE.CAPTURED_IMAGE 
  FROM APP_ACTIONS FULL OUTER JOIN APP_ACTION_CAPTURE ON APP_ACTIONS.ID = APP_ACTION_CAPTURE.APP_ACTION_ID 
  WHERE APP_ACTIONS.APP_ID = :APP_ID">
        <SelectParameters>
            <asp:Parameter Name="APP_ID" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
