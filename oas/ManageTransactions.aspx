<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ManageTransactions.aspx.cs" Inherits="BIIS_PORTAL.oas.ManageTransactions" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style>
        .btnGenerateReport {
            margin-right: 10px;
        }

        .dxflRequired_MaterialCompact {
            color: red;
        }
    </style>
    <script type="text/javascript">
        function gvCancelledTransactionsOnToolbarItemClick(s, e) {
            switch (e.item.name) {
                case "tbCancelTransactions":
                    pcCancelTransactions.Show();
                    break;

            }
        }

        function cpCancelTransactionsOnEndCallback(s, e) {
            ASPxClientEdit.ClearGroup("vgCancelTransactions");
            setTimeout(function () {
                lblCancelTransactionsMessage.SetText(null);
                lblCancelTransactionsMessage.SetVisible(false);
            }, 8000);
        }

        function btnCancelTransactionsSubmitOnClick(s, e) {
            if (confirm("Are you sure do you want to proceed? This cannot be undone.")) {
                if (ASPxClientEdit.ValidateGroup('vgCancelTransactions')) {
                    cpCancelTransactions.PerformCallback();
                }
            }
        }

        function pcCancelTransactionsOnClosing(s, e) {
            ASPxClientEdit.ClearGroup("vgCancelTransactions");
            gvCancelledTransactions.Refresh();
        }

        function btnFilterIndividualOnClick(s, e) {
            if (ASPxClientEdit.ValidateGroup('vgFilterIndividual')) {
                gvIndividualTransactions.PerformCallback();
            }
        }

        function btnFilterLiaisonOfficerOnClick(s, e) {
            if (ASPxClientEdit.ValidateGroup('vgFilterLiaisonOfficer')) {
                gvLiaisonOfficerTransactions.PerformCallback();
            }
        }

        function gvIndividualTransactionsOnCustomButtonClick(s, e) {
            window.open(`DownloadAppointmentSlip.aspx?id=${s.GetRowKey(e.visibleIndex)}`, '_parent');
        }

        function gvLiaisonOfficerTransactionsOnCustomButtonClick(s, e) {
            window.open(`DownloadAppointmentSlip.aspx?id=${s.GetRowKey(e.visibleIndex)}`, '_parent');
        }

        function btnFilterIndividualGenerateReportOnClick(s, e) {
            if (ASPxClientEdit.ValidateGroup('vgFilterIndividual')) {
                callbackPrintIndividualTransactions.PerformCallback();
            }
        }

        function callbackPrintIndividualTransactionsOnEndCallback(s, e) {
            window.open('PrintDailyTransactions.aspx', '_blank');
        }

        function callbackPrintLiaisonOfficerOnEndCallback(s, e) {
            window.open('PrintDailyTransactions.aspx', '_blank');
        }

        function btnFilterLiaisonOfficerGenerateReportOnClick(s, e) {
            if (ASPxClientEdit.ValidateGroup('vgFilterLiaisonOfficer')) {
                callbackPrintLiaisonOfficer.PerformCallback();
            }
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <div class="center-align">
                <h3>ONLINE APPOINTMENT SYSTEM</h3>
                <h4>MANAGE TRANSACTIONS</h4>
                <hr />
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col s12">
            <dx:ASPxPageControl runat="server" ID="pcManagetransactions" ClientInstanceName="pcManagetransactions" Width="100%" ActiveTabIndex="0">
                <TabPages>
                    <dx:TabPage Name="Individual" Text="Individual">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <div class="row">
                                    <div class="col s12">
                                        <div class="card-panel">
                                            <dx:ASPxFormLayout runat="server" ID="flFilterIndividual" ClientInstanceName="flFilterIndividual" Width="100%">
                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" GridSettings-StretchLastItem="True">
                                                </SettingsAdaptivity>
                                                <SettingsItemCaptions Location="Top" />
                                                <Items>
                                                    <dx:LayoutItem Caption="Encoded From">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                <dx:ASPxDateEdit runat="server" ID="deFilterIndividualFrom" ClientInstanceName="deFilterIndividualFrom" Width="100%" DisplayFormatString="MMMM dd, yyyy" EditFormat="Custom" EditFormatString="MM/dd/yyyy" NullText="Format: (mm/dd/yyyy)" NullTextDisplayMode="UnfocusedAndFocused">
                                                                    <ValidationSettings ValidationGroup="vgFilterIndividual" Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom">
                                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                                    </ValidationSettings>
                                                                </dx:ASPxDateEdit>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem Caption="Encoded To">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                <dx:ASPxDateEdit runat="server" ID="deFilterIndividualTo" ClientInstanceName="deFilterIndividualTo" Width="100%" DisplayFormatString="MMMM dd, yyyy" EditFormat="Custom" EditFormatString="MM/dd/yyyy" NullText="Format: (mm/dd/yyyy)" NullTextDisplayMode="UnfocusedAndFocused">
                                                                    <ValidationSettings ValidationGroup="vgFilterIndividual" Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom">
                                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                                    </ValidationSettings>
                                                                </dx:ASPxDateEdit>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem Caption="Office">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                <dx:ASPxComboBox runat="server" ID="cmbFilterIndividualOffice" ClientInstanceName="cmbFilterIndividualOffice" Width="100%" ValueField="OFFICE_ID" TextField="OFFICE_NAME" DataSourceID="dsOffice" Height="50">
                                                                    <ValidationSettings ValidationGroup="vgFilterIndividual" Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom">
                                                                    </ValidationSettings>
                                                                </dx:ASPxComboBox>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem Caption="Service">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                <dx:ASPxComboBox runat="server" ID="cmbFilterIndividualService" ClientInstanceName="cmbFilterIndividualService" Width="100%" ValueField="SERVICE_ID" TextField="SERVICE_NAME" DataSourceID="dsService" Height="50">
                                                                    <ValidationSettings ValidationGroup="vgFilterIndividual" Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom">
                                                                    </ValidationSettings>
                                                                </dx:ASPxComboBox>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem HorizontalAlign="Right" ShowCaption="False">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                <dx:ASPxButton runat="server" ID="btnFilterIndividualGenerateReport" ClientInstanceName="btnFilterIndividualGenerateReport" Width="150px" Height="50px" BackColor="Gray" Text="Generate Report" AutoPostBack="False" UseSubmitBehavior="False" CssClass="btnGenerateReport">
                                                                    <ClientSideEvents Click="btnFilterIndividualGenerateReportOnClick" />
                                                                </dx:ASPxButton>
                                                                <dx:ASPxButton runat="server" ID="btnFilterIndividual" ClientInstanceName="btnFilterIndividual" Width="150px" Height="50px" Text="Filter &#xf002;" AutoPostBack="False" UseSubmitBehavior="False">
                                                                    <ClientSideEvents Click="btnFilterIndividualOnClick" />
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
                                        <div class="card-panel">
                                            <dx:ASPxCallback runat="server" ID="callbackPrintIndividualTransactions" ClientInstanceName="callbackPrintIndividualTransactions" OnCallback="callbackPrintIndividualTransactions_Callback">
                                                <ClientSideEvents EndCallback="callbackPrintIndividualTransactionsOnEndCallback" />
                                            </dx:ASPxCallback>
                                            <dx:ASPxGridView runat="server" ID="gvIndividualTransactions" ClientInstanceName="gvIndividualTransactions" Width="100%" KeyFieldName="TRANSACTION_ID" AutoGenerateColumns="False" OnCustomUnboundColumnData="gvIndividualTransactions_CustomUnboundColumnData" OnCustomCallback="gvIndividualTransactions_CustomCallback" OnDataBinding="gvIndividualTransactions_DataBinding">
                                                <ClientSideEvents CustomButtonClick="gvIndividualTransactionsOnCustomButtonClick" />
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
                                                <SettingsBehavior AllowFocusedRow="True" AllowSelectByRowClick="True" />
                                                <SettingsPager Visible="True" AlwaysShowPager="True" Position="TopAndBottom" EnableAdaptivity="True" />
                                                <Columns>
                                                    <dx:GridViewDataTextColumn FieldName="TRANSACTION_ID" Visible="False" />
                                                    <dx:GridViewDataTextColumn FieldName="User.ProfileInformation.FIRSTNAME" Visible="False">
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="User.ProfileInformation.MIDDLENAME" Visible="False">
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="User.ProfileInformation.LASTNAME" Visible="False">
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn Caption="Name" FieldName="FULLNAME" UnboundType="String" SortIndex="1" SortOrder="Ascending">
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="Reference No.">
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataComboBoxColumn FieldName="OFFICE_ID" Caption="Office">
                                                        <PropertiesComboBox DataSourceID="dsOffice" ValueField="OFFICE_ID" TextField="OFFICE_NAME" ValueType="System.String" />
                                                    </dx:GridViewDataComboBoxColumn>
                                                    <dx:GridViewDataComboBoxColumn FieldName="SERVICE_ID" Caption="Service">
                                                        <PropertiesComboBox DataSourceID="dsService" ValueField="SERVICE_ID" TextField="SERVICE_NAME" ValueType="System.String" />
                                                    </dx:GridViewDataComboBoxColumn>
                                                    <dx:GridViewDataDateColumn FieldName="APPOINTMENT_DATE" Caption="Date of Appointment" SortIndex="0" SortOrder="Ascending">
                                                        <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt" EditFormat="Custom" EditFormatString="MMMM dd, yyyy hh:mm tt" />
                                                    </dx:GridViewDataDateColumn>
                                                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date Encoded">
                                                        <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt" EditFormat="Custom" EditFormatString="MMMM dd, yyyy hh:mm tt" />
                                                    </dx:GridViewDataDateColumn>
                                                </Columns>
                                            </dx:ASPxGridView>
                                        </div>
                                    </div>
                                </div>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Name="LiaisonOfficer" Text="Liaison Officer">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <div class="row">
                                    <div class="col s12">
                                        <div class="card-panel">
                                            <dx:ASPxFormLayout runat="server" ID="flFilterLiaisonOfficer" ClientInstanceName="flFilterLiaisonOfficer" Width="100%">
                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" GridSettings-StretchLastItem="True">
                                                </SettingsAdaptivity>
                                                <SettingsItemCaptions Location="Top" />
                                                <Items>
                                                    <dx:LayoutItem Caption="Encoded From">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                <dx:ASPxDateEdit runat="server" ID="deFilterLiaisonOfficerFrom" ClientInstanceName="deFilterLiaisonOfficerFrom" Width="100%" DisplayFormatString="MMMM dd, yyyy" EditFormat="Custom" EditFormatString="MM/dd/yyyy" NullText="Format: (mm/dd/yyyy)" NullTextDisplayMode="UnfocusedAndFocused">
                                                                    <ValidationSettings ValidationGroup="vgFilterLiaisonOfficer" Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom">
                                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                                    </ValidationSettings>
                                                                </dx:ASPxDateEdit>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem Caption="Encoded To">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                <dx:ASPxDateEdit runat="server" ID="deFilterLiaisonOfficerTo" ClientInstanceName="deFilterLiaisonOfficerTo" Width="100%" DisplayFormatString="MMMM dd, yyyy" EditFormat="Custom" EditFormatString="MM/dd/yyyy" NullText="Format: (mm/dd/yyyy)" NullTextDisplayMode="UnfocusedAndFocused">
                                                                    <ValidationSettings ValidationGroup="vgFilterLiaisonOfficer" Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom">
                                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                                    </ValidationSettings>
                                                                </dx:ASPxDateEdit>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem Caption="Office">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                <dx:ASPxComboBox runat="server" ID="cmbFilterLiaisonOfficerOffice" ClientInstanceName="cmbFilterLiaisonOfficerOffice" Width="100%" ValueField="OFFICE_ID" TextField="OFFICE_NAME" DataSourceID="dsOffice" Height="50">
                                                                    <ValidationSettings ValidationGroup="vgFilterLiaisonOfficer" Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom">
                                                                    </ValidationSettings>
                                                                </dx:ASPxComboBox>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem Caption="Service">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                <dx:ASPxComboBox runat="server" ID="cmbFilterLiaisonOfficerService" ClientInstanceName="cmbFilterLiaisonOfficerService" Width="100%" ValueField="SERVICE_ID" TextField="SERVICE_NAME" DataSourceID="dsService" Height="50">
                                                                    <ValidationSettings ValidationGroup="vgFilterLiaisonOfficer" Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom">
                                                                    </ValidationSettings>
                                                                </dx:ASPxComboBox>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem HorizontalAlign="Right" ShowCaption="False">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                <dx:ASPxButton runat="server" ID="btnFilterLiaisonOfficerGenerateReport" ClientInstanceName="btnFilterLiaisonOfficerGenerateReport" Width="150px" Height="50px" BackColor="Gray" Text="Generate Report" AutoPostBack="False" UseSubmitBehavior="False" CssClass="btnGenerateReport">
                                                                    <ClientSideEvents Click="btnFilterLiaisonOfficerGenerateReportOnClick" />
                                                                </dx:ASPxButton>
                                                                <dx:ASPxButton runat="server" ID="btnFilterLiaisonOfficer" ClientInstanceName="btnFilterLiaisonOfficer" Width="150px" Height="50px" Text="Filter &#xf002;" AutoPostBack="False" UseSubmitBehavior="False">
                                                                    <ClientSideEvents Click="btnFilterLiaisonOfficerOnClick" />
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
                                        <div class="card-panel">
                                            <dx:ASPxCallback runat="server" ID="callbackPrintLiaisonOfficer" ClientInstanceName="callbackPrintLiaisonOfficer" OnCallback="callbackPrintLiaisonOfficer_Callback">
                                                <ClientSideEvents EndCallback="callbackPrintLiaisonOfficerOnEndCallback" />
                                            </dx:ASPxCallback>
                                            <dx:ASPxGridView runat="server" ID="gvLiaisonOfficerTransactions" ClientInstanceName="gvLiaisonOfficerTransactions" Width="100%" KeyFieldName="TRANSACTION_ID" AutoGenerateColumns="False" OnCustomUnboundColumnData="gvLiaisonOfficerTransactions_CustomUnboundColumnData" OnCustomCallback="gvLiaisonOfficerTransactions_CustomCallback">
                                                <ClientSideEvents CustomButtonClick="gvLiaisonOfficerTransactionsOnCustomButtonClick" />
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
                                                <SettingsBehavior AllowFocusedRow="True" AllowSelectByRowClick="True" />
                                                <SettingsPager Visible="True" AlwaysShowPager="True" Position="TopAndBottom" EnableAdaptivity="True" />
                                                <Columns>
                                                    <dx:GridViewDataTextColumn FieldName="Id" Visible="False" />
                                                    <dx:GridViewDataTextColumn FieldName="User.ProfileInformation.FIRSTNAME" Visible="False">
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="User.ProfileInformation.MIDDLENAME" Visible="False">
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="User.ProfileInformation.LASTNAME" Visible="False">
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn Caption="Name" FieldName="FULLNAME" UnboundType="String" SortIndex="1" SortOrder="Ascending">
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="Reference No.">
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataComboBoxColumn FieldName="OFFICE_ID" Caption="Office">
                                                        <PropertiesComboBox DataSourceID="dsOffice" ValueField="OFFICE_ID" TextField="OFFICE_NAME" ValueType="System.String" />
                                                    </dx:GridViewDataComboBoxColumn>
                                                    <dx:GridViewDataComboBoxColumn FieldName="SERVICE_ID" Caption="Service">
                                                        <PropertiesComboBox DataSourceID="dsService" ValueField="SERVICE_ID" TextField="SERVICE_NAME" ValueType="System.String" />
                                                    </dx:GridViewDataComboBoxColumn>
                                                    <dx:GridViewDataDateColumn FieldName="APPOINTMENT_DATE" Caption="Date of Appointment" SortIndex="0" SortOrder="Ascending">
                                                        <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt" EditFormat="Custom" EditFormatString="MMMM dd, yyyy hh:mm tt" />
                                                    </dx:GridViewDataDateColumn>
                                                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date Encoded">
                                                        <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt" EditFormat="Custom" EditFormatString="MMMM dd, yyyy hh:mm tt" />
                                                    </dx:GridViewDataDateColumn>
                                                    <dx:GridViewCommandColumn Caption="Print">
                                                        <CustomButtons>
                                                            <dx:GridViewCommandColumnCustomButton ID="btnPrintIndividualTransaction" Text=" " Image-IconID="print_print_16x16office2013" />
                                                        </CustomButtons>
                                                    </dx:GridViewCommandColumn>
                                                </Columns>
                                            </dx:ASPxGridView>
                                        </div>
                                    </div>
                                </div>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Name="CancelledTransactions" Text="Cancelled Transactions">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:ASPxGridView runat="server" ID="gvCancelledTransactions" ClientInstanceName="gvCancelledTransactions" Width="100%" KeyFieldName="TRANSACTION_ID" AutoGenerateColumns="False" OnCustomUnboundColumnData="gvCancelledTransactions_CustomUnboundColumnData">
                                    <Styles>
                                        <AlternatingRow Enabled="True" />
                                        <Header Font-Bold="true" HorizontalAlign="Center" VerticalAlign="Middle"></Header>
                                        <Cell HorizontalAlign="Center" VerticalAlign="Middle"></Cell>
                                        <LoadingPanel BackColor="Transparent" CssClass="z-depth-0" Border-BorderWidth="0" />
                                    </Styles>
                                    <StylesToolbar>
                                        <Style BackColor="#fcfcfc"></Style>
                                    </StylesToolbar>
                                    <ClientSideEvents ToolbarItemClick="gvCancelledTransactionsOnToolbarItemClick" />
                                    <Toolbars>
                                        <dx:GridViewToolbar>
                                            <Items>
                                                <dx:GridViewToolbarItem Name="tbCancelTransactions" Text="Cancel Transactions" BeginGroup="True">
                                                    <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                                </dx:GridViewToolbarItem>
                                            </Items>
                                        </dx:GridViewToolbar>
                                    </Toolbars>
                                    <SettingsLoadingPanel ImagePosition="Top" Mode="ShowAsPopup" />
                                    <Images>
                                        <LoadingPanel Height="120px" Url="../../assets/images/rolling.svg" />
                                    </Images>
                                    <Settings ShowFilterRow="True" AutoFilterCondition="Contains" />
                                    <SettingsBehavior AllowFocusedRow="True" AllowSelectByRowClick="True" />
                                    <SettingsPager Visible="True" AlwaysShowPager="True" Position="TopAndBottom" EnableAdaptivity="True" />
                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="TRANSACTION_ID" Visible="False" />
                                        <dx:GridViewDataColumn FieldName="User.ProfileInformation.FIRSTNAME" Visible="False">
                                        </dx:GridViewDataColumn>
                                        <dx:GridViewDataColumn FieldName="User.ProfileInformation.MIDDLENAME" Visible="False">
                                        </dx:GridViewDataColumn>
                                        <dx:GridViewDataColumn FieldName="User.ProfileInformation.LASTNAME" Visible="False">
                                        </dx:GridViewDataColumn>
                                        <dx:GridViewDataTextColumn Caption="Name" FieldName="FULLNAME" UnboundType="String">
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="User.UserName" ReadOnly="True" Caption="Email Address">
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataComboBoxColumn FieldName="User.ACCOUNT_TYPE_ID" Caption="Account Type">
                                            <PropertiesComboBox DataSourceID="dsAccountType" ValueField="ACCOUNT_TYPE_ID" TextField="ACCOUNT_TYPE_NAME" ValueType="System.String" />
                                        </dx:GridViewDataComboBoxColumn>
                                        <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="Reference No.">
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataComboBoxColumn FieldName="OFFICE_ID" Caption="Office">
                                            <PropertiesComboBox DataSourceID="dsOffice" ValueField="OFFICE_ID" TextField="OFFICE_NAME" ValueType="System.String" />
                                        </dx:GridViewDataComboBoxColumn>
                                        <dx:GridViewDataComboBoxColumn FieldName="SERVICE_ID" Caption="Service">
                                            <PropertiesComboBox DataSourceID="dsService" ValueField="SERVICE_ID" TextField="SERVICE_NAME" ValueType="System.String" />
                                        </dx:GridViewDataComboBoxColumn>
                                        <dx:GridViewDataDateColumn FieldName="APPOINTMENT_DATE_FROM" Caption="Date of Appointment">
                                            <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt" />
                                        </dx:GridViewDataDateColumn>
                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date Encoded">
                                            <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt" />
                                        </dx:GridViewDataDateColumn>
                                        <dx:GridViewCommandColumn Caption="Print">
                                            <CustomButtons>
                                                <dx:GridViewCommandColumnCustomButton ID="btnPrintLiaisonOfficerTransaction" Text=" " Image-IconID="print_print_16x16office2013" />
                                            </CustomButtons>
                                        </dx:GridViewCommandColumn>
                                    </Columns>
                                </dx:ASPxGridView>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                </TabPages>
            </dx:ASPxPageControl>
        </div>
    </div>
    <dx:ASPxPopupControl runat="server" ID="pcCancelTransactions" ClientInstanceName="pcCancelTransactions" Modal="true" CloseOnEscape="true" PopupVerticalAlign="WindowCenter" PopupHorizontalAlign="WindowCenter" CloseAction="CloseButton" Width="700" Height="700" AutoUpdatePosition="true" ScrollBars="Auto" HeaderText="Cancel Transactions" ShowFooter="False" PopupAnimationType="Fade">
        <ClientSideEvents Closing="pcCancelTransactionsOnClosing" />
        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle"></HeaderStyle>
        <SettingsAdaptivity Mode="Always" HorizontalAlign="WindowCenter" VerticalAlign="WindowCenter" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel runat="server" ID="cpCancelTransactions" ClientInstanceName="cpCancelTransactions" Width="100%" OnCallback="cpCancelTransactions_Callback">
                    <ClientSideEvents EndCallback="cpCancelTransactionsOnEndCallback" />
                    <PanelCollection>
                        <dx:PanelContent runat="server">
                            <dx:ASPxFormLayout runat="server" ID="flCancelTransactions" ClientInstanceName="flCancelTransactions" Width="100%">
                                <SettingsItemCaptions Location="Top" />
                                <SettingsAdaptivity GridSettings-StretchLastItem="True" />
                                <Items>
                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ID="lblCancelTransactionsMessage" ClientInstanceName="lblCancelTransactionsMessage" Font-Bold="true" Font-Size="Medium" ClientVisible="False" Width="100%" />
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Office">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxTokenBox runat="server" ID="tbCancelTransactionsOffice" ClientInstanceName="tbCancelTransactionsOffice" Width="100%" DataSourceID="dsOffice" ItemValueType="System.String" ValueField="OFFICE_ID" TextField="OFFICE_NAME" AllowCustomTokens="False" IncrementalFilteringMode="StartsWith" TextSeparator=",">
                                                    <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgCancelTransactions" Display="Dynamic">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxTokenBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="From">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxDateEdit runat="server" ID="deCancelTransactionsFrom" ClientInstanceName="deCancelTransactionsFrom" Width="100%" DisplayFormatString="dddd, MMMM dd, yyyy" EditFormatString="MM/dd/yyyy" EditFormat="Custom" HelpText="Format (mm/dd/yyyy)">
                                                    <HelpTextSettings DisplayMode="Popup" Position="Top"></HelpTextSettings>
                                                    <CalendarProperties>
                                                        <FastNavProperties DisplayMode="Inline" />
                                                    </CalendarProperties>
                                                    <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgCancelTransactions" Display="Dynamic">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxDateEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="To">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxDateEdit runat="server" ID="deCancelTransactionsTo" ClientInstanceName="deCancelTransactionsTo" Width="100%" DisplayFormatString="dddd, MMMM dd, yyyy" EditFormatString="MM/dd/yyyy" EditFormat="Custom" NullText="Leave blank if you don't want to move appointment date." NullTextDisplayMode="UnfocusedAndFocused" AllowNull="True">
                                                    <HelpTextSettings DisplayMode="Popup" Position="Top"></HelpTextSettings>
                                                    <CalendarProperties>
                                                        <FastNavProperties DisplayMode="Inline" />
                                                    </CalendarProperties>
                                                    <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgCancelTransactions" Display="Dynamic">
                                                    </ValidationSettings>
                                                </dx:ASPxDateEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Remarks">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxMemo ID="txtCancelTransactionsRemarks" runat="server" ClientInstanceName="txtCancelTransactionsRemarks" Width="100%" Height="100px">
                                                    <ValidationSettings SetFocusOnError="True" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgCancelTransactions" Display="Dynamic">
                                                        <RequiredField IsRequired="True" ErrorText="The value is required" />
                                                    </ValidationSettings>
                                                </dx:ASPxMemo>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ShowCaption="False">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxButton runat="server" ID="btnCancelTransactionsSubmit" ClientInstanceName="btnCancelTransactionsSubmit" Width="100%" Height="50px" Text="Submit &#xf1d9;" AutoPostBack="False" UseSubmitBehavior="True">
                                                    <ClientSideEvents Click="btnCancelTransactionsSubmitOnClick" />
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
    <asp:SqlDataSource runat="server" ID="dsOffice" ConnectionString='<%$ ConnectionStrings:BI_OAS %>' ProviderName='<%$ ConnectionStrings:BI_OAS.ProviderName %>' SelectCommand="SELECT * FROM OFFICES WHERE IS_DELETED = 0 ORDER BY OFFICE_NAME" />
    <asp:SqlDataSource runat="server" ID="dsService" ConnectionString='<%$ ConnectionStrings:BI_OAS %>' ProviderName='<%$ ConnectionStrings:BI_OAS.ProviderName %>' SelectCommand="SELECT * FROM SERVICES WHERE IS_DELETED = 0 ORDER BY SERVICE_NAME" />
</asp:Content>
