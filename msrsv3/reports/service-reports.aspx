<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="service-reports.aspx.cs" Inherits="BIIS_PORTAL.msrsv3.service_reports" %>

<%@ Register Assembly="DevExpress.Web.Bootstrap.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.Bootstrap" TagPrefix="dx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div>
        <div class="row">
            <div class="col s12">
                <dx:ASPxLabel runat="server" Text="Total Number of Completed Tickets Per Unit" Font-Bold="true" Font-Size="X-Large" ForeColor="#008b6b"></dx:ASPxLabel>
            </div>
            <hr />
            <div class="col s6">
                <dx:BootstrapChart runat="server" DataSourceID="sqlunitcount" SettingsLegend-Position="Inside" Rotated="true" ArgumentAxis-Inverted="true">
                    <SettingsCommonSeries ArgumentField="NAME">
                        <Label Visible="true" />
                    </SettingsCommonSeries>
                    <SettingsLegend Visible="false" />
                    <SeriesCollection>
                        <dx:BootstrapChartBarSeries ValueField="TOTAL" Name="TOTAL" />
                    </SeriesCollection>
                </dx:BootstrapChart>
            </div>
            <div class="col s6">
                <dx:BootstrapPieChart runat="server" DataSourceID="sqlunitcount" SettingsLegend-Position="Inside" Type="Pie" Width="100%">
                    <SettingsLegend Visible="true" />
                    <SeriesCollection>
                        <dx:BootstrapPieChartSeries ArgumentField="NAME" ValueField="TOTAL">
                            <Label Visible="true">
                                <ArgumentFormat Type="Percent" />
                            </Label>
                        </dx:BootstrapPieChartSeries>
                    </SeriesCollection>
                </dx:BootstrapPieChart>
            </div>
        </div>
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <div class="row">
            <div class="col s12">
                <dx:ASPxLabel runat="server" Text="Total Number of Completed Tickets Per Issue/Concern" Font-Bold="true" Font-Size="X-Large" ForeColor="#008b6b"></dx:ASPxLabel>
            </div>
            <hr />
            <div class="col s6">
                <dx:BootstrapPieChart runat="server" DataSourceID="sqlconcerncount" SettingsLegend-Position="Inside" Type="Pie" Width="100%">
                    <SettingsLegend Visible="true" />
                    <SeriesCollection>
                        <dx:BootstrapPieChartSeries ArgumentField="ISSUE" ValueField="TOTAL">
                            <Label Visible="true">
                                <ArgumentFormat Type="Percent" />
                            </Label>
                        </dx:BootstrapPieChartSeries>
                    </SeriesCollection>
                </dx:BootstrapPieChart>
            </div>
            <%--  <div class="col s6">
                <dx:BootstrapChart runat="server" DataSourceID="sqlconcerncount" SettingsLegend-Position="Outside" Rotated="true" ArgumentAxis-Inverted="true">
                    <SettingsCommonSeries ArgumentField="ISSUE">
                        <Label Visible="true" />
                    </SettingsCommonSeries>
                    <SettingsLegend Visible="false" />
                    <SeriesCollection>
                        <dx:BootstrapChartBarSeries ValueField="TOTAL" Name="TOTAL" />
                    </SeriesCollection>
                </dx:BootstrapChart>
            </div>--%>
            <div class="col s6">
                <dx:ASPxGridView Width="100%" runat="server" ID="gvsub2" ClientInstanceName="gvsub2" DataSourceID="sqlconcerncount">
                    <%--<Paddings Padding="19" />--%>
                    <SettingsLoadingPanel Mode="ShowOnStatusBar" />
                    <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AllowEllipsisInText="true" />
                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowAllRecords">
                    </SettingsPager>
                    <SettingsPopup>
                        <HeaderFilter Height="350" Width="250" />
                    </SettingsPopup>
                    <SettingsSearchPanel CustomEditorID="bemain" />
                    <SettingsText SearchPanelEditorNullText="&#xf002; Search Name" />
                    <Styles>
                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                    </Styles>
                    <Columns>
                        <dx:GridViewDataTextColumn FieldName="ISSUE" Caption="ISSUE"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="CONCERN" Caption="CONCERN"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="TOTAL" Caption="COUNT"></dx:GridViewDataTextColumn>
                    </Columns>
                </dx:ASPxGridView>
            </div>
        </div>
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <div class="row">
            <div class="col s12">
                <dx:ASPxLabel runat="server" Text="MISD Feedback Data" Font-Bold="true" Font-Size="X-Large" ForeColor="#008b6b"></dx:ASPxLabel>
            </div>
            <hr />
            <div class="col s6">
                <dx:BootstrapChart runat="server" DataSourceID="sqlfeedbackaverage" SettingsLegend-Position="Inside" Rotated="false">
                    <SettingsCommonSeries ArgumentField="CATEG">
                        <Label Visible="true" />
                    </SettingsCommonSeries>
                    <SettingsLegend Visible="true" />
                    <SeriesCollection>
                        <dx:BootstrapChartBarSeries ValueField="OUTSTANDING" Name="OUTSTANDING" />
                        <dx:BootstrapChartBarSeries ValueField="VERY_GOOD" Name="VERY GOOD" />
                        <dx:BootstrapChartBarSeries ValueField="GOOD" Name="GOOD" />
                        <dx:BootstrapChartBarSeries ValueField="FAIR" Name="FAIR" />
                        <dx:BootstrapChartBarSeries ValueField="POOR" Name="POOR" />
                    </SeriesCollection>
                </dx:BootstrapChart>
            </div>
            <div class="col s6">
                <dx:BootstrapPieChart runat="server" DataSourceID="sqlfeedbackaverage" SettingsLegend-Position="Inside" Type="Pie" Width="100%">
                    <SettingsLegend Visible="true" />
                    <SeriesCollection>
                        <dx:BootstrapPieChartSeries ArgumentField="CATEG" ValueField="SCORING">
                            <Label Visible="true">
                                <ArgumentFormat Type="Percent" />
                            </Label>
                        </dx:BootstrapPieChartSeries>
                    </SeriesCollection>
                </dx:BootstrapPieChart>
            </div>
        </div>
    </div>

    
    <%--datasources--%>
    <asp:SqlDataSource ID="sqlfeedbackaverage" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT 'WORKMANSHIP' AS CATEG, ROUND(AVG(WORKMANSHIP), 2) AS SCORING, SUM(CASE WHEN WORKMANSHIP = '5' THEN 1 ELSE 0 END) AS OUTSTANDING, SUM(CASE WHEN WORKMANSHIP = '4' THEN 1 ELSE 0 END) AS VERY_GOOD, SUM(CASE WHEN WORKMANSHIP = '3' THEN 1 ELSE 0 END) AS GOOD, SUM(CASE WHEN WORKMANSHIP = '2' THEN 1 ELSE 0 END) AS FAIR, SUM(CASE WHEN WORKMANSHIP = '1' THEN 1 ELSE 0 END) AS POOR FROM N_REQUEST_MAIN UNION SELECT 'CLEANLINESS' AS CATEG, ROUND(AVG(CLEANLINESS), 2) AS SCORING, SUM(CASE WHEN CLEANLINESS = '5' THEN 1 ELSE 0 END) AS OUTSTANDING, SUM(CASE WHEN CLEANLINESS = '4' THEN 1 ELSE 0 END) AS VERY_GOOD, SUM(CASE WHEN CLEANLINESS = '3' THEN 1 ELSE 0 END) AS GOOD, SUM(CASE WHEN CLEANLINESS = '2' THEN 1 ELSE 0 END) AS FAIR, SUM(CASE WHEN CLEANLINESS = '1' THEN 1 ELSE 0 END) AS POOR FROM N_REQUEST_MAIN UNION SELECT 'RESPONSE TIME' AS CATEG, ROUND(AVG(RESPONSE_TIME), 2) AS SCORING, SUM(CASE WHEN RESPONSE_TIME = '5' THEN 1 ELSE 0 END) AS OUTSTANDING, SUM(CASE WHEN RESPONSE_TIME = '4' THEN 1 ELSE 0 END) AS VERY_GOOD, SUM(CASE WHEN RESPONSE_TIME = '3' THEN 1 ELSE 0 END) AS GOOD, SUM(CASE WHEN RESPONSE_TIME = '2' THEN 1 ELSE 0 END) AS FAIR, SUM(CASE WHEN RESPONSE_TIME = '1' THEN 1 ELSE 0 END) AS POOR FROM N_REQUEST_MAIN UNION SELECT 'COURTESY' AS CATEG, ROUND(AVG(COURTESY), 2) AS SCORING, SUM(CASE WHEN COURTESY = '5' THEN 1 ELSE 0 END) AS OUTSTANDING, SUM(CASE WHEN COURTESY = '4' THEN 1 ELSE 0 END) AS VERY_GOOD, SUM(CASE WHEN COURTESY = '3' THEN 1 ELSE 0 END) AS GOOD, SUM(CASE WHEN COURTESY = '2' THEN 1 ELSE 0 END) AS FAIR, SUM(CASE WHEN COURTESY = '1' THEN 1 ELSE 0 END) AS POOR FROM N_REQUEST_MAIN WHERE STATUS > 1 AND TRUNC(DATETIME_ENCODED) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2)">
         <SelectParameters>
            <asp:Parameter Name="DATE1" Type="DateTime" />
            <asp:Parameter Name="DATE2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="sqlunitcount" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT B.NAME, COUNT(0) AS TOTAL FROM N_REQUEST_MAIN A INNER JOIN N_LKP_UNITS B ON A.UNIT_ID = B.ID WHERE A.STATUS > 1 AND TRUNC(A.DATETIME_ENCODED) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) GROUP BY B.NAME ORDER BY B.NAME ASC">
         <SelectParameters>
            <asp:Parameter Name="DATE1" Type="DateTime" />
            <asp:Parameter Name="DATE2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="sqlconcerncount" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT B.NAME AS ISSUE, C.NAME AS CONCERN, COUNT(0) AS TOTAL FROM N_REQUEST_MAIN A INNER JOIN N_LKP_CONCERN_MAIN B ON A.ISSUE_ID = B.ID INNER JOIN N_LKP_CONCERN_SUB C ON A.CONCERN_ID = C.ID WHERE A.STATUS > 1 AND TRUNC(A.DATETIME_ENCODED) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) GROUP BY B.NAME, C.NAME ORDER BY B.NAME ASC, C.NAME ASC">
         <SelectParameters>
            <asp:Parameter Name="DATE1" Type="DateTime" />
            <asp:Parameter Name="DATE2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
