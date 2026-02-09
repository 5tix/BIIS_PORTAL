<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="accounts.aspx.cs" Inherits="BIIS_PORTAL.oas.accounts" Async="true" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function gvAccountsToolbarItemClick(s, e) {
            switch (e.item.name) {
            case 'ActivateAccount':
                    if (s.GetSelectedRowCount()) {
                        s.PerformCallback(e.item.name);
                    } else {
                        alert('Please select record before you proceed!');
                    }
            }
        }

        function gvAccountsEndCallback(s, e) {
            if (s.cpUpdateStatusMessage) {
                alert(s.cpUpdateStatusMessage);
                s.cpUpdateStatusMessage = null;
                s.UnselectRows();
                s.Refresh();
            }
        }

        function gvUserTransactionsGetRowValues(val) {
            window.open(`DownloadAppointmentSlip.aspx?TransactionId=${val}&DownloadTime=${new Date().getTime()}`, '_parent');
        }

        function gvUserTransactionsCustomButtonClick(s, e) {
            s.GetRowValues(e.visibleIndex, 'TRANSACTION_ID', gvUserTransactionsGetRowValues);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <div class="center-align">
                <h3>ONLINE APPOINTMENT SYSTEM</h3>
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col s12">
            <dx:ASPxPageControl Width="100%" ID="pageControl" ClientInstanceName="pageControl" runat="server" ActiveTabIndex="0" AutoPostBack="True" OnActiveTabChanged="pageControl_ActiveTabChanged">
                <TabPages>
                    <dx:TabPage Name="Accounts" Text="Accounts">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:ASPxGridView runat="server" ID="gvAccounts" ClientInstanceName="gvAccounts" Width="100%" AutoGenerateColumns="False" KeyFieldName="Id" OnCustomCallback="gvAccounts_CustomCallback">
                                    <SettingsDetail ShowDetailRow="True" AllowOnlyOneMasterRowExpanded="True" />
                                    <Styles>
                                        <AlternatingRow Enabled="True" />
                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        <LoadingPanel BackColor="Transparent" CssClass="z-depth-0" Border-BorderWidth="0" />
                                    </Styles>
                                    <StylesToolbar>
                                        <Style BackColor="#fcfcfc"></Style>
                                    </StylesToolbar>
                                    <SettingsLoadingPanel ImagePosition="Top" Mode="ShowAsPopup" />
                                    <Images>
                                        <LoadingPanel Height="120px" Url="../../assets/images/rolling.svg" />
                                    </Images>
                                    <ClientSideEvents ToolbarItemClick="gvAccountsToolbarItemClick" EndCallback="gvAccountsEndCallback" />
                                    <Settings ShowFilterRow="True" />
                                    <SettingsBehavior AllowSelectByRowClick="True" />
                                    <SettingsPager SEOFriendly="Enabled" Visible="True" AlwaysShowPager="True" Position="TopAndBottom" EnableAdaptivity="True" />
                                    <Toolbars>
                                        <dx:GridViewToolbar>
                                            <Items>
                                                <dx:GridViewToolbarItem Name="ActivateAccount" Text="Activate Account" BeginGroup="True">
                                                    <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Height="50px" />
                                                    <Image IconID="content_checkbox_16x16office2013" />
                                                </dx:GridViewToolbarItem>
                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="True">
                                                    <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Height="50px" />
                                                </dx:GridViewToolbarItem>
                                            </Items>
                                        </dx:GridViewToolbar>
                                    </Toolbars>
                                    <Columns>
                                        <dx:GridViewCommandColumn ShowSelectCheckbox="True" SelectAllCheckboxMode="Page" />
                                        <dx:GridViewDataColumn FieldName="Id" Visible="False" />
                                        <dx:GridViewDataComboBoxColumn FieldName="ACCOUNT_TYPE_ID" Caption="Account Type">
                                            <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                            <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                            <PropertiesComboBox DataSourceID="dsAccountType" ValueField="ACCOUNT_TYPE_ID" TextField="ACCOUNT_TYPE_NAME" ValueType="System.String" />
                                        </dx:GridViewDataComboBoxColumn>
                                        <dx:GridViewDataColumn FieldName="UserName" Caption="Email Address">
                                            <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                            <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                        </dx:GridViewDataColumn>
                                        <dx:GridViewDataColumn FieldName="ProfileInformation.FIRSTNAME" Caption="First Name">
                                            <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                            <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                        </dx:GridViewDataColumn>
                                        <dx:GridViewDataColumn FieldName="ProfileInformation.MIDDLENAME" Caption="Middle Name">
                                            <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                            <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                        </dx:GridViewDataColumn>
                                        <dx:GridViewDataColumn FieldName="ProfileInformation.LASTNAME" Caption="Last Name">
                                            <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                            <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                        </dx:GridViewDataColumn>
                                        <dx:GridViewDataCheckColumn FieldName="IS_CONFIRMED" Caption="Activated" SortOrder="Ascending" SortIndex="0">
                                            <PropertiesCheckEdit ValueType="System.Boolean" />
                                            <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                            <HeaderStyle HorizontalAlign="Center" />
                                        </dx:GridViewDataCheckColumn>
                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date Added" SortIndex="1" SortOrder="Descending">
                                            <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt" />
                                            <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                            <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                        </dx:GridViewDataDateColumn>
                                    </Columns>
                                    <Templates>
                                        <DetailRow>
                                            <div class="center-align">
                                                <dx:ASPxLabel runat="server" Text="List of User Transactions" Font-Size="18" />
                                            </div>
                                            <br />
                                            <br />
                                            <dx:ASPxGridView runat="server" ID="gvUserTransactions" ClientInstanceName="gvUserTransactions" KeyFieldName="TRANSACTION_ID" Width="100%" OnBeforePerformDataSelect="gvUserTransactions_BeforePerformDataSelect">
                                                <ClientSideEvents CustomButtonClick="gvUserTransactionsCustomButtonClick" />
                                                <SettingsBehavior AllowSelectByRowClick="true" />
                                                <Columns>
                                                    <dx:GridViewDataColumn FieldName="TRANSACTION_ID" Visible="False" />
                                                    <dx:GridViewDataColumn FieldName="REFERENCE_NO" Caption="Reference No.">
                                                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                                    </dx:GridViewDataColumn>
                                                    <dx:GridViewDataDateColumn FieldName="APPOINTMENT_DATE" Caption="Date of Appointment">
                                                        <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt" />
                                                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                                    </dx:GridViewDataDateColumn>
                                                    <dx:GridViewDataColumn FieldName="Office.OFFICE_NAME" Caption="Office">
                                                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                                    </dx:GridViewDataColumn>
                                                    <dx:GridViewDataColumn FieldName="Service.SERVICE_NAME" Caption="Service">
                                                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                                    </dx:GridViewDataColumn>
                                                    <dx:GridViewDataColumn FieldName="Service.SERVICE_LOCATION" Caption="Location">
                                                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                                    </dx:GridViewDataColumn>
                                                    <dx:GridViewDataColumn FieldName="AppStatus.STATUS_DESC" Caption="Status">
                                                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                                    </dx:GridViewDataColumn>
                                                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date Created" SortOrder="Descending">
                                                        <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt" />
                                                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                                    </dx:GridViewDataDateColumn>
                                                    <dx:GridViewCommandColumn Caption="Print">
                                                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                                        <CustomButtons>
                                                            <dx:GridViewCommandColumnCustomButton ID="btnPrintTransaction" Text=" " Image-IconID="print_print_16x16office2013" />
                                                        </CustomButtons>
                                                    </dx:GridViewCommandColumn>
                                                </Columns>
                                            </dx:ASPxGridView>
                                        </DetailRow>
                                    </Templates>
                                </dx:ASPxGridView>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                </TabPages>
            </dx:ASPxPageControl>
        </div>
    </div>
    <asp:SqlDataSource runat="server" ID="dsAccountType" ConnectionString='<%$ ConnectionStrings:BI_OAS %>' ProviderName='<%$ ConnectionStrings:BI_OAS.ProviderName %>' SelectCommand="SELECT * FROM ACCOUNT_TYPE WHERE IS_DELETED = 0" />
</asp:Content>
