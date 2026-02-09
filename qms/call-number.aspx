<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="call-number.aspx.cs" Inherits="BIIS_PORTAL.qms.call_number" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script>
        function refreshGrdvws() {
            setTimeout(refreshGrdvws, 20000);
            if (typeof grdvwForReceiv !== "undefined" && ASPxClientUtils.IsExists(grdvwForReceiv)) {
                if (!grdvwForReceiv.InCallback()) {
                    grdvwForReceiv.Refresh();
                }
            }
            if (typeof grdvwForReleas !== "undefined" && ASPxClientUtils.IsExists(grdvwForReleas)) {
                if (!grdvwForReleas.InCallback()) {
                    grdvwForReleas.Refresh();
                }
            }
            if (typeof grdvwReleased !== "undefined" && ASPxClientUtils.IsExists(grdvwReleased)) {
                if (!grdvwReleased.InCallback()) {
                    grdvwReleased.Refresh();
                }
            }
            if (typeof grdvwCancelled !== "undefined" && ASPxClientUtils.IsExists(grdvwCancelled)) {
                if (!grdvwCancelled.InCallback()) {
                    grdvwCancelled.Refresh();
                }
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12 m4 l3">
            <dx:ASPxComboBox ID="cmbxTransaction" ClientInstanceName="cmbxTransaction" ValueField="ID" TextField="CLUSTER_NAME" runat="server" DataSourceID="datasrcTransaction" Width="100%" OnSelectedIndexChanged="cmbxTransaction_SelectedIndexChanged" Font-Bold="true" Font-Size="Large" NullText="SELECT OFFICE - TRANSACTION">
                
                <ClientSideEvents GotFocus="function(s, e) { cmbxTransaction.SelectAll(); }" />
              <ClientSideEvents SelectedIndexChanged="function(s, e) { refreshGrdvws(); }" />
            </dx:ASPxComboBox>
        </div>
        <div class="col s12">
            <dx:ASPxPageControl ID="pagectrlManageApplic" ClientInstanceName="pagectrlManageApplic" TabPosition="Top" ActiveTabIndex="0" Width="100%" runat="server" EnableCallBacks="true">
                <TabStyle HorizontalAlign="Left" CssClass="left-tab" HoverStyle-CssClass="tab-hover-gray"></TabStyle>
                <TabPages>
                    <%-- FOR RECEIVING --%>
                    <dx:TabPage Text="&#xf149; For Receiving">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:ASPxCallbackPanel runat="server" ID="clbckpnlForReceiv" ClientInstanceName="clbckpnlForReceiv">
                                    <PanelCollection>
                                        <dx:PanelContent>
                                            <dx:ASPxPanel ID="pnlForReceiv" runat="server">
                                                <PanelCollection>
                                                    <dx:PanelContent>
                                                        <dx:ASPxGridView ID="grdvwForReceiv" ClientInstanceName="grdvwForReceiv" runat="server" AutoGenerateColumns="False" DataSourceID="datasrcForReceiv" Width="100%" KeyFieldName="ID" OnRowUpdating="grdvwForReceiv_RowUpdating">
                                                            <SettingsLoadingPanel Mode="ShowOnStatusBar" />
                                                            <Images>
                                                                <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                            </Images>
                                                            <SettingsLoadingPanel ImagePosition="Top" />
                                                            <SettingsDataSecurity AllowDelete="False" AllowInsert="False" AllowEdit="True"></SettingsDataSecurity>
                                                            <SettingsBehavior AllowSort="false" AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowEllipsisInText="true" />
                                                            <SettingsEditing Mode="Batch">
                                                                <BatchEditSettings EditMode="Cell" ShowConfirmOnLosingChanges="true" StartEditAction="Click" />
                                                            </SettingsEditing>
                                                            <SettingsCommandButton>
                                                                <CancelButton Text=" Cancel">
                                                                    <Styles>
                                                                        <Style CssClass="fa fa-times orange-text pull-right" Font-Size="Large" DisabledStyle-ForeColor="#BBBBBB"></Style>
                                                                    </Styles>
                                                                </CancelButton>
                                                                <EditButton Text="&#xf044;">
                                                                    <Styles>
                                                                        <Style Font-Size="Large"></Style>
                                                                    </Styles>
                                                                </EditButton>
                                                                <UpdateButton Text=" Apply">
                                                                    <Styles>
                                                                        <Style CssClass="fa fa-check pull-right" Font-Size="Large"></Style>
                                                                    </Styles>
                                                                </UpdateButton>
                                                            </SettingsCommandButton>
                                                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                            </SettingsPager>
                                                            <Styles>
                                                                <BatchEditModifiedCell Font-Bold="true"></BatchEditModifiedCell>
                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                            </Styles>
                                                            <Toolbars>
                                                                <dx:GridViewToolbar   Visible="true">
                                                                    <Items>                                                                        
                                                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                    </Items>
                                                                </dx:GridViewToolbar>
                                                            </Toolbars>
                                                            <Columns>
                                                                <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" ReadOnly="true" Width="6%" Visible="false">
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowHeaderFilter="False" AllowAutoFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="Q_NO" Caption="Queue #" ReadOnly="true" Width="6%">
                                                                    <CellStyle Font-Bold="true" Font-Size="Large" HorizontalAlign="Center"></CellStyle>
                                                                    <EditFormSettings Visible="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Full Name" ReadOnly="true">
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowHeaderFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="SEX" Visible="false" Caption="Sex" ReadOnly="true">
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowAutoFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="BIRTHDATE" Visible="false" Caption="Date of Birth" ReadOnly="true">
                                                                    <PropertiesTextEdit DisplayFormatString="dd MMM yyyy"></PropertiesTextEdit>
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowAutoFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="DATE_CREATED" Caption="Entered On" ReadOnly="true">
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowAutoFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="UP_DATE" Caption="Last Updated" ReadOnly="true">
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowAutoFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataComboBoxColumn FieldName="Q_STATUS" Caption="Status">
                                                                    <CellStyle Font-Bold="true" CssClass="yellow lighten-5"></CellStyle>
                                                                    <PropertiesComboBox EnableSynchronization="False" AllowMouseWheel="true">
                                                                        <Items>
                                                                            <dx:ListEditItem Text="SERVING" Value="FOR RECEIVING - SERVING" />
                                                                            <dx:ListEditItem Text="FOR RECEIVING" Value="FOR RECEIVING" />
                                                                            <dx:ListEditItem Text="FOR RELEASING" Value="FOR RELEASING" />
                                                                            <dx:ListEditItem Text="CANCELLED" Value="CANCELLED" />
                                                                        </Items>
                                                                    </PropertiesComboBox>
                                                                    <Settings AllowAutoFilter="False" AllowHeaderFilter="False" />
                                                                </dx:GridViewDataComboBoxColumn>
                                                                <dx:GridViewDataComboBoxColumn FieldName="WINDOW" Caption="Window">
                                                                    <CellStyle Font-Bold="true" CssClass="yellow lighten-5"></CellStyle>
                                                                    <PropertiesComboBox EnableSynchronization="False" AllowMouseWheel="true" DataSourceID="datasrcWindowReceiving" TextField="WINDOW" ValueField="WINDOW">
                                                                    </PropertiesComboBox>
                                                                    <Settings AllowAutoFilter="False" AllowHeaderFilter="False" />
                                                                </dx:GridViewDataComboBoxColumn>
                                                            </Columns>
                                                        </dx:ASPxGridView>
                                                        <asp:SqlDataSource ID="datasrcWindowReceiving" runat="server" ConnectionString='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient.ProviderName %>'></asp:SqlDataSource>
                                                        <asp:SqlDataSource ID="datasrcForReceiv" runat="server" ConnectionString='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient.ProviderName %>'
                                                            UpdateCommand='UPDATE Q_MAIN SET Q_STATUS = :Q_STATUS, WINDOW = :WINDOW WHERE ID = :ID'>
                                                            <UpdateParameters>
                                                                <asp:Parameter Name="Q_STATUS" Type="String"></asp:Parameter>
                                                                <asp:Parameter Name="WINDOW" Type="String"></asp:Parameter>
                                                                <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                                            </UpdateParameters>
                                                        </asp:SqlDataSource>
                                                    </dx:PanelContent>
                                                </PanelCollection>
                                            </dx:ASPxPanel>
                                        </dx:PanelContent>
                                    </PanelCollection>
                                </dx:ASPxCallbackPanel>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <%-- FOR RELEASING --%>
                    <dx:TabPage Text="&#xf14c; For Releasing">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:ASPxCallbackPanel runat="server" ID="clbckpnlForReleas" ClientInstanceName="clbckpnlForReleas">
                                    <PanelCollection>
                                        <dx:PanelContent>
                                            <dx:ASPxPanel ID="pnlForReleas" runat="server">
                                                <PanelCollection>
                                                    <dx:PanelContent>
                                                        <dx:ASPxGridView ID="grdvwForReleas" ClientInstanceName="grdvwForReleas" runat="server" AutoGenerateColumns="False" DataSourceID="datasrcForReleas" OnRowUpdating="grdvwForReleas_RowUpdating" Width="100%" KeyFieldName="ID">
                                                            <SettingsLoadingPanel Mode="ShowOnStatusBar" />
                                                            <Images>
                                                                <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                            </Images>
                                                            <SettingsLoadingPanel ImagePosition="Top" />
                                                            <SettingsDataSecurity AllowDelete="False" AllowInsert="False" AllowEdit="True"></SettingsDataSecurity>
                                                            <SettingsBehavior AllowSort="false" AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowEllipsisInText="true" />
                                                            <SettingsEditing Mode="Batch">
                                                                <BatchEditSettings EditMode="Cell" ShowConfirmOnLosingChanges="true" StartEditAction="Click" />
                                                            </SettingsEditing>
                                                            <SettingsCommandButton>
                                                                <CancelButton Text=" Cancel">
                                                                    <Styles>
                                                                        <Style CssClass="fa fa-times orange-text pull-right" Font-Size="Large" DisabledStyle-ForeColor="#BBBBBB"></Style>
                                                                    </Styles>
                                                                </CancelButton>
                                                                <EditButton Text="&#xf044;">
                                                                    <Styles>
                                                                        <Style Font-Size="Large"></Style>
                                                                    </Styles>
                                                                </EditButton>
                                                                <UpdateButton Text=" Apply">
                                                                    <Styles>
                                                                        <Style CssClass="fa fa-check pull-right" Font-Size="Large"></Style>
                                                                    </Styles>
                                                                </UpdateButton>
                                                            </SettingsCommandButton>
                                                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                            </SettingsPager>
                                                            <Styles>
                                                                <BatchEditModifiedCell Font-Bold="true"></BatchEditModifiedCell>
                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                            </Styles>
                                                            <Toolbars>
                                                                <dx:GridViewToolbar   Visible="true">
                                                                    <Items>                                                                        
                                                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                    </Items>
                                                                </dx:GridViewToolbar>
                                                            </Toolbars>
                                                            <Columns>
                                                                <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" ReadOnly="true" Width="6%" Visible="false">
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowHeaderFilter="False" AllowAutoFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="Q_NO" Caption="Queue #" ReadOnly="true" Width="6%">
                                                                    <EditFormSettings Visible="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Full Name" ReadOnly="true">
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowHeaderFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="SEX" Caption="Sex" ReadOnly="true">
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowAutoFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="BIRTHDATE" Caption="Date of Birth" ReadOnly="true">
                                                                    <PropertiesTextEdit DisplayFormatString="dd MMM yyyy"></PropertiesTextEdit>
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowAutoFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="DATE_CREATED" Caption="Entered On" ReadOnly="true">
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowAutoFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="UP_DATE" Caption="Last Updated" ReadOnly="true">
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowAutoFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataComboBoxColumn FieldName="Q_STATUS" Caption="Status">
                                                                    <CellStyle Font-Bold="true" CssClass="yellow lighten-5"></CellStyle>
                                                                    <PropertiesComboBox EnableSynchronization="False" AllowMouseWheel="true">
                                                                        <ClientSideEvents ValueChanged="function(s,e) { if (s.GetText() != 'SERVING') { txtForReleasWindow.SetEnabled(false); txtForReleasWindow.SetValue(''); } else { txtForReleasWindow.SetEnabled(true); txtForReleasWindow.SetSelectedIndex(0); } }" />
                                                                        <Items>
                                                                            <dx:ListEditItem Text="SERVING" Value="FOR RELEASING - SERVING" />
                                                                            <dx:ListEditItem Text="FOR RECEIVING" Value="FOR RECEIVING" />
                                                                            <dx:ListEditItem Text="FOR RELEASING" Value="FOR RELEASING" />
                                                                            <dx:ListEditItem Text="RELEASED" Value="RELEASED" />
                                                                            <dx:ListEditItem Text="CANCELLED" Value="CANCELLED" />
                                                                        </Items>
                                                                        <ValidationSettings SetFocusOnError="true" ValidationGroup="ValForRelease" Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" ErrorTextPosition="Right">
                                                                            <RequiredField ErrorText="Required" IsRequired="true" />
                                                                        </ValidationSettings>
                                                                    </PropertiesComboBox>
                                                                    <Settings AllowAutoFilter="False" AllowHeaderFilter="False" />
                                                                </dx:GridViewDataComboBoxColumn>
                                                                <dx:GridViewDataComboBoxColumn FieldName="WINDOW" Caption="Window">
                                                                    <CellStyle Font-Bold="true" CssClass="yellow lighten-5"></CellStyle>
                                                                    <PropertiesComboBox EnableSynchronization="False" AllowMouseWheel="true" DataSourceID="datasrcWindowReleasing" ClientInstanceName="txtForReleasWindow" TextField="WINDOW" ValueField="WINDOW"></PropertiesComboBox>
                                                                    <Settings AllowAutoFilter="False" AllowHeaderFilter="False" />
                                                                </dx:GridViewDataComboBoxColumn>
                                                            </Columns>
                                                        </dx:ASPxGridView>
                                                        <asp:SqlDataSource ID="datasrcWindowReleasing" runat="server" ConnectionString='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient.ProviderName %>'></asp:SqlDataSource>
                                                        <asp:SqlDataSource ID="datasrcForReleas" runat="server" ConnectionString='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient.ProviderName %>'
                                                            UpdateCommand='UPDATE Q_MAIN SET Q_STATUS = :Q_STATUS, WINDOW = :WINDOW WHERE ID = :ID'>
                                                            <UpdateParameters>
                                                                <asp:Parameter Name="Q_STATUS" Type="String"></asp:Parameter>
                                                                <asp:Parameter Name="WINDOW" Type="String"></asp:Parameter>
                                                                <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                                            </UpdateParameters>
                                                        </asp:SqlDataSource>
                                                    </dx:PanelContent>
                                                </PanelCollection>
                                            </dx:ASPxPanel>
                                        </dx:PanelContent>
                                    </PanelCollection>
                                </dx:ASPxCallbackPanel>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <%-- RELEASED --%>
                    <dx:TabPage Text="&#xf08e; Released">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:ASPxCallbackPanel runat="server" ID="clbckpnlReleased" ClientInstanceName="clbckpnlReleased">
                                    <PanelCollection>
                                        <dx:PanelContent>
                                            <dx:ASPxPanel ID="pnlReleased" runat="server">
                                                <PanelCollection>
                                                    <dx:PanelContent>
                                                        <dx:ASPxGridView ID="grdvwReleased" ClientInstanceName="grdvwReleased" runat="server" AutoGenerateColumns="False" DataSourceID="datasrcReleased" Width="100%" KeyFieldName="ID">
                                                            <SettingsLoadingPanel Mode="ShowOnStatusBar" />
                                                            <Images>
                                                                <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                            </Images>
                                                            <SettingsLoadingPanel ImagePosition="Top" />
                                                            <SettingsDataSecurity AllowDelete="False" AllowInsert="False" AllowEdit="True"></SettingsDataSecurity>
                                                            <SettingsBehavior AllowSort="false" AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowEllipsisInText="true" />
                                                            <SettingsEditing Mode="Batch">
                                                                <BatchEditSettings EditMode="Cell" ShowConfirmOnLosingChanges="true" StartEditAction="Click" />
                                                            </SettingsEditing>
                                                            <SettingsCommandButton>
                                                                <CancelButton Text=" Cancel">
                                                                    <Styles>
                                                                        <Style CssClass="fa fa-times orange-text pull-right" Font-Size="Large" DisabledStyle-ForeColor="#BBBBBB"></Style>
                                                                    </Styles>
                                                                </CancelButton>
                                                                <EditButton Text="&#xf044;">
                                                                    <Styles>
                                                                        <Style Font-Size="Large"></Style>
                                                                    </Styles>
                                                                </EditButton>
                                                                <UpdateButton Text=" Apply">
                                                                    <Styles>
                                                                        <Style CssClass="fa fa-check pull-right" Font-Size="Large"></Style>
                                                                    </Styles>
                                                                </UpdateButton>
                                                            </SettingsCommandButton>
                                                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                            </SettingsPager>
                                                            <Styles>
                                                                <BatchEditModifiedCell Font-Bold="true"></BatchEditModifiedCell>
                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                            </Styles>
                                                            <Toolbars>
                                                                <dx:GridViewToolbar   Visible="true">
                                                                    <Items>                                                                        
                                                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                    </Items>
                                                                </dx:GridViewToolbar>
                                                            </Toolbars>
                                                            <Columns>
                                                                <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" ReadOnly="true" Width="6%" Visible="false">
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowHeaderFilter="False" AllowAutoFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="Q_NO" Caption="Queue #" ReadOnly="true" Width="6%">
                                                                    <EditFormSettings Visible="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Full Name" ReadOnly="true">
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowHeaderFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="SEX" Caption="Sex" ReadOnly="true">
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowAutoFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="BIRTHDATE" Caption="Date of Birth" ReadOnly="true">
                                                                    <PropertiesTextEdit DisplayFormatString="dd MMM yyyy"></PropertiesTextEdit>
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowAutoFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="DATE_CREATED" Caption="Entered On" ReadOnly="true">
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowAutoFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="UP_DATE" Caption="Last Updated" ReadOnly="true">
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowAutoFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataComboBoxColumn FieldName="Q_STATUS" Caption="Status">
                                                                    <PropertiesComboBox EnableSynchronization="False" AllowMouseWheel="true">
                                                                        <Items>
                                                                            <dx:ListEditItem Text="FOR RECEIVING" Value="FOR RECEIVING" />
                                                                            <dx:ListEditItem Text="FOR RELEASING" Value="FOR RELEASING" />
                                                                        </Items>
                                                                        <ValidationSettings SetFocusOnError="true" ValidationGroup="ValForReceiv" Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" ErrorTextPosition="Right">
                                                                            <RequiredField ErrorText="Required" IsRequired="true" />
                                                                        </ValidationSettings>
                                                                    </PropertiesComboBox>
                                                                    <Settings AllowAutoFilter="False" AllowHeaderFilter="False" />
                                                                </dx:GridViewDataComboBoxColumn>
                                                            </Columns>
                                                        </dx:ASPxGridView>
                                                        <asp:SqlDataSource ID="datasrcReleased" runat="server" ConnectionString='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient.ProviderName %>'
                                                            UpdateCommand='UPDATE Q_MAIN SET Q_STATUS = :Q_STATUS WHERE ID = :ID'>
                                                            <UpdateParameters>
                                                                <asp:Parameter Name="Q_STATUS" Type="String"></asp:Parameter>
                                                                <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                                            </UpdateParameters>
                                                        </asp:SqlDataSource>
                                                    </dx:PanelContent>
                                                </PanelCollection>
                                            </dx:ASPxPanel>
                                        </dx:PanelContent>
                                    </PanelCollection>
                                </dx:ASPxCallbackPanel>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <%-- CANCELLED --%>
                    <dx:TabPage Text="&#xf05e; Cancelled">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:ASPxCallbackPanel runat="server" ID="clbckpnlCancelled" ClientInstanceName="clbckpnlCancelled">
                                    <PanelCollection>
                                        <dx:PanelContent>
                                            <dx:ASPxPanel ID="ASPxPanel1" runat="server">
                                                <PanelCollection>
                                                    <dx:PanelContent>
                                                        <dx:ASPxGridView ID="grdvwCancelled" ClientInstanceName="grdvwCancelled" runat="server" AutoGenerateColumns="False" DataSourceID="datasrcCancelled" Width="100%" KeyFieldName="ID">
                                                            <SettingsLoadingPanel Mode="ShowOnStatusBar" />
                                                            <Images>
                                                                <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                            </Images>
                                                            <SettingsLoadingPanel ImagePosition="Top" />
                                                            <SettingsDataSecurity AllowDelete="False" AllowInsert="False" AllowEdit="True"></SettingsDataSecurity>
                                                            <SettingsBehavior AllowSort="false" AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowEllipsisInText="true" />
                                                            <SettingsEditing Mode="Batch">
                                                                <BatchEditSettings EditMode="Cell" ShowConfirmOnLosingChanges="true" StartEditAction="Click" />
                                                            </SettingsEditing>
                                                            <SettingsCommandButton>
                                                                <CancelButton Text=" Cancel">
                                                                    <Styles>
                                                                        <Style CssClass="fa fa-times orange-text pull-right" Font-Size="Large" DisabledStyle-ForeColor="#BBBBBB"></Style>
                                                                    </Styles>
                                                                </CancelButton>
                                                                <EditButton Text="&#xf044;">
                                                                    <Styles>
                                                                        <Style Font-Size="Large"></Style>
                                                                    </Styles>
                                                                </EditButton>
                                                                <UpdateButton Text=" Apply">
                                                                    <Styles>
                                                                        <Style CssClass="fa fa-check pull-right" Font-Size="Large"></Style>
                                                                    </Styles>
                                                                </UpdateButton>
                                                            </SettingsCommandButton>
                                                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                            </SettingsPager>
                                                            <Styles>
                                                                <BatchEditModifiedCell Font-Bold="true"></BatchEditModifiedCell>
                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                            </Styles>
                                                            <Toolbars>
                                                                <dx:GridViewToolbar   Visible="true">
                                                                    <Items>                                                                        
                                                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                    </Items>
                                                                </dx:GridViewToolbar>
                                                            </Toolbars>
                                                            <Columns>
                                                                <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" ReadOnly="true" Width="6%" Visible="false">
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowHeaderFilter="False" AllowAutoFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="Q_NO" Caption="Queue #" ReadOnly="true" Width="6%">
                                                                    <EditFormSettings Visible="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Full Name" ReadOnly="true">
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowHeaderFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="SEX" Caption="Sex" ReadOnly="true">
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowAutoFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="BIRTHDATE" Caption="Date of Birth" ReadOnly="true">
                                                                    <PropertiesTextEdit DisplayFormatString="dd MMM yyyy"></PropertiesTextEdit>
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowAutoFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="DATE_CREATED" Caption="Entered On" ReadOnly="true">
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowAutoFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="UP_DATE" Caption="Last Updated" ReadOnly="true">
                                                                    <EditFormSettings Visible="False" />
                                                                    <Settings AllowAutoFilter="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataComboBoxColumn FieldName="Q_STATUS" Caption="Status">
                                                                    <PropertiesComboBox EnableSynchronization="False" AllowMouseWheel="true">
                                                                        <Items>
                                                                            <dx:ListEditItem Text="FOR RECEIVING" Value="FOR RECEIVING" />
                                                                            <dx:ListEditItem Text="FOR RELEASING" Value="FOR RELEASING" />
                                                                        </Items>
                                                                        <ValidationSettings SetFocusOnError="true" ValidationGroup="ValForReceiv" Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" ErrorTextPosition="Right">
                                                                            <RequiredField ErrorText="Required" IsRequired="true" />
                                                                        </ValidationSettings>
                                                                    </PropertiesComboBox>
                                                                    <Settings AllowAutoFilter="False" AllowHeaderFilter="False" />
                                                                </dx:GridViewDataComboBoxColumn>
                                                            </Columns>
                                                        </dx:ASPxGridView>
                                                        <asp:SqlDataSource ID="datasrcCancelled" runat="server" ConnectionString='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient.ProviderName %>'
                                                            UpdateCommand='UPDATE Q_MAIN SET Q_STATUS = :Q_STATUS WHERE ID = :ID'>
                                                            <UpdateParameters>
                                                                <asp:Parameter Name="Q_STATUS" Type="String"></asp:Parameter>
                                                                <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                                            </UpdateParameters>
                                                        </asp:SqlDataSource>
                                                    </dx:PanelContent>
                                                </PanelCollection>
                                            </dx:ASPxPanel>
                                        </dx:PanelContent>
                                    </PanelCollection>
                                </dx:ASPxCallbackPanel>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                </TabPages>
            </dx:ASPxPageControl>
        </div>
    </div>
    <asp:SqlDataSource ID="datasrcStatus" runat="server" ConnectionString='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM APPLIC_STATUS'></asp:SqlDataSource>
   <%-- <asp:SqlDataSource ID="datasrcTransaction" runat="server" ConnectionString='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT ID, OFFICE_TRANS_NAME FROM TRANS_OFFICE"></asp:SqlDataSource>--%>



    <asp:SqlDataSource runat="server" ID="datasrcTransaction" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT ID, CLUSTER_NAME FROM DIVISION_CLUSTER WHERE ID = (SELECT PRESENT_DIV_CLUSTER FROM EMP_INFO WHERE USER_ID = :USER_ID)'>
        <SelectParameters>
            <asp:SessionParameter SessionField="USER_ID" Name="USER_ID" DefaultValue="123" />
        </SelectParameters>
    </asp:SqlDataSource>




</asp:Content>
