<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="PaxDailyStats.aspx.cs" Inherits="BIIS_PORTAL.report.PaxDailyStats" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    
     <link type="text/css" href="../Content/ComponentList/Styles.css" rel="Stylesheet" />
    <style type="text/css">
        .dxtcFixed {
            max-width: 800px;
        }
        .dxtcFixed td.dxdvItem {
            width: auto !important;
        }
        .centeredTab {  
            margin: 0 auto;  
            float: none;  
        }  
    </style>
<script type="text/javascript">
    function UpdateInfo() {
        var daysTotal = deEnd.GetRangeDayCount();
        tbInfo.SetText(daysTotal !== -1 ? daysTotal + ' days' : '');
    }
</script>
<Center>
    <h2>Statistics of Travels</h2>
      <ClientSideEvents DateChanged="UpdateInfo"></ClientSideEvents>

    <dx:ASPxFormLayout ID="flDateRangePicker" runat="server" RequiredMarkDisplayMode="None" CssClass="center"  autogeneratecolumns="False" UseDefaultPaddings="false" >
        <SettingsItemCaptions Location="Top"></SettingsItemCaptions>
        <Items>
            <dx:LayoutGroup ColCount="3" GroupBoxDecoration="none" UseDefaultPaddings="false">
                <Items>
                    <dx:LayoutItem Caption="Start Date">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxDateEdit ID="deStart" ClientInstanceName="deStart" runat="server">
                                    <ClientSideEvents DateChanged="UpdateInfo"></ClientSideEvents>
                                    <CalendarProperties>
                                        <FastNavProperties DisplayMode="Inline" />
                                    </CalendarProperties>
                                    <ValidationSettings Display="Dynamic" SetFocusOnError="True" CausesValidation="True" ErrorDisplayMode="ImageWithTooltip">
                                        <RequiredField IsRequired="True" ErrorText="Start date is required"></RequiredField>
                                    </ValidationSettings>
                                </dx:ASPxDateEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="End Date">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxDateEdit ID="deEnd" ClientInstanceName="deEnd" runat="server">
                                    <CalendarProperties>
                                        <FastNavProperties DisplayMode="Inline" />
                                    </CalendarProperties>
                                    <DateRangeSettings StartDateEditID="deStart"></DateRangeSettings>
                                    <ClientSideEvents DateChanged="UpdateInfo"></ClientSideEvents>
                                    <ValidationSettings Display="Dynamic" SetFocusOnError="True" CausesValidation="True" ErrorDisplayMode="ImageWithTooltip">
                                        <RequiredField IsRequired="True" ErrorText="End date is required"></RequiredField>
                                    </ValidationSettings>
                                </dx:ASPxDateEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False" Width="100%" HorizontalAlign="Right">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">

                                <dx:ASPxButton ID="btnSubmit" runat="server" Text="Generate" >
                                    <ClientSideEvents Click="function(s, e) {
                                            LoadingPanel.Show();
                                        }" />
                                </dx:ASPxButton>

                                <dx:ASPxButton ID="btnPrint" runat="server" Text="Print" >
                                    
                                </dx:ASPxButton>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>

    <dx:ASPxLoadingPanel ID="LoadingPanel" runat="server" ClientInstanceName="LoadingPanel"
                         Modal="True">
    </dx:ASPxLoadingPanel>

    </center>
    <h1></h1>
    <h1></h1>
    <h1></h1>

        <div>
        <center>
            <dx:ASPxPageControl ID="citiesTabPage" Width="100%" runat="server" CssClass="" TabAlign="Center" ActiveTabIndex="0" EnableHierarchyRecreation="True" > 
                    <TabPages>
                        <dx:TabPage Text="Passenger Statistics">
                            <ContentCollection>
                                <dx:ContentControl ID="ContentControl1" runat="server">
                                    
                                    <h4>Server Status</h4>
                                    <dx:ASPxGridView ID="ServeStatus" runat="server" AutoGenerateColumns="false" KeyFieldName="OrderID" Width="200" Theme="MaterialCompact" OnHtmlRowPrepared="ServeStatus_HtmlRowPrepared">
                                            
                                        <Columns>
                                            <dx:GridViewDataDateColumn FieldName="Port" Caption="Port Database" Settings-AllowCellMerge="True" SortOrder="Ascending"/>
                                                
                                            <dx:GridViewDataDateColumn FieldName="Status"  />
                                        </Columns>

                                        <Settings ShowGroupPanel="False" />
                                        <SettingsBehavior AllowEllipsisInText="false"  />
                                        <SettingsPager PageSize="49">
                                            <PageSizeItemSettings Visible="true" Items="50, 100" />
                                        </SettingsPager>
                                    </dx:ASPxGridView>
                                


                                     <h4>Passenger Statistics</h4>
                                    <dx:ASPxGridView ID="PaxStatsView" runat="server" AutoGenerateColumns="False" Width="600" GridLines="Both" Theme="MaterialCompact" AllowPaging="True" >
                                        <Toolbars>
                                            <dx:GridViewToolbar>
                                                <SettingsAdaptivity Enabled="true" EnableCollapseRootItemsToIcons="true" />
                                                <Items>
                                                    <dx:GridViewToolbarItem Command="ExportToPdf" />
                                                    <dx:GridViewToolbarItem Command="ExportToXls" />
                                                    <dx:GridViewToolbarItem Command="ExportToXlsx" />
                                                    <dx:GridViewToolbarItem Command="ExportToCsv" />
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                        <Columns>
                                            <dx:GridViewDataDateColumn FieldName="Port" Caption="Port Database" Settings-AllowCellMerge="True" >
