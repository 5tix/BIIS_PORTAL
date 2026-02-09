<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="PlantilleTemplate1.ascx.cs" Inherits="BIIS_PORTAL.bi_stats.PlantilleTemplate1" %>
<%@ Register Assembly="DevExpress.Web.Bootstrap.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.Bootstrap" TagPrefix="dx" %>

 <dx:BootstrapChart ID="BootstrapChartPlantilla" Rotated="false" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="Plantilla"  Height="" ArgumentAxis-Position="Right">
        
        <SettingsZoomAndPan AllowTouchGestures="true" AllowMouseWheel="true" ValueAxis="Both" DragToZoom="true"  ArgumentAxis="Pan" PanKey="Alt"></SettingsZoomAndPan>

        <SettingsCommonSeries  ArgumentField="PLANTILLA" >
            <Label>
            </Label>
        </SettingsCommonSeries>
        <SeriesCollection>
            <dx:BootstrapChartBarSeries  ValueField="TOTAL" Name="Plantilla"  />
        </SeriesCollection>
        <SettingsToolTip Enabled="true">
            <Format Type="FixedPoint" />
        </SettingsToolTip>
        <SettingsLegend VerticalAlignment="Top" HorizontalAlignment="Center" />
    </dx:BootstrapChart>