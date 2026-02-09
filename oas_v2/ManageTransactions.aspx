<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ManageTransactions.aspx.cs" Inherits="BIIS_PORTAL.oas_v2.ManageTransactions" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function btnSearchOnClick(s, e) {
            if (ASPxClientEdit.ValidateGroup('vgSearch')) {
                gvTransactions.Refresh();
            }
        }

        function gvTransactionsOnCustomButtonClick(s, e) {
            switch (e.buttonID) {
                case 'rowUpdateStatus':
                    s.GetRowValues(e.visibleIndex, 'TRANSACTION_ID;REFERENCE_NO;STATUS_ID', gvTransactionsOnGetRowValues);
                    break;
            }
        }

        function gvTransactionsOnGetRowValues(val) {
            hdnUpdateStatusId.Set('TRANSACTION_ID', val[0]);
            txtUpdateStatusReferenceNo.SetValue(val[1]);
            txtUpdateStatusCurrentStatus.SetValue(val[2]);
            pcUpdateStatus.Show();
        }

        function cpUpdateStatusOnEndCallback(s, e) {
            if (s.cpMessage) {
                alert(s.cpMessage);
                s.cpMessage = null;
            }
        }

        function btnUpdateStatusOnClick(s, e) {
            if (ASPxClientEdit.ValidateGroup('vgUpdateStatus')) {
                cpUpdateStatus.PerformCallback();
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <div class="center-align">
                <img id="imgLogo" src="<%= ResolveUrl("~/assets/images/bi_logo_embossed.png") %>" alt="BI Logo" />
                <h4>BUREAU OF IMMIGRATION</h4>
                <h4>REPUBLIC OF THE PHILIPPINES</h4>
                <h4>E-SERVICES TRANSACTIONS</h4>
            </div>
        </div>
    </div>
    <hr />
    <div class="row">
        <div class="col s12">
            <div class="card">
                <dx:ASPxFormLayout runat="server" ID="flSearch" ClientInstanceName="flSearch" Width="100%">
                    <SettingsItemCaptions Location="Top" />
                    <Items>
                        <dx:LayoutItem Caption="Email Address">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <dx:ASPxTextBox runat="server" ID="txtEmailAddress" ClientInstanceName="txtEmailAddress" NullText="Email Address" NullTextDisplayMode="UnfocusedAndFocused" Width="100%">
                                        <ValidationSettings ValidationGroup="vgSearch" Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                            <ErrorFrameStyle Wrap="True" />
                                        </ValidationSettings>
                                    </dx:ASPxTextBox>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>

                        <dx:LayoutItem Caption="Reference Number">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <dx:ASPxTextBox runat="server" ID="txtReferenceNo" ClientInstanceName="txtReferenceNo" NullText="Reference Number" NullTextDisplayMode="UnfocusedAndFocused" Width="100%">
                                        <ValidationSettings ValidationGroup="vgSearch" Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                            <ErrorFrameStyle Wrap="True" />
                                        </ValidationSettings>
                                    </dx:ASPxTextBox>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>

                        <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <dx:ASPxButton runat="server" ID="btnSearch" ClientInstanceName="btnSearch" Width="150px" Height="50px" Text="Search &#xf002;" AutoPostBack="False" UseSubmitBehavior="False">
                                        <ClientSideEvents Click="btnSearchOnClick" />
                                    </dx:ASPxButton>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                    </Items>
                </dx:ASPxFormLayout>
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col s12">
            <div class="card">
                <dx:ASPxGridView runat="server" ID="gvTransactions" ClientInstanceName="gvTransactions" Width="100%" KeyFieldName="TRANSACTION_ID" AutoGenerateColumns="False">
                    <ClientSideEvents CustomButtonClick="gvTransactionsOnCustomButtonClick"></ClientSideEvents>
                    <Styles>
                        <AlternatingRow Enabled="True" />
                        <Header Font-Bold="true" HorizontalAlign="Center" VerticalAlign="Middle"></Header>
                        <Cell HorizontalAlign="Center" VerticalAlign="Middle"></Cell>
                        <LoadingPanel BackColor="Transparent" CssClass="z-depth-0" Border-BorderWidth="0" />
                    </Styles>
                    <Settings AutoFilterCondition="Contains" ShowHeaderFilterButton="True" ShowFooter="True" ShowFilterBar="Visible" ShowHeaderFilterBlankItems="True" />
                    <StylesToolbar>
                        <Style BackColor="#fcfcfc"></Style>
                    </StylesToolbar>
                    <SettingsLoadingPanel ImagePosition="Top" Mode="ShowAsPopup" />
                    <Images>
                        <LoadingPanel Height="120px" Url="../../assets/images/rolling.svg" />
                    </Images>
                    <SettingsBehavior AllowFocusedRow="True" AllowSelectByRowClick="True" />
                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                    </SettingsPager>
                    <Columns>
                        <dx:GridViewDataTextColumn FieldName="TRANSACTION_ID" Visible="False" />
                        <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="Reference No."></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn Caption="Name" FieldName="AppUser.AppProfileInformation.FullName"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="AppUser.UserName" Caption="Email Address"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataComboBoxColumn FieldName="AppUser.ACCOUNT_TYPE_ID" Caption="Account Type">
                            <PropertiesComboBox ValueType="System.String" Width="100%" NullDisplayText="N/A" ValueField="ACCOUNT_TYPE_ID" TextField="ACCOUNT_TYPE_NAME" DataSourceID="dsAccountType"></PropertiesComboBox>
                        </dx:GridViewDataComboBoxColumn>
                        <dx:GridViewDataComboBoxColumn FieldName="OFFICE_ID" Caption="Office">
                            <PropertiesComboBox ValueType="System.String" Width="100%" NullDisplayText="N/A" ValueField="OFFICE_ID" TextField="OFFICE_NAME" DataSourceID="dsOffices"></PropertiesComboBox>
                        </dx:GridViewDataComboBoxColumn>
                        <dx:GridViewDataComboBoxColumn FieldName="SERVICE_ID" Caption="Service">
                            <PropertiesComboBox ValueType="System.String" Width="100%" NullDisplayText="N/A" ValueField="SERVICE_ID" TextField="SERVICE_NAME" DataSourceID="dsServices"></PropertiesComboBox>
                        </dx:GridViewDataComboBoxColumn>
                        <dx:GridViewDataDateColumn FieldName="APPOINTMENT_DATE" Caption="Date of Appointment" SortIndex="0" SortOrder="Ascending">
                            <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt" EditFormat="Custom" EditFormatString="MMMM dd, yyyy hh:mm tt" NullDisplayText="N/A" />
                        </dx:GridViewDataDateColumn>
                        <dx:GridViewDataComboBoxColumn FieldName="STATUS_ID" Caption="Status">
                            <PropertiesComboBox ValueType="System.String" Width="100%" NullDisplayText="N/A" ValueField="ID" TextField="STATUS_DESC" DataSourceID="dsAppStatus"></PropertiesComboBox>
                        </dx:GridViewDataComboBoxColumn>
                        <dx:GridViewDataDateColumn FieldName="DATE_UPDATED" Caption="Date Updated" SortOrder="Descending" SortIndex="1">
                            <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt" EditFormat="Custom" EditFormatString="MMMM dd, yyyy hh:mm tt" NullDisplayText="N/A" />
                        </dx:GridViewDataDateColumn>
                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date Created" SortOrder="Descending" SortIndex="0">
                            <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt" EditFormat="Custom" EditFormatString="MMMM dd, yyyy hh:mm tt" />
                        </dx:GridViewDataDateColumn>
                        <dx:GridViewCommandColumn Caption="Update Status">
                            <CustomButtons>
                                <dx:GridViewCommandColumnCustomButton ID="rowUpdateStatus" Text="Update Status"></dx:GridViewCommandColumnCustomButton>
                            </CustomButtons>
                        </dx:GridViewCommandColumn>
                    </Columns>
                </dx:ASPxGridView>
            </div>
        </div>
    </div>
    <dx:ASPxPopupControl runat="server" ID="pcUpdateStatus" ClientInstanceName="pcUpdateStatus" Modal="true" CloseOnEscape="true" PopupVerticalAlign="WindowCenter" PopupHorizontalAlign="WindowCenter" CloseAction="CloseButton" Width="700" AutoUpdatePosition="true" ScrollBars="Auto" HeaderText="Update Status" ShowFooter="False" PopupAnimationType="Fade">
        <SettingsAdaptivity Mode="Always" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel runat="server" ID="cpUpdateStatus" ClientInstanceName="cpUpdateStatus" Width="100%" OnCallback="cpUpdateStatus_OnCallback">
                    <ClientSideEvents EndCallback="cpUpdateStatusOnEndCallback" />
                    <PanelCollection>
                        <dx:PanelContent runat="server">
                            <dx:ASPxFormLayout runat="server" ID="flUpdateStatus" ClientInstanceName="flUpdateStatus" Width="100%" ColumnCount="12">
                                <SettingsItemCaptions Location="Top" />
                                <SettingsAdaptivity GridSettings-StretchLastItem="True" />
                                <Items>
                                    <dx:LayoutItem ShowCaption="False" ColumnSpan="12">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxHiddenField runat="server" ID="hdnUpdateStatusId" ClientInstanceName="hdnUpdateStatusId"></dx:ASPxHiddenField>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Reference No." ColumnSpan="12">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox runat="server" ID="txtUpdateStatusReferenceNo" ClientInstanceName="txtUpdateStatusReferenceNo" Width="100%" NullText="Reference No." NullTextDisplayMode="UnfocusedAndFocused" ClientReadOnly="True">
                                                    <ValidationSettings Display="Dynamic" ValidationGroup="vgUpdateStatus" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                        <ErrorFrameStyle Wrap="True" />
                                                    </ValidationSettings>
                                                </dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Current Status" ColumnSpan="12">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox runat="server" ID="txtUpdateStatusCurrentStatus" ClientInstanceName="txtUpdateStatusCurrentStatus" Width="100%" NullText="Current Status" NullTextDisplayMode="UnfocusedAndFocused" ClientReadOnly="True">
                                                    <ValidationSettings Display="Dynamic" ValidationGroup="vgUpdateStatus" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                        <ErrorFrameStyle Wrap="True" />
                                                    </ValidationSettings>
                                                </dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Status" ColumnSpan="12">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxComboBox runat="server" ID="cmbUpdateStatusStatus" ClientInstanceName="cmbUpdateStatusStatus" Width="100%" NullText="Status" NullTextDisplayMode="UnfocusedAndFocused" AllowNull="True" DataSourceID="dsUpdateStatusAppStatus" TextField="STATUS_DESC" ValueField="ID" ValueType="System.String">
                                                    <ValidationSettings Display="Dynamic" ValidationGroup="vgUpdateStatus" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                        <ErrorFrameStyle Wrap="True" />
                                                    </ValidationSettings>
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ShowCaption="False" ColumnSpan="12" HorizontalAlign="Right">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxButton runat="server" ID="btnUpdateStatus" ClientInstanceName="btnUpdateStatus" Width="100%" Height="50px" Text="Update Status &#xf1d9;" AutoPostBack="False" UseSubmitBehavior="False">
                                                    <ClientSideEvents Click="btnUpdateStatusOnClick" />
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
    <asp:SqlDataSource runat="server" ID="dsAppStatus" ConnectionString='<%$ ConnectionStrings:BI_OAS %>' ProviderName='<%$ ConnectionStrings:BI_OAS.ProviderName %>' SelectCommand="SELECT * FROM APP_STATUS WHERE IS_DELETED = 0 ORDER BY ID ASC" />
    <asp:SqlDataSource runat="server" ID="dsUpdateStatusAppStatus" ConnectionString='<%$ ConnectionStrings:BI_OAS %>' ProviderName='<%$ ConnectionStrings:BI_OAS.ProviderName %>' SelectCommand="SELECT * FROM APP_STATUS WHERE ID IN ('0', '3', '6', '20', '33', '99') AND IS_DELETED = 0 ORDER BY ID ASC" />
    <asp:SqlDataSource runat="server" ID="dsOffices" ConnectionString='<%$ ConnectionStrings:BI_OAS %>' ProviderName='<%$ ConnectionStrings:BI_OAS.ProviderName %>' SelectCommand="SELECT * FROM OFFICES WHERE IS_DELETED = 0 ORDER BY OFFICE_NAME" />
    <asp:SqlDataSource runat="server" ID="dsServices" ConnectionString='<%$ ConnectionStrings:BI_OAS %>' ProviderName='<%$ ConnectionStrings:BI_OAS.ProviderName %>' SelectCommand="SELECT * FROM SERVICES WHERE IS_DELETED = 0 ORDER BY SERVICE_NAME" />
</asp:Content>
