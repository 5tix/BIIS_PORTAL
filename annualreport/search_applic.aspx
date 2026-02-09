<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="search_applic.aspx.cs" Inherits="BIIS_PORTAL.annualreport.search_applic" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function gridclick() {
            gvmainlist.GetRowValues(gvmainlist.GetFocusedRowIndex(), 'ID;REF_NO;OPS_ID;OPS_BY_USERNAME;PROFILE_ID;OL_TRANS_ID;ICARD_NO;PAYMENT_YEARS;HAS_EXP;HAS_MISC', OnGetRowValues);
        }

        function OnGetRowValues(values) {
            hfvalues.Set("c", values[0]);
            hfvalues.Set("d", values[1]);
            hfvalues.Set("e", values[2]);
            hfvalues.Set("f", values[3]);
            hfvalues.Set("g", values[4]);
            hfvalues.Set("h", values[5]);
            hfvalues.Set("i", values[6]);
            hfvalues.Set("j", values[7]);
            hfvalues.Set("k", values[8]);
            hfvalues.Set("l", values[9]);
            cbgetvalues.PerformCallback();
        }

        function refreshgrid() {
            gvmainlist.Refresh();
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxHiddenField runat="server" ID="hfvalues" ClientInstanceName="hfvalues"></dx:ASPxHiddenField>
    <dx:ASPxCallback runat="server" ID="cbgetvalues" ClientInstanceName="cbgetvalues" OnCallback="cbgetvalues_Callback">
        <ClientSideEvents EndCallback='function(){ window.open("applic_details.aspx?", "_blank") }' />
    </dx:ASPxCallback>

    <dx:ASPxTimer runat="server" ID="trefresh" ClientInstanceName="trefresh" Interval="9000">
        <ClientSideEvents Tick="refreshgrid" />
    </dx:ASPxTimer>
    <div class="row container">
        <div class="col s12">
            <dx:ASPxLabel runat="server" ID="lblofficename" ClientInstanceName="lblofficename" Text="MAIN OFFICE" Font-Bold="true" Font-Size="XX-Large" ForeColor="#008b6b"></dx:ASPxLabel>
        </div>
        <div class="col s12">
            <dx:ASPxLabel runat="server" ID="lbltellercode" ClientInstanceName="lbltellercode" Text="TELLER CODE: 030" Font-Bold="true" Font-Size="Large"></dx:ASPxLabel>
        </div>
        <hr />
        <dx:ASPxGridView runat="server" ID="gvmainlist" ClientInstanceName="gvmainlist" DataSourceID="sqlmainlist">
            <ClientSideEvents CustomButtonClick="gridclick" />
            <Paddings Padding="19" />
            <Images>
                <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
            </Images>
            <SettingsLoadingPanel ImagePosition="Top" Mode="ShowOnStatusBar" />
            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
            <SettingsBehavior AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AutoExpandAllGroups="true" />
            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10" ShowEmptyDataRows="true">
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
            </Styles>
            <SettingsPager Mode="ShowPager">
                <PageSizeItemSettings ShowAllItem="true"></PageSizeItemSettings>
            </SettingsPager>
            <Settings GroupFormat="{1}" ShowColumnHeaders="true" ShowFooter="true" />
            <TotalSummary>
                <dx:ASPxSummaryItem FieldName="TOTAL" ShowInColumn="ITEM_FEE" SummaryType="Sum" DisplayFormat="Total Fee = #,#.##" />
            </TotalSummary>
            <Toolbars>
                <dx:GridViewToolbar Visible="true">
                    <Items>
                        <dx:GridViewToolbarItem>
                            <Template>
                                <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search using Applic #, Reference #, or OPS #" Height="68px" Width="500px"></dx:ASPxButtonEdit>
                            </Template>
                        </dx:GridViewToolbarItem>
                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                    </Items>
                </dx:GridViewToolbar>
            </Toolbars>
            <Columns>
                <dx:GridViewDataTextColumn FieldName="ID" Caption="Applic No."></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Name"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="DOB" Caption="Birthdate"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="REF_NO" Caption="Reference No."></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="OPS_ID" Caption="OPS No."></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="GENDER" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="REF_NO" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="OPS_BY_USERNAME" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="PROFILE_ID" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="OL_TRANS_ID" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="ICARD_NO" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="PAYMENT_YEARS" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="HAS_EXP" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="HAS_MISC" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewCommandColumn Caption=" ">
                    <CustomButtons>
                        <dx:GridViewCommandColumnCustomButton Text="&#xf044; Details" Styles-FocusRectStyle-Font-Size="Large">
                        </dx:GridViewCommandColumnCustomButton>
                    </CustomButtons>
                </dx:GridViewCommandColumn>
            </Columns>
        </dx:ASPxGridView>
    </div>

    <asp:SqlDataSource ID="sqlmainlist" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT DISTINCT A.ID, A.REF_NO, A.OPS_ID, B.LAST_NAME || ' ' || B.FIRST_NAME || ' ' || B.MIDDLE_NAME AS FULLNAME, B.DOB, B.GENDER, A.ICARD_NO, D.OPS_BY_FULLNAME AS OPS_BY_USERNAME, A.REGISTRATION_ID AS PROFILE_ID, E.OL_TRANS_ID, D.PAYMENT_YEARS, F.HAS_MISC, G.HAS_EXP FROM APPS A INNER JOIN (SELECT PROFILE_ID AS REG_ID, LASTNAME AS LAST_NAME, FIRSTNAME AS FIRST_NAME, MIDDLENAME AS MIDDLE_NAME, DOB, (CASE WHEN SEX = 'M' THEN 'MALE' WHEN SEX = 'F' THEN 'FEMALE' END) AS GENDER FROM APP_PROFILES UNION ALL SELECT REG_ID, LAST_NAME, FIRST_NAME, MIDDLE_NAME, DOB, GENDER FROM ARIS_PROFILE) B ON A.PROFILE_ID = B.REG_ID INNER JOIN ARIS_DETAILS D ON A.ID = D.APP_ID INNER JOIN ARIS_REGISTRATIONS E ON A.REGISTRATION_ID = E.ID INNER JOIN (SELECT APP_ID, SUM(CASE WHEN ITMFEE_ID != '88888' THEN 1 ELSE 0 END) AS HAS_MISC FROM APP_FEES WHERE STATUS IS NULL GROUP BY APP_ID) F ON A.ID = F.APP_ID INNER JOIN (SELECT APP_ID, SUM(CASE WHEN ITMFEE_ID = '88888' THEN 1 ELSE 0 END) AS HAS_EXP FROM APP_FEES WHERE STATUS IS NULL GROUP BY APP_ID) G ON A.ID = G.APP_ID WHERE A.STATUS = '5' AND A.OFFLOC_ID = :OFFLOC_ID">
        <SelectParameters>
            <asp:Parameter Name="OFFLOC_ID"/>
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
