<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="PersonnelTemplate1.ascx.cs" Inherits="BIIS_PORTAL.bi_stats.PersonnelTemplate1" %>
<%@ Register Assembly="DevExpress.Web.Bootstrap.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.Bootstrap" TagPrefix="dx" %>


<h1 class="center"><%= OfficeName %></h1>

    <div class="row">
        <div class="col l4 m12 s12">
            <dx:BootstrapPieChart ID="BootstrapPieChartNatureAppoint" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="Nature of Appointment" Type="Donut" EncodeHtml="True" LoadingIndicatorText="" Palette="Office" ResolveLabelOverlapping="Shift">

                <SettingsCommonSeries ArgumentField="NATURE_APPOINTMENT"></SettingsCommonSeries>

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
            <dx:BootstrapPieChart ID="BootstrapPieChartAge" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="Age Bracket" Type="Donut" EncodeHtml="True" LoadingIndicatorText="" Palette="Office" ResolveLabelOverlapping="Shift">

                <SettingsCommonSeries ArgumentField="BRACKET"></SettingsCommonSeries>

                <SeriesCollection>

                    <dx:BootstrapPieChartSeries ValueField="TOTAL" Name="Total">
                        <Label Visible="true" Position="Inside" ConnectorVisible="true">
                            <ArgumentFormat Type="FixedPoint" />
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
             <dx:BootstrapPieChart ID="BootstrapPieChartSex" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="Sex" Type="Donut" EncodeHtml="True" LoadingIndicatorText="" Palette="Office" ResolveLabelOverlapping="Shift">

                <SettingsCommonSeries ArgumentField="SEX"></SettingsCommonSeries>

                <SeriesCollection>

                    <dx:BootstrapPieChartSeries ValueField="TOTAL" Name="Total">
                        <Label Visible="true" Position="Inside" ConnectorVisible="true">
                            <ArgumentFormat Type="FixedPoint" />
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

 <dx:BootstrapChart ID="BootstrapChartPlantilla" Rotated="false" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="Plantilla">

        <SettingsCommonSeries ArgumentField="PLANTILLA">
            <Label>
            </Label>
        </SettingsCommonSeries>
        <SeriesCollection>
            <dx:BootstrapChartBarSeries ValueField="TOTAL" Name="Plantilla" />
        </SeriesCollection>
        <SettingsToolTip Enabled="true">
            <Format Type="FixedPoint" />
        </SettingsToolTip>
        <SettingsLegend VerticalAlignment="Top" HorizontalAlignment="Center" />
    </dx:BootstrapChart>