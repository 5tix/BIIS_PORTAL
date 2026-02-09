<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="travel-dashboard-1.aspx.cs" Inherits="BIIS_PORTAL.bi_stats.travel_dashboard_1" %>

<%@ Register Assembly="DevExpress.Web.Bootstrap.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.Bootstrap" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">


    <style>
        h3 {
            background-color: #e9e9e9
        }
        .inputCustom {
            font-size: 15px;
            font-weight: normal;
            color: black;
            padding-top: 15px;
        }
    </style>

    <script>
        function onFloatingActionButtonActionItemClick(s, e) {
            dxbsDemo.showToast("The '" + e.actionName + "' action item has been clicked.");
        }
        function onActionGroupInit(s, e) {
            s.SetActionContext("c1", true);
        }
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="container">
        <div class="row">
            <div class="col xl1 l1 m12 s12" style="padding-left: 0px;"></div>
            <div class="col xl4 l4 m12 s12" style="padding-left: 0px;">
                <dx:ASPxDateEdit runat="server" AutoPostBack="false" ID="dateFrom" Caption="Date From" CaptionSettings-Position="Top" Width="100%">
                    <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                </dx:ASPxDateEdit>
            </div>
            <div class="col xl4 l4 m12 s12" style="padding-left: 0px;">
                <dx:ASPxDateEdit runat="server" AutoPostBack="false" ID="dateTo" Caption="Date To" CaptionSettings-Position="Top" Width="100%">
                    <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                </dx:ASPxDateEdit>
            </div>
            <div class="col xl2 l2 m12 s12" style="padding-left: 0px;">
                <dx:ASPxButton runat="server" AutoPostBack="true" Text="Generate" Width="100%" Height="55px" Style="margin-top: 40px;"></dx:ASPxButton>
            </div>
        </div>
        <hr />
    </div>
    
    <div data-spy="scroll" data-target="#FABActionGroup" data-offset="0">

        <h1 class="center">ALL TERMINALS</h1>
        <div class="row">
            <div class="col l4 m12 s12">

                <dx:BootstrapPieChart ID="BootstrapPieChartAllTopNationality" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="Top 10 Nationality" Type="Donut" EncodeHtml="True" LoadingIndicatorText="" Palette="Office" ResolveLabelOverlapping="Shift">

                    <SettingsCommonSeries ArgumentField="CTRY_CITZ"></SettingsCommonSeries>

                    <SeriesCollection>

                        <dx:BootstrapPieChartSeries ValueField="TOTAL" Name="Total">
                            <Label Visible="true" Position="Inside" ConnectorVisible="true">
                                <ArgumentFormat Type="Thousands" />
                            </Label>
                        </dx:BootstrapPieChartSeries>
                    </SeriesCollection>

                    <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
                    <SettingsToolTip Enabled="true">
                        <Format Type="Thousands" Precision="1" />
                    </SettingsToolTip>
                </dx:BootstrapPieChart>
            </div>


            <div class="col l4 m12 s12">
                <dx:BootstrapPieChart ID="BootstrapPieChartAllActionType" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="Action" Type="Donut" EncodeHtml="True" LoadingIndicatorText="" Palette="Office" ResolveLabelOverlapping="Shift">

                    <SettingsCommonSeries ArgumentField="LAST_ACTION_TYPE"></SettingsCommonSeries>

                    <SeriesCollection>

                        <dx:BootstrapPieChartSeries ValueField="TOTAL">
                            <Label Visible="true" Position="Inside" ConnectorVisible="true">
                                <ArgumentFormat Type="Thousands" />
                            </Label>
                        </dx:BootstrapPieChartSeries>
                    </SeriesCollection>

                    <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
                    <SettingsToolTip Enabled="true">
                        <Format Type="Thousands" Precision="1" />
                    </SettingsToolTip>
                </dx:BootstrapPieChart>
            </div>

            <div class="col l4 m12 s12">
                <dx:BootstrapPieChart ID="BootstrapPieChartALLAdmission" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="Top 10 Admission" Type="Donut" EncodeHtml="true" ResolveLabelOverlapping="Shift">
                    <SettingsCommonSeries ArgumentField="ADMIT_STATUS">
                        <Label>
                        </Label>
                    </SettingsCommonSeries>
                    <SeriesCollection>
                        <dx:BootstrapPieChartSeries ValueField="TOTAL" Name="Total">
                            <Label Visible="true" Position="Inside" TextOverflowMode="Ellipsis" ConnectorVisible="true">
                                <ArgumentFormat Type="Thousands" />
                            </Label>
                        </dx:BootstrapPieChartSeries>
                    </SeriesCollection>

                    <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
                    <SettingsToolTip Enabled="true">
                        <Format Type="Thousands" Precision="1" />
                    </SettingsToolTip>

                </dx:BootstrapPieChart>
            </div>

        </div>

        <div class="row">

            <div class="col l4 m12 s12">
                <dx:BootstrapPieChart ID="BootstrapPieChartAllTraveller" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="Filipino Traveller" Type="Donut" EncodeHtml="true" ResolveLabelOverlapping="Shift">
                    <SettingsCommonSeries ArgumentField="FILIPINO_TRAVELER_TYPE">
                        <Label>
                        </Label>
                    </SettingsCommonSeries>
                    <SeriesCollection>
                        <dx:BootstrapPieChartSeries ValueField="TOTAL" Name="Total">
                            <Label Visible="true" Position="Inside" ConnectorVisible="true">
                                <ArgumentFormat Type="Thousands" />
                            </Label>
                        </dx:BootstrapPieChartSeries>
                    </SeriesCollection>

                    <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
                    <SettingsToolTip Enabled="true">
                        <Format Type="Thousands" Precision="1" />
                    </SettingsToolTip>

                </dx:BootstrapPieChart>
            </div>

            <div class="col l4 m12 s12">
                <dx:BootstrapPieChart ID="BootstrapPieChartAllTopArrivalFlights" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="Top 10 Arrival Flights" Type="Donut" EncodeHtml="true" ResolveLabelOverlapping="Shift">
                    <SettingsCommonSeries ArgumentField="FLIGHT_NO">
                        <Label>
                        </Label>
                    </SettingsCommonSeries>
                    <SeriesCollection>
                        <dx:BootstrapPieChartSeries ValueField="TOTAL" Name="Total">
                            <Label Visible="true" Position="Inside" ConnectorVisible="true">
                                <ArgumentFormat Type="Thousands" />
                            </Label>
                        </dx:BootstrapPieChartSeries>
                    </SeriesCollection>

                    <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
                    <SettingsToolTip Enabled="true">
                        <Format Type="Thousands" Precision="1" />
                    </SettingsToolTip>

                </dx:BootstrapPieChart>
            </div>
            <div class="col l4 m12 s12">
                <dx:BootstrapPieChart ID="BootstrapPieChartAllTopDepartureFlights" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="Top 10 Departure Flights" Type="Donut" EncodeHtml="true" ResolveLabelOverlapping="Shift">
                    <SettingsCommonSeries ArgumentField="FLIGHT_NO">
                        <Label>
                        </Label>
                    </SettingsCommonSeries>
                    <SeriesCollection>
                        <dx:BootstrapPieChartSeries ValueField="TOTAL" Name="Total">
                            <Label Visible="true" Position="Inside" ConnectorVisible="true">
                                <ArgumentFormat Type="Thousands" />
                            </Label>
                        </dx:BootstrapPieChartSeries>
                    </SeriesCollection>

                    <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
                    <SettingsToolTip Enabled="true">
                        <Format Type="Thousands" Precision="1" />
                    </SettingsToolTip>

                </dx:BootstrapPieChart>
            </div>




        </div>

        <div class="row">
            <div class="col m12">
                <dx:BootstrapChart ID="BootstrapChartAllFlights" runat="server" TitleSettings-Text="Filipino | Foreigner Arrival / Departure" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50,">
                  
                    <ArgumentAxis   ArgumentType="System.DateTime" TickIntervalUnit="Day" TickInterval="1" TickSettings-Visible="true" >
                        <Label>
                            <Format Type="MonthAndDay" />
                        </Label>
                    </ArgumentAxis>
                  
                    <SettingsCommonSeries ArgumentField="TRAVEL_DATE"></SettingsCommonSeries>


                    <SeriesCollection>
                        <dx:BootstrapChartStackedBarSeries  ValueField="FILIPINO_ARRIVAL" Name="PHL Arrival" />
                        <dx:BootstrapChartStackedBarSeries  ValueField="FOREIGN_ARRIVAL" Name="FOR Arrival" />

                        <dx:BootstrapChartStackedBarSeries  ValueField="FILIPINO_DEPARTURE" Name="PHL Departure" />
                        <dx:BootstrapChartStackedBarSeries  ValueField="FOREIGN_DEPARTURE" Name="FOR Departure" />

                    </SeriesCollection>
                    <SettingsToolTip Enabled="true">
                        <Format Type="Thousands" Precision="1" />
                    </SettingsToolTip>
                    <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
                </dx:BootstrapChart>
            </div>
        </div>

        <div class="row">
            <div class="col m12">
                <dx:BootstrapChart ID="BootstrapChartALL" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="Arrival / Departure">
                     <ArgumentAxis   ArgumentType="System.DateTime" TickIntervalUnit="Day" TickInterval="1" TickSettings-Visible="true" >
                        <Label>
                            <Format Type="MonthAndDay" />
                        </Label>
                    </ArgumentAxis>
                  
                    <SettingsCommonSeries ArgumentField="TRAVEL_DATE"></SettingsCommonSeries>
                    <SeriesCollection>
                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="ARRIVAL" Name="Arrival" />
                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="DEPARTURE" Name="Departure" />
                    </SeriesCollection>
                    <SettingsToolTip Enabled="true">
                        <Format Type="Thousands" Precision="1" />
                    </SettingsToolTip>
                    <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
                </dx:BootstrapChart>
            </div>
        </div>
        <div class="row">
            <div class="col m12">
                <dx:BootstrapChart ID="BootstrapChartAllPHLVsAlien" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="Filipino | Foreigner Arrival / Departure">
                     <ArgumentAxis   ArgumentType="System.DateTime" TickIntervalUnit="Day" TickInterval="1" TickSettings-Visible="true" >
                        <Label>
                            <Format Type="MonthAndDay" />
                        </Label>
                    </ArgumentAxis>
                  
                    <SettingsCommonSeries ArgumentField="TRAVEL_DATE"></SettingsCommonSeries>
                    <SeriesCollection>
                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="FILIPINO_ARRIVAL" Name="PHL Arrival" />
                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="FILIPINO_DEPARTURE" Name="PHL Departure" />
                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="FOREIGN_ARRIVAL" Name="FOR Arrival" />
                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="FOREIGN_DEPARTURE" Name="FOR Departure" />
                    </SeriesCollection>
                    <SettingsToolTip Enabled="true">
                        <Format Type="Thousands" Precision="1" />
                    </SettingsToolTip>
                    <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
                </dx:BootstrapChart>
            </div>
        </div>

        <div class="row">
            <div class="col m12">
                <dx:BootstrapChart ID="BootstrapChartAllTerminals1" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="Terminals">
                     <ArgumentAxis   ArgumentType="System.DateTime" TickIntervalUnit="Day" TickInterval="1" TickSettings-Visible="true" >
                        <Label>
                            <Format Type="MonthAndDay" />
                        </Label>
                    </ArgumentAxis>
                  
                    <SettingsCommonSeries ArgumentField="TRAVEL_DATE"></SettingsCommonSeries>
                    <SeriesCollection>

                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="NAIA1" Name="NAIA1" />
                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="NAIA2" Name="NAIA2" />
                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="NAIA3" Name="NAIA3" />
                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="NAIA4" Name="NAIA4" />

                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="CIA" Name="CIA" />

                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="MCIA" Name="MCIA" />

                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="DIA" Name="DIA" />

                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="ZSP" Name="ZSP" />

                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="IIA" Name="IIA" />

                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="PPIA" Name="PPIA" />
                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="MPT" Name="MPT" />
                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="BCIA" Name="BCIA" />
                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="TIA" Name="TIA" />
                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="MPTL" Name="MPTL" />
                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="MPH" Name="MPH" />







                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="AIA" Name="AIA" />
                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="LIA" Name="LIA" />
                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="DIA" Name="DIA" />
                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="AIG" Name="AIG" />

                        <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="BSP" Name="BSP" />

                    </SeriesCollection>
                    <SettingsToolTip Enabled="true">
                        <Format Type="Thousands" Precision="1" />
                    </SettingsToolTip>
                    <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
                </dx:BootstrapChart>
            </div>
        </div>
        <div class="row">
            <div class="col m12">
                <dx:BootstrapChart ID="BootstrapChartAllTerminals2" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="Terminals">
                     <ArgumentAxis   ArgumentType="System.DateTime" TickIntervalUnit="Day" TickInterval="1" TickSettings-Visible="true" >
                        <Label>
                            <Format Type="MonthAndDay" />
                        </Label>
                    </ArgumentAxis>
                  
                    <SettingsCommonSeries ArgumentField="TRAVEL_DATE"></SettingsCommonSeries>
                    <SeriesCollection>

                        <dx:BootstrapChartStackedBarSeries ValueField="NAIA1" Name="NAIA1" />
                        <dx:BootstrapChartStackedBarSeries ValueField="NAIA2" Name="NAIA2" />
                        <dx:BootstrapChartStackedBarSeries ValueField="NAIA3" Name="NAIA3" />
                        <dx:BootstrapChartStackedBarSeries ValueField="NAIA4" Name="NAIA4" />

                        <dx:BootstrapChartStackedBarSeries ValueField="CIA" Name="CIA" />

                        <dx:BootstrapChartStackedBarSeries ValueField="MCIA" Name="MCIA" />

                        <dx:BootstrapChartStackedBarSeries ValueField="DIA" Name="DIA" />

                        <dx:BootstrapChartStackedBarSeries ValueField="ZSP" Name="ZSP" />

                        <dx:BootstrapChartStackedBarSeries ValueField="IIA" Name="IIA" />

                        <dx:BootstrapChartStackedBarSeries ValueField="PPIA" Name="PPIA" />
                        <dx:BootstrapChartStackedBarSeries ValueField="MPT" Name="MPT" />
                        <dx:BootstrapChartStackedBarSeries ValueField="BCIA" Name="BCIA" />
                        <dx:BootstrapChartStackedBarSeries ValueField="TIA" Name="TIA" />
                        <dx:BootstrapChartStackedBarSeries ValueField="MPTL" Name="MPTL" />
                        <dx:BootstrapChartStackedBarSeries ValueField="MPH" Name="MPH" />

                        <dx:BootstrapChartStackedBarSeries ValueField="AIA" Name="AIA" />
                        <dx:BootstrapChartStackedBarSeries ValueField="LIA" Name="LIA" />
                        <dx:BootstrapChartStackedBarSeries ValueField="DIA" Name="DIA" />
                        <dx:BootstrapChartStackedBarSeries ValueField="AIG" Name="AIG" />

                        <dx:BootstrapChartStackedBarSeries ValueField="BSP" Name="BSP" />

                    </SeriesCollection>
                    <SettingsToolTip Enabled="true">
                        <Format Type="Thousands" Precision="1" />
                    </SettingsToolTip>
                    <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
                </dx:BootstrapChart>
            </div>
        </div>


        <dx:ASPxPanel runat="server" ID="PanelTerminal">

        </dx:ASPxPanel>

        <dx:ASPxPageControl runat="server" ID="PageControl1" Width="100%" EnableTabScrolling="true"></dx:ASPxPageControl>

    </div>






</asp:Content>
