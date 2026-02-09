<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="personnel-dashboard-1.aspx.cs" Inherits="BIIS_PORTAL.bi_stats.personnel_dashboard_1" %>

<%@ Register Assembly="DevExpress.Web.ASPxPivotGrid.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.ASPxPivotGrid" TagPrefix="dx" %>

<%@ Register Assembly="DevExpress.Web.Bootstrap.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.Bootstrap" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <h1 class="center">ALL OFFICES</h1>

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

    <div class="row">
        <div class="col l12 m12 s12">
            <dx:BootstrapPieChart ID="BootstrapPieChartTopPlantilla" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="Top 10 Plantilla" Type="Donut" EncodeHtml="True" LoadingIndicatorText="" Palette="Office" ResolveLabelOverlapping="Shift" Height="">

                <SettingsCommonSeries ArgumentField="PLANTILLA"></SettingsCommonSeries>

                <SeriesCollection>

                    <dx:BootstrapPieChartSeries ValueField="TOTAL" Name="Total">
                        <Label Visible="true" Position="Inside" ConnectorVisible="true">
                            <ArgumentFormat Type="FixedPoint" />
                        </Label>
                    </dx:BootstrapPieChartSeries>

                </SeriesCollection>

                <SettingsLegend ItemTextPosition="Right" Orientation="Vertical" VerticalAlignment="Bottom" HorizontalAlignment="Center" />
                <SettingsToolTip Enabled="true">
                    <Format Type="Thousands" Precision="1" />
                </SettingsToolTip>
            </dx:BootstrapPieChart>
        </div>
    </div>

    <div class="row">
        <div class="col s12">
            <dx:ASPxPivotGrid OptionsPager-EnableAdaptivity="true" runat="server" ID="pivot1"  OptionsData-DataProcessingEngine="LegacyOptimized" Width="100%">

                <Fields>
                    <dx:PivotGridField FieldName="TOTAL" Area="DataArea"></dx:PivotGridField>

                    <dx:PivotGridField FieldName="CLUSTER_NAME" Area="RowArea"></dx:PivotGridField>

                    <dx:PivotGridField FieldName="NATURE_APPOINT" Area="ColumnArea"></dx:PivotGridField>

                </Fields>
            </dx:ASPxPivotGrid>
        </div>
    </div>

    <div class="row">
        <div class="col s12">
            <dx:ASPxPivotGrid OptionsPager-EnableAdaptivity="true" runat="server" ID="pivot2" OptionsData-DataProcessingEngine="LegacyOptimized" Width="100%">

                <Fields>
                    <dx:PivotGridField FieldName="CLUSTER_NAME" Area="FilterArea"></dx:PivotGridField>

                    <dx:PivotGridField FieldName="TOTAL" Area="DataArea"></dx:PivotGridField>

                    <dx:PivotGridField FieldName="PLANTILLA" Area="RowArea"></dx:PivotGridField>

                    <dx:PivotGridField FieldName="NATURE_APPOINT" Area="ColumnArea"></dx:PivotGridField>

                </Fields>
            </dx:ASPxPivotGrid>
        </div>
    </div>

     




<%--    <dx:BootstrapChart ID="BootstrapChartPlantilla" Visible="false" Rotated="false" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="Plantilla" Width="" Height="1000" ArgumentAxis-Position="Left">

        <ArgumentAxis>
            <Label OverlappingBehavior="Rotate" RotationAngle="90"></Label>
        </ArgumentAxis>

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
        <SettingsLegend VerticalAlignment="Top" HorizontalAlignment="Center" Orientation="Vertical" />
    </dx:BootstrapChart>



    <dx:BootstrapChart ID="BootstrapChartOffices" Visible="false" Rotated="false" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="Personnel Office Assignment" Height="">


        <SettingsCommonSeries ArgumentField="OFFICES">
            <Label RotationAngle="45">
            </Label>
        </SettingsCommonSeries>
        <SeriesCollection>
            <dx:BootstrapChartBarSeries ValueField="TOTAL" Name="Office" />
        </SeriesCollection>
        <SettingsToolTip Enabled="true">
            <Format Type="FixedPoint" />
        </SettingsToolTip>
        <SettingsLegend VerticalAlignment="Top" HorizontalAlignment="Center" />
    </dx:BootstrapChart>

    <dx:BootstrapChart ID="BootstrapChartOfficerPerNature" Visible="false" Rotated="true" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="Personnel Office Assignment" Height="3000">


        <SettingsCommonSeries ArgumentField="OFFICES">
            <Label>
                <ArgumentFormat Type="FixedPoint" />
            </Label>
        </SettingsCommonSeries>
        <SeriesCollection>

            <dx:BootstrapChartStackedBarSeries ValueField="PERMANENT" Name="Permanent" />
            <dx:BootstrapChartStackedBarSeries ValueField="CONTRACTUAL" Name="Contractual" />
            <dx:BootstrapChartStackedBarSeries ValueField="CONFIDENTIALAGENT" Name="Confidential Agent" />
            <dx:BootstrapChartStackedBarSeries ValueField="JOBORDER" Name="Job Order" />
            <dx:BootstrapChartStackedBarSeries ValueField="COTERMINOUS" Name="Coterminous" />
            <dx:BootstrapChartStackedBarSeries ValueField="DETAILED" Name="Detailed" />

        </SeriesCollection>
        <SettingsToolTip Enabled="true">
            <Format Type="FixedPoint" />
        </SettingsToolTip>
        <SettingsLegend VerticalAlignment="Top" HorizontalAlignment="Center" />
    </dx:BootstrapChart>--%>






</asp:Content>
