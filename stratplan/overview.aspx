<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="overview.aspx.cs" Inherits="BIIS_PORTAL.stratplan.overview" %>

<%@ Register Assembly="DevExpress.Web.Bootstrap.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.Bootstrap" TagPrefix="dx" %>


<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style type="text/css">
        /*hide stop nav*/
        #ctl00_navTop {
            display: none;
        }
        /*change wallpaper*/
        body {
            display: flex;
            min-height: 100vh;
            flex-direction: column;
            background-color: #fcfcfc;
            /*background-color: #8b8b8b;*/
            background-image: url(../assets/images/stratplan.png);
            background-repeat: no-repeat;
            background-attachment: fixed;
        }
        /*remove dots*/
        td, th {
            border-radius: 0px;
        }
        /*remove table border*/
        .dxgvTable_MaterialCompact {
            border-width: 0px;
        }
        /*edit cell border*/
        .dxgvEditFormDisplayRow_MaterialCompact td.dxgv, .dxgvDetailCell_MaterialCompact td.dxgv, .dxgvDataRow_MaterialCompact td.dxgv, .dxgvDetailRow_MaterialCompact.dxgvADR td.dxgvAIC {
            border-right: 0px solid #ffbc00;
            border-bottom: 1px solid #ffbc00 !important;
            background-color: rgba(0, 0, 0, 0.5);
        }

        .dxgvEditFormDisplayRow_MaterialCompact:last-child td.dxgv, .dxgvDetailCell_MaterialCompact:last-child td.dxgv, .dxgvDataRow_MaterialCompact:last-child td.dxgv, .dxgvDetailRow_MaterialCompact.dxgvADR:last-child td.dxgvAIC {
            border-bottom: 1px solid #ffbc00 !important;
        }
        /*change footer style*/
        .page-footer .footer-copyright {
            color: #ffffff !important;
            background-color: rgba(0, 0, 0, 0.5);
        }
        /*change selected tab size*/
        .dxtcLite_MaterialCompact.dxtc-top > .dxtc-stripContainer .dxtc-activeTab {
            border-bottom: 10px solid #ffbc00;
        }
        /*change form layout design*/
        .dxflFormLayout_MaterialCompact {
            background-color: rgba(0, 0, 0, 0.5);
            border-radius: 20px;
        }
        /*remove form layout border*/
        .dxflGroupBox_MaterialCompact {
            border: 0px Solid #DFDFDF;
        }
        /*change form layout title*/
        .dxflGroupBoxCaption_MaterialCompact {
            color: #ffffff;
            background-color: transparent;
        }
        /*change bar chart caption color*/
        .dxc-chart text, .dxc-tooltip text {
            color: #ffffff;
        }
        /*change table header style*/
        .dxgvHeader_MaterialCompact {
            border: 0px solid #DFDFDF;
            border-bottom: 1px solid #ffbc00;
            background-color: rgba(0, 0, 0, 0.5);
            color: #ffffff;
        }
        /*change all fonts to oswald*/
        * {
            font-family: Oswald, FontAwesome !important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <br />
            <br />
            <dx:ASPxLabel runat="server" Text="Strategic Planning" Font-Size="50px" Font-Bold="true" ForeColor="#ffbc00"></dx:ASPxLabel>
        </div>
        <div class="col s12">
            <dx:ASPxLabel runat="server" Text="Dashboard" Font-Size="40px" Font-Bold="true" ForeColor="#ffffff"></dx:ASPxLabel>
            <br />
        </div>
    </div>
    <div class="row">
    </div>
    <%--PART 1--%>
    <div>
        <br />
        <%--PIE CHARTS--%>
        <div>
            <div class="row">
                <div class="col s6">
                    <%--BORDER CONTROL DATA--%>
                    <dx:ASPxFormLayout runat="server" ColumnCount="2" DataSourceID="sqlfl1" Width="100%">
                        <Items>
                            <dx:LayoutGroup ColCount="2" Caption="BORDER CONTROL">
                                <GroupBoxStyle>
                                    <Caption Font-Size="XX-Large" Font-Bold="true">
                                    </Caption>
                                </GroupBoxStyle>
                                <SettingsItemCaptions Location="Top" />
                                <Items>
                                    <dx:LayoutItem Caption="" FieldName="FINISHED" HorizontalAlign="Left" NestedControlStyle-Font-Size="Large">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ForeColor="#10c469" Font-Bold="false" Font-Size="Large">
                                                    <%--<ClientSideEvents Click='function(){ window.open("strat-plan.aspx?c=" + "1" + "&s=a", "_blank") }' />--%>
                                                </dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="" RowSpan="8" Width="70%">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:BootstrapPieChart runat="server" DataSourceID="sqlbspc1" SettingsLegend-Position="Inside" Height="200px" CustomPalette="#10c469, #f9c851, #ff5b5b, #ffffff, #aaaaaa" Type="Donut" Width="100%">
                                                    <SettingsLegend Visible="false" />
                                                    <SeriesCollection>
                                                        <dx:BootstrapPieChartSeries ArgumentField="STATUS" ValueField="TOTALCOUNT">
                                                            <Label Visible="false">
                                                                <ArgumentFormat Type="Percent" />
                                                            </Label>
                                                        </dx:BootstrapPieChartSeries>
                                                    </SeriesCollection>
                                                </dx:BootstrapPieChart>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="" FieldName="ONGOING" HorizontalAlign="Left" NestedControlStyle-Font-Size="Large">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ForeColor="#f9c851" Font-Bold="false" Font-Size="Large">
                                                    <%--<ClientSideEvents Click='function(){ window.open("strat-plan.aspx?c=" + "1" + "&s=b", "_blank") }' />--%>
                                                </dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="" FieldName="DELAYED" HorizontalAlign="Left" NestedControlStyle-Font-Size="Large">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ForeColor="#ff5b5b" Font-Bold="false" Font-Size="Large">
                                                    <%--<ClientSideEvents Click='function(){ window.open("strat-plan.aspx?c=" + "1" + "&s=c", "_blank") }' />--%>
                                                </dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="" FieldName="FOR_IMPLEM" HorizontalAlign="Left" NestedControlStyle-Font-Size="Large">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ForeColor="#ffffff" Font-Bold="false" Font-Size="Large"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="" FieldName="CANCELLED" HorizontalAlign="Left" NestedControlStyle-Font-Size="Large">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ForeColor="#AAAAAA" Font-Bold="false" Font-Size="Large"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                </Items>
                            </dx:LayoutGroup>
                        </Items>
                    </dx:ASPxFormLayout>
                </div>
                <div class="col s6">
                    <%--MANAGEMENT SUPPORT DATA--%>
                    <dx:ASPxFormLayout runat="server" ColumnCount="2" DataSourceID="sqlfl2" Width="100%">
                        <Items>
                            <dx:LayoutGroup ColCount="2" Caption="MANAGEMENT SUPPORT">
                                <GroupBoxStyle>
                                    <Caption Font-Size="XX-Large" Font-Bold="true">
                                    </Caption>
                                </GroupBoxStyle>
                                <SettingsItemCaptions Location="Top" />
                                <Items>
                                    <dx:LayoutItem Caption="" FieldName="FINISHED" HorizontalAlign="Left" NestedControlStyle-Font-Size="Large">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ForeColor="#10c469" Font-Bold="false" Font-Size="Large">
                                                    <%--<ClientSideEvents Click='function(){ window.open("strat-plan.aspx?c=" + "1" + "&s=a", "_blank") }' />--%>
                                                </dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="" RowSpan="8" Width="70%">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:BootstrapPieChart runat="server" DataSourceID="sqlbspc2" SettingsLegend-Position="Inside" Height="200px" CustomPalette="#10c469, #f9c851, #ff5b5b, #ffffff, #aaaaaa" Type="Donut" Width="100%">
                                                    <SettingsLegend Visible="false" />
                                                    <SeriesCollection>
                                                        <dx:BootstrapPieChartSeries ArgumentField="STATUS" ValueField="TOTALCOUNT">
                                                            <Label Visible="false">
                                                                <ArgumentFormat Type="Percent" />
                                                            </Label>
                                                        </dx:BootstrapPieChartSeries>
                                                    </SeriesCollection>
                                                </dx:BootstrapPieChart>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="" FieldName="ONGOING" HorizontalAlign="Left" NestedControlStyle-Font-Size="Large">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ForeColor="#f9c851" Font-Bold="false" Font-Size="Large">
                                                    <%--<ClientSideEvents Click='function(){ window.open("strat-plan.aspx?c=" + "1" + "&s=b", "_blank") }' />--%>
                                                </dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="" FieldName="DELAYED" HorizontalAlign="Left" NestedControlStyle-Font-Size="Large">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ForeColor="#ff5b5b" Font-Bold="false" Font-Size="Large">
                                                    <%--<ClientSideEvents Click='function(){ window.open("strat-plan.aspx?c=" + "1" + "&s=c", "_blank") }' />--%>
                                                </dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="" FieldName="FOR_IMPLEM" HorizontalAlign="Left" NestedControlStyle-Font-Size="Large">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ForeColor="#ffffff" Font-Bold="false" Font-Size="Large"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="" FieldName="CANCELLED" HorizontalAlign="Left" NestedControlStyle-Font-Size="Large">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ForeColor="#AAAAAA" Font-Bold="false" Font-Size="Large"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                </Items>
                            </dx:LayoutGroup>
                        </Items>
                    </dx:ASPxFormLayout>
                </div>
            </div>
            <div class="row">
                <div class="col s6">
                    <%--REGULATORY DATA--%>
                    <dx:ASPxFormLayout runat="server" ColumnCount="2" DataSourceID="sqlfl3" Width="100%">
                        <Items>
                            <dx:LayoutGroup ColCount="2" Caption="REGULATORY">
                                <GroupBoxStyle>
                                    <Caption Font-Size="XX-Large" Font-Bold="true">
                                    </Caption>
                                </GroupBoxStyle>
                                <SettingsItemCaptions Location="Top" />
                                <Items>
                                    <dx:LayoutItem Caption="" FieldName="FINISHED" HorizontalAlign="Left" NestedControlStyle-Font-Size="Large">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ForeColor="#10c469" Font-Bold="false" Font-Size="Large">
                                                    <%--<ClientSideEvents Click='function(){ window.open("strat-plan.aspx?c=" + "1" + "&s=a", "_blank") }' />--%>
                                                </dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="" RowSpan="8" Width="70%">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:BootstrapPieChart runat="server" DataSourceID="sqlbspc3" SettingsLegend-Position="Inside" Height="200px" CustomPalette="#10c469, #f9c851, #ff5b5b, #ffffff, #aaaaaa" Type="Donut" Width="100%">
                                                    <SettingsLegend Visible="false" />
                                                    <SeriesCollection>
                                                        <dx:BootstrapPieChartSeries ArgumentField="STATUS" ValueField="TOTALCOUNT">
                                                            <Label Visible="false">
                                                                <ArgumentFormat Type="Percent" />
                                                            </Label>
                                                        </dx:BootstrapPieChartSeries>
                                                    </SeriesCollection>
                                                </dx:BootstrapPieChart>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="" FieldName="ONGOING" HorizontalAlign="Left" NestedControlStyle-Font-Size="Large">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ForeColor="#f9c851" Font-Bold="false" Font-Size="Large">
                                                    <%--<ClientSideEvents Click='function(){ window.open("strat-plan.aspx?c=" + "1" + "&s=b", "_blank") }' />--%>
                                                </dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="" FieldName="DELAYED" HorizontalAlign="Left" NestedControlStyle-Font-Size="Large">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ForeColor="#ff5b5b" Font-Bold="false" Font-Size="Large">
                                                    <%--<ClientSideEvents Click='function(){ window.open("strat-plan.aspx?c=" + "1" + "&s=c", "_blank") }' />--%>
                                                </dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="" FieldName="FOR_IMPLEM" HorizontalAlign="Left" NestedControlStyle-Font-Size="Large">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ForeColor="#ffffff" Font-Bold="false" Font-Size="Large"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="" FieldName="CANCELLED" HorizontalAlign="Left" NestedControlStyle-Font-Size="Large">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ForeColor="#AAAAAA" Font-Bold="false" Font-Size="Large"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                </Items>
                            </dx:LayoutGroup>
                        </Items>
                    </dx:ASPxFormLayout>
                </div>
                <div class="col s6">
                    <%--SECURITY ENFORCEMENT DATA--%>
                    <dx:ASPxFormLayout runat="server" ColumnCount="2" DataSourceID="sqlfl4" Width="100%">
                        <Items>
                            <dx:LayoutGroup ColCount="2" Caption="SECURITY ENFORCEMENT">
                                <GroupBoxStyle>
                                    <Caption Font-Size="XX-Large" Font-Bold="true">
                                    </Caption>
                                </GroupBoxStyle>
                                <SettingsItemCaptions Location="Top" />
                                <Items>
                                    <dx:LayoutItem Caption="" FieldName="FINISHED" HorizontalAlign="Left" NestedControlStyle-Font-Size="Large">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ForeColor="#10c469" Font-Bold="false" Font-Size="Large">
                                                    <%--<ClientSideEvents Click='function(){ window.open("strat-plan.aspx?c=" + "1" + "&s=a", "_blank") }' />--%>
                                                </dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="" RowSpan="8" Width="70%">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:BootstrapPieChart runat="server" DataSourceID="sqlbspc4" SettingsLegend-Position="Inside" Height="200px" CustomPalette="#10c469, #f9c851, #ff5b5b, #ffffff, #aaaaaa" Type="Donut" Width="100%">
                                                    <SettingsLegend Visible="false" />
                                                    <SeriesCollection>
                                                        <dx:BootstrapPieChartSeries ArgumentField="STATUS" ValueField="TOTALCOUNT">
                                                            <Label Visible="false">
                                                                <ArgumentFormat Type="Percent" />
                                                            </Label>
                                                        </dx:BootstrapPieChartSeries>
                                                    </SeriesCollection>
                                                </dx:BootstrapPieChart>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="" FieldName="ONGOING" HorizontalAlign="Left" NestedControlStyle-Font-Size="Large">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ForeColor="#f9c851" Font-Bold="false" Font-Size="Large">
                                                    <%--<ClientSideEvents Click='function(){ window.open("strat-plan.aspx?c=" + "1" + "&s=b", "_blank") }' />--%>
                                                </dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="" FieldName="DELAYED" HorizontalAlign="Left" NestedControlStyle-Font-Size="Large">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ForeColor="#ff5b5b" Font-Bold="false" Font-Size="Large">
                                                    <%--<ClientSideEvents Click='function(){ window.open("strat-plan.aspx?c=" + "1" + "&s=c", "_blank") }' />--%>
                                                </dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="" FieldName="FOR_IMPLEM" HorizontalAlign="Left" NestedControlStyle-Font-Size="Large">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ForeColor="#ffffff" Font-Bold="false" Font-Size="Large"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="" FieldName="CANCELLED" HorizontalAlign="Left" NestedControlStyle-Font-Size="Large">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ForeColor="#AAAAAA" Font-Bold="false" Font-Size="Large"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                </Items>
                            </dx:LayoutGroup>
                        </Items>
                    </dx:ASPxFormLayout>
                </div>
            </div>
        </div>
        <%--PIE CHARTS DATASOURCES--%>
        <div>
            <%--BORDER CONTROL--%>
            <asp:SqlDataSource ID="sqlbspc1" runat="server" ConnectionString='<%$ ConnectionStrings:BI_STRATPLAN %>' ProviderName='<%$ ConnectionStrings:BI_STRATPLAN.ProviderName %>'>
                <SelectParameters>
                    <asp:Parameter Name="CLUSTER_PARENT" Type="String" DefaultValue="1" />
                    <asp:SessionParameter Name="STRAT_YEAR" Type="String" SessionField="STRATYEAR" />
                </SelectParameters>
            </asp:SqlDataSource>
            <asp:SqlDataSource ID="sqlfl1" runat="server" ConnectionString='<%$ ConnectionStrings:BI_STRATPLAN %>' ProviderName='<%$ ConnectionStrings:BI_STRATPLAN.ProviderName %>'>
                <SelectParameters>
                    <asp:Parameter Name="CLUSTER_PARENT" Type="String" DefaultValue="1" />
                    <asp:SessionParameter Name="STRAT_YEAR" Type="String" SessionField="STRATYEAR" />
                </SelectParameters>
            </asp:SqlDataSource>
            <%--MANAGEMENT SUPPORT--%>
            <asp:SqlDataSource ID="sqlbspc2" runat="server" ConnectionString='<%$ ConnectionStrings:BI_STRATPLAN %>' ProviderName='<%$ ConnectionStrings:BI_STRATPLAN.ProviderName %>'>
                <SelectParameters>
                    <asp:Parameter Name="CLUSTER_PARENT" Type="String" DefaultValue="2" />
                    <asp:SessionParameter Name="STRAT_YEAR" Type="String" SessionField="STRATYEAR" />
                </SelectParameters>
            </asp:SqlDataSource>
            <asp:SqlDataSource ID="sqlfl2" runat="server" ConnectionString='<%$ ConnectionStrings:BI_STRATPLAN %>' ProviderName='<%$ ConnectionStrings:BI_STRATPLAN.ProviderName %>'>
                <SelectParameters>
                    <asp:Parameter Name="CLUSTER_PARENT" Type="String" DefaultValue="2" />
                    <asp:SessionParameter Name="STRAT_YEAR" Type="String" SessionField="STRATYEAR" />
                </SelectParameters>
            </asp:SqlDataSource>
            <%--REGULATORY--%>
            <asp:SqlDataSource ID="sqlbspc3" runat="server" ConnectionString='<%$ ConnectionStrings:BI_STRATPLAN %>' ProviderName='<%$ ConnectionStrings:BI_STRATPLAN.ProviderName %>'>
                <SelectParameters>
                    <asp:Parameter Name="CLUSTER_PARENT" Type="String" DefaultValue="3" />
                    <asp:SessionParameter Name="STRAT_YEAR" Type="String" SessionField="STRATYEAR" />
                </SelectParameters>
            </asp:SqlDataSource>
            <asp:SqlDataSource ID="sqlfl3" runat="server" ConnectionString='<%$ ConnectionStrings:BI_STRATPLAN %>' ProviderName='<%$ ConnectionStrings:BI_STRATPLAN.ProviderName %>'>
                <SelectParameters>
                    <asp:Parameter Name="CLUSTER_PARENT" Type="String" DefaultValue="3" />
                    <asp:SessionParameter Name="STRAT_YEAR" Type="String" SessionField="STRATYEAR" />
                </SelectParameters>
            </asp:SqlDataSource>
            <%--SECURITY ENFORCEMENT--%>
            <asp:SqlDataSource ID="sqlbspc4" runat="server" ConnectionString='<%$ ConnectionStrings:BI_STRATPLAN %>' ProviderName='<%$ ConnectionStrings:BI_STRATPLAN.ProviderName %>'>
                <SelectParameters>
                    <asp:Parameter Name="CLUSTER_PARENT" Type="String" DefaultValue="4" />
                    <asp:SessionParameter Name="STRAT_YEAR" Type="String" SessionField="STRATYEAR" />
                </SelectParameters>
            </asp:SqlDataSource>
            <asp:SqlDataSource ID="sqlfl4" runat="server" ConnectionString='<%$ ConnectionStrings:BI_STRATPLAN %>' ProviderName='<%$ ConnectionStrings:BI_STRATPLAN.ProviderName %>'>
                <SelectParameters>
                    <asp:Parameter Name="CLUSTER_PARENT" Type="String" DefaultValue="4" />
                    <asp:SessionParameter Name="STRAT_YEAR" Type="String" SessionField="STRATYEAR" />
                </SelectParameters>
            </asp:SqlDataSource>
        </div>
        <br />
        <br />
        <br />
        <br />
        <br />
    </div>

    <%--PART 2--%>
    <div>
        <%--BAR GRAPHS AND GRIDS--%>
        <div>
            <div class="row">
                <div class="col s12">
                    <dx:ASPxPageControl runat="server" Width="100%" Font-Size="XX-Large" TabStyle-ForeColor="#ffffff" TabAlign="Justify" TabStyle-Font-Bold="true">
                        <TabPages>
                            <%--BORDER CONTROL--%>
                            <dx:TabPage Text="BORDER CONTROL">
                                <ContentCollection>
                                    <dx:ContentControl>
                                        <%--BAR CHART--%>
                                        <dx:BootstrapChart runat="server" DataSourceID="sqlbscagv1" CustomPalette="#10c469, #f9c851, #ff5b5b, #ffffff, #aaaaaa" Height="800px" SettingsLegend-Position="Outside" Rotated="true" ArgumentAxis-Inverted="true">
                                            <SettingsCommonSeries ArgumentField="SECTION_NAME">
                                                <Label Visible="false" />
                                            </SettingsCommonSeries>
                                            <SettingsLegend Visible="false" />
                                            <SeriesCollection>
                                                <dx:BootstrapChartBarSeries ValueField="FINISHED" Name="COMPLETED" />
                                                <dx:BootstrapChartBarSeries ValueField="ONGOING" Name="ONGOING" />
                                                <dx:BootstrapChartBarSeries ValueField="DELAYED" Name="DELAYED" />
                                                <dx:BootstrapChartBarSeries ValueField="FOR_IMPLEM" Name="FOR IMPLEM" />
                                                <dx:BootstrapChartBarSeries ValueField="CANCELLED" Name="CANCELLED" />
                                            </SeriesCollection>
                                        </dx:BootstrapChart>
                                        <%--GRID VIEW--%>
                                        <br />
                                        <br />
                                        <dx:ASPxGridView runat="server" DataSourceID="sqlbscagv1" Font-Bold="true" Font-Size="Medium" OnHtmlDataCellPrepared="Unnamed_HtmlDataCellPrepared">
                                            <SettingsPopup>
                                                <HeaderFilter Height="350" Width="250" />
                                            </SettingsPopup>
                                            <Styles>
                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                <Row Font-Size="X-Large" Font-Bold="true" Font-Italic="true" ForeColor="White"></Row>
                                                <Cell HorizontalAlign="Justify" VerticalAlign="Top" Paddings-PaddingTop="20px" Paddings-PaddingBottom="20px"></Cell>
                                            </Styles>
                                            <SettingsPager Mode="ShowAllRecords">
                                                <PageSizeItemSettings ShowAllItem="true"></PageSizeItemSettings>
                                            </SettingsPager>
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="CLUSTER_PARENT" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="SECTION_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn" Caption="DIVISION/SECTION/UNIT/OFFICE" SortIndex="1" SortOrder="Ascending" Width="55%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=0' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="SECTION_NAME" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="White"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataTextColumn FieldName="TOTALPLANS" Visible="false" Caption="TOTAL PLANS" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="TOTALSTEPS" Caption="TOTAL ACTION STEPS" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn1" Caption="ACCOMPLISHED" CellStyle-HorizontalAlign="Center" Width="5%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=1' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="FINISHED" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="White"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn2" Caption="ONGOING" CellStyle-HorizontalAlign="Center" Width="5%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=2' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="ONGOING" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="White"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn3" Caption="DELAYED" CellStyle-HorizontalAlign="Center" Width="5%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=3' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="DELAYED" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="White"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn4" Caption="FOR IMPLEM" CellStyle-HorizontalAlign="Center" Width="5%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=4' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="FOR_IMPLEM" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="Black"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn5" Caption="CANCELLED" CellStyle-HorizontalAlign="Center" Width="5%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=5' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="CANCELLED" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="White"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataProgressBarColumn FieldName="STATUS" Caption="STATUS" SortIndex="0" SortOrder="Descending" Width="25%">
                                                    <PropertiesProgressBar Style-BackColor="Transparent"></PropertiesProgressBar>
                                                </dx:GridViewDataProgressBarColumn>
                                            </Columns>
                                        </dx:ASPxGridView>
                                        <div class="col s12 center">
                                            <dx:ASPxLabel runat="server" Text="View Whole Cluster" Font-Size="25px" Font-Bold="true" ForeColor="#ffbc00" Cursor="pointer">
                                                <ClientSideEvents Click='function openwindow() { window.open("strat-plan-a.aspx?c=" + "1", "_blank") }' />
                                            </dx:ASPxLabel>
                                        </div>
                                    </dx:ContentControl>
                                </ContentCollection>
                            </dx:TabPage>
                            <%--MANGEMENT SUPPORT--%>
                            <dx:TabPage Text="MANAGEMENT SUPPORT">
                                <ContentCollection>
                                    <dx:ContentControl>
                                        <dx:BootstrapChart runat="server" DataSourceID="sqlbscagv2" CustomPalette="#10c469, #f9c851, #ff5b5b, #ffffff, #aaaaaa" Height="800px" SettingsLegend-Position="Outside" Rotated="true" ArgumentAxis-Inverted="true">
                                            <SettingsCommonSeries ArgumentField="SECTION_NAME">
                                                <Label Visible="false" />
                                            </SettingsCommonSeries>
                                            <SettingsLegend Visible="false" />
                                            <SeriesCollection>
                                                <dx:BootstrapChartBarSeries ValueField="FINISHED" Name="COMPLETED" />
                                                <dx:BootstrapChartBarSeries ValueField="ONGOING" Name="ONGOING" />
                                                <dx:BootstrapChartBarSeries ValueField="DELAYED" Name="DELAYED" />
                                                <dx:BootstrapChartBarSeries ValueField="FOR_IMPLEM" Name="FOR IMPLEM" />
                                                <dx:BootstrapChartBarSeries ValueField="CANCELLED" Name="CANCELLED" />
                                            </SeriesCollection>
                                        </dx:BootstrapChart>
                                        <%--GRID VIEW--%>
                                        <br />
                                        <br />
                                        <dx:ASPxGridView runat="server" DataSourceID="sqlbscagv2" Font-Bold="true" Font-Size="Medium" OnHtmlDataCellPrepared="Unnamed_HtmlDataCellPrepared">
                                            <SettingsPopup>
                                                <HeaderFilter Height="350" Width="250" />
                                            </SettingsPopup>
                                            <Styles>
                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                <Row Font-Size="X-Large" Font-Bold="true" Font-Italic="true" ForeColor="White"></Row>
                                                <Cell HorizontalAlign="Justify" VerticalAlign="Top" Paddings-PaddingTop="20px" Paddings-PaddingBottom="20px"></Cell>
                                            </Styles>
                                            <SettingsPager Mode="ShowAllRecords">
                                                <PageSizeItemSettings ShowAllItem="true"></PageSizeItemSettings>
                                            </SettingsPager>
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="CLUSTER_PARENT" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="SECTION_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn" Caption="DIVISION/SECTION/UNIT/OFFICE" SortIndex="1" SortOrder="Ascending" Width="55%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=0' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="SECTION_NAME" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="White"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataTextColumn FieldName="TOTALPLANS" Visible="false" Caption="TOTAL PLANS" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="TOTALSTEPS" Caption="TOTAL ACTION STEPS" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn1" Caption="ACCOMPLISHED" CellStyle-HorizontalAlign="Center" Width="5%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=1' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="FINISHED" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="White"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn2" Caption="ONGOING" CellStyle-HorizontalAlign="Center" Width="5%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=2' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="ONGOING" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="White"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn3" Caption="DELAYED" CellStyle-HorizontalAlign="Center" Width="5%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=3' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="DELAYED" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="White"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn4" Caption="FOR IMPLEM" CellStyle-HorizontalAlign="Center" Width="5%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=4' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="FOR_IMPLEM" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="Black"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn5" Caption="CANCELLED" CellStyle-HorizontalAlign="Center" Width="5%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=5' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="CANCELLED" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="White"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataProgressBarColumn FieldName="STATUS" Caption="STATUS" SortIndex="0" SortOrder="Descending" Width="25%">
                                                    <PropertiesProgressBar Style-BackColor="Transparent"></PropertiesProgressBar>
                                                </dx:GridViewDataProgressBarColumn>
                                            </Columns>
                                        </dx:ASPxGridView>
                                        <div class="col s12 center">
                                            <dx:ASPxLabel runat="server" Text="View Whole Cluster" Font-Size="25px" Font-Bold="true" ForeColor="#ffbc00" Cursor="pointer">
                                                <ClientSideEvents Click='function openwindow() { window.open("strat-plan-a.aspx?c=" + "2", "_blank") }' />
                                            </dx:ASPxLabel>
                                        </div>
                                    </dx:ContentControl>
                                </ContentCollection>
                            </dx:TabPage>
                            <%--REGULATORY--%>
                            <dx:TabPage Text="REGULATORY">
                                <ContentCollection>
                                    <dx:ContentControl>
                                        <dx:BootstrapChart runat="server" DataSourceID="sqlbscagv3" CustomPalette="#10c469, #f9c851, #ff5b5b, #ffffff, #aaaaaa" Height="800px" SettingsLegend-Position="Outside" Rotated="true" ArgumentAxis-Inverted="true">
                                            <SettingsCommonSeries ArgumentField="SECTION_NAME">
                                                <Label Visible="false" />
                                            </SettingsCommonSeries>
                                            <SettingsLegend Visible="false" />
                                            <SeriesCollection>
                                                <dx:BootstrapChartBarSeries ValueField="FINISHED" Name="COMPLETED" />
                                                <dx:BootstrapChartBarSeries ValueField="ONGOING" Name="ONGOING" />
                                                <dx:BootstrapChartBarSeries ValueField="DELAYED" Name="DELAYED" />
                                                <dx:BootstrapChartBarSeries ValueField="FOR_IMPLEM" Name="FOR IMPLEM" />
                                                <dx:BootstrapChartBarSeries ValueField="CANCELLED" Name="CANCELLED" />
                                            </SeriesCollection>
                                        </dx:BootstrapChart>
                                        <%--GRID VIEW--%>
                                        <br />
                                        <br />
                                        <dx:ASPxGridView runat="server" DataSourceID="sqlbscagv3" Font-Bold="true" Font-Size="Medium" OnHtmlDataCellPrepared="Unnamed_HtmlDataCellPrepared">
                                            <SettingsPopup>
                                                <HeaderFilter Height="350" Width="250" />
                                            </SettingsPopup>
                                            <Styles>
                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                <Row Font-Size="X-Large" Font-Bold="true" Font-Italic="true" ForeColor="White"></Row>
                                                <Cell HorizontalAlign="Justify" VerticalAlign="Top" Paddings-PaddingTop="20px" Paddings-PaddingBottom="20px"></Cell>
                                            </Styles>
                                            <SettingsPager Mode="ShowAllRecords">
                                                <PageSizeItemSettings ShowAllItem="true"></PageSizeItemSettings>
                                            </SettingsPager>
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="CLUSTER_PARENT" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="SECTION_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn" Caption="DIVISION/SECTION/UNIT/OFFICE" SortIndex="1" SortOrder="Ascending" Width="55%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=0' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="SECTION_NAME" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="White"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataTextColumn FieldName="TOTALPLANS" Visible="false" Caption="TOTAL PLANS" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="TOTALSTEPS" Caption="TOTAL ACTION STEPS" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn1" Caption="ACCOMPLISHED" CellStyle-HorizontalAlign="Center" Width="5%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=1' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="FINISHED" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="White"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn2" Caption="ONGOING" CellStyle-HorizontalAlign="Center" Width="5%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=2' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="ONGOING" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="White"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn3" Caption="DELAYED" CellStyle-HorizontalAlign="Center" Width="5%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=3' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="DELAYED" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="White"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn4" Caption="FOR IMPLEM" CellStyle-HorizontalAlign="Center" Width="5%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=4' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="FOR_IMPLEM" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="Black"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn5" Caption="CANCELLED" CellStyle-HorizontalAlign="Center" Width="5%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=5' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="CANCELLED" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="White"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataProgressBarColumn FieldName="STATUS" Caption="STATUS" SortIndex="0" SortOrder="Descending" Width="25%">
                                                    <PropertiesProgressBar Style-BackColor="Transparent"></PropertiesProgressBar>
                                                </dx:GridViewDataProgressBarColumn>
                                            </Columns>
                                        </dx:ASPxGridView>
                                        <div class="col s12 center">
                                            <dx:ASPxLabel runat="server" Text="View Whole Cluster" Font-Size="25px" Font-Bold="true" ForeColor="#ffbc00" Cursor="pointer">
                                                <ClientSideEvents Click='function openwindow() { window.open("strat-plan-a.aspx?c=" + "3", "_blank") }' />
                                            </dx:ASPxLabel>
                                        </div>
                                    </dx:ContentControl>
                                </ContentCollection>
                            </dx:TabPage>
                            <%--SECURITY ENFORCEMENT--%>
                            <dx:TabPage Text="SECURITY ENFORCEMENT">
                                <ContentCollection>
                                    <dx:ContentControl>
                                        <dx:BootstrapChart runat="server" DataSourceID="sqlbscagv4" CustomPalette="#10c469, #f9c851, #ff5b5b, #ffffff, #aaaaaa" Height="800px" SettingsLegend-Position="Outside" Rotated="true" ArgumentAxis-Inverted="true">
                                            <SettingsCommonSeries ArgumentField="SECTION_NAME">
                                                <Label Visible="false" />
                                            </SettingsCommonSeries>
                                            <SettingsLegend Visible="false" />
                                            <SeriesCollection>
                                                <dx:BootstrapChartBarSeries ValueField="FINISHED" Name="COMPLETED" />
                                                <dx:BootstrapChartBarSeries ValueField="ONGOING" Name="ONGOING" />
                                                <dx:BootstrapChartBarSeries ValueField="DELAYED" Name="DELAYED" />
                                                <dx:BootstrapChartBarSeries ValueField="FOR_IMPLEM" Name="FOR IMPLEM" />
                                                <dx:BootstrapChartBarSeries ValueField="CANCELLED" Name="CANCELLED" />
                                            </SeriesCollection>
                                        </dx:BootstrapChart>
                                        <%--GRID VIEW--%>
                                        <br />
                                        <br />
                                        <dx:ASPxGridView runat="server" DataSourceID="sqlbscagv4" Font-Bold="true" Font-Size="Medium" OnHtmlDataCellPrepared="Unnamed_HtmlDataCellPrepared">
                                            <SettingsPopup>
                                                <HeaderFilter Height="350" Width="250" />
                                            </SettingsPopup>
                                            <Styles>
                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                <Row Font-Size="X-Large" Font-Bold="true" Font-Italic="true" ForeColor="White"></Row>
                                                <Cell HorizontalAlign="Justify" VerticalAlign="Top" Paddings-PaddingTop="20px" Paddings-PaddingBottom="20px"></Cell>
                                            </Styles>
                                            <SettingsPager Mode="ShowAllRecords">
                                                <PageSizeItemSettings ShowAllItem="true"></PageSizeItemSettings>
                                            </SettingsPager>
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="CLUSTER_PARENT" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="SECTION_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn" Caption="DIVISION/SECTION/UNIT/OFFICE" SortIndex="1" SortOrder="Ascending" Width="55%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=0' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="SECTION_NAME" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="White"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataTextColumn FieldName="TOTALPLANS" Visible="false" Caption="TOTAL PLANS" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="TOTALSTEPS" Caption="TOTAL ACTION STEPS" CellStyle-HorizontalAlign="Center" Width="5%"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn1" Caption="ACCOMPLISHED" CellStyle-HorizontalAlign="Center" Width="5%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=1' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="FINISHED" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="White"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn2" Caption="ONGOING" CellStyle-HorizontalAlign="Center" Width="5%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=2' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="ONGOING" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="White"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn3" Caption="DELAYED" CellStyle-HorizontalAlign="Center" Width="5%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=3' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="DELAYED" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="White"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn4" Caption="FOR IMPLEM" CellStyle-HorizontalAlign="Center" Width="5%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=4' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="FOR_IMPLEM" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="Black"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataHyperLinkColumn CellStyle-Font-Underline="true" FieldName="HyperLinkColumn5" Caption="CANCELLED" CellStyle-HorizontalAlign="Center" Width="5%" UnboundType="String" UnboundExpression="'~/stratplan/strat-plan.aspx?o='+[SECTION_NAME]+'&s=5' + '&id='+[SECTION_ID] + '&c='+[CLUSTER_PARENT]">
                                                    <PropertiesHyperLinkEdit TextField="CANCELLED" Target="_blank" DisplayFormatString="{0}">
                                                        <Style Font-Size="X-Large" ForeColor="White"></Style>
                                                    </PropertiesHyperLinkEdit>
                                                </dx:GridViewDataHyperLinkColumn>
                                                <dx:GridViewDataProgressBarColumn FieldName="STATUS" Caption="STATUS" SortIndex="0" SortOrder="Descending" Width="25%">
                                                    <PropertiesProgressBar Style-BackColor="Transparent"></PropertiesProgressBar>
                                                </dx:GridViewDataProgressBarColumn>
                                            </Columns>
                                        </dx:ASPxGridView>
                                        <div class="col s12 center">
                                            <dx:ASPxLabel runat="server" Text="View Whole Cluster" Font-Size="25px" Font-Bold="true" ForeColor="#ffbc00" Cursor="pointer">
                                                <ClientSideEvents Click='function openwindow() { window.open("strat-plan-a.aspx?c=" + "4", "_blank") }' />
                                            </dx:ASPxLabel>
                                        </div>
                                    </dx:ContentControl>
                                </ContentCollection>
                            </dx:TabPage>
                        </TabPages>
                    </dx:ASPxPageControl>
                </div>
            </div>
        </div>
        <%--BAR GRAPHS AND GRIDS DATASOURCES--%>
        <div>
            <div>
                <%--BORDER CONTROL--%>
                <asp:SqlDataSource ID="sqlbscagv1" runat="server" ConnectionString='<%$ ConnectionStrings:BI_STRATPLAN %>' ProviderName='<%$ ConnectionStrings:BI_STRATPLAN.ProviderName %>'>
                    <SelectParameters>
                        <asp:SessionParameter Name="STRAT_YEAR" Type="String" SessionField="STRATYEAR" />
                        <asp:Parameter Name="CLUSTER_PARENT" Type="String" DefaultValue="1" />
                    </SelectParameters>
                </asp:SqlDataSource>
                <%--MANAGEMENT SUPPORT--%>
                <asp:SqlDataSource ID="sqlbscagv2" runat="server" ConnectionString='<%$ ConnectionStrings:BI_STRATPLAN %>' ProviderName='<%$ ConnectionStrings:BI_STRATPLAN.ProviderName %>'>
                    <SelectParameters>
                        <asp:SessionParameter Name="STRAT_YEAR" Type="String" SessionField="STRATYEAR" />
                        <asp:Parameter Name="CLUSTER_PARENT" Type="String" DefaultValue="2" />
                    </SelectParameters>
                </asp:SqlDataSource>
                <%--REGULATORY--%>
                <asp:SqlDataSource ID="sqlbscagv3" runat="server" ConnectionString='<%$ ConnectionStrings:BI_STRATPLAN %>' ProviderName='<%$ ConnectionStrings:BI_STRATPLAN.ProviderName %>'>
                    <SelectParameters>
                        <asp:SessionParameter Name="STRAT_YEAR" Type="String" SessionField="STRATYEAR" />
                        <asp:Parameter Name="CLUSTER_PARENT" Type="String" DefaultValue="3" />
                    </SelectParameters>
                </asp:SqlDataSource>
                <%--SECURITY ENFORCEMENT--%>
                <asp:SqlDataSource ID="sqlbscagv4" runat="server" ConnectionString='<%$ ConnectionStrings:BI_STRATPLAN %>' ProviderName='<%$ ConnectionStrings:BI_STRATPLAN.ProviderName %>'>
                    <SelectParameters>
                        <asp:SessionParameter Name="STRAT_YEAR" Type="String" SessionField="STRATYEAR" />
                        <asp:Parameter Name="CLUSTER_PARENT" Type="String" DefaultValue="4" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </div>

            <br />
            <br />
            <br />
            <br />
            <br />
            <br />
            <br />
            <br />
        </div>
</asp:Content>
