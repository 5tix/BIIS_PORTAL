<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="stratplan.aspx.cs" Inherits="BIIS_PORTAL.stratplan.Stratplan" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function rowdbclick(s, e) {
            var clickedyear = s.GetRowKey(s.GetFocusedRowIndex());
            window.open("overview.aspx?y=" + clickedyear, "_blank")
        }

        function OnGetRowValues(values) {
            alert(values[0]);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container">
        <dx:ASPxGridView runat="server" ID="gvyear" ClientInstanceName="gvyear" DataSourceID="sqlyears" KeyFieldName="STRAT_YEAR">
            <ClientSideEvents RowDblClick="rowdbclick" />
            <Paddings Padding="19" />
            <Images>
                <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
            </Images>
            <SettingsLoadingPanel ImagePosition="Top" />
            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
            <SettingsBehavior AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AutoExpandAllGroups="true" />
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
            </Styles>
            <SettingsPager Mode="ShowPager">
                <PageSizeItemSettings ShowAllItem="true"></PageSizeItemSettings>
            </SettingsPager>
            <Columns>
                <dx:GridViewDataTextColumn FieldName="STRAT_YEAR" Caption="Year" SortOrder="Descending">
                    <DataItemTemplate>
                        <dx:ASPxLabel runat="server" Text='&#xf114;  ' Font-Size="XX-Large" ForeColor="#046c07"></dx:ASPxLabel>
                        <dx:ASPxLabel runat="server" Text='<%# Eval("STRAT_YEAR")%>'  Font-Size="XX-Large" ForeColor="#046c07"></dx:ASPxLabel>
                    </DataItemTemplate>
                </dx:GridViewDataTextColumn>
            </Columns>
        </dx:ASPxGridView>
    </div>
    <asp:SqlDataSource ID="sqlyears" runat="server" ConnectionString='<%$ ConnectionStrings:BI_STRATPLAN %>' ProviderName='<%$ ConnectionStrings:BI_STRATPLAN.ProviderName %>'
        SelectCommand="SELECT DISTINCT(SUBSTR(TO_CHAR(TRUNC(DEADLINE, 'YEAR'), 'MM-dd-yyyy'),7,4)) AS STRAT_YEAR FROM ACTION_STEPS"></asp:SqlDataSource>
</asp:Content>
