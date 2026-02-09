<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ManageAccounts.aspx.cs" Inherits="BIIS_PORTAL.oas.ManageAccounts" Async="true" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        let isDetailRowExpanded = new Array();

        function gvAccountsOnToolbarItemClick(s, e) {
            switch (e.item.name) {
                case 'ActivateAccount':
                    if (s.GetSelectedRowCount()) {
                        s.PerformCallback(e.item.name);
                    } else {
                        alert('Please select record before you proceed!');
                    }
            }
        }

        function gvAccountsOnEndCallback(s, e) {
            if (s.cpUpdateStatusMessage) {
                alert(s.cpUpdateStatusMessage);
                s.cpUpdateStatusMessage = null;
                s.UnselectRows();
                s.Refresh();
            }
        }

        function gvUserTransactionsOnCustomButtonClick(s, e) {
            window.open(`DownloadAppointmentSlip.aspx?id=${s.GetRowKey(e.visibleIndex)}`, '_parent');
        }

        function gvAccountsOnGetRowValues(val) {
            hdnId.Set('id', val[0]);
            lblEmailAddress.SetText(val[1]);
            pcChangePassword.Show();
        }

        function gvAccountsOnCustomButtonClick(s, e) {
            switch(e.buttonID) {
                case 'btnViewTransactions':
                    if (isDetailRowExpanded[e.visibleIndex] !== true)
                        s.ExpandDetailRow(e.visibleIndex);
                    else
                        s.CollapseDetailRow(e.visibleIndex);
                    break;
                case 'btnChangePassword':
                    s.GetRowValues(e.visibleIndex, 'Id;UserName', gvAccountsOnGetRowValues);
                    break;
            }
        }

        function gvAccountsOnDetailRowExpanding(s, e) {
            isDetailRowExpanded[e.visibleIndex] = true;
        }

        function gvAccountsOnDetailRowCollapsing(s, e) {
            isDetailRowExpanded[e.visibleIndex] = false;
        }

        function PasswordOnValidation(s, e) {
            let errorText = GetErrorText(s);
            if (errorText) {
                e.isValid = false;
                e.errorText = errorText;
            }
        }

        function GetErrorText(editor) {
            if (editor === txtNewPassword) {
                if (editor.GetValue().length < 6)
                    return 'Please enter a password at least 6 characters long.';
            } else if (editor === txtConfirmNewPassword) {
                if (txtNewPassword.GetText() !== txtConfirmNewPassword.GetText())
                    return "The password you entered do not match";
            }
            return "";
        }

        function btnSubmitChangePasswordOnClick(s, e) {
            if (ASPxClientEdit.ValidateGroup('vgChangePassword')) {
                cpChangePassword.PerformCallback();
            }
        }

        function cpChangePasswordOnEndCallback(s, e) {
            alert(s.cpChangePasswordResultMessage);
            pcChangePassword.Hide();
        }

        function pcChangePasswordOnClosing(s, e) {
            lblEmailAddress.SetText(null);
            ASPxClientEdit.ClearGroup('vgChangePassword');
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <div class="center-align">
                <h3>ONLINE APPOINTMENT SYSTEM</h3>
                <h4>MANAGE ACCOUNTS</h4>
                <hr />
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col s12">
            <dx:ASPxGridView runat="server" ID="gvAccounts" ClientInstanceName="gvAccounts" Width="100%" AutoGenerateColumns="False" KeyFieldName="Id" OnCustomUnboundColumnData="gvAccounts_CustomUnboundColumnData" OnCustomCallback="gvAccounts_CustomCallback">
                <ClientSideEvents ToolbarItemClick="gvAccountsOnToolbarItemClick" CustomButtonClick="gvAccountsOnCustomButtonClick" DetailRowExpanding="gvAccountsOnDetailRowExpanding" DetailRowCollapsing="gvAccountsOnDetailRowCollapsing" EndCallback="gvAccountsOnEndCallback" />
                <SettingsDetail ShowDetailRow="True" />
                <Styles>
                    <AlternatingRow Enabled="True" />
                    <Header Font-Bold="true" HorizontalAlign="Center" VerticalAlign="Middle"></Header>
                    <Cell HorizontalAlign="Center" VerticalAlign="Middle"></Cell>
                    <LoadingPanel BackColor="Transparent" CssClass="z-depth-0" Border-BorderWidth="0" />
                </Styles>
                <StylesToolbar>
                    <Style BackColor="#fcfcfc"></Style>
                </StylesToolbar>
                <SettingsLoadingPanel ImagePosition="Top" Mode="ShowAsPopup" />
                <Images>
                    <LoadingPanel Height="120px" Url="../../assets/images/rolling.svg" />
                </Images>
                <Settings ShowFilterRow="True" AutoFilterCondition="Contains" />
                <SettingsBehavior AllowFocusedRow="True" AllowSelectByRowClick="True" />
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
                    <dx:GridViewDataColumn FieldName="UserName" Caption="Email Address">
                    </dx:GridViewDataColumn>
                    <dx:GridViewDataColumn FieldName="ProfileInformation.FIRSTNAME" Visible="False">
                    </dx:GridViewDataColumn>
                    <dx:GridViewDataColumn FieldName="ProfileInformation.MIDDLENAME" Visible="False">
                    </dx:GridViewDataColumn>
                    <dx:GridViewDataColumn FieldName="ProfileInformation.LASTNAME" Visible="False">
                    </dx:GridViewDataColumn>
                    <dx:GridViewDataTextColumn Caption="Name" FieldName="FULLNAME" UnboundType="String">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="ACCOUNT_TYPE_ID" Caption="Account Type">
                        <PropertiesComboBox DataSourceID="dsAccountType" ValueField="ACCOUNT_TYPE_ID" TextField="ACCOUNT_TYPE_NAME" ValueType="System.String" />
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataCheckColumn FieldName="IS_CONFIRMED" Caption="Activated" SortOrder="Ascending" SortIndex="0">
                        <PropertiesCheckEdit ValueType="System.Boolean" />
                    </dx:GridViewDataCheckColumn>
                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date Created" SortIndex="1" SortOrder="Descending">
                        <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt" />
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewBandColumn Caption="Action">
                        <Columns>
                            <dx:GridViewCommandColumn Caption=" ">
                                <CustomButtons>
                                    <dx:GridViewCommandColumnCustomButton ID="btnViewTransactions" Text="View Transactions"></dx:GridViewCommandColumnCustomButton>
                                </CustomButtons>
                            </dx:GridViewCommandColumn>
                            <dx:GridViewCommandColumn Caption=" ">
                                <CustomButtons>
                                    <dx:GridViewCommandColumnCustomButton ID="btnChangePassword" Text="Change Password"></dx:GridViewCommandColumnCustomButton>
                                </CustomButtons>
                            </dx:GridViewCommandColumn>
                        </Columns>
                    </dx:GridViewBandColumn>
                </Columns>
                <Templates>
                    <DetailRow>
                        <div class="center-align">
                            <dx:ASPxLabel runat="server" Text="List of User Transactions" Font-Size="18" />
                        </div>
                        <br />
                        <br />
                        <dx:ASPxGridView runat="server" ID="gvUserTransactions" ClientInstanceName="gvUserTransactions" KeyFieldName="TRANSACTION_ID" Width="100%" OnBeforePerformDataSelect="gvUserTransactions_BeforePerformDataSelect">
                            <ClientSideEvents CustomButtonClick="gvUserTransactionsOnCustomButtonClick" />
                            <Styles>
                                <AlternatingRow Enabled="True" />
                                <Header Font-Bold="true" HorizontalAlign="Center" VerticalAlign="Middle"></Header>
                                <Cell HorizontalAlign="Center" VerticalAlign="Middle"></Cell>
                                <LoadingPanel BackColor="Transparent" CssClass="z-depth-0" Border-BorderWidth="0" />
                            </Styles>
                            <Settings ShowFilterRow="True" AutoFilterCondition="Contains" />
                            <SettingsBehavior AllowFocusedRow="True" />
                            <SettingsPager Visible="True" AlwaysShowPager="True" Position="TopAndBottom" EnableAdaptivity="True" />
                            <Columns>
                                <dx:GridViewDataColumn FieldName="TRANSACTION_ID" Visible="False" />
                                <dx:GridViewDataColumn FieldName="REFERENCE_NO" Caption="Reference No.">
                                </dx:GridViewDataColumn>
                                <dx:GridViewDataDateColumn FieldName="APPOINTMENT_DATE" Caption="Date of Appointment">
                                    <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt" />
                                </dx:GridViewDataDateColumn>
                                <dx:GridViewDataColumn FieldName="Office.OFFICE_NAME" Caption="Office">
                                </dx:GridViewDataColumn>
                                <dx:GridViewDataColumn FieldName="Service.SERVICE_NAME" Caption="Service">
                                </dx:GridViewDataColumn>
                                <dx:GridViewDataColumn FieldName="Service.SERVICE_LOCATION" Caption="Location">
                                </dx:GridViewDataColumn>
                                <dx:GridViewDataColumn FieldName="AppStatus.STATUS_DESC" Caption="Status">
                                </dx:GridViewDataColumn>
                                <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date Created" SortOrder="Descending">
                                    <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt" />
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
        </div>
    </div>
    <dx:ASPxPopupControl runat="server" ID="pcChangePassword" ClientInstanceName="pcChangePassword" Modal="true" CloseOnEscape="true" PopupVerticalAlign="WindowCenter" PopupHorizontalAlign="WindowCenter" CloseAction="CloseButton" Width="700" Height="700" AutoUpdatePosition="true" ScrollBars="Auto" HeaderText="Change Password" ShowFooter="False" PopupAnimationType="Fade">
        <ClientSideEvents Closing="pcChangePasswordOnClosing" />
        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle"></HeaderStyle>
        <SettingsAdaptivity Mode="Always" HorizontalAlign="WindowCenter" VerticalAlign="WindowCenter"></SettingsAdaptivity>
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel runat="server" ID="cpChangePassword" ClientInstanceName="cpChangePassword" Width="100%" OnCallback="cpChangePassword_Callback">
                    <ClientSideEvents EndCallback="cpChangePasswordOnEndCallback" />
                    <PanelCollection>
                        <dx:PanelContent runat="server">
                            <dx:ASPxFormLayout runat="server" ID="flChangePassword" ClientInstanceName="flChangePassword" Width="100%">
                                <SettingsItemCaptions Location="Top" />
                                <SettingsAdaptivity GridSettings-StretchLastItem="True" />
                                <Items>
                                    <dx:LayoutItem ShowCaption="False">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxHiddenField runat="server" ID="hdnId" ClientInstanceName="hdnId"></dx:ASPxHiddenField>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Email Address">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ID="lblEmailAddress" ClientInstanceName="lblEmailAddress" Width="100%" Font-Bold="True" Font-Size="Medium"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="New Password">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxTextBox runat="server" ID="txtNewPassword" ClientInstanceName="txtNewPassword" Width="100%" Password="True">
                                                    <ValidationSettings SetFocusOnError="True" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgChangePassword" Display="Dynamic">
                                                        <RequiredField IsRequired="True" ErrorText="The value is required" />
                                                    </ValidationSettings>
                                                    <ClientSideEvents Validation="PasswordOnValidation" />
                                                </dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Confirm New Password">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox ID="txtConfirmNewPassword" runat="server" ClientInstanceName="txtConfirmNewPassword" Password="True" Width="100%">
                                                    <ValidationSettings SetFocusOnError="True" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgChangePassword" Display="Dynamic">
                                                        <RequiredField IsRequired="True" ErrorText="The value is required" />
                                                    </ValidationSettings>
                                                    <ClientSideEvents Validation="PasswordOnValidation" />
                                                </dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ShowCaption="False">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxButton runat="server" ID="btnSubmitChangePassword" ClientInstanceName="btnSubmitChangePassword" Width="100%" Height="50px" Text="Submit &#xf1d9;" AutoPostBack="False" UseSubmitBehavior="True">
                                                    <ClientSideEvents Click="btnSubmitChangePasswordOnClick" />
                                                </dx:ASPxButton>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>
                            </dx:ASPxFormLayout>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
    <asp:SqlDataSource runat="server" ID="dsAccountType" ConnectionString='<%$ ConnectionStrings:BI_OAS %>' ProviderName='<%$ ConnectionStrings:BI_OAS.ProviderName %>' SelectCommand="SELECT * FROM ACCOUNT_TYPE WHERE IS_DELETED = 0 ORDER BY ACCOUNT_TYPE_NAME" />
</asp:Content>