<Settings AllowCellMerge="True"></Settings>
                                            </dx:GridViewDataDateColumn>
                                            <dx:GridViewBandColumn Caption="ARRIVAL">
                                                <Columns>
                                                    <dx:GridViewDataDateColumn FieldName="ActionType" Caption="Action Type"  />
                                                    <dx:GridViewBandColumn Caption="Foreign">
                                                        <Columns>
                                                            <dx:GridViewDataTextColumn FieldName="ForeignPrimaryArr" Caption="Primary" />
                                                            <dx:GridViewDataTextColumn FieldName="ForeignBackupArr" Caption="Backup" />
                                                            <dx:GridViewDataTextColumn FieldName="ForeignTotalArr" Caption="Total" />
                                                        </Columns>
                                                    </dx:GridViewBandColumn>
                                                    <dx:GridViewBandColumn Caption="Filipino">
                                                        <Columns>
                                                            <dx:GridViewDataTextColumn FieldName="FilipinoPrimaryArr" Caption="Primary"  />
                                                            <dx:GridViewDataTextColumn FieldName="FilipinoBackupArr" Caption="Backup" />
                                                            <dx:GridViewDataTextColumn FieldName="FilipinoTotalArr" Caption="Total" />
                                                        </Columns>
                                                    </dx:GridViewBandColumn>
                                                </Columns>
                                                <HeaderStyle HorizontalAlign="Center" />
                                            </dx:GridViewBandColumn>
                                            <dx:GridViewDataTextColumn FieldName="TotalAllArr" Caption="Total ALL"  />
                                             <dx:GridViewBandColumn Caption="DEPARTURE">
                                                <Columns>
                                                    <dx:GridViewDataDateColumn FieldName="ActionType" Caption="Action Type"  />
                                                    <dx:GridViewBandColumn Caption="Foreign">
                                                        <Columns>
                                                            <dx:GridViewDataTextColumn FieldName="ForeignPrimaryDep" Caption="Primary" />
                                                            <dx:GridViewDataTextColumn FieldName="ForeignBackupDep" Caption="Backup" />
                                                            <dx:GridViewDataTextColumn FieldName="ForeignTotalDep" Caption="Total" />
                                                        </Columns>
                                                    </dx:GridViewBandColumn>
                                                    <dx:GridViewBandColumn Caption="Filipino">
                                                        <Columns>
                                                            <dx:GridViewDataTextColumn FieldName="FilipinoPrimaryDep" Caption="Primary"  />
                                                            <dx:GridViewDataTextColumn FieldName="FilipinoBackupDep" Caption="Backup" />
                                                            <dx:GridViewDataTextColumn FieldName="FilipinoTotalDep" Caption="Total" />
                                                        </Columns>
                                                    </dx:GridViewBandColumn>
                                                </Columns>
                                                <HeaderStyle HorizontalAlign="Center" />
                                            </dx:GridViewBandColumn>
                                            <dx:GridViewDataTextColumn FieldName="TotalAllDep" Caption="Total ALL"  />

                                        </Columns>
                                        <SettingsPager PageSize="21">
                                            <PageSizeItemSettings Visible="true" Items="50, 100" />
                                        </SettingsPager>
                                        <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                                        <Settings ShowGroupPanel="False"  />
                                        <SettingsBehavior AllowEllipsisInText="false"  />
                                        <Settings ShowFooter="true" />
                                        <TotalSummary>
                                            <dx:ASPxSummaryItem FieldName="TotalAll" SummaryType="Sum" ShowInGroupFooterColumn="TOTAL" DisplayFormat="Total Arrival = {0}"/>
                                            <dx:ASPxSummaryItem FieldName="ForeignTotal" SummaryType="Sum" ShowInGroupFooterColumn="(None)" DisplayFormat="Total Foreign = {0}"/>
                                            <dx:ASPxSummaryItem FieldName="FilipinoTotal" SummaryType="Sum" ShowInGroupFooterColumn="(None)" DisplayFormat="Total Filipino = {0}"/>
                                        </TotalSummary>
                                         
                                    </dx:ASPxGridView>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="Flight Statistics">
                            <ContentCollection>
                                <dx:ContentControl ID="ContentControl3" runat="server">
                                    <center>
                                        <h4>Flight Statistics by Ports</h4>
                                        <dx:ASPxGridView ID="PortStatistics" runat="server" AutoGenerateColumns="false" KeyFieldName="OrderID" Width="600" Theme="MaterialCompact">
                                            <Toolbars>
                                            <dx:GridViewToolbar>
                                                <SettingsAdaptivity Enabled="true" EnableCollapseRootItemsToIcons="true" />
                                                    <Items>
                                                        <dx:GridViewToolbarItem Command="ExportToPdf" />
                                                        <dx:GridViewToolbarItem Command="ExportToXls" />
                                                        <dx:GridViewToolbarItem Command="ExportToXlsx" />
                                                        <dx:GridViewToolbarItem Command="ExportToCsv" />
                                                    </Items>
                                                </dx:GridViewToolbar>
                                            </Toolbars>
                                            <Columns>
                                                <dx:GridViewDataDateColumn FieldName="Port" Caption="Port" />
                                                <dx:GridViewBandColumn Caption="TOTAL FLIGHTS">
                                                    <Columns>
                                                        <dx:GridViewDataDateColumn FieldName="ArrivalTotal" Caption="ARRIVAL" />
                    
                                                        <dx:GridViewDataTextColumn FieldName="DepartureTotal" Caption="DEPARTURE"/>
                                                    </Columns>
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                </dx:GridViewBandColumn>
                                                <dx:GridViewDataDateColumn FieldName="TotalFlight" Caption="TOTAL" />
                                            </Columns>

                                            <Settings ShowGroupPanel="False" />
                                            <SettingsBehavior AllowEllipsisInText="false"  />
                                            <Settings ShowFooter="true" />
                                            <TotalSummary>
                                                <dx:ASPxSummaryItem FieldName="ArrivalTotal" SummaryType="Sum" ShowInGroupFooterColumn="(None)" DisplayFormat="Total Arrival = {0}"/>
                                                <dx:ASPxSummaryItem FieldName="DepartureTotal" SummaryType="Sum" ShowInGroupFooterColumn="(None)" DisplayFormat="Total Departure = {0}"/>
                                                <dx:ASPxSummaryItem FieldName="TotalFlight" SummaryType="Sum" ShowInGroupFooterColumn="(None)" DisplayFormat="Total Flights = {0}"/>
                                            </TotalSummary>
                                            <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="DataAware" />
                                            <SettingsPager PageSize="20" />
                                        </dx:ASPxGridView>
                                    </center>
                                </dx:ContentControl>
                            </ContentCollection>
                            
                        </dx:TabPage>
                        <dx:TabPage Text="Database Statistics">
                            <ContentCollection>
                                <dx:ContentControl runat="server">
                                    <center>
                                        <h4>DATABASE STATISTICS</h4>
                                        <dx:ASPxGridView ID="DBstatComp" runat="server" AutoGenerateColumns="false" KeyFieldName="OrderID" Width="600" Theme="MaterialCompact">
                                            <Toolbars>
                                            <dx:GridViewToolbar>
                                                <SettingsAdaptivity Enabled="true" EnableCollapseRootItemsToIcons="true" />
                                                    <Items>
                                                        <dx:GridViewToolbarItem Command="ExportToPdf" />
                                                        <dx:GridViewToolbarItem Command="ExportToXls" />
                                                        <dx:GridViewToolbarItem Command="ExportToXlsx" />
                                                        <dx:GridViewToolbarItem Command="ExportToCsv" />
                                                    </Items>
                                                </dx:GridViewToolbar>
                                            </Toolbars>
                                            <Columns>
                                                <dx:GridViewDataDateColumn FieldName="Port" Caption="Port" />
                                                <dx:GridViewBandColumn Caption="SOURCE">
                                                    <Columns>
                                                        <dx:GridViewDataDateColumn FieldName="SRCArrivalTotal" Caption="ARRIVAL" />
                    
                                                        <dx:GridViewDataTextColumn FieldName="SRCDepartureTotal" Caption="DEPARTURE"/>
                                                    </Columns>
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                </dx:GridViewBandColumn>
                                                <dx:GridViewDataDateColumn Caption="    " />
                                               
                                                <dx:GridViewDataDateColumn FieldName="Port" Caption="Port" />
                                                <dx:GridViewBandColumn Caption="DBSVR18">
                                                    <Columns>
                                                        <dx:GridViewDataDateColumn FieldName="R18ArrivalTotal" Caption="ARRIVAL" />
                    
                                                        <dx:GridViewDataTextColumn FieldName="R18DepartureTotal" Caption="DEPARTURE"/>
                                                    </Columns>
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                </dx:GridViewBandColumn>

                                                <dx:GridViewDataDateColumn Caption="    " />
                                                 <dx:GridViewBandColumn Caption="TRAVEL_DR315">
                                                    <Columns>
                                                        <dx:GridViewDataDateColumn FieldName="R315ArrivalTotal" Caption="ARRIVAL" />
                    
                                                        <dx:GridViewDataTextColumn FieldName="R15DepartureTotal" Caption="DEPARTURE"/>
                                                    </Columns>
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                </dx:GridViewBandColumn>
                                                 <dx:GridViewDataDateColumn Caption="    " />
                                                 <dx:GridViewBandColumn Caption="TRAVEL_DR318">
                                                    <Columns>
                                                        <dx:GridViewDataDateColumn FieldName="R318ArrivalTotal" Caption="ARRIVAL" />
                    
                                                        <dx:GridViewDataTextColumn FieldName="R318DepartureTotal" Caption="DEPARTURE"/>
                                                    </Columns>
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                </dx:GridViewBandColumn>
                                                 <dx:GridViewDataDateColumn Caption="    " />
                                                 <dx:GridViewBandColumn Caption="TRAVEL_DR164">
                                                    <Columns>
                                                        <dx:GridViewDataDateColumn FieldName="R16ArrivalTotal" Caption="ARRIVAL" />
                    
                                                        <dx:GridViewDataTextColumn FieldName="R16DepartureTotal" Caption="DEPARTURE"/>
                                                    </Columns>
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                </dx:GridViewBandColumn>

                                            </Columns>

                                            <Settings ShowGroupPanel="False" />
                                            <SettingsBehavior AllowEllipsisInText="false"  />
                                            <Settings ShowFooter="true" />
                                            <TotalSummary>
                                                <dx:ASPxSummaryItem FieldName="ArrivalTotal" SummaryType="Sum" ShowInGroupFooterColumn="(None)" DisplayFormat="Total Arrival = {0}"/>
                                                <dx:ASPxSummaryItem FieldName="DepartureTotal" SummaryType="Sum" ShowInGroupFooterColumn="(None)" DisplayFormat="Total Departure = {0}"/>
                                                <dx:ASPxSummaryItem FieldName="TotalFlight" SummaryType="Sum" ShowInGroupFooterColumn="(None)" DisplayFormat="Total Flights = {0}"/>
                                            </TotalSummary>
                                            <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="DataAware" />
                                            <SettingsPager PageSize="30" />
                                        </dx:ASPxGridView>


                                    </center>
                                </dx:ContentControl>
                            </ContentCollection>
                            
                        </dx:TabPage>

                        <dx:TabPage Text="DATABASE COMPARISON">
                            <ContentCollection>
                                <dx:ContentControl ID="ContentControl4" runat="server">

                                   <h4>Database Comparison</h4>
                                    <%--<h5>Combination</h5>--%>
                                    <dx:ASPxGridView ID="DBStats" runat="server" AutoGenerateColumns="False" Width="600" GridLines="Both" Theme="MaterialCompact" AllowPaging="True" OnHtmlRowPrepared="DBcomparison_HtmlRowPrepared" >
                                        <Toolbars>
                                            <dx:GridViewToolbar>
                                                <SettingsAdaptivity Enabled="true" EnableCollapseRootItemsToIcons="true" />
                                                <Items>
                                                    <dx:GridViewToolbarItem Command="ExportToPdf" />
                                                    <dx:GridViewToolbarItem Command="ExportToXls" />
                                                    <dx:GridViewToolbarItem Command="ExportToXlsx" />
                                                    <dx:GridViewToolbarItem Command="ExportToCsv" />
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="Port" Caption="Ports" Settings-AllowCellMerge="True">
                                            <Settings AllowCellMerge="True"></Settings>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewBandColumn Caption="ARRIVAL">
                                                <Columns>
                                                    <dx:GridViewDataTextColumn FieldName="ActionType" Caption="Action Type" />
                                                    <dx:GridViewDataTextColumn FieldName="sourceArr" Caption="Source" />
                                                    <dx:GridViewDataTextColumn FieldName="db018Arr" Caption="0.18" />
                                                    <dx:GridViewDataTextColumn FieldName="db315Arr" Caption="3.15" />
                                                    <dx:GridViewDataTextColumn FieldName="db318Arr" Caption="3.18" />
                                                    <dx:GridViewDataTextColumn FieldName="db3164Arr" Caption="0.164" />
                                                    <%--<dx:GridViewDataTextColumn FieldName="DBArrivalTotal" Caption="Total" />--%>
                                                </Columns>
                                                <HeaderStyle HorizontalAlign="Center" />
                                            </dx:GridViewBandColumn>

                                            <dx:GridViewDataTextColumn Caption=" " Settings-AllowCellMerge="True"/>
                                            <dx:GridViewDataTextColumn FieldName="Port" Caption="Ports" Settings-AllowCellMerge="True"/>
                                            <dx:GridViewBandColumn Caption="DEPARTURE">
                                                <Columns>
                                                    <dx:GridViewDataTextColumn FieldName="ActionType" Caption="Action Type" />
                                                    <dx:GridViewDataTextColumn FieldName="sourceDep" Caption="Source" />
                                                    <dx:GridViewDataTextColumn FieldName="db018Dep" Caption="0.18" />
                                                    <dx:GridViewDataTextColumn FieldName="db315Dep" Caption="3.15" />
                                                    <dx:GridViewDataTextColumn FieldName="db318Dep" Caption="3.18" />
                                                    <dx:GridViewDataTextColumn FieldName="db3164Dep" Caption="0.164" />
                                                    <%--<dx:GridViewDataTextColumn FieldName="DBDepartureTotal" Caption="Total" />--%>
                                                </Columns>
                                                <HeaderStyle HorizontalAlign="Center" />
                                            </dx:GridViewBandColumn>
                                        </Columns>
                                        <SettingsPager PageSize="21">
                                            <PageSizeItemSettings Visible="true" Items="20, 50, 100" />

                                        </SettingsPager>
                                        <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                                        <Settings ShowGroupPanel="False"  />
                                        <SettingsBehavior AllowEllipsisInText="false"  />
                                        <Settings ShowFooter="true" />
                                    </dx:ASPxGridView>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                    </TabPages>
                </dx:ASPxPageControl>
        </center>
    </div>
</asp:Content>
