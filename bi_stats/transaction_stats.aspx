<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="transaction_stats.aspx.cs" Inherits="BIIS_PORTAL.bi_stats.transaction_stats" %>

<%@ Register Assembly="DevExpress.Web.Bootstrap.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.Bootstrap" TagPrefix="dx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style>
        .inputCustom {
            font-size: 15px;
            font-weight: normal;
            color: black;
            padding-top: 15px;
        }
    </style>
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
    
    <h3 style="text-align: center"><b>Statistics For all BI Offices</b></h3>
    <div class="row">
        <div class="col l6 m12 s12">
            <dx:BootstrapPieChart ID="charttopoffice" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="TOP 10 Office w/ Large Transaction" Type="Donut" EncodeHtml="true" ResolveLabelOverlapping="Shift">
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
                <SettingsLegend VerticalAlignment="Top" ColumnCount="1" HorizontalAlignment="Right" ItemTextPosition="Right" />
                <SettingsToolTip Enabled="true">
                    <Format Type="Thousands" Precision="1" />
                </SettingsToolTip>
            </dx:BootstrapPieChart>
        </div>
        <div class="col l6 m12 s12">
            <dx:BootstrapPieChart ID="charttotransaction" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="TOP 10 Transaction" Type="Donut" EncodeHtml="true" ResolveLabelOverlapping="Shift">
                <SettingsCommonSeries ArgumentField="APPLIC_DESC">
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
                <SettingsLegend VerticalAlignment="Top" ColumnCount="1" HorizontalAlignment="Right" ItemTextPosition="Right" />
                <SettingsToolTip Enabled="true">
                    <Format Type="Thousands" Precision="1" />
                </SettingsToolTip>
            </dx:BootstrapPieChart>
        </div>
    </div>
    <div class="row">
        <div class="col m12">
            <dx:BootstrapChart ID="totaltransaction" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="TOTAL TRANSACTION PER DAY">
                <SettingsCommonSeries ArgumentField="MONTH_DAY">
                    <Label>
                    </Label>
                </SettingsCommonSeries>
                <SeriesCollection>
                    <dx:BootstrapChartSplineSeries ValueField="TOTAL" Name="TRANSACTION COUNT" />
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
            <dx:BootstrapChart ID="miscandexprcollectioncombine" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="TOTAL COLLECTION">
                <SettingsCommonSeries ArgumentField="MONTH_DAY">
                    <Label>
                    </Label>
                </SettingsCommonSeries>
                <SeriesCollection>
                    <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="ALLOR" Name="MISC & EXPR" />
                </SeriesCollection>
                <SettingsToolTip Enabled="true">
                    <Format Type="Millions" Precision="1" />
                </SettingsToolTip>
                <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
            </dx:BootstrapChart>
        </div>
    </div>
    <div class="row">
        <div class="col m12">
            <dx:BootstrapChart ID="miscandexprtotaltransaction" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="MISC & EXPR COLLECTION">
                <SettingsCommonSeries ArgumentField="MONTH_DAY">
                    <Label>
                    </Label>
                </SettingsCommonSeries>
                <SeriesCollection>
                    <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="ORMISC" Name="MISC" />
                    <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="OREXPR" Name="EXPR" />
                </SeriesCollection>
                <SettingsToolTip Enabled="true">
                    <Format Type="Millions" Precision="1" />
                </SettingsToolTip>
                <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
            </dx:BootstrapChart>
        </div>
    </div>
    <hr />
    <dx:ASPxRoundPanel ID="TopLayout" ClientInstanceName="TopLayout" runat="server" HeaderText="STATATISTICS PER OFFICES" ShowHeader="false" AllowCollapsingByHeaderClick="true" Font-Size="13" Font-Bold="true" ShowCollapseButton="true" Border-BorderColor="Transparent" Border-BorderStyle="None" Border-BorderWidth="0">
        <PanelCollection>
            <dx:PanelContent>
                <dx:ASPxFormLayout Font-Bold="true" runat="server">
                    <Items>
                        <dx:LayoutGroup Caption="" ColCount="2" GroupBoxStyle-Border-BorderStyle="None">
                            <Items>
                                <dx:LayoutItem Caption="">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxComboBox runat="server" AutoPostBack="false" ID="office_location" Width="400px" Caption="OFFICE LOCATION" AllowNull="true" ClientInstanceName="office_location" DataSourceID="SQL_OFFICE_LOCATION" ValueField="LOCATION_NAME" TextField="LOCATION_NAME" SelectedIndex="-1">
                                                <ClientSideEvents SelectedIndexChanged="function cb_end(s, e) { cb_loadperoffice.PerformCallback(); }" />
                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                <Columns>
                                                    <dx:ListBoxColumn FieldName="LOCATION_NAME" Width="100%" Caption="LOCATION NAME"></dx:ListBoxColumn>
                                                    <dx:ListBoxColumn FieldName="LOCATION_NAME" Width="100%" Visible="false" Caption="LOCATION CODE"></dx:ListBoxColumn>
                                                </Columns>
                                            </dx:ASPxComboBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
                <h3 style="text-align: center"><b>Statistics Per Offices </b></h3>
                <dx:ASPxCallbackPanel runat="server" ID="cb_loadperoffice" ClientInstanceName="cb_loadperoffice" OnCallback="cb_loadperoffice_Callback">
                    <PanelCollection>
                        <dx:PanelContent>
                            <div class="row">
                                <div class="col l6 m12 s12">
                                    <dx:BootstrapPieChart ID="office_transaction" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="Office Transaction" Type="Donut" EncodeHtml="true" ResolveLabelOverlapping="Shift">
                                        <SettingsCommonSeries ArgumentField="APPLIC_DESC">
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
                                        <SettingsLegend VerticalAlignment="Top" ColumnCount="1" HorizontalAlignment="Right" ItemTextPosition="Right" />
                                        <SettingsToolTip Enabled="true">
                                            <Format Type="Thousands" Precision="1" />
                                        </SettingsToolTip>
                                    </dx:BootstrapPieChart>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col l6 m12 s12">

                                   <%-- PWEDE PA LAGYAN ISANG PIE CHART --%>
                                    
                                </div>
                            </div>
                            <div class="row">
                                <div class="col m12">
                                    <dx:BootstrapChart ID="office_totaltransactionperday" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="TOTAL TRANSACTION PER DAY">
                                        <SettingsCommonSeries ArgumentField="MONTH_DAY">
                                            <Label>
                                            </Label>
                                        </SettingsCommonSeries>
                                        <SeriesCollection>
                                            <dx:BootstrapChartSplineSeries ValueField="TOTAL" Name="TRANSACTION COUNT" />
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
                                    <dx:BootstrapChart ID="office_totalcollectionexp_misc" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="TOTAL COLLECTION">
                                        <SettingsCommonSeries ArgumentField="MONTH_DAY">
                                            <Label>
                                            </Label>
                                        </SettingsCommonSeries>
                                        <SeriesCollection>
                                            <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="ALLOR" Name="MISC & EXPR" />
                                        </SeriesCollection>
                                        <SettingsToolTip Enabled="true">
                                            <Format Type="Millions" Precision="1" />
                                        </SettingsToolTip>
                                        <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
                                    </dx:BootstrapChart>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col m12">
                                    <dx:BootstrapChart ID="office_misc_expr_collection" CustomPalette="#2196f3, #f44336, #ff9800, #ffeb3b #e91e63, #9c27b0, #009688, #4caf50," runat="server" TitleSettings-Text="MISC & EXPR COLLECTION">
                                        <SettingsCommonSeries ArgumentField="MONTH_DAY">
                                            <Label>
                                            </Label>
                                        </SettingsCommonSeries>
                                        <SeriesCollection>
                                            <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="ORMISC" Name="MISC" />
                                            <dx:BootstrapChartSplineSeries Point-Visible="false" ValueField="OREXPR" Name="EXPR" />
                                        </SeriesCollection>
                                        <SettingsToolTip Enabled="true">
                                            <Format Type="Millions" Precision="1" />
                                        </SettingsToolTip>
                                        <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
                                    </dx:BootstrapChart>
                                </div>
                            </div>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxRoundPanel>
    <asp:SqlDataSource runat="server" ID="SQL_OFFICE_LOCATION" EnableCaching="true" CacheDuration="20" CacheExpirationPolicy="Sliding" ConnectionString='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CASH_NEW_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM LOCATION_MSTR ORDER BY LOCATION_NAME'></asp:SqlDataSource>
</asp:Content>
