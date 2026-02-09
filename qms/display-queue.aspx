<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="display-queue.aspx.cs" Inherits="BIIS_PORTAL.qms.display_queu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style>
        nav {
            display: none;
        }
        .page-footer {
            display: none;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container center-align row">
        <div class="col s12">
            <dx:ASPxComboBox ID="cmbxTransaction" ClientInstanceName="cmbxTransaction" ValueField="ID" TextField="CLUSTER_NAME" SelectedIndex="1" runat="server" DataSourceID="datasrcTransaction" Width="100%" Font-Bold="true" Font-Size="XX-Large" NullText="CLICK TO SELECT OFFICE - TRANSACTION" HorizontalAlign="Center" DropDownButton-ClientVisible="false" AllowMouseWheel="false">
                <Border BorderWidth="0" />
                <ItemStyle CssClass="center-align" />
                <ClientSideEvents GotFocus="function(s, e) { cmbxTransaction.SelectAll();  }" />
                <ClientSideEvents SelectedIndexChanged="function(s, e) { refreshBigScreen(); }" />
            </dx:ASPxComboBox>
        </div>
        <dx:ASPxCallbackPanel OnLoad="cbPanelBigScreen_Load" OnCallback="cbPanelBigScreen_Callback" runat="server" ID="cbPanelBigScreen" ClientInstanceName="cbPanelBigScreen">
            <ClientSideEvents EndCallback="function(s,e){ cbPanelBigScreen_EndCallback(s,e); }" />
            <PanelCollection>
                <dx:PanelContent>
                    <div class="col s12">
                        <h1 class="">NOW SERVING</h1>
                        <dx:ASPxGridView ID="grdvwServing" ClientInstanceName="grdvwServing" runat="server" AutoGenerateColumns="False" DataSourceID="datasrcServing" Width="100%">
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
                                <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" ReadOnly="true" Width="6%" Visible="false">
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="Q_NO" Caption="QUEUING NO."  CellStyle-Font-Size="85px" ReadOnly="true" Width="6%"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption=" " CellStyle-Font-Size="50px" ReadOnly="true"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataComboBoxColumn FieldName="WINDOW" CellStyle-Font-Size="85px" Caption="WINDOW" ReadOnly="true" Width="7%">
                                    <PropertiesComboBox DataSourceID="datasrcWindow" TextField="WINDOW" ValueField="ID"></PropertiesComboBox>
                                </dx:GridViewDataComboBoxColumn>
                            </Columns>
                        </dx:ASPxGridView>
                    </div>
                    <div class="col s12">
                        <br />
                        <br />
                        <br />
                        <br />
                        <span class="flow-text">WAITING</span>
                        <dx:ASPxGridView ID="grdvwWaiting" ClientInstanceName="grdvwWaiting" runat="server" AutoGenerateColumns="False" DataSourceID="datasrcWaiting" Width="100%">
                            <SettingsLoadingPanel Mode="Disabled" />
                            <SettingsDataSecurity AllowDelete="False" AllowInsert="False" AllowEdit="False"></SettingsDataSecurity>
                            <SettingsBehavior AllowSort="false" AllowDragDrop="false" ColumnResizeMode="Disabled" />
                            <SettingsPager Mode="ShowAllRecords" AlwaysShowPager="false"></SettingsPager>
                            <SettingsText EmptyDataRow="---" />
                            <Styles>
                                <Header Font-Bold="true" HorizontalAlign="Center" Font-Size="Medium"></Header>
                                <Row Font-Size="Medium"></Row>
                                <Cell Font-Bold="true"></Cell>
                            </Styles>
                            <Columns>
                                <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" ReadOnly="true" Visible="false"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="Q_NO" Caption="QUEUING NO." ReadOnly="true" Width="6%">
                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption=" " ReadOnly="true"></dx:GridViewDataTextColumn>
                            </Columns>
                        </dx:ASPxGridView>
                    </div>
                </dx:PanelContent>
            </PanelCollection>
        </dx:ASPxCallbackPanel>
    </div>
    <asp:SqlDataSource ID="datasrcServing" runat="server" ConnectionString='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient.ProviderName %>'></asp:SqlDataSource>
    <asp:SqlDataSource ID="datasrcWindow" runat="server" ConnectionString='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT ID, WINDOW FROM WINDOW"></asp:SqlDataSource>
    <asp:SqlDataSource ID="datasrcWaiting" runat="server" ConnectionString='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient.ProviderName %>'></asp:SqlDataSource>
   <%-- <asp:SqlDataSource ID="datasrcTransaction" runat="server" ConnectionString='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT ID, OFFICE_TRANS_NAME FROM TRANS_OFFICE ORDER BY OFFICE_TRANS_NAME"></asp:SqlDataSource>--%>
     <asp:SqlDataSource ID="datasrcTransaction" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT ID, CLUSTER_NAME FROM DIVISION_CLUSTER"></asp:SqlDataSource>
   <%-- <asp:SqlDataSource runat="server" ID="datasrcTransaction" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT ID, CLUSTER_NAME FROM DIVISION_CLUSTER WHERE ID = (SELECT PRESENT_DIV_CLUSTER FROM EMP_INFO WHERE USER_ID = :USER_ID)'>
        <SelectParameters>
            <asp:SessionParameter SessionField="USER_ID" Name="USER_ID" DefaultValue="123" />
        </SelectParameters>
    </asp:SqlDataSource>--%>
    <audio id="audioDingDong" src="../assets/audio/ding-dong2x.mp3"></audio>
    <script>       
        function refreshBigScreen() {
            setTimeout(refreshBigScreen, 3000);
            if (!cbPanelBigScreen.InCallback()) {
                cbPanelBigScreen.PerformCallback();
            }
        }
        refreshBigScreen();
        function cbPanelBigScreen_EndCallback(s, e) {
            if (s.cpBuzz == 'true') {
                var aud = document.getElementById("audioDingDong");
                aud.play();
            }
        }
    </script>
</asp:Content>
