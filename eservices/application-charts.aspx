<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="application-charts.aspx.cs" Inherits="BIIS_PORTAL.eservices.application_charts" %>

<%@ Register Assembly="DevExpress.Web.Bootstrap.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.Bootstrap" TagPrefix="dx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function cbJs() {
            cbp1.PerformCallback();
            cbp2.PerformCallback();
            alert();
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="col s12 row">
        <hr />
        <div class="col s6">
        </div>
        <div class="col s2">
            <dx:ASPxDateEdit Caption="From" Width="100%" runat="server" ID="date1" ClientInstanceName="date1">
                <CaptionSettings Position="Top" />
            </dx:ASPxDateEdit>
        </div>
        <div class="col s2">
            <dx:ASPxDateEdit Caption="To" Width="100%" runat="server" ID="date2" ClientInstanceName="date2">
                <DateRangeSettings StartDateEditID="dateeditmain" />
                <CaptionSettings Position="Top" />
            </dx:ASPxDateEdit>
        </div>
        <div class="col s1" style="margin-top: 39px">
            <dx:ASPxButton Height="57px" runat="server" ID="buttonmain" ClientInstanceName="buttonmain" Text="&#xf058;" AutoPostBack="false" Font-Size="X-Large">
                <ClientSideEvents Click="cbJs" />
            </dx:ASPxButton>
        </div>
    </div>
    <div class="col s12 row">
        <div class="col s12">
            <dx:ASPxLabel runat="server" Text="Number of Applications per Day" Font-Bold="true" Font-Size="X-Large" ForeColor="#008b6b"></dx:ASPxLabel>
        </div>
        <hr />
        <dx:ASPxCallbackPanel runat="server" ID="cbp1" ClientInstanceName="cbp1">
            <PanelCollection>
                <dx:PanelContent>
                    <div class="col s12">
                        <dx:BootstrapChart runat="server" DataSourceID="sqllinechart1">
                            <SettingsCommonSeries ArgumentField="DATELIST" />
                            <SeriesCollection>
                                <dx:BootstrapChartLineSeries ValueField="VISA_COUNT" Name="VISA" />
                                <dx:BootstrapChartLineSeries ValueField="RPSRC_COUNT" Name="RP/SRC" />
                            </SeriesCollection>
                            <ArgumentAxis DiscreteAxisDivisionMode="CrossLabels" GridVisible="true" />
                            <CssClasses Control="demo-chart" />
                        </dx:BootstrapChart>
                    </div>
                </dx:PanelContent>
            </PanelCollection>
        </dx:ASPxCallbackPanel>
    </div>
    <div class="col s12 row">
        <br />
        <br />
        <div class="col s12">
            <dx:ASPxLabel runat="server" Text="Ratio of Online Application/ Application Status" Font-Bold="true" Font-Size="X-Large" ForeColor="#008b6b"></dx:ASPxLabel>
        </div>
        <hr />
        <dx:ASPxCallbackPanel runat="server" ID="cbp2" ClientInstanceName="cbp2">
            <PanelCollection>
                <dx:PanelContent>
                    <div class="col s6">
                        <dx:BootstrapPieChart runat="server" DataSourceID="sqlpiechart1" Type="Doughnut">
                            <TitleSettings Text="Application Types"></TitleSettings>
                            <SeriesCollection>
                                <dx:BootstrapPieChartSeries ArgumentField="SERVICE_NAME" ValueField="APP_COUNT">
                                    <Label Visible="false">
                                        <ArgumentFormat Type="Percent" />
                                    </Label>
                                </dx:BootstrapPieChartSeries>
                            </SeriesCollection>
                            <CssClasses Control="demo-chart" />
                        </dx:BootstrapPieChart>
                    </div>
                    <div class="col s6">
                        <dx:BootstrapPieChart runat="server" DataSourceID="sqlpiechart2" Type="Doughnut">
                            <TitleSettings Text="Status of Applications"></TitleSettings>
                            <SeriesCollection>
                                <dx:BootstrapPieChartSeries ArgumentField="STATUS_DESC" ValueField="STAT_COUNT">
                                    <Label Visible="false">
                                        <ArgumentFormat Type="Percent" />
                                    </Label>
                                </dx:BootstrapPieChartSeries>
                            </SeriesCollection>
                            <CssClasses Control="demo-chart" />
                        </dx:BootstrapPieChart>
                    </div>
                </dx:PanelContent>
            </PanelCollection>
        </dx:ASPxCallbackPanel>
    </div>

    <asp:SqlDataSource ID="sqllinechart1" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>'
        SelectCommand="SELECT TO_CHAR(A.DATELIST) AS DATELIST, (CASE WHEN B.VISAMAIN_COUNT IS NULL THEN 0 ELSE B.VISAMAIN_COUNT END) AS VISA_COUNT, (CASE WHEN C.RPSRC_COUNT IS NULL THEN 0 ELSE C.RPSRC_COUNT END) AS RPSRC_COUNT FROM (SELECT TRUNC (SYSDATE + 1 - ROWNUM) AS DATELIST FROM DUAL CONNECT BY ROWNUM <= 366) A LEFT OUTER JOIN (SELECT TRUNC(CREATED) AS DATELIST, COUNT(0) AS VISAMAIN_COUNT FROM APPS WHERE APPTYPE_ID = '110' AND STATUS = '69' GROUP BY TRUNC(CREATED)) B ON A.DATELIST = B.DATELIST LEFT OUTER JOIN (SELECT TRUNC(CREATED) AS DATELIST, COUNT(0) AS RPSRC_COUNT FROM APPS WHERE APPTYPE_ID = '604' AND STATUS = '69' GROUP BY TRUNC(CREATED)) C ON A.DATELIST = C.DATELIST WHERE TRUNC(A.DATELIST) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) ORDER BY TRUNC(A.DATELIST) ASC">
        <SelectParameters>
            <asp:Parameter Name="DATE1" Type="DateTime" />
            <asp:Parameter Name="DATE2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="sqlpiechart1" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient.ProviderName %>'
        SelectCommand="SELECT B.SERVICE_NAME, COUNT(0) AS APP_COUNT FROM TRANSACTIONS A INNER JOIN SERVICES B ON A.SERVICE_ID = B.SERVICE_ID WHERE A.SERVICE_ID IN ('da6ecfdd-d1a7-4ab7-860d-c5f077d44eb7', '16CACC70E1CD49628E254BC316F88034') AND A.STATUS_ID NOT IN ('0', '99') AND TRUNC(A.DATE_CREATED) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) GROUP BY B.SERVICE_NAME">
        <SelectParameters>
            <asp:Parameter Name="DATE1" Type="DateTime" />
            <asp:Parameter Name="DATE2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="sqlpiechart2" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient.ProviderName %>'
        SelectCommand="SELECT B.STATUS_DESC, COUNT(0) AS STAT_COUNT FROM TRANSACTIONS A INNER JOIN APP_STATUS B ON A.STATUS_ID = B.ID WHERE A.SERVICE_ID IN ('da6ecfdd-d1a7-4ab7-860d-c5f077d44eb7', '16CACC70E1CD49628E254BC316F88034')  AND A.STATUS_ID NOT IN ('0', '99') AND TRUNC(A.DATE_CREATED) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) GROUP BY B.STATUS_DESC">
        <SelectParameters>
            <asp:Parameter Name="DATE1" Type="DateTime" />
            <asp:Parameter Name="DATE2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>                                        
