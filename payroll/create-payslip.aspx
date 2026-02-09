<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="create-payslip.aspx.cs" Inherits="BIIS_PORTAL.payroll.create_payslip" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script>
        function openReportBasic(s, e) {
            var spltrcontrlResultBasic = spltrResultBasic.GetPaneByName('spltrcontrlResultBasic');
            clbckGetUSERIDBasic.PerformCallback();
            clbckpnlPayslipBasic.PerformCallback();
            spltrcontrlResultBasic.SetContentUrl('generate-payslip.aspx?t=basic&pp=' + cmbxPayPeriodBasic.GetValue());
            spltrcontrlResultBasic.RefreshContentUrl();
        }
        function openReportOT(s, e) {
            var spltrcontrlResultOT = spltrResultOT.GetPaneByName('spltrcontrlResultOT');
            clbckGetUSERIDOT.PerformCallback();
            clbckpnlPayslipOT.PerformCallback();
            spltrcontrlResultOT.SetContentUrl('generate-payslip.aspx?t=ot&pp=' + cmbxPayPeriodOT.GetValue());
            spltrcontrlResultOT.RefreshContentUrl();
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <dx:ASPxPageControl ID="pgctrlBasicSalary" runat="server" Width="100%" TabPosition="Top">                
                <TabStyle HorizontalAlign="Right"></TabStyle>
                <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                <SettingsLoadingPanel ImagePosition="Top" />
                <LoadingPanelStyle BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanelStyle>
                <TabPages>                    
                    <dx:TabPage Name="basic" Text="Basic">                        
                        <ContentCollection>
                            <dx:ContentControl>                                
                                <div class="row">
                                    <div class="col s12 m6 l4">
                                        <dx:ASPxComboBox ID="cmbxPayPeriodBasic" ClientInstanceName="cmbxPayPeriodBasic" Caption="Select Period" runat="server" ValueType="System.String" DataSourceID="datasrcPayPeriodBasic" Width="100%" ValueField="PAY_PERIOD" OnSelectedIndexChanged="cmbxPayPeriodBasic_SelectedIndexChanged" AllowMouseWheel="false" EnableCallbackMode="true">
                                            <CaptionSettings VerticalAlign="Middle" />
                                            <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                            <ClientSideEvents SelectedIndexChanged="function(s, e) { grdvwEmployeesBasic.Refresh(); }" GotFocus="function(s, e) { s.PerformCallback(); }" />
                                            <Columns>
                                                <dx:ListBoxColumn FieldName="PAY_PERIOD" Caption="PERIOD" Width="100%"></dx:ListBoxColumn>
                                            </Columns>
                                        </dx:ASPxComboBox>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col s12 m6 l4">
                                        <dx:ASPxGridView ID="grdvwEmployeesBasic" ClientInstanceName="grdvwEmployeesBasic" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcEmployeesBasic" KeyFieldName="USER_ID">
                                            <ClientSideEvents SelectionChanged="function(s,e){ 
                    if (s.GetSelectedRowCount() != 0)
                        {                        
                            btnViewPayslipBasic.SetEnabled(true);                            
                        }
                        else
                        {   
                            btnViewPayslipBasic.SetEnabled(false);                            
                        } 
                }" />
                                            <Images>
                                                <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                            </Images>
                                            <SettingsSearchPanel Visible="false" CustomEditorID="txtSearchEmpBasic" />
                                            <SettingsLoadingPanel ImagePosition="Top" />
                                            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" />
                                            <SettingsCommandButton>
                                                <CancelButton Text=" Cancel">
                                                    <Styles>
                                                        <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                    </Styles>
                                                </CancelButton>
                                                <UpdateButton Text=" Update">
                                                    <Styles>
                                                        <Style CssClass="fa fa-save pull-right"></Style>
                                                    </Styles>
                                                </UpdateButton>
                                            </SettingsCommandButton>
                                            <SettingsDataSecurity AllowDelete="false" AllowEdit="false" AllowInsert="false" />
                                            <SettingsEditing EditFormColumnCount="2"></SettingsEditing>
                                            <SettingsPager Position="Top" AlwaysShowPager="true" Mode="ShowPager">
                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                            </SettingsPager>
                                            <Styles>
                                                <LoadingPanel BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanel>
                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                <EmptyDataRow CssClass="red-text"></EmptyDataRow>
                                            </Styles>
                                            <Toolbars>
                                                <dx:GridViewToolbar   Visible="true">
                                                    <Items>
                                                        <dx:GridViewToolbarItem>
                                                            <Template>
                                                                <dx:ASPxButtonEdit ID="txtSearchEmpBasic" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search name"></dx:ASPxButtonEdit>
                                                            </Template>
                                                        </dx:GridViewToolbarItem>
                                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                        <dx:GridViewToolbarItem BeginGroup="true">
                                                            <Template>
                                                                <dx:ASPxButton ID="btnViewPayslipBasic" ClientInstanceName="btnViewPayslipBasic" ClientEnabled="false" runat="server" Text="Generate Payslip" CssClass="btn btn-large" AutoPostBack="false" ToolTip="View/print payslip">
                                                                    <ClientSideEvents Click="function(s, e) { openReportBasic(s,e); }" />
                                                                </dx:ASPxButton>
                                                            </Template>
                                                        </dx:GridViewToolbarItem>
                                                    </Items>
                                                </dx:GridViewToolbar>
                                            </Toolbars>
                                            <Columns>
                                                <dx:GridViewCommandColumn SelectAllCheckboxMode="AllPages" ShowSelectCheckbox="true" Width="20px"></dx:GridViewCommandColumn>
                                                <dx:GridViewDataTextColumn FieldName="USER_ID" ReadOnly="True" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Employees"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:ASPxGridView>
                                    </div>
                                    <div class="col s12 m6 l8">
                                        <dx:ASPxCallback ID="clbckGetUSERIDBasic" ClientInstanceName="clbckGetUSERIDBasic" runat="server" OnCallback="clbckGetUSERIDBasic_Callback"></dx:ASPxCallback>
                                        <dx:ASPxCallbackPanel ID="clbckpnlPayslipBasic" ClientInstanceName="clbckpnlPayslipBasic" runat="server" Width="100%">
                                            <Images>
                                                <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                            </Images>
                                            <SettingsLoadingPanel ImagePosition="Top" Text="Generating... Please wait." />
                                            <LoadingPanelStyle BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanelStyle>
                                        </dx:ASPxCallbackPanel>
                                        <dx:ASPxSplitter Height="800px" ID="spltrResultBasic" runat="server" Width="100%" ClientInstanceName="spltrResultBasic" BackColor="Transparent">
                                            <Panes>
                                                <dx:SplitterPane AutoWidth="true" AutoHeight="false" Name="spltrcontrlResultBasic" ContentUrl="about:blank" ScrollBars="Vertical">
                                                    <PaneStyle Border-BorderWidth="0" BackColor="Transparent"></PaneStyle>
                                                </dx:SplitterPane>
                                            </Panes>
                                        </dx:ASPxSplitter>
                                    </div>
                                </div>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Text="Augmentation">
                        <ContentCollection>
                            <dx:ContentControl>
                                <div class="row">
                                    <div class="col s12 m6 l4">
                                        <dx:ASPxComboBox ID="cmbxPayPeriodOT" ClientInstanceName="cmbxPayPeriodOT" Caption="Select Period" runat="server" ValueType="System.String" Width="100%" DataSourceID="datasrcPayPeriodOT" ValueField="PAY_PERIOD" OnSelectedIndexChanged="cmbxPayPeriodOT_SelectedIndexChanged" AllowMouseWheel="false" EnableCallbackMode="true">
                                            <CaptionSettings VerticalAlign="Middle" />
                                            <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                            <ClientSideEvents SelectedIndexChanged="function(s, e) { grdvwEmployeesOT.Refresh(); }"  GotFocus="function(s, e) { s.PerformCallback(); }"  />
                                            <Columns>
                                                <dx:ListBoxColumn FieldName="PAY_PERIOD" Caption="PERIOD" Width="100%"></dx:ListBoxColumn>
                                            </Columns>
                                        </dx:ASPxComboBox>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col s12 m6 l4">
                                        <dx:ASPxGridView ID="grdvwEmployeesOT" ClientInstanceName="grdvwEmployeesOT" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcEmployeesOT" KeyFieldName="USER_ID">
                                            <ClientSideEvents SelectionChanged="function(s,e){ 
                    if (s.GetSelectedRowCount() != 0)
                        {                        
                            btnViewPayslipOT.SetEnabled(true);                            
                        }
                        else
                        {   
                            btnViewPayslipOT.SetEnabled(false);                            
                        } 
                }" />
                                            <Images>
                                                <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                            </Images>
                                            <SettingsSearchPanel Visible="false" CustomEditorID="txtSearchEmpOT" />
                                            <SettingsLoadingPanel ImagePosition="Top" />
                                            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" />
                                            <SettingsCommandButton>
                                                <CancelButton Text=" Cancel">
                                                    <Styles>
                                                        <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                    </Styles>
                                                </CancelButton>
                                                <UpdateButton Text=" Update">
                                                    <Styles>
                                                        <Style CssClass="fa fa-save pull-right"></Style>
                                                    </Styles>
                                                </UpdateButton>
                                            </SettingsCommandButton>
                                            <SettingsDataSecurity AllowDelete="false" AllowEdit="false" AllowInsert="false" />
                                            <SettingsEditing EditFormColumnCount="2"></SettingsEditing>
                                            <SettingsPager Position="Top" AlwaysShowPager="true" Mode="ShowPager">
                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                            </SettingsPager>
                                            <Styles>
                                                <LoadingPanel BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanel>
                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                <EmptyDataRow CssClass="red-text"></EmptyDataRow>
                                            </Styles>
                                            <Toolbars>
                                                <dx:GridViewToolbar   Visible="true">
                                                    <Items>
                                                        <dx:GridViewToolbarItem>
                                                            <Template>
                                                                <dx:ASPxButtonEdit ID="txtSearchEmpOT" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search name"></dx:ASPxButtonEdit>
                                                            </Template>
                                                        </dx:GridViewToolbarItem>
                                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                        <dx:GridViewToolbarItem BeginGroup="true">
                                                            <Template>
                                                                <dx:ASPxButton ID="btnViewPayslipOT" ClientInstanceName="btnViewPayslipOT" ClientEnabled="false" runat="server" Text="Generate Payslip" CssClass="btn btn-large" AutoPostBack="false" ToolTip="View/print payslip">
                                                                    <ClientSideEvents Click="function(s, e) { openReportOT(s,e); }" />
                                                                </dx:ASPxButton>
                                                            </Template>
                                                        </dx:GridViewToolbarItem>
                                                    </Items>
                                                </dx:GridViewToolbar>
                                            </Toolbars>
                                            <Columns>
                                                <dx:GridViewCommandColumn SelectAllCheckboxMode="AllPages" ShowSelectCheckbox="true" Width="20px"></dx:GridViewCommandColumn>
                                                <dx:GridViewDataTextColumn FieldName="USER_ID" ReadOnly="True" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Employees"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:ASPxGridView>
                                    </div>
                                    <div class="col s12 m6 l8">
                                        <dx:ASPxCallback ID="clbckGetUSERIDOT" ClientInstanceName="clbckGetUSERIDOT" runat="server" OnCallback="clbckGetUSERIDOT_Callback"></dx:ASPxCallback>
                                        <dx:ASPxCallbackPanel ID="clbckpnlPayslipOT" ClientInstanceName="clbckpnlPayslipOT" runat="server" Width="100%">
                                            <Images>
                                                <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                            </Images>
                                            <SettingsLoadingPanel ImagePosition="Top" Text="Generating... Please wait." />
                                            <LoadingPanelStyle BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanelStyle>
                                        </dx:ASPxCallbackPanel>
                                        <dx:ASPxSplitter Height="800px" ID="spltrResultOT" runat="server" Width="100%" ClientInstanceName="spltrResultOT" BackColor="Transparent">
                                            <Panes>
                                                <dx:SplitterPane AutoWidth="true" AutoHeight="false" Name="spltrcontrlResultOT" ContentUrl="about:blank" ScrollBars="Vertical">
                                                    <PaneStyle Border-BorderWidth="0" BackColor="Transparent"></PaneStyle>
                                                </dx:SplitterPane>
                                            </Panes>
                                        </dx:ASPxSplitter>
                                    </div>
                                </div>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                </TabPages>
            </dx:ASPxPageControl>
        </div>
    </div>

    <asp:SqlDataSource ID="datasrcEmployeesBasic" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>'></asp:SqlDataSource>

    <asp:SqlDataSource ID="datasrcEmployeesOT" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>'></asp:SqlDataSource>

    <asp:SqlDataSource ID="datasrcPayPeriodBasic" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT DISTINCT TO_CHAR(PERIOD, 'MM/DD/YYYY') AS PAY_PERIOD FROM PYRL_PAYSLIP ORDER BY TO_DATE(TO_CHAR(PERIOD, 'MM/DD/YYYY'), 'MM/DD/YYYY') DESC"></asp:SqlDataSource>

    <asp:SqlDataSource ID="datasrcPayPeriodOT" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT DISTINCT TO_CHAR(PERIOD, 'MM/DD/YYYY') AS PAY_PERIOD FROM PYRL_PAYSLIP_OT ORDER BY TO_DATE(TO_CHAR(PERIOD, 'MM/DD/YYYY'), 'MM/DD/YYYY') DESC"></asp:SqlDataSource>

</asp:Content>
