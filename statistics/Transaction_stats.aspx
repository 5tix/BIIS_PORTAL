<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="Transaction_stats.aspx.cs" Inherits="BIIS_PORTAL.statistics.Transaction_stats" %>

<%@ Register Assembly="DevExpress.Web.ASPxPivotGrid.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.ASPxPivotGrid" TagPrefix="dx" %>

<%@ Register Assembly="DevExpress.Web.Bootstrap.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.Bootstrap" TagPrefix="dx" %>


<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="row">
        <div class="col m4 offset-m4">
            <br />
            <dx:ASPxDateEdit runat="server" AutoPostBack="false" ID="dateFrom" Width="100%"></dx:ASPxDateEdit>
            <br />
            <dx:ASPxDateEdit runat="server" AutoPostBack="false" ID="dateTo" Width="100%"></dx:ASPxDateEdit>
            <br />
            <dx:ASPxButton runat="server" AutoPostBack="true" Text="Generate" Width="100%"></dx:ASPxButton>
        </div>
    </div>

    <div class="row">
        <div class="col m6">
        </div>
        <div class="col m6">
        </div>
    </div>
    <div class="col l4 m12 s12">
    </div>

    <dx:ASPxFormLayout Font-Bold="true" runat="server" Width="100%">
        <Items>
            <dx:LayoutGroup Caption="" ColCount="2" >
                <Items>
                    <dx:LayoutItem Caption="">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>

                                <dx:BootstrapPieChart ID="BootstrapPieChartAllTopArrivalFlights"  CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="TOP 10 Office w/ Large Transaction" Type="Donut" EncodeHtml="true" ResolveLabelOverlapping="Shift">
                                    <SettingsCommonSeries ArgumentField="LOCATION_NAME">
                                        <Label>
                                        </Label>
                                    </SettingsCommonSeries>
                                    <SeriesCollection>
                                        <dx:BootstrapPieChartSeries ValueField="ITEM_COUNT" Name="Total">
                                            <Label Visible="true" Position="Inside" ConnectorVisible="true">
                                                <ArgumentFormat Type="Thousands" />
                                            </Label>
                                        </dx:BootstrapPieChartSeries>
                                    </SeriesCollection>
                                    <SettingsLegend VerticalAlignment="Top" ColumnCount="1" HorizontalAlignment="Right" ItemTextPosition="Right"  />
                                    <SettingsToolTip  Enabled="true">
                                        <Format Type="Thousands" Precision="1" />
                                    </SettingsToolTip>
                                </dx:BootstrapPieChart>

                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>

                                  <dx:BootstrapPieChart ID="BootstrapPieChart1" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="TOP 10 Transaction" Type="Donut" EncodeHtml="true" ResolveLabelOverlapping="Shift">
                                    <SettingsCommonSeries ArgumentField="LOCATION_NAME">
                                        <Label>
                                        </Label>
                                    </SettingsCommonSeries>
                                    <SeriesCollection>
                                        <dx:BootstrapPieChartSeries ValueField="ITEM_COUNT" Name="Total">
                                            <Label Visible="true" Position="Inside" ConnectorVisible="true">
                                                <ArgumentFormat Type="Thousands" />
                                            </Label>
                                        </dx:BootstrapPieChartSeries>
                                    </SeriesCollection>
                                    <SettingsLegend VerticalAlignment="Top" ColumnCount="1" HorizontalAlignment="Right" ItemTextPosition="Right"  />
                                    <SettingsToolTip  Enabled="true">
                                        <Format Type="Thousands" Precision="1" />
                                    </SettingsToolTip>
                                </dx:BootstrapPieChart>

                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>

                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="" ColumnSpan="2">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>


                                <dx:BootstrapChart runat="server" ID="BAR1" CustomPalette="#10c469, #f9c851, #ff5b5b, #ffffff, #aaaaaa" Height="500px" SettingsLegend-Position="Outside" Rotated="true" ArgumentAxis-Inverted="true">
                                    <SettingsCommonSeries ArgumentField="LOCATION_NAME" HoverMode="AllArgumentPoints">
                                        <Label Visible="false" Format-Type="Thousands" />
                                    </SettingsCommonSeries>
                                    <SettingsLegend Visible="true" />
                                    <SeriesCollection>
                                        <dx:BootstrapChartBarSeries ValueField="ITEM_COUNT" Name="TRANSACTION COUNT">
                                        </dx:BootstrapChartBarSeries>
                                    </SeriesCollection>
                                </dx:BootstrapChart>

                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    
                    <dx:LayoutItem Caption=" " ColumnSpan="2">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>

                                <dx:BootstrapChart ID="BootstrapChartAllPHLVsAlien" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="MISC COLLECTION">
                                    <SettingsCommonSeries ArgumentField="MONTH_DAY">
                                        <Label>
                                        </Label>
                                    </SettingsCommonSeries>
                                    <SeriesCollection>
                                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="TOTAL" Name="TOTAL COLLECTION" />
                                    </SeriesCollection>
                                    <SettingsToolTip Enabled="true">
                                        <Format Type="Millions" Precision="1" />
                                    </SettingsToolTip>
                                    <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
                                </dx:BootstrapChart>

                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    
                     <dx:LayoutItem Caption=" " ColumnSpan="1">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>

                                <dx:BootstrapChart ID="BootstrapChart1" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="EXPR COLLECTION">
                                    <SettingsCommonSeries ArgumentField="MONTH_DAY">
                                        <Label>
                                        </Label>
                                    </SettingsCommonSeries>
                                    <SeriesCollection>
                                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="TOTAL" Name="TOTAL COLLECTION" />
                                    </SeriesCollection>
                                    <SettingsToolTip Enabled="true">
                                        <Format Type="Millions" Precision="1" />
                                    </SettingsToolTip>
                                    <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
                                </dx:BootstrapChart>

                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>

                    <dx:LayoutItem Caption=" " ColumnSpan="1">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>

                                <dx:BootstrapChart ID="TOTALTRANSACT" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="TOTAL TRANSACTION PER DAY">
                                    <SettingsCommonSeries ArgumentField="MONTH_DAY">
                                        <Label>
                                        </Label>
                                    </SettingsCommonSeries>
                                    <SeriesCollection>
                                        <dx:BootstrapChartBarSeries ValueField="TOTAL" Name="TRANSACTION COUNT" />

                                    </SeriesCollection>
                                    <SettingsToolTip Enabled="true">
                                        <Format Type="Thousands" Precision="1" />
                                    </SettingsToolTip>
                                    <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
                                </dx:BootstrapChart>


                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>

                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>

    <asp:SqlDataSource ID="sqlbscagv1" runat="server" ConnectionString='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>

</asp:Content>
