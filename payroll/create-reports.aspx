<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="create-reports.aspx.cs" Inherits="BIIS_PORTAL.payroll.create_reports" %>



<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script>
        function openReport(s, e) {
            var spltrcontrlResult = spltrResult.GetPaneByName('spltrcontrlResult');
            //clbkGetUserID.PerformCallback();
            //popSelectPayslipPeriod.Hide();
            spltrcontrlResult.SetContentUrl('generate-report.aspx?t=' + cmbxReportList.GetValue());
            spltrcontrlResult.RefreshContentUrl();
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container">
        <div class="row">
            <div class="col s12 m5 l3">
                <dx:ASPxComboBox ID="cmbxReportList" ClientInstanceName="cmbxReportList" runat="server" ValueType="System.String" Width="100%" NullText="SELECT ONE" Caption="Report Type">
                    <ClientSideEvents ValueChanged="function(s,e) { openReport(s,e); }" />
                    <Items>
                        <dx:ListEditItem Text="PAG-IBIG MCRF CDJ" Value="PMCRFCDJ" />
                        <dx:ListEditItem Text="PAG-IBIG MCRF PS & GS" Value="PMCRFPSGS" />
                        <dx:ListEditItem Text="PAG-IBIG MPL" Value="PMPL" />
                        <dx:ListEditItem Text="GSIS Remmitance" Value="GSISRMT" />
                        <dx:ListEditItem Text="GSIS Disbursement Voucher" Value="GSISDV" />
                        <dx:ListEditItem Text="LBP Disbursement Voucher" Value="LBPDV" />
                    </Items>
                </dx:ASPxComboBox>
            </div>
            <div class="col s12 m5 l3">
                <dx:ASPxDateEdit ID="ASPxDateEdit1" runat="server" Width="100%" Caption="Period"></dx:ASPxDateEdit>
            </div>
        </div>
        <div class="row">
            <div class="col s12 m5 l3">
                <dx:ASPxComboBox ID="ASPxComboBox1" runat="server" ValueType="System.String" Width="100%" NullText="SELECT ONE" DataSourceID="datasrcEmployees" ValueField="USER_ID" TextField="FULLNAME">
                    <Columns>
                        <dx:ListBoxColumn FieldName="FULLNAME" Width="100%"></dx:ListBoxColumn>
                    </Columns>
                </dx:ASPxComboBox>
            </div>
        </div>
        <div class="row">
            <div class=" col s12">

                <dx:ASPxSplitter Height="800px" ID="spltrResult" runat="server" Width="100%" ClientInstanceName="spltrResult" BackColor="Transparent">
                                <Panes>
                                    <dx:SplitterPane AutoWidth="true" AutoHeight="false" Name="spltrcontrlResult" ContentUrl="about:blank" ScrollBars="Vertical">
                                        <PaneStyle Border-BorderWidth="0" BackColor="Transparent"></PaneStyle>
                                    </dx:SplitterPane>
                                </Panes>
                            </dx:ASPxSplitter>

                <%--<dx:ASPxCallbackPanel ID="clbckpnlShowReport" ClientInstanceName="clbckpnlShowReport" runat="server" Width="100%" OnCallback="clbckpnlShowReport_Callback">                    
                    <PanelCollection>
                        <dx:PanelContent>
                            
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>--%>

            </div>
        </div>
    </div>
    <asp:SqlDataSource ID="datasrcEmployees" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT USER_ID, FULLNAME FROM "EMP_INFO" ORDER BY "FULLNAME"'></asp:SqlDataSource>
</asp:Content>
