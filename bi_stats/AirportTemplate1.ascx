<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="AirportTemplate1.ascx.cs" Inherits="BIIS_PORTAL.bi_stats.AirportTemplate1" %>
<%@ Register Assembly="DevExpress.Web.Bootstrap.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.Bootstrap" TagPrefix="dx" %>



<h1 class="center"><%= TerminalName %></h1>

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
            <ArgumentAxis ArgumentType="System.DateTime" TickIntervalUnit="Day" TickInterval="1" TickSettings-Visible="true">
                <Label>
                    <Format Type="MonthAndDay" />
                </Label>
            </ArgumentAxis>

            <SettingsCommonSeries ArgumentField="TRAVEL_DATE"></SettingsCommonSeries>
            <SeriesCollection>
                <dx:BootstrapChartStackedBarSeries ValueField="FILIPINO_ARRIVAL" Name="PHL Arrival" />
                <dx:BootstrapChartStackedBarSeries ValueField="FOREIGN_ARRIVAL" Name="FOR Arrival" />

                <dx:BootstrapChartStackedBarSeries ValueField="FILIPINO_DEPARTURE" Name="PHL Departure" />
                <dx:BootstrapChartStackedBarSeries ValueField="FOREIGN_DEPARTURE" Name="FOR Departure" />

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

