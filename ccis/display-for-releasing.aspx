<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="display-for-releasing.aspx.cs" Inherits="BIIS_PORTAL.ccis.display_for_releasing" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style>
        nav {
            display: none;
        }

        .page-footer {
            display: none;
        }
    </style>
    <script>
        function refreshServing() {
            setTimeout(refreshServing, 3000);
            if (!grdvwServing.InCallback()) {
                grdvwServing.Refresh();
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container center-align row">
        <div class="col s12">            
            <h1>CERTIFICATE / CLEARANCE FOR RELEASING</h1>
            <dx:ASPxCallbackPanel runat="server" ID="clbckpnlDisplayReleasing" ClientInstanceName="clbckpnlDisplayReleasing">
                <ClientSideEvents EndCallback="function(s,e){ clbckpnlDisplayReleasing_EndCallback(s,e); }" />
                <PanelCollection>
                    <dx:PanelContent>
                        <dx:ASPxGridView ID="grdvwServing" ClientInstanceName="grdvwServing" runat="server" AutoGenerateColumns="False" DataSourceID="datasrcDisplayReleasing" Width="100%">
                            <ClientSideEvents Init="function(s,e){ refreshServing(); }" />
                            <Settings ShowColumnHeaders="false" />
                            <SettingsLoadingPanel Mode="Disabled" />
                            <SettingsDataSecurity AllowDelete="False" AllowInsert="False" AllowEdit="False"></SettingsDataSecurity>
                            <SettingsBehavior AllowSort="false" AllowDragDrop="false" ColumnResizeMode="Disabled" />
                            <SettingsPager Mode="ShowAllRecords" AlwaysShowPager="false"></SettingsPager>
                            <SettingsText EmptyDataRow="---" />
                            <Styles>
                                <Header Font-Bold="true" HorizontalAlign="Center" Font-Size="XX-Large"></Header>
                                <Row Font-Size="XX-Large"></Row>
                                <Cell CssClass="blue-text" Font-Bold="true" HorizontalAlign="Center"></Cell>
                            </Styles>
                            <Columns>
                                <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" Visible="false"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="FULLNAME"></dx:GridViewDataTextColumn>
                            </Columns>
                        </dx:ASPxGridView>
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>
            <asp:SqlDataSource ID="datasrcDisplayReleasing" runat="server" ConnectionString='<%$ ConnectionStrings:BI_CCIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_CCIS_OracleDataAccessClient.ProviderName %>'></asp:SqlDataSource>
        </div>
    </div>
</asp:Content>
