<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="compute-overtime.aspx.cs" Inherits="BIIS_PORTAL.payroll.compute_overtime" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script>
        function OnGetSelectedFieldValuesResetPartic(selectedValues) {
            if (selectedValues.length == 0) return;
            for (i = 0; i < selectedValues.length; i++) {
                s = "";
                for (j = 0; j < selectedValues[i].length; j++) {
                    s = s + selectedValues[i][j];
                }
                clbckpnlResetPartic.PerformCallback(s);
            }
        }
        function OnGetSelectedFieldValuesCompute(selectedValues) {
            popSelectPayPeriodComp.Hide();
            if (selectedValues.length == 0) return;
            for (i = 0; i < selectedValues.length; i++) {
                s = "";
                for (j = 0; j < selectedValues[i].length; j++) {
                    s = s + selectedValues[i][j];
                }
                clbckpnlCompute.PerformCallback(s);
            }
        }
        function createPayrollOT() {
            popSelectPayPeriodPayrollOT.Hide();
            clbckpnlCreatePayrollOT.PerformCallback();
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12 m12 l12">

            <dx:ASPxCallbackPanel ID="clbckpnlCompute" ClientInstanceName="clbckpnlCompute" runat="server" Width="100%" OnCallback="clbckpnlCompute_Callback">
                <Images>
                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <SettingsLoadingPanel ImagePosition="Top" Text="Computing... Do not close." />
                <LoadingPanelStyle BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanelStyle>
            </dx:ASPxCallbackPanel>
            <dx:ASPxCallbackPanel ID="clbckpnlResetPartic" ClientInstanceName="clbckpnlResetPartic" runat="server" Width="100%" OnCallback="clbckpnlResetPartic_Callback">
                <ClientSideEvents EndCallback="function(s,e) { grdvwEmpParticulars.Refresh(); }" />
                <Images>
                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <SettingsLoadingPanel ImagePosition="Top" Text="Resetting... Do not close." />
                <LoadingPanelStyle BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanelStyle>
            </dx:ASPxCallbackPanel>
            <dx:ASPxCallbackPanel ID="clbckpnlCreatePayrollOT" ClientInstanceName="clbckpnlCreatePayrollOT" runat="server" Width="100%">
                <ClientSideEvents EndCallback="function(s,e){ window.open('generate-payroll-ot.aspx?pp=' + cmbxPayPeriodOT.GetValue(), '_blank'); }" />
                <Images>
                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <SettingsLoadingPanel ImagePosition="Top" Text="Generating payroll report... Do not close." />
                <LoadingPanelStyle BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanelStyle>
            </dx:ASPxCallbackPanel>
            <div class="center-align">
                <dx:ASPxLabel ID="lblMsg" runat="server" Text=" " CssClass="flow-text" Font-Bold="true"></dx:ASPxLabel>
            </div>
            <dx:ASPxGridView ID="grdvwPayrollRatesBasic" ClientInstanceName="grdvwPayrollRatesBasic" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcPayrollRatesOT" KeyFieldName="USER_ID" OnRowUpdated="grdvwPayrollRatesBasic_RowUpdated" Caption="Augmentation Pay">
                <ClientSideEvents SelectionChanged="function(s,e){ 
                    if (s.GetSelectedRowCount() != 0)
                        {
                            btnCompute.SetEnabled(true);
                            btnResetPartic.SetEnabled(true);
                        }
                        else
                        {
                            btnCompute.SetEnabled(false);
                            btnResetPartic.SetEnabled(false);
                        } 
                }" />
                <ClientSideEvents EndCallback="function(s,e){ 
                    if (s.GetSelectedRowCount() != 0)
                        {
                            btnCompute.SetEnabled(true);
                            btnResetPartic.SetEnabled(true);
                        }
                        else
                        {
                            btnCompute.SetEnabled(false);
                            btnResetPartic.SetEnabled(false);
                        } 
                }" />
                <Images>
                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <SettingsLoadingPanel ImagePosition="Top" />
                <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                <SettingsDetail ShowDetailRow="true" AllowOnlyOneMasterRowExpanded="true" />
                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" EnableRowHotTrack="true" AllowFocusedRow="true" />
                <Settings ColumnMinWidth="90" />
                <SettingsCommandButton>
                    <CancelButton Text=" Cancel">
                        <Styles>
                            <Style CssClass="fa fa-times orange-text pull-right" DisabledStyle-ForeColor="#BBBBBB"></Style>
                        </Styles>
                    </CancelButton>
                    <UpdateButton Text=" Save Changes">
                        <Styles>
                            <Style CssClass="fa fa-save pull-right"></Style>
                        </Styles>
                    </UpdateButton>
                </SettingsCommandButton>
                <SettingsDataSecurity AllowDelete="false" AllowInsert="false"></SettingsDataSecurity>
                <SettingsEditing Mode="Batch"></SettingsEditing>
                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <SettingsPopup>
                    <HeaderFilter Height="420" Width="290" />
                </SettingsPopup>
                <SettingsSearchPanel CustomEditorID="txtSearch" Delay="99999" />
                <Styles>
                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                    <LoadingPanel BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanel>
                    <BatchEditModifiedCell CssClass="black-text" Font-Bold="true"></BatchEditModifiedCell>
                    <BatchEditDeletedRow CssClass="black-text red lighten-2" Font-Bold="true"></BatchEditDeletedRow>
                </Styles>
                <Toolbars>
                    <dx:GridViewToolbar   Visible="true">
                        <Items>
                            <dx:GridViewToolbarItem>
                                <Template>
                                    <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..." Width="300px"></dx:ASPxButtonEdit>
                                </Template>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                            <dx:GridViewToolbarItem BeginGroup="true">
                                <Template>
                                    <dx:ASPxButton ID="btnCompute" ClientInstanceName="btnCompute" ClientEnabled="false" runat="server" Text="&#xf1ec;" CssClass="btn btn-large" UseSubmitBehavior="false" AutoPostBack="false" ToolTip="Compute augmentation pay">
                                        <ClientSideEvents Click="function(s,e) { popSelectPayPeriodComp.Show(); }" />
                                    </dx:ASPxButton>
                                </Template>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem BeginGroup="true">
                                <Template>
                                    <dx:ASPxButton ID="btnResetPartic" ClientInstanceName="btnResetPartic" ClientEnabled="false" runat="server" Text="&#xf0e2;" CssClass="btn btn-large" UseSubmitBehavior="false" AutoPostBack="false" ToolTip="Reset particulars">
                                        <ClientSideEvents Click="function(s,e) { grdvwPayrollRatesBasic.GetSelectedFieldValues('USER_ID', OnGetSelectedFieldValuesResetPartic); }" />
                                    </dx:ASPxButton>
                                </Template>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem BeginGroup="true">
                                <Template>
                                    <dx:ASPxButton ID="btnCreatePayrollOT" ClientInstanceName="btnCreatePayrollOT" runat="server" Text="&#xf15c;" CssClass="btn btn-large" UseSubmitBehavior="false" AutoPostBack="false" ToolTip="Create Augmentation Pay Payroll">
                                        <ClientSideEvents Click="function(s,e) { popSelectPayPeriodPayrollOT.Show(); }" />
                                    </dx:ASPxButton>
                                </Template>
                            </dx:GridViewToolbarItem>
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <Columns>
                    <dx:GridViewCommandColumn ShowSelectCheckbox="true" SelectAllCheckboxMode="AllPages"></dx:GridViewCommandColumn>
                    <dx:GridViewDataTextColumn FieldName="USER_ID" ReadOnly="True" Visible="false">
                        <EditFormSettings Visible="False" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="LASTNAME" ReadOnly="True" Caption="Last Name">
                        <EditFormSettings Visible="False" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="FIRSTNAME" ReadOnly="True" Caption="First Name">
                        <EditFormSettings Visible="False" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="MIDDLENAME" ReadOnly="True" Caption="Middle Name">
                        <EditFormSettings Visible="False" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="NATURE_APPOINT" ReadOnly="True" Caption="Nature of Appointment">
                        <EditFormSettings Visible="False" />
                        <Settings AllowEllipsisInText="True" />
                        <PropertiesComboBox DataSourceID="datasrcNatureAppnt" TextField="NATURE_APPOINT" ValueField="ID"></PropertiesComboBox>
                        <Settings AllowHeaderFilter="True" />
                        <SettingsHeaderFilter Mode="CheckedList">
                            <ListBoxSearchUISettings UseCompactView="true" Delay="99999" />
                        </SettingsHeaderFilter>
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataTextColumn FieldName="CRN" Caption="CRN"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="ACCOUNT_NO" Caption="Account No."></dx:GridViewDataTextColumn>
                    <dx:GridViewDataSpinEditColumn FieldName="MON_OT" Caption="Monthly Augmentation Pay">
                        <PropertiesSpinEdit MaxValue="999999" DisplayFormatString="n2">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesSpinEdit>
                    </dx:GridViewDataSpinEditColumn>
                    <dx:GridViewDataSpinEditColumn FieldName="D_BUKLOD" Caption="Buklod">
                        <PropertiesSpinEdit MaxValue="999999" DisplayFormatString="n2">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesSpinEdit>
                    </dx:GridViewDataSpinEditColumn>
                    <dx:GridViewDataSpinEditColumn FieldName="D_COOP" Caption="Coop">
                        <PropertiesSpinEdit MaxValue="999999" DisplayFormatString="n2">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesSpinEdit>
                    </dx:GridViewDataSpinEditColumn>
                    <dx:GridViewDataSpinEditColumn FieldName="OT_TAX_RATE" Caption="Tax Rate" Visible="false">
                        <PropertiesSpinEdit DecimalPlaces="4" MinValue="0" Increment=".01" MaxValue="1" AllowMouseWheel="false" DisplayFormatString="00.00%">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesSpinEdit>
                    </dx:GridViewDataSpinEditColumn>
                    <dx:GridViewDataDateColumn FieldName="UP_DATE" Caption="Updated On">
                        <PropertiesDateEdit DisplayFormatString="dd MMM yyyy / hh:mm tt"></PropertiesDateEdit>
                        <EditFormSettings Visible="False" />
                    </dx:GridViewDataDateColumn>
                </Columns>
                <Templates>
                    <DetailRow>
                        <dx:ASPxGridView ID="grdvwEmpParticulars" ClientInstanceName="grdvwEmpParticulars" runat="server" DataSourceID="datasrcEmployeeParticulars" AutoGenerateColumns="False" KeyFieldName="ID" Caption="Earnings/Deductions" OnBeforePerformDataSelect="grdvwEmpParticulars_BeforePerformDataSelect" OnRowInserting="grdvwEmpParticulars_RowInserting" OnCellEditorInitialize="grdvwEmpParticulars_CellEditorInitialize" OnHtmlCommandCellPrepared="grdvwEmpParticulars_HtmlCommandCellPrepared">
                            <Images>
                                <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
                            </Images>
                            <SettingsEditing UseFormLayout="true"></SettingsEditing>
                            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                            <SettingsBehavior ConfirmDelete="true" AllowDragDrop="false" AllowSort="false" AllowFocusedRow="true" />
                            <SettingsCommandButton>
                                <CancelButton Text=" Cancel">
                                    <Styles>
                                        <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                    </Styles>
                                </CancelButton>
                                <DeleteButton Text="&#xf00d;">
                                    <Styles>
                                        <Style CssClass="red-text accent-4" Font-Size="Large"></Style>
                                    </Styles>
                                </DeleteButton>
                                <NewButton Text=" ">
                                    <Styles>
                                        <Style CssClass="fa fa-2x fa-plus-square"></Style>
                                    </Styles>
                                </NewButton>
                                <UpdateButton Text=" Update">
                                    <Styles>
                                        <Style CssClass="fa fa-save pull-right"></Style>
                                    </Styles>
                                </UpdateButton>
                                <EditButton Text="&#xf040;">
                                    <Styles>
                                        <Style Font-Size="Large"></Style>
                                    </Styles>
                                </EditButton>
                            </SettingsCommandButton>
                            <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                            <SettingsLoadingPanel ImagePosition="Top" />
                            <SettingsSearchPanel Visible="false" />
                            <SettingsText ConfirmDelete="Remove item?" />
                            <Styles>
                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                <LoadingPanel BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanel>
                                <FocusedRow CssClass="yellow lighten-2 black-text"></FocusedRow>
                            </Styles>
                            <Toolbars>
                                <dx:GridViewToolbar   Visible="true" ItemAlign="Center">
                                    <Items>
                                        <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="ImageWithText" Text="Add particular" />
                                    </Items>
                                </dx:GridViewToolbar>
                            </Toolbars>
                            <Columns>
                                <dx:GridViewDataTextColumn FieldName="ID" Visible="false" ReadOnly="true"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                <dx:GridViewCommandColumn Caption="&#xf141;" MinWidth="85" ShowDeleteButton="true" ShowEditButton="true"></dx:GridViewCommandColumn>
                                <dx:GridViewDataComboBoxColumn FieldName="PARTICULAR_ID" Visible="false">
                                    <PropertiesComboBox DataSourceID="datasrcParticulars" ValueType="System.String" ValueField="ID" TextField="SHORT_DESC" TextFormatString="{0}" AllowMouseWheel="false" NullText="SELECT ONE" NullTextDisplayMode="UnfocusedAndFocused">
                                        <Columns>
                                            <dx:ListBoxColumn FieldName="SHORT_DESC" Caption="Particular" Width="70%"></dx:ListBoxColumn>
                                            <dx:ListBoxColumn FieldName="SHORT_CODE" Caption="Short Code" Width="10%"></dx:ListBoxColumn>
                                            <dx:ListBoxColumn FieldName="LONG_CODE" Caption="Long Code" Width="20%"></dx:ListBoxColumn>
                                        </Columns>
                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                        </ValidationSettings>
                                    </PropertiesComboBox>
                                </dx:GridViewDataComboBoxColumn>
                                <dx:GridViewDataTextColumn FieldName="PARTICULAR" Caption="Particular">
                                    <EditFormSettings Visible="False" />
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataSpinEditColumn FieldName="AMOUNT" Caption="Amount">
                                    <PropertiesSpinEdit DecimalPlaces="2" MinValue="0" MaxValue="99999999.99" DisplayFormatString="n" AllowMouseWheel="false" DisplayFormatInEditMode="true">
                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                        </ValidationSettings>
                                    </PropertiesSpinEdit>
                                </dx:GridViewDataSpinEditColumn>
                                <dx:GridViewDataTextColumn FieldName="LONG_DESC" Visible="false"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="SHORT_CODE" Caption="Short Code">
                                    <EditFormSettings Visible="False" />
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="LONG_CODE" Caption="Long Code"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="TYPE" Caption="Type">
                                    <EditFormSettings Visible="False" />
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="TAXABLE" Caption="Taxable">
                                    <EditFormSettings Visible="False" />
                                    <PropertiesTextEdit NullDisplayText="N/A"></PropertiesTextEdit>
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="MANDATORY" Caption="Mandatory">
                                    <EditFormSettings Visible="False" />
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="CREATED_BY" Visible="false"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Added On">
                                    <EditFormSettings Visible="False" />
                                </dx:GridViewDataDateColumn>
                                <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                            </Columns>
                            <EditFormLayoutProperties ColCount="1">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                <SettingsItemCaptions Location="Top" VerticalAlign="Middle" />
                                <Styles>
                                    <LayoutItem>
                                        <Caption Font-Size="Medium"></Caption>
                                    </LayoutItem>
                                </Styles>
                                <Items>
                                    <dx:GridViewColumnLayoutItem ColumnName="PARTICULAR_ID" Caption="Particular" Width="50%"></dx:GridViewColumnLayoutItem>
                                    <dx:GridViewColumnLayoutItem ColumnName="AMOUNT" Width="50%"></dx:GridViewColumnLayoutItem>
                                    <dx:EditModeCommandLayoutItem Width="100%" ShowCancelButton="true" ShowUpdateButton="true" HorizontalAlign="Right"></dx:EditModeCommandLayoutItem>
                                </Items>
                            </EditFormLayoutProperties>
                        </dx:ASPxGridView>
                    </DetailRow>
                </Templates>
            </dx:ASPxGridView>
            <dx:ASPxPopupControl ID="popSelectPayPeriodComp" ClientInstanceName="popSelectPayPeriodComp" runat="server" AutoUpdatePosition="true" Modal="true" ShowOnPageLoad="false" AllowResize="false" CloseOnEscape="true" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" PopupAlignCorrection="Auto" PopupAnimationType="None" CloseAction="CloseButton" AllowDragging="true" HeaderText="Select Period" Width="450">
                <ContentCollection>
                    <dx:PopupControlContentControl>
                        <div class="row">
                            <div class="col l12">
                                <dx:ASPxCalendar ID="clndrPeriodComp" ClientInstanceName="clndrPeriodComp" runat="server" Width="100%" ShowWeekNumbers="false" HighlightToday="false">
                                    <ClientSideEvents SelectionChanged="function(s, e) {
                                if (s.GetSelectedDate() != null)
                                {
                                    btnComputeOT.SetEnabled(true);                                                            
                                }
                                else
                                {
                                    btnComputeOT.SetEnabled(false);
                                }
                            }" />
                                </dx:ASPxCalendar>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col l12">
                                <p>Note: Existing computations for the selected employees for the selected pay period will be overwritten.</p>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col l12 center-align">
                                <dx:ASPxButton ID="btnComputeOT" ClientInstanceName="btnComputeOT" runat="server" Text="Proceed" UseSubmitBehavior="false" AutoPostBack="false" ClientEnabled="false">
                                    <ClientSideEvents Click="function(s,e) { grdvwPayrollRatesBasic.GetSelectedFieldValues('USER_ID', OnGetSelectedFieldValuesCompute); }" />
                                </dx:ASPxButton>
                            </div>
                        </div>
                    </dx:PopupControlContentControl>
                </ContentCollection>
            </dx:ASPxPopupControl>
            <dx:ASPxPopupControl ID="popSelectPayPeriodPayrollOT" ClientInstanceName="popSelectPayPeriodPayrollOT" runat="server" AutoUpdatePosition="true" Modal="true" ShowOnPageLoad="false" AllowResize="false" CloseOnEscape="true" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" PopupAlignCorrection="Auto" PopupAnimationType="None" CloseAction="CloseButton" AllowDragging="true" HeaderText="Create Payroll" Width="450">
                <ContentCollection>
                    <dx:PopupControlContentControl>
                        <div class="row">
                            <div class="col l12">
                                <dx:ASPxComboBox ID="cmbxPayPeriodOT" ClientInstanceName="cmbxPayPeriodOT" Caption="Select Period" runat="server" ValueType="System.String" DataSourceID="datasrcPayPeriodOT" Width="100%" ValueField="PAY_PERIOD" SelectedIndex="0">
                                    <CaptionSettings VerticalAlign="Middle" />
                                    <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                    <Columns>
                                        <dx:ListBoxColumn FieldName="PAY_PERIOD" Caption="PERIOD" Width="100%"></dx:ListBoxColumn>
                                    </Columns>
                                </dx:ASPxComboBox>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col l12 center-align">
                                <dx:ASPxButton ID="btnCreatePayrollOT" ClientInstanceName="btnCreatePayrollOT" runat="server" Text="Proceed" UseSubmitBehavior="false" AutoPostBack="false">
                                    <ClientSideEvents Click="function(s,e) { createPayrollOT(s,e); }" />
                                </dx:ASPxButton>
                            </div>
                        </div>
                    </dx:PopupControlContentControl>
                </ContentCollection>
            </dx:ASPxPopupControl>
        </div>
    </div>



    <asp:SqlDataSource ID="datasrcPayrollRatesOT" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' OldValuesParameterFormatString="original_{0}" SelectCommand="SELECT BI_ASIS.PDS_PERSONAL.USER_ID, BI_ASIS.PDS_PERSONAL.LASTNAME, BI_ASIS.PDS_PERSONAL.FIRSTNAME, BI_ASIS.PDS_PERSONAL.MIDDLENAME, BI_ASIS.EMP_INFO.NATURE_APPOINT, BI_ASIS.PYRL_EMP_RATES.CRN, BI_ASIS.PYRL_EMP_RATES.ACCOUNT_NO, BI_ASIS.PYRL_EMP_RATES.OT_TAX_RATE, BI_ASIS.PYRL_EMP_RATES.MON_OT, BI_ASIS.PYRL_EMP_RATES.D_BUKLOD, BI_ASIS.PYRL_EMP_RATES.D_COOP, BI_ASIS.PYRL_EMP_RATES.UP_DATE FROM BI_ASIS.PDS_PERSONAL INNER JOIN BI_ASIS.EMP_INFO ON BI_ASIS.PDS_PERSONAL.USER_ID = BI_ASIS.EMP_INFO.USER_ID LEFT JOIN BI_ASIS.PYRL_EMP_RATES ON BI_ASIS.PDS_PERSONAL.USER_ID = BI_ASIS.PYRL_EMP_RATES.USER_ID ORDER BY BI_ASIS.PDS_PERSONAL.LASTNAME" UpdateCommand="UPDATE BI_ASIS.PYRL_EMP_RATES SET CRN = :CRN, ACCOUNT_NO = :ACCOUNT_NO, OT_TAX_RATE = :OT_TAX_RATE, MON_OT = :MON_OT, D_BUKLOD = :D_BUKLOD, D_COOP = :D_COOP, UP_DATE = :UP_DATE WHERE (USER_ID = :original_USER_ID)">
        <UpdateParameters>
            <asp:Parameter Name="CRN" Type="String"></asp:Parameter>
            <asp:Parameter Name="ACCOUNT_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="OT_TAX_RATE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="MON_OT" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="D_BUKLOD" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="D_COOP" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="datasrcNatureAppnt" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT ID, NATURE_APPOINT FROM LK_NATURE_APPOINT"></asp:SqlDataSource>

    <asp:SqlDataSource ID="datasrcParticulars" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>'></asp:SqlDataSource>

    <asp:SqlDataSource ID="datasrcEmployeeParticulars" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' OldValuesParameterFormatString="original_{0}" SelectCommand='SELECT * FROM "PYRL_EMP_PARTICULARS_OT" WHERE ("USER_ID" = :USER_ID) ORDER BY PARTICULAR' InsertCommand='INSERT INTO "PYRL_EMP_PARTICULARS_OT" ("USER_ID", "PARTICULAR_ID", "PARTICULAR", "LONG_DESC", "SHORT_CODE", "LONG_CODE", "TYPE", "AMOUNT", "TAXABLE", "MANDATORY", "CREATED_BY", "DATE_CREATED", "UP_BY_USER_ID", "UP_BY_FULLNAME", "UP_DATE") VALUES (:USER_ID, :PARTICULAR_ID, :PARTICULAR, :LONG_DESC, :SHORT_CODE, :LONG_CODE, :TYPE, :AMOUNT, :TAXABLE, :MANDATORY, :CREATED_BY, :DATE_CREATED, :UP_BY_USER_ID, :UP_BY_FULLNAME, :UP_DATE)' DeleteCommand='DELETE FROM "PYRL_EMP_PARTICULARS_OT" WHERE ("ID" = :ID)' UpdateCommand='UPDATE "PYRL_EMP_PARTICULARS_OT" SET "PARTICULAR_ID" = :PARTICULAR_ID, AMOUNT = :AMOUNT WHERE ("ID" = :original_ID)'>
        <SelectParameters>
            <asp:SessionParameter SessionField="EXP_EMP_USERID" Name="USER_ID" Type="String"></asp:SessionParameter>
        </SelectParameters>
        <InsertParameters>
            <asp:SessionParameter SessionField="EXP_EMP_USERID" Name="USER_ID" Type="String"></asp:SessionParameter>
            <asp:Parameter Name="PARTICULAR_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="PARTICULAR" Type="String"></asp:Parameter>
            <asp:Parameter Name="LONG_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="SHORT_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="LONG_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="AMOUNT" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="TAXABLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="MANDATORY" Type="String"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
        </DeleteParameters>
        <UpdateParameters>
            <asp:Parameter Name="PARTICULAR_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="AMOUNT" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="datasrcPayPeriodOT" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT DISTINCT TO_CHAR(PERIOD, 'MM/DD/YYYY') AS PAY_PERIOD FROM PYRL_PAYSLIP_OT ORDER BY TO_DATE(TO_CHAR(PERIOD, 'MM/DD/YYYY'), 'MM/DD/YYYY') DESC"></asp:SqlDataSource>
</asp:Content>
