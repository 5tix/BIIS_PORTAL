
<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="BIFB3.aspx.cs" Inherits="BIIS_PORTAL.BI_OPS.BIFB3" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">

        function buttonmainOnClick(s, e) {
            grdvwFeedback1.PerformCallback();
        }

        function btnSocMedSearch(s, e) {
            gvSocMed.PerformCallback();
        }

        function btnAirportSearchOnClick(s, e) {
            gvAirport.PerformCallback();
        }

        function btnSubportSearchOnClick(s, e) {
            gvSubport.PerformCallback();
        }

        function btnFilterNameSearchOnClick(s, e) {
           
            gvFilterName.PerformCallback();
            
        }

        function buttonmainOnClick1(s, e) {
            grdvwDetailedfil.PerformCallback();
        }

        function btnSocMedSearch1(s, e) {
            grdvwSocMedfil.PerformCallback();
        }

        function btnAirportSearchOnClick1(s, e) {
            grdvwAirportfil.PerformCallback();
        }

        function btnSubportSearchOnClick1(s, e) {
            grdvwSubportfil.PerformCallback();
        }

        //function OnToolbarItemClick(s, e) {
        //    if (IsExportToolbarCommand(e.item.name)) {
        //        e.processOnServer = true;
        //        e.usePostBack = true;
        //    }
        //}
    </script>

</asp:Content>




<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="row">
        <div class="col s12 m12 l12">

            <dx:ASPxPageControl ID="ASPxPageControl1" runat="server" Width="100%" EnableCallBacks="true" ActiveTabIndex="0">
                <TabStyle HorizontalAlign="Right"></TabStyle>
                <TabPages>
                    <dx:TabPage Text="Comments Tab">
                        <ContentCollection>
                            <dx:ContentControl runat="server">

    <dx:ASPxPageControl ID="pgctrlFeedback" runat="server" Width="100%" EnableCallBacks="true" ActiveTabIndex="0">
       
        <TabStyle HorizontalAlign="Right"></TabStyle>
        <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
        <SettingsLoadingPanel ImagePosition="Top" />
        <LoadingPanelStyle BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanelStyle>
        <TabPages>
            <dx:TabPage Text="MAIN">
                <ContentCollection>
                    <dx:ContentControl runat="server">
                                    <div class="row">
                                        <div class="col s12">
                                        </div>
                                        <div class="col s2">
                                            <dx:ASPxDateEdit Caption="From" Width="100%" runat="server" ID="deMainFrom" ClientInstanceName="deMainFrom">
                                                <CaptionSettings Position="Top" />
                                            </dx:ASPxDateEdit>


                                        </div>
                                        <div class="col s2">
                                            <dx:ASPxDateEdit Caption="To" Width="100%" runat="server" ID="deMainTo" ClientInstanceName="deMainTo">
                                              <%--  <DateRangeSettings StartDateEditID="dateeditmain" />--%>
                                                <CaptionSettings Position="Top" />
                                            </dx:ASPxDateEdit>

                                        </div>
                                        <div class="col s1" style="margin-top: 39px">
                                            <dx:ASPxButton Height="57px" runat="server" ID="buttonmain" ClientInstanceName="buttonmain" Text="&#xf058;" AutoPostBack="false" Font-Size="X-Large">
                                                <ClientSideEvents Click="buttonmainOnClick" />
                                            </dx:ASPxButton>
                                        </div>
                                    </div>



                                    <dx:ASPxGridView ID="grdvwFeedback1" ClientInstanceName="grdvwFeedback1" runat="server" AutoGenerateColumns="false" DataSourceID="SqlDataSource1" Width="100%" KeyFieldName="ID" OnCustomCallback="grdvwFeedback1_CustomCallback">
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                        <SettingsText EmptyDataRow="No Feedback/s have been." />
                                        <Styles>
                                            <EmptyDataRow Font-Size="X-Large"></EmptyDataRow>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <LoadingPanel BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanel>
                                            <BatchEditModifiedCell CssClass="black-text" Font-Bold="true"></BatchEditModifiedCell>
                                        </Styles>
                                        <SettingsDataSecurity AllowEdit="False" AllowInsert="False" AllowDelete="False"></SettingsDataSecurity>
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <SettingsSearchPanel Visible="true" CustomEditorID="txtSearchGroupItems" />
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <LoadingPanel BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanel>
                                        </Styles>
                                        <Toolbars>
                                            <dx:GridViewToolbar Visible="true" SettingsAdaptivity-Enabled="true">
                                                <Items>
                                                    <dx:GridViewToolbarItem>
                                                        <Template>
                                                            <dx:ASPxButtonEdit ID="txtSearchGroupItems" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                        </Template>
                                                    </dx:GridViewToolbarItem>
                                                    <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                                        <Items>
                                                            <dx:GridViewToolbarItem Command="ExportToPDF" Text="&#xf1c1; PDF" />
                                                            <dx:GridViewToolbarItem Command="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                                            <dx:GridViewToolbarItem Command="ExportToXLS" Text="&#xf1c3; XLS" />

                                                        </Items>
                                                    </dx:GridViewToolbarItem>
                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>


                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" AdaptivePriority="0" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" Caption="TRANSACTION TYPE"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="LOCATION_NAME" Caption="OFFICE NAME"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="WINDOW_NO" Caption="WINDOW NO"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="OUTCOME" Caption="OUTCOME"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="RELIABILITY" Caption="RELIABILITY"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="RESPONSIVENESS" Caption="RESPONSIVENESS"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="COMMUNICATION" Caption="COMMUNICATION"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="COSTS" Caption="COSTS"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ACCESS_FACILITIES" Caption="ACCESS FACILITIES"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="INTEGRITY" Caption="INTEGRITY"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ASSURANCE" Caption="ASSURANCE"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="OVERALL" Caption="OVERALL"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="COMMENTS" Caption="COMMENTS"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date and Time of Feedback" PropertiesDateEdit-DisplayFormatString="g"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="CUSTOMER_NAME" Caption="CUSTOMER NAME"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="CUSTOMER_EMAIL" Caption="CUSTOMER EMAIL"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="CUSTOMER_CONTACTNO" Caption="CONTACTNO."></dx:GridViewDataTextColumn>
                                        </Columns>


                                        <SettingsExport EnableClientSideExportAPI="true" ExportSelectedRowsOnly="false" />
                                    </dx:ASPxGridView>
                                
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
        </TabPages>

        <TabPages>
            <dx:TabPage Text="SOC-MED">
                <ContentCollection>
                    <dx:ContentControl runat="server">
                        <div class="row">
                            <div class="col l3 m6 s12">
                                <dx:ASPxComboBox runat="server" ID="cmbSocMedLocation" ClientInstanceName="cmbSocMedLocation" Width="100%" Caption="Location" DataSourceID="SqlDataSource5" TextField="LOCATION_NAME" ValueField="LOCATION_ID" ValueType="System.String">
                                    <CaptionSettings Position="Top" />
                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                    <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                    <SettingsLoadingPanel ImagePosition="Top" />
                                </dx:ASPxComboBox>
                            </div>
                            <div class="col s2">
                                <dx:ASPxDateEdit Caption="From" Width="100%" runat="server" ID="deSocMedFrom" ClientInstanceName="deSocMedFrom">
                                    <CaptionSettings Position="Top" />
                                </dx:ASPxDateEdit>
                            </div>
                            <div class="col s2">
                                <dx:ASPxDateEdit Caption="To" Width="100%" runat="server" ID="deSocMedTo" ClientInstanceName="deSocMedTo">
                    
                                    <CaptionSettings Position="Top" />
                                </dx:ASPxDateEdit>
                            </div>
                            <div class="col s1" style="margin-top: 39px">
                                <dx:ASPxButton Height="57px" runat="server" ID="btnSocMedSearch" ClientInstanceName="btnSocMedSearch" Text="&#xf058;" AutoPostBack="false" Font-Size="X-Large">
                                    <ClientSideEvents Click="btnSocMedSearch" />
                                </dx:ASPxButton>
                            </div>
                        </div>
                                    
                                   <dx:ASPxGridView ID="gvSocMed" ClientInstanceName="gvSocMed" runat="server" AutoGenerateColumns="false" Width="100%" DataSourceID="SqlDataSource2" KeyFieldName="ID" OnCustomCallback="gvSocMed_CustomCallback">
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                            
                                        <SettingsText EmptyDataRow="No Feedback/s have been." />
                                        <Styles>
                                            <EmptyDataRow Font-Size="X-Large"></EmptyDataRow>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <LoadingPanel BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanel>
                                            <BatchEditModifiedCell CssClass="black-text" Font-Bold="true"></BatchEditModifiedCell>
                                        </Styles>
                                        <SettingsDataSecurity AllowEdit="False" AllowInsert="False" AllowDelete="False"></SettingsDataSecurity>
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <SettingsSearchPanel Visible="true" CustomEditorID="txtSearchGroupItems" />
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <LoadingPanel BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanel>
                                        </Styles>
                                        <Toolbars>
                                            <dx:GridViewToolbar Visible="true" SettingsAdaptivity-Enabled="true">
                                                <Items>
                                                    <dx:GridViewToolbarItem>
                                                        <Template>
                                                            <dx:ASPxButtonEdit ID="txtSearchGroupItems" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                        </Template>
                                                    </dx:GridViewToolbarItem>
                                                    <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                                        <Items>
                                                            <dx:GridViewToolbarItem Command="ExportToPDF" Text="&#xf1c1; PDF" />
                                                            <dx:GridViewToolbarItem Command="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                                            <dx:GridViewToolbarItem Command="ExportToXLS" Text="&#xf1c3; XLS" />

                                                        </Items>
                                                    </dx:GridViewToolbarItem>
                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>


                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" AdaptivePriority="0" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" Caption="TRANSACTION TYPE"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="LOCATION_NAME" Caption="OFFICE NAME"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="WINDOW_NO" Caption="WINDOW NO"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="OUTCOME" Caption="OUTCOME"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="RELIABILITY" Caption="RELIABILITY"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="RESPONSIVENESS" Caption="RESPONSIVENESS"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="COMMUNICATION" Caption="COMMUNICATION"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="COSTS" Caption="COSTS"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ACCESS_FACILITIES" Caption="ACCESS FACILITIES"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="INTEGRITY" Caption="INTEGRITY"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ASSURANCE" Caption="ASSURANCE"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="OVERALL" Caption="OVERALL"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="COMMENTS" Caption="COMMENTS"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date and Time of Feedback" PropertiesDateEdit-DisplayFormatString="g"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="CUSTOMER_NAME" Caption="CUSTOMER NAME"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="CUSTOMER_EMAIL" Caption="CUSTOMER EMAIL"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="CUSTOMER_CONTACTNO" Caption="CONTACTNO."></dx:GridViewDataTextColumn>
                                        </Columns>


                                        <SettingsExport EnableClientSideExportAPI="true" ExportSelectedRowsOnly="false" />
                                    </dx:ASPxGridView>

                                  
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
        </TabPages>

        <TabPages>
            <dx:TabPage Text="AIRPORT">
                <ContentCollection>
                    <dx:ContentControl runat="server">

                        <div class="row">
                            <div class="col l3 m6 s12">
                                <dx:ASPxComboBox runat="server" ID="cmbAirportLocation" ClientInstanceName="cmbAirportLocation" Width="100%" Caption="Location" DataSourceID="SqlDataSource6" ValueField="LOCATION_ID" ValueType="System.String" TextField="LOCATION_NAME" EnableCallbackMode="true" AllowMouseWheel="false">
                                    <CaptionSettings Position="Top" />
                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                    
                                    <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                    <SettingsLoadingPanel ImagePosition="Top" />
                                </dx:ASPxComboBox>
                            </div>
                            <div class="col s2">
                                <dx:ASPxDateEdit Caption="From" Width="100%" runat="server" ID="deAirportFrom" ClientInstanceName="deAirportFrom">
                                    <CaptionSettings Position="Top" />
                                </dx:ASPxDateEdit>
                            </div>
                            <div class="col s2">
                                <dx:ASPxDateEdit Caption="To" Width="100%" runat="server" ID="deAirportTo" ClientInstanceName="deAirportTo">
                                    <%--<DateRangeSettings StartDateEditID="dateeditmain" />--%>
                                    <CaptionSettings Position="Top" />
                                </dx:ASPxDateEdit>
                            </div>
                            <div class="col s1" style="margin-top: 39px">
                                <dx:ASPxButton Height="57px" runat="server" ID="btnAirportSearch" ClientInstanceName="btnAirportSearch" Text="&#xf058;" AutoPostBack="false" Font-Size="X-Large">
      
                                    <ClientSideEvents Click="btnAirportSearchOnClick" />
                                </dx:ASPxButton>
                            </div>
                        </div>

                        <dx:ASPxGridView ID="gvAirport" ClientInstanceName="gvAirport" runat="server" AutoGenerateColumns="false" DataSourceID="SqlDataSource3" Width="100%" KeyFieldName="ID" OnCustomCallback="gvAirport_CustomCallback">
                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                 
                            <SettingsText EmptyDataRow="No Feedback/s have been." />
                            <Styles>
                                <EmptyDataRow Font-Size="X-Large"></EmptyDataRow>
                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                <LoadingPanel BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanel>
                                <BatchEditModifiedCell CssClass="black-text" Font-Bold="true"></BatchEditModifiedCell>
                            </Styles>
                            <SettingsDataSecurity AllowEdit="False" AllowInsert="False" AllowDelete="False"></SettingsDataSecurity>
                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                            </SettingsPager>
                            <SettingsSearchPanel Visible="true" CustomEditorID="txtSearchGroupItems" />
                            <Styles>
                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                <LoadingPanel BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanel>
                            </Styles>
                            <Toolbars>
                                <dx:GridViewToolbar Visible="true" SettingsAdaptivity-Enabled="true">
                                    <Items>
                                        <dx:GridViewToolbarItem>
                                            <Template>
                                                <dx:ASPxButtonEdit ID="txtSearchGroupItems" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                            </Template>
                                        </dx:GridViewToolbarItem>
                                        <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                            <Items>
                                                <dx:GridViewToolbarItem Command="ExportToPDF" Text="&#xf1c1; PDF" />
                                                <dx:GridViewToolbarItem Command="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                                <dx:GridViewToolbarItem Command="ExportToXLS" Text="&#xf1c3; XLS" />

                                            </Items>
                                        </dx:GridViewToolbarItem>
                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                    </Items>
                                </dx:GridViewToolbar>
                            </Toolbars>


                            <Columns>
                                <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" AdaptivePriority="0" Visible="false"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" Caption="TRANSACTION TYPE"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="LOCATION_NAME" Caption="OFFICE NAME"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="WINDOW_NO" Caption="WINDOW NO"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="OUTCOME" Caption="OUTCOME"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="RELIABILITY" Caption="RELIABILITY"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="RESPONSIVENESS" Caption="RESPONSIVENESS"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="COMMUNICATION" Caption="COMMUNICATION"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="COSTS" Caption="COSTS"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="ACCESS_FACILITIES" Caption="ACCESS FACILITIES"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="INTEGRITY" Caption="INTEGRITY"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="ASSURANCE" Caption="ASSURANCE"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="OVERALL" Caption="OVERALL"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="COMMENTS" Caption="COMMENTS"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date and Time of Feedback" PropertiesDateEdit-DisplayFormatString="g"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataTextColumn FieldName="CUSTOMER_NAME" Caption="CUSTOMER NAME"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="CUSTOMER_EMAIL" Caption="CUSTOMER EMAIL"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="CUSTOMER_CONTACTNO" Caption="CONTACTNO."></dx:GridViewDataTextColumn>
                            </Columns>


                            <SettingsExport EnableClientSideExportAPI="true" ExportSelectedRowsOnly="false" />
                        </dx:ASPxGridView>

                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
        </TabPages>

        <TabPages>
            <dx:TabPage Text="SUBPORT">
                <ContentCollection>
                    <dx:ContentControl runat="server">

                        <div class="row">
                            <div class="col l3 m6 s12">
                                <dx:ASPxComboBox runat="server" ID="cmbSubportLocation" ClientInstanceName="cmbSubportLocation" Width="100%" Caption="Location" DataSourceID="SqlDataSource7" TextField="LOCATION_NAME" ValueField="LOCATION_ID" ValueType="System.String" EnableCallbackMode="true" AllowMouseWheel="false">
                                    <CaptionSettings Position="Top" />
                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                            
                                    <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                    <SettingsLoadingPanel ImagePosition="Top" />
                                </dx:ASPxComboBox>
                            </div>
                            <div class="col s2">
                                <dx:ASPxDateEdit Caption="From" Width="100%" runat="server" ID="deSubportFrom" ClientInstanceName="deSubportFrom">
                                    <CaptionSettings Position="Top" />
                                </dx:ASPxDateEdit>
                            </div>
                            <div class="col s2">
                                <dx:ASPxDateEdit Caption="To" Width="100%" runat="server" ID="deSubportTo" ClientInstanceName="deSubportTo">
                                    <%--<DateRangeSettings StartDateEditID="dateeditmain" />--%>
                                    <CaptionSettings Position="Top" />
                                </dx:ASPxDateEdit>
                            </div>
                            <div class="col s1" style="margin-top: 39px">
                                <dx:ASPxButton Height="57px" runat="server" ID="btnSubportSearch" ClientInstanceName="btnSubportSearch" Text="&#xf058;" AutoPostBack="false" Font-Size="X-Large">
                                    <ClientSideEvents Click="btnSubportSearchOnClick" />
                                </dx:ASPxButton>
                            </div>
                        </div>

                        <dx:ASPxGridView ID="gvSubport" ClientInstanceName="gvSubport" runat="server" AutoGenerateColumns="false" DataSourceID="SqlDataSource4" Width="100%" KeyFieldName="ID" OnCustomCallback="gvSubport_CustomCallback">
                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
         
                            <SettingsText EmptyDataRow="No Feedback/s have been." />
                            <Styles>
                                <EmptyDataRow Font-Size="X-Large"></EmptyDataRow>
                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                <LoadingPanel BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanel>
                                <BatchEditModifiedCell CssClass="black-text" Font-Bold="true"></BatchEditModifiedCell>
                            </Styles>
                            <SettingsDataSecurity AllowEdit="False" AllowInsert="False" AllowDelete="False"></SettingsDataSecurity>
                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                            </SettingsPager>
                            <SettingsSearchPanel Visible="true" CustomEditorID="txtSearchGroupItems" />
                            <Styles>
                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                <LoadingPanel BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanel>
                            </Styles>
                            <Toolbars>
                                <dx:GridViewToolbar Visible="true" SettingsAdaptivity-Enabled="true">
                                    <Items>
                                        <dx:GridViewToolbarItem>
                                            <Template>
                                                <dx:ASPxButtonEdit ID="txtSearchGroupItems" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                            </Template>
                                        </dx:GridViewToolbarItem>
                                        <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                            <Items>
                                                <dx:GridViewToolbarItem Command="ExportToPDF" Text="&#xf1c1; PDF" />
                                                <dx:GridViewToolbarItem Command="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                                <dx:GridViewToolbarItem Command="ExportToXLS" Text="&#xf1c3; XLS" />

                                            </Items>
                                        </dx:GridViewToolbarItem>
                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                    </Items>
                                </dx:GridViewToolbar>
                            </Toolbars>


                            <Columns>
                                <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" AdaptivePriority="0" Visible="false"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" Caption="TRANSACTION TYPE"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="LOCATION_NAME" Caption="OFFICE NAME"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="WINDOW_NO" Caption="WINDOW NO"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="OUTCOME" Caption="OUTCOME"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="RELIABILITY" Caption="RELIABILITY"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="RESPONSIVENESS" Caption="RESPONSIVENESS"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="COMMUNICATION" Caption="COMMUNICATION"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="COSTS" Caption="COSTS"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="ACCESS_FACILITIES" Caption="ACCESS FACILITIES"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="INTEGRITY" Caption="INTEGRITY"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="ASSURANCE" Caption="ASSURANCE"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="OVERALL" Caption="OVERALL"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="COMMENTS" Caption="COMMENTS"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date and Time of Feedback" PropertiesDateEdit-DisplayFormatString="g"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataTextColumn FieldName="CUSTOMER_NAME" Caption="CUSTOMER NAME"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="CUSTOMER_EMAIL" Caption="CUSTOMER EMAIL"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="CUSTOMER_CONTACTNO" Caption="CONTACTNO."></dx:GridViewDataTextColumn>
                            </Columns>


                            <SettingsExport EnableClientSideExportAPI="true" ExportSelectedRowsOnly="false" />
                        </dx:ASPxGridView>

                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
        </TabPages>

    </dx:ASPxPageControl>

                               
                                    
                                
                               



                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>

                    <dx:TabPage Text="Filtered Tab">
                                        <ContentCollection>
                                            <dx:ContentControl>

                                                <dx:ASPxPageControl ID="ASPxPageControl2" runat="server" Width="100%" EnableCallBacks="true" ActiveTabIndex="0">
                <%--<ClientSideEvents TabClick="refreshGrdvws" />--%>
                <TabStyle HorizontalAlign="Right"></TabStyle>
                <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                <SettingsLoadingPanel ImagePosition="Top" />
                <LoadingPanelStyle BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanelStyle>
                 <TabPages>
                    <dx:TabPage Text="MAIN">
                        <ContentCollection>
                            <dx:ContentControl>
                                <div class="row">
                                    <div class="col s12">
                                       
                                    </div>
                                    <div class="col s2">
                                        <dx:ASPxDateEdit Caption="From" Width="100%" runat="server" ID="dateeditmain" ClientInstanceName="dateeditmain">
                                            <CaptionSettings Position="Top" />
                                        </dx:ASPxDateEdit>
                                    </div>
                                    <div class="col s2">
                                        <dx:ASPxDateEdit Caption="To" Width="100%" runat="server" ID="dateeditmain2" ClientInstanceName="dateeditmain2">
                                            <DateRangeSettings StartDateEditID="dateeditmain" />
                                            <CaptionSettings Position="Top" />
                                        </dx:ASPxDateEdit>
                                    </div>
                                    <div class="col s1" style="margin-top: 39px">
                                        <dx:ASPxButton Height="57px" runat="server" ID="buttonmain1" ClientInstanceName="buttonmain1" Text="&#xf058;" AutoPostBack="false" Font-Size="X-Large">
                                            <ClientSideEvents Click="buttonmainOnClick1" />
                                        </dx:ASPxButton>
                                    </div>
                                </div>


                                <dx:ASPxGridView ID="grdvwDetailedfil" runat="server" AutoGenerateColumns="False" DataSourceID="sqldatasrcDetailed" ClientInstanceName="grdvwDetailedfil" KeyFieldName="LOCATION_ID"  OnCustomCallback="grdvwDetailedfil_CustomCallback">
                                   <%-- <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" />--%>
                                    <Toolbars>
                                        <dx:GridViewToolbar ItemAlign="Left">
                                            <Items>
                                                <dx:GridViewToolbarItem Command="ExportToXLS" />
                                                <dx:GridViewToolbarItem Command="ExportToXLSX" />
                                            </Items>
                                        </dx:GridViewToolbar>
                                    </Toolbars>
                                    <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" VisibleIndex="0" Caption="SERVICE NAME"></dx:GridViewDataTextColumn>
                                        <dx:GridViewBandColumn Caption="OUTCOME" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="OTC_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OTC_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OTC_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OTC_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OTC_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="RELIABILITY" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="REL_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="REL_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="REL_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="REL_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="REL_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="RESPONSIVENESS" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="RES_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="RES_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="RES_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="RES_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="RES_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="COMMUNICATION" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="COM_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COM_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COM_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COM_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COM_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="COSTS" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="COST_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COST_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COST_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COST_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COST_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="ACCESS FACILITIES" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="AF_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="AF_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="AF_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="AF_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="AF_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="INTEGRITY" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="INT_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="INT_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="INT_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="INT_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="INT_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="ASSURANCE" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="ASS_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ASS_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ASS_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ASS_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ASS_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="OVERALL" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="OVL_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OVL_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OVL_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OVL_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OVL_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                    </Columns>
                                </dx:ASPxGridView>
                                <asp:SqlDataSource runat="server" ID="sqldatasrcDetailed" ConnectionString='<%$ ConnectionStrings:FEEDBACK_prod %>' ProviderName='<%$ ConnectionStrings:FEEDBACK_prod.ProviderName %>'
                                    SelectCommand="SELECT b.SERVICE_NAME, SUM((CASE WHEN (OUTCOME)='Strongly Agree' THEN 1 ELSE 0 END))AS OTC_SA, SUM((CASE WHEN (OUTCOME)='Agree' THEN 1 ELSE 0 END))AS OTC_A, SUM((CASE WHEN (OUTCOME)='Neutral' THEN 1 ELSE 0 END))AS OTC_N, SUM((CASE WHEN (OUTCOME)='Disagree' THEN 1 ELSE 0 END))AS OTC_D, SUM((CASE WHEN (OUTCOME)='Strongly Disagree' THEN 1 ELSE 0 END))AS OTC_SD, SUM((CASE WHEN (RELIABILITY)='Strongly Agree' THEN 1 ELSE 0 END))AS REL_SA, SUM((CASE WHEN (RELIABILITY)='Agree' THEN 1 ELSE 0 END))AS REL_A, SUM((CASE WHEN (RELIABILITY)='Neutral' THEN 1 ELSE 0 END))AS REL_N, SUM((CASE WHEN (RELIABILITY)='Disagree' THEN 1 ELSE 0 END))AS REL_D, SUM((CASE WHEN (RELIABILITY)='Strongly Disagree' THEN 1 ELSE 0 END))AS REL_SD, SUM((CASE WHEN (RESPONSIVENESS)='Strongly Agree' THEN 1 ELSE 0 END))AS RES_SA, SUM((CASE WHEN (RESPONSIVENESS)='Agree' THEN 1 ELSE 0 END))AS RES_A, SUM((CASE WHEN (RESPONSIVENESS)='Neutral' THEN 1 ELSE 0 END))AS RES_N, SUM((CASE WHEN (RESPONSIVENESS)='Disagree' THEN 1 ELSE 0 END))AS RES_D, SUM((CASE WHEN (RESPONSIVENESS)='Strongly Disagree' THEN 1 ELSE 0 END))AS RES_SD, SUM((CASE WHEN (COMMUNICATION)='Strongly Agree' THEN 1 ELSE 0 END))AS COM_SA, SUM((CASE WHEN (COMMUNICATION)='Agree' THEN 1 ELSE 0 END))AS COM_A, SUM((CASE WHEN (COMMUNICATION)='Neutral' THEN 1 ELSE 0 END))AS COM_N, SUM((CASE WHEN (COMMUNICATION)='Disagree' THEN 1 ELSE 0 END))AS COM_D, SUM((CASE WHEN (COMMUNICATION)='Strongly Disagree' THEN 1 ELSE 0 END))AS COM_SD, SUM((CASE WHEN (COSTS)='Strongly Agree' THEN 1 ELSE 0 END))AS COST_SA, SUM((CASE WHEN (COSTS)='Agree' THEN 1 ELSE 0 END))AS COST_A, SUM((CASE WHEN (COSTS)='Neutral' THEN 1 ELSE 0 END))AS COST_N, SUM((CASE WHEN (COSTS)='Disagree' THEN 1 ELSE 0 END))AS COST_D, SUM((CASE WHEN (COSTS)='Strongly Disagree' THEN 1 ELSE 0 END))AS COST_SD, SUM((CASE WHEN (ACCESS_FACILITIES)='Strongly Agree' THEN 1 ELSE 0 END))AS AF_SA, SUM((CASE WHEN (ACCESS_FACILITIES)='Agree' THEN 1 ELSE 0 END))AS AF_A, SUM((CASE WHEN (ACCESS_FACILITIES)='Neutral' THEN 1 ELSE 0 END))AS AF_N, SUM((CASE WHEN (ACCESS_FACILITIES)='Disagree' THEN 1 ELSE 0 END))AS AF_D, SUM((CASE WHEN (ACCESS_FACILITIES)='Strongly Disagree' THEN 1 ELSE 0 END))AS AF_SD, SUM((CASE WHEN (INTEGRITY)='Strongly Agree' THEN 1 ELSE 0 END))AS INT_SA, SUM((CASE WHEN (INTEGRITY)='Agree' THEN 1 ELSE 0 END))AS INT_A, SUM((CASE WHEN (INTEGRITY)='Neutral' THEN 1 ELSE 0 END))AS INT_N, SUM((CASE WHEN (INTEGRITY)='Disagree' THEN 1 ELSE 0 END))AS INT_D, SUM((CASE WHEN (INTEGRITY)='Strongly Disagree' THEN 1 ELSE 0 END))AS INT_SD, SUM((CASE WHEN (ASSURANCE)='Strongly Agree' THEN 1 ELSE 0 END))AS ASS_SA, SUM((CASE WHEN (ASSURANCE)='Agree' THEN 1 ELSE 0 END))AS ASS_A, SUM((CASE WHEN (ASSURANCE)='Neutral' THEN 1 ELSE 0 END))AS ASS_N, SUM((CASE WHEN (ASSURANCE)='Disagree' THEN 1 ELSE 0 END))AS ASS_D, SUM((CASE WHEN (ASSURANCE)='Strongly Disagree' THEN 1 ELSE 0 END))AS ASS_SD, SUM((CASE WHEN (OVERALL)='Strongly Agree' THEN 1 ELSE 0 END))AS OVL_SA, SUM((CASE WHEN (OVERALL)='Agree' THEN 1 ELSE 0 END))AS OVL_A, SUM((CASE WHEN (OVERALL)='Neutral' THEN 1 ELSE 0 END))AS OVL_N, SUM((CASE WHEN (OVERALL)='Disagree' THEN 1 ELSE 0 END))AS OVL_D, SUM((CASE WHEN (OVERALL)='Strongly Disagree' THEN 1 ELSE 0 END))AS OVL_SD FROM FEEDBACK_NEW a INNER JOIN FEEDBACK_SERVICES b ON a.TRANS_TYPE = b.SERVICE_ID WHERE  TRUNC(a.DATE_CREATED) BETWEEN TRUNC(:CREATED_FROM) AND TRUNC(:CREATED_TO) AND b.LOCATION_ID = '36DCF93ED8024875A5D2E122CCEE386C' GROUP BY b.SERVICE_NAME">
                                   <SelectParameters>
            <asp:Parameter Name="CREATED_FROM" DbType="Date" />
            <asp:Parameter Name="CREATED_TO" DbType="Date" />
        </SelectParameters>
                                </asp:SqlDataSource>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                </TabPages>
                    

                <TabPages>
                    <dx:TabPage Text="SOC-MED">
                        <ContentCollection>
                            <dx:ContentControl>
                                <div class="row">
                            <div class="col l3 m6 s12">
                                <dx:ASPxComboBox runat="server" ID="ASPxComboBox1" ClientInstanceName="ASPxComboBox1" Width="100%" Caption="Location" DataSourceID="SqlDataSource500" TextField="LOCATION_NAME" ValueField="LOCATION_ID" ValueType="System.String">
                                    <CaptionSettings Position="Top" />
                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                    <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                    <SettingsLoadingPanel ImagePosition="Top" />
                                </dx:ASPxComboBox>
                            </div>
                            <div class="col s2">
                                <dx:ASPxDateEdit Caption="From" Width="100%" runat="server" ID="ASPxDateEdit1" ClientInstanceName="deSocMedFrom">
                                    <CaptionSettings Position="Top" />
                                </dx:ASPxDateEdit>
                            </div>
                            <div class="col s2">
                                <dx:ASPxDateEdit Caption="To" Width="100%" runat="server" ID="ASPxDateEdit2" ClientInstanceName="deSocMedTo">
                    
                                    <CaptionSettings Position="Top" />
                                </dx:ASPxDateEdit>
                            </div>
                            <div class="col s1" style="margin-top: 39px">
                                <dx:ASPxButton Height="57px" runat="server" ID="btnSocMedSearch1" ClientInstanceName="btnSocMedSearch1" Text="&#xf058;" AutoPostBack="false" Font-Size="X-Large">
                                    <ClientSideEvents Click="btnSocMedSearch1" />
                                </dx:ASPxButton>
                            </div>
                        </div>


                                <dx:ASPxGridView ID="grdvwSocMedfil" runat="server" AutoGenerateColumns="False" DataSourceID="sqldatasrcDetailed78" ClientInstanceName="grdvwSocMedfil" KeyFieldName="LOCATION_ID"  OnCustomCallback="grdvwSocMedfil_CustomCallback">
                                    <%--<ClientSideEvents ToolbarItemClick="OnToolbarItemClick" />--%>
                                    <Toolbars>
                                        <dx:GridViewToolbar ItemAlign="Left">
                                            <Items>
                                                <dx:GridViewToolbarItem Command="ExportToXLS" />
                                                <dx:GridViewToolbarItem Command="ExportToXLSX" />
                                            </Items>
                                        </dx:GridViewToolbar>
                                    </Toolbars>
                                    <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" VisibleIndex="0" Caption="SERVICE NAME"></dx:GridViewDataTextColumn>
                                        <dx:GridViewBandColumn Caption="OUTCOME" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="OTC_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OTC_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OTC_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OTC_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OTC_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="RELIABILITY" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="REL_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="REL_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="REL_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="REL_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="REL_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="RESPONSIVENESS" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="RES_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="RES_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="RES_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="RES_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="RES_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="COMMUNICATION" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="COM_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COM_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COM_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COM_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COM_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="COSTS" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="COST_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COST_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COST_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COST_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COST_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="ACCESS FACILITIES" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="AF_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="AF_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="AF_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="AF_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="AF_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="INTEGRITY" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="INT_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="INT_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="INT_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="INT_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="INT_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="ASSURANCE" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="ASS_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ASS_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ASS_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ASS_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ASS_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="OVERALL" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="OVL_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OVL_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OVL_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OVL_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OVL_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                    </Columns>
                                </dx:ASPxGridView>
                                <asp:SqlDataSource runat="server" ID="sqldatasrcDetailed78" ConnectionString='<%$ ConnectionStrings:FEEDBACK_prod %>' ProviderName='<%$ ConnectionStrings:FEEDBACK_prod.ProviderName %>'
                                    SelectCommand="SELECT b.SERVICE_NAME, SUM((CASE WHEN (OUTCOME)='Strongly Agree' THEN 1 ELSE 0 END))AS OTC_SA, SUM((CASE WHEN (OUTCOME)='Agree' THEN 1 ELSE 0 END))AS OTC_A, SUM((CASE WHEN (OUTCOME)='Neutral' THEN 1 ELSE 0 END))AS OTC_N, SUM((CASE WHEN (OUTCOME)='Disagree' THEN 1 ELSE 0 END))AS OTC_D, SUM((CASE WHEN (OUTCOME)='Strongly Disagree' THEN 1 ELSE 0 END))AS OTC_SD, SUM((CASE WHEN (RELIABILITY)='Strongly Agree' THEN 1 ELSE 0 END))AS REL_SA, SUM((CASE WHEN (RELIABILITY)='Agree' THEN 1 ELSE 0 END))AS REL_A, SUM((CASE WHEN (RELIABILITY)='Neutral' THEN 1 ELSE 0 END))AS REL_N, SUM((CASE WHEN (RELIABILITY)='Disagree' THEN 1 ELSE 0 END))AS REL_D, SUM((CASE WHEN (RELIABILITY)='Strongly Disagree' THEN 1 ELSE 0 END))AS REL_SD, SUM((CASE WHEN (RESPONSIVENESS)='Strongly Agree' THEN 1 ELSE 0 END))AS RES_SA, SUM((CASE WHEN (RESPONSIVENESS)='Agree' THEN 1 ELSE 0 END))AS RES_A, SUM((CASE WHEN (RESPONSIVENESS)='Neutral' THEN 1 ELSE 0 END))AS RES_N, SUM((CASE WHEN (RESPONSIVENESS)='Disagree' THEN 1 ELSE 0 END))AS RES_D, SUM((CASE WHEN (RESPONSIVENESS)='Strongly Disagree' THEN 1 ELSE 0 END))AS RES_SD, SUM((CASE WHEN (COMMUNICATION)='Strongly Agree' THEN 1 ELSE 0 END))AS COM_SA, SUM((CASE WHEN (COMMUNICATION)='Agree' THEN 1 ELSE 0 END))AS COM_A, SUM((CASE WHEN (COMMUNICATION)='Neutral' THEN 1 ELSE 0 END))AS COM_N, SUM((CASE WHEN (COMMUNICATION)='Disagree' THEN 1 ELSE 0 END))AS COM_D, SUM((CASE WHEN (COMMUNICATION)='Strongly Disagree' THEN 1 ELSE 0 END))AS COM_SD, SUM((CASE WHEN (COSTS)='Strongly Agree' THEN 1 ELSE 0 END))AS COST_SA, SUM((CASE WHEN (COSTS)='Agree' THEN 1 ELSE 0 END))AS COST_A, SUM((CASE WHEN (COSTS)='Neutral' THEN 1 ELSE 0 END))AS COST_N, SUM((CASE WHEN (COSTS)='Disagree' THEN 1 ELSE 0 END))AS COST_D, SUM((CASE WHEN (COSTS)='Strongly Disagree' THEN 1 ELSE 0 END))AS COST_SD, SUM((CASE WHEN (ACCESS_FACILITIES)='Strongly Agree' THEN 1 ELSE 0 END))AS AF_SA, SUM((CASE WHEN (ACCESS_FACILITIES)='Agree' THEN 1 ELSE 0 END))AS AF_A, SUM((CASE WHEN (ACCESS_FACILITIES)='Neutral' THEN 1 ELSE 0 END))AS AF_N, SUM((CASE WHEN (ACCESS_FACILITIES)='Disagree' THEN 1 ELSE 0 END))AS AF_D, SUM((CASE WHEN (ACCESS_FACILITIES)='Strongly Disagree' THEN 1 ELSE 0 END))AS AF_SD, SUM((CASE WHEN (INTEGRITY)='Strongly Agree' THEN 1 ELSE 0 END))AS INT_SA, SUM((CASE WHEN (INTEGRITY)='Agree' THEN 1 ELSE 0 END))AS INT_A, SUM((CASE WHEN (INTEGRITY)='Neutral' THEN 1 ELSE 0 END))AS INT_N, SUM((CASE WHEN (INTEGRITY)='Disagree' THEN 1 ELSE 0 END))AS INT_D, SUM((CASE WHEN (INTEGRITY)='Strongly Disagree' THEN 1 ELSE 0 END))AS INT_SD, SUM((CASE WHEN (ASSURANCE)='Strongly Agree' THEN 1 ELSE 0 END))AS ASS_SA, SUM((CASE WHEN (ASSURANCE)='Agree' THEN 1 ELSE 0 END))AS ASS_A, SUM((CASE WHEN (ASSURANCE)='Neutral' THEN 1 ELSE 0 END))AS ASS_N, SUM((CASE WHEN (ASSURANCE)='Disagree' THEN 1 ELSE 0 END))AS ASS_D, SUM((CASE WHEN (ASSURANCE)='Strongly Disagree' THEN 1 ELSE 0 END))AS ASS_SD, SUM((CASE WHEN (OVERALL)='Strongly Agree' THEN 1 ELSE 0 END))AS OVL_SA, SUM((CASE WHEN (OVERALL)='Agree' THEN 1 ELSE 0 END))AS OVL_A, SUM((CASE WHEN (OVERALL)='Neutral' THEN 1 ELSE 0 END))AS OVL_N, SUM((CASE WHEN (OVERALL)='Disagree' THEN 1 ELSE 0 END))AS OVL_D, SUM((CASE WHEN (OVERALL)='Strongly Disagree' THEN 1 ELSE 0 END))AS OVL_SD FROM FEEDBACK_NEW a INNER JOIN FEEDBACK_SERVICES b ON a.TRANS_TYPE = b.SERVICE_ID WHERE a.LOCATION_ID = :LOCATION_ID AND TRUNC(a.DATE_CREATED) BETWEEN TRUNC(:CREATED_FROM) AND TRUNC(:CREATED_TO) GROUP BY b.SERVICE_NAME">
                                   <SelectParameters>
           <asp:Parameter Name="LOCATION_ID" DbType="String" />
           <asp:Parameter Name="CREATED_FROM" DbType="Date" />
            <asp:Parameter Name="CREATED_TO" DbType="Date" />
       </SelectParameters>
                                </asp:SqlDataSource>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                </TabPages>

                <TabPages>
                    <dx:TabPage Text="AIRPORT">
                        <ContentCollection>
                            <dx:ContentControl>
                                <div class="row">
                            <div class="col l3 m6 s12">
                                <dx:ASPxComboBox runat="server" ID="ASPxComboBox2" ClientInstanceName="ASPxComboBox2" Width="100%" Caption="Location" DataSourceID="SqlDataSource600" ValueField="LOCATION_ID" ValueType="System.String" TextField="LOCATION_NAME" EnableCallbackMode="true" AllowMouseWheel="false">
                                    <CaptionSettings Position="Top" />
                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                    
                                    <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                    <SettingsLoadingPanel ImagePosition="Top" />
                                </dx:ASPxComboBox>
                            </div>
                            <div class="col s2">
                                <dx:ASPxDateEdit Caption="From" Width="100%" runat="server" ID="ASPxDateEdit3" ClientInstanceName="deAirportFrom">
                                    <CaptionSettings Position="Top" />
                                </dx:ASPxDateEdit>
                            </div>
                            <div class="col s2">
                                <dx:ASPxDateEdit Caption="To" Width="100%" runat="server" ID="ASPxDateEdit4" ClientInstanceName="deAirportTo">
                                    <DateRangeSettings StartDateEditID="dateeditairport" />
                                    <CaptionSettings Position="Top" />
                                </dx:ASPxDateEdit>
                            </div>
                            <div class="col s1" style="margin-top: 39px">
                                <dx:ASPxButton Height="57px" runat="server" ID="btnAirportSearch1" ClientInstanceName="btnAirportSearch1" Text="&#xf058;" AutoPostBack="false" Font-Size="X-Large">
                                    <ClientSideEvents Click=" btnAirportSearchOnClick1" />
                                </dx:ASPxButton>
                            </div>
                        </div>


                                <dx:ASPxGridView ID="grdvwAirportfil" runat="server" AutoGenerateColumns="False" DataSourceID="sqldatasrcDetailed28" ClientInstanceName="grdvwAirportfil" KeyFieldName="LOCATION_ID" OnCustomCallback="grdvwAirportfil_CustomCallback">
                                    <%--<ClientSideEvents ToolbarItemClick="OnToolbarItemClick" />--%>
                                    <Toolbars>
                                        <dx:GridViewToolbar ItemAlign="Left">
                                            <Items>
                                                <dx:GridViewToolbarItem Command="ExportToXLS" />
                                                <dx:GridViewToolbarItem Command="ExportToXLSX" />
                                            </Items>
                                        </dx:GridViewToolbar>
                                    </Toolbars>
                                    <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" VisibleIndex="0" Caption="SERVICE NAME"></dx:GridViewDataTextColumn>
                                        <dx:GridViewBandColumn Caption="OUTCOME" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="OTC_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OTC_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OTC_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OTC_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OTC_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="RELIABILITY" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="REL_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="REL_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="REL_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="REL_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="REL_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="RESPONSIVENESS" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="RES_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="RES_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="RES_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="RES_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="RES_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="COMMUNICATION" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="COM_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COM_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COM_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COM_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COM_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="COSTS" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="COST_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COST_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COST_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COST_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COST_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="ACCESS FACILITIES" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="AF_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="AF_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="AF_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="AF_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="AF_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="INTEGRITY" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="INT_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="INT_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="INT_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="INT_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="INT_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="ASSURANCE" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="ASS_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ASS_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ASS_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ASS_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ASS_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="OVERALL" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="OVL_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OVL_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OVL_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OVL_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OVL_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                    </Columns>
                                </dx:ASPxGridView>
                                <asp:SqlDataSource runat="server" ID="sqldatasrcDetailed28" ConnectionString='<%$ ConnectionStrings:FEEDBACK_prod %>' ProviderName='<%$ ConnectionStrings:FEEDBACK_prod.ProviderName %>'
                                    SelectCommand="SELECT b.SERVICE_NAME, SUM((CASE WHEN (OUTCOME)='Strongly Agree' THEN 1 ELSE 0 END))AS OTC_SA, SUM((CASE WHEN (OUTCOME)='Agree' THEN 1 ELSE 0 END))AS OTC_A, SUM((CASE WHEN (OUTCOME)='Neutral' THEN 1 ELSE 0 END))AS OTC_N, SUM((CASE WHEN (OUTCOME)='Disagree' THEN 1 ELSE 0 END))AS OTC_D, SUM((CASE WHEN (OUTCOME)='Strongly Disagree' THEN 1 ELSE 0 END))AS OTC_SD, SUM((CASE WHEN (RELIABILITY)='Strongly Agree' THEN 1 ELSE 0 END))AS REL_SA, SUM((CASE WHEN (RELIABILITY)='Agree' THEN 1 ELSE 0 END))AS REL_A, SUM((CASE WHEN (RELIABILITY)='Neutral' THEN 1 ELSE 0 END))AS REL_N, SUM((CASE WHEN (RELIABILITY)='Disagree' THEN 1 ELSE 0 END))AS REL_D, SUM((CASE WHEN (RELIABILITY)='Strongly Disagree' THEN 1 ELSE 0 END))AS REL_SD, SUM((CASE WHEN (RESPONSIVENESS)='Strongly Agree' THEN 1 ELSE 0 END))AS RES_SA, SUM((CASE WHEN (RESPONSIVENESS)='Agree' THEN 1 ELSE 0 END))AS RES_A, SUM((CASE WHEN (RESPONSIVENESS)='Neutral' THEN 1 ELSE 0 END))AS RES_N, SUM((CASE WHEN (RESPONSIVENESS)='Disagree' THEN 1 ELSE 0 END))AS RES_D, SUM((CASE WHEN (RESPONSIVENESS)='Strongly Disagree' THEN 1 ELSE 0 END))AS RES_SD, SUM((CASE WHEN (COMMUNICATION)='Strongly Agree' THEN 1 ELSE 0 END))AS COM_SA, SUM((CASE WHEN (COMMUNICATION)='Agree' THEN 1 ELSE 0 END))AS COM_A, SUM((CASE WHEN (COMMUNICATION)='Neutral' THEN 1 ELSE 0 END))AS COM_N, SUM((CASE WHEN (COMMUNICATION)='Disagree' THEN 1 ELSE 0 END))AS COM_D, SUM((CASE WHEN (COMMUNICATION)='Strongly Disagree' THEN 1 ELSE 0 END))AS COM_SD, SUM((CASE WHEN (COSTS)='Strongly Agree' THEN 1 ELSE 0 END))AS COST_SA, SUM((CASE WHEN (COSTS)='Agree' THEN 1 ELSE 0 END))AS COST_A, SUM((CASE WHEN (COSTS)='Neutral' THEN 1 ELSE 0 END))AS COST_N, SUM((CASE WHEN (COSTS)='Disagree' THEN 1 ELSE 0 END))AS COST_D, SUM((CASE WHEN (COSTS)='Strongly Disagree' THEN 1 ELSE 0 END))AS COST_SD, SUM((CASE WHEN (ACCESS_FACILITIES)='Strongly Agree' THEN 1 ELSE 0 END))AS AF_SA, SUM((CASE WHEN (ACCESS_FACILITIES)='Agree' THEN 1 ELSE 0 END))AS AF_A, SUM((CASE WHEN (ACCESS_FACILITIES)='Neutral' THEN 1 ELSE 0 END))AS AF_N, SUM((CASE WHEN (ACCESS_FACILITIES)='Disagree' THEN 1 ELSE 0 END))AS AF_D, SUM((CASE WHEN (ACCESS_FACILITIES)='Strongly Disagree' THEN 1 ELSE 0 END))AS AF_SD, SUM((CASE WHEN (INTEGRITY)='Strongly Agree' THEN 1 ELSE 0 END))AS INT_SA, SUM((CASE WHEN (INTEGRITY)='Agree' THEN 1 ELSE 0 END))AS INT_A, SUM((CASE WHEN (INTEGRITY)='Neutral' THEN 1 ELSE 0 END))AS INT_N, SUM((CASE WHEN (INTEGRITY)='Disagree' THEN 1 ELSE 0 END))AS INT_D, SUM((CASE WHEN (INTEGRITY)='Strongly Disagree' THEN 1 ELSE 0 END))AS INT_SD, SUM((CASE WHEN (ASSURANCE)='Strongly Agree' THEN 1 ELSE 0 END))AS ASS_SA, SUM((CASE WHEN (ASSURANCE)='Agree' THEN 1 ELSE 0 END))AS ASS_A, SUM((CASE WHEN (ASSURANCE)='Neutral' THEN 1 ELSE 0 END))AS ASS_N, SUM((CASE WHEN (ASSURANCE)='Disagree' THEN 1 ELSE 0 END))AS ASS_D, SUM((CASE WHEN (ASSURANCE)='Strongly Disagree' THEN 1 ELSE 0 END))AS ASS_SD, SUM((CASE WHEN (OVERALL)='Strongly Agree' THEN 1 ELSE 0 END))AS OVL_SA, SUM((CASE WHEN (OVERALL)='Agree' THEN 1 ELSE 0 END))AS OVL_A, SUM((CASE WHEN (OVERALL)='Neutral' THEN 1 ELSE 0 END))AS OVL_N, SUM((CASE WHEN (OVERALL)='Disagree' THEN 1 ELSE 0 END))AS OVL_D, SUM((CASE WHEN (OVERALL)='Strongly Disagree' THEN 1 ELSE 0 END))AS OVL_SD FROM FEEDBACK_NEW a INNER JOIN FEEDBACK_SERVICES b ON a.TRANS_TYPE = b.SERVICE_ID WHERE a.LOCATION_ID = :LOCATION_ID AND TRUNC(a.DATE_CREATED) BETWEEN TRUNC(:CREATED_FROM) AND TRUNC(:CREATED_TO) GROUP BY b.SERVICE_NAME">
                                    <SelectParameters>
           <asp:Parameter Name="LOCATION_ID" DbType="String" />
           <asp:Parameter Name="CREATED_FROM" DbType="Date" />
            <asp:Parameter Name="CREATED_TO" DbType="Date" />
       </SelectParameters>
                                </asp:SqlDataSource>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                </TabPages>

                 <TabPages>
                    <dx:TabPage Text="SUBPORT">
                        <ContentCollection>
                            <dx:ContentControl>
                                <div class="row">
                            <div class="col l3 m6 s12">
                                <dx:ASPxComboBox runat="server" ID="ASPxComboBox3" ClientInstanceName="ASPxComboBox3" Width="100%" Caption="Location" DataSourceID="SqlDataSource700" TextField="LOCATION_NAME" ValueField="LOCATION_ID" ValueType="System.String" EnableCallbackMode="true" AllowMouseWheel="false">
                                    <CaptionSettings Position="Top" />
                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                            
                                    <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                    <SettingsLoadingPanel ImagePosition="Top" />
                                </dx:ASPxComboBox>
                            </div>
                            <div class="col s2">
                                <dx:ASPxDateEdit Caption="From" Width="100%" runat="server" ID="ASPxDateEdit5" ClientInstanceName="deSubportFrom">
                                    <CaptionSettings Position="Top" />
                                </dx:ASPxDateEdit>
                            </div>
                            <div class="col s2">
                                <dx:ASPxDateEdit Caption="To" Width="100%" runat="server" ID="ASPxDateEdit6" ClientInstanceName="deSubportTo">
                                    <DateRangeSettings StartDateEditID="dateeditsubport" />
                                    <CaptionSettings Position="Top" />
                                </dx:ASPxDateEdit>
                            </div>
                            <div class="col s1" style="margin-top: 39px">
                               <dx:ASPxButton Height="57px" runat="server" ID="btnSubportSearch1" ClientInstanceName="btnSubportSearch" Text="&#xf058;" AutoPostBack="false" Font-Size="X-Large">
                                    <ClientSideEvents Click="btnSubportSearchOnClick1" />
                                </dx:ASPxButton>
                            </div>
                        </div>


                                <dx:ASPxGridView ID="grdvwSubportfil" runat="server" AutoGenerateColumns="False" DataSourceID="sqldatasrcDetailed41" ClientInstanceName="grdvwSubportfil" KeyFieldName="LOCATION_ID" OnCustomCallback="grdvwSubportfil_CustomCallback1">
                                    <%--<ClientSideEvents ToolbarItemClick="OnToolbarItemClick" />--%>
                                    <Toolbars>
                                        <dx:GridViewToolbar ItemAlign="Left">
                                            <Items>
                                                <dx:GridViewToolbarItem Command="ExportToXLS" />
                                                <dx:GridViewToolbarItem Command="ExportToXLSX" />
                                            </Items>
                                        </dx:GridViewToolbar>
                                    </Toolbars>
                                    <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" VisibleIndex="0" Caption="SERVICE NAME"></dx:GridViewDataTextColumn>
                                        <dx:GridViewBandColumn Caption="OUTCOME" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="OTC_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OTC_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OTC_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OTC_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OTC_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="RELIABILITY" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="REL_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="REL_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="REL_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="REL_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="REL_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="RESPONSIVENESS" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="RES_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="RES_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="RES_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="RES_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="RES_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="COMMUNICATION" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="COM_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COM_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COM_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COM_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COM_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="COSTS" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="COST_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COST_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COST_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COST_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COST_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="ACCESS FACILITIES" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="AF_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="AF_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="AF_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="AF_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="AF_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="INTEGRITY" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="INT_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="INT_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="INT_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="INT_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="INT_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="ASSURANCE" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="ASS_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ASS_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ASS_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ASS_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="ASS_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="OVERALL" HeaderStyle-HorizontalAlign="Center">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="OVL_SA" VisibleIndex="1" Caption="Strongly Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OVL_A" VisibleIndex="2" Caption="Agree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OVL_N" VisibleIndex="3" Caption="Neutral" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OVL_D" VisibleIndex="4" Caption="Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OVL_SD" VisibleIndex="5" Caption="Strongly Disagree" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                    </Columns>
                                </dx:ASPxGridView>
                                <asp:SqlDataSource runat="server" ID="sqldatasrcDetailed41" ConnectionString='<%$ ConnectionStrings:FEEDBACK_prod %>' ProviderName='<%$ ConnectionStrings:FEEDBACK_prod.ProviderName %>'
                                    SelectCommand="SELECT b.SERVICE_NAME, SUM((CASE WHEN (OUTCOME)='Strongly Agree' THEN 1 ELSE 0 END))AS OTC_SA, SUM((CASE WHEN (OUTCOME)='Agree' THEN 1 ELSE 0 END))AS OTC_A, SUM((CASE WHEN (OUTCOME)='Neutral' THEN 1 ELSE 0 END))AS OTC_N, SUM((CASE WHEN (OUTCOME)='Disagree' THEN 1 ELSE 0 END))AS OTC_D, SUM((CASE WHEN (OUTCOME)='Strongly Disagree' THEN 1 ELSE 0 END))AS OTC_SD, SUM((CASE WHEN (RELIABILITY)='Strongly Agree' THEN 1 ELSE 0 END))AS REL_SA, SUM((CASE WHEN (RELIABILITY)='Agree' THEN 1 ELSE 0 END))AS REL_A, SUM((CASE WHEN (RELIABILITY)='Neutral' THEN 1 ELSE 0 END))AS REL_N, SUM((CASE WHEN (RELIABILITY)='Disagree' THEN 1 ELSE 0 END))AS REL_D, SUM((CASE WHEN (RELIABILITY)='Strongly Disagree' THEN 1 ELSE 0 END))AS REL_SD, SUM((CASE WHEN (RESPONSIVENESS)='Strongly Agree' THEN 1 ELSE 0 END))AS RES_SA, SUM((CASE WHEN (RESPONSIVENESS)='Agree' THEN 1 ELSE 0 END))AS RES_A, SUM((CASE WHEN (RESPONSIVENESS)='Neutral' THEN 1 ELSE 0 END))AS RES_N, SUM((CASE WHEN (RESPONSIVENESS)='Disagree' THEN 1 ELSE 0 END))AS RES_D, SUM((CASE WHEN (RESPONSIVENESS)='Strongly Disagree' THEN 1 ELSE 0 END))AS RES_SD, SUM((CASE WHEN (COMMUNICATION)='Strongly Agree' THEN 1 ELSE 0 END))AS COM_SA, SUM((CASE WHEN (COMMUNICATION)='Agree' THEN 1 ELSE 0 END))AS COM_A, SUM((CASE WHEN (COMMUNICATION)='Neutral' THEN 1 ELSE 0 END))AS COM_N, SUM((CASE WHEN (COMMUNICATION)='Disagree' THEN 1 ELSE 0 END))AS COM_D, SUM((CASE WHEN (COMMUNICATION)='Strongly Disagree' THEN 1 ELSE 0 END))AS COM_SD, SUM((CASE WHEN (COSTS)='Strongly Agree' THEN 1 ELSE 0 END))AS COST_SA, SUM((CASE WHEN (COSTS)='Agree' THEN 1 ELSE 0 END))AS COST_A, SUM((CASE WHEN (COSTS)='Neutral' THEN 1 ELSE 0 END))AS COST_N, SUM((CASE WHEN (COSTS)='Disagree' THEN 1 ELSE 0 END))AS COST_D, SUM((CASE WHEN (COSTS)='Strongly Disagree' THEN 1 ELSE 0 END))AS COST_SD, SUM((CASE WHEN (ACCESS_FACILITIES)='Strongly Agree' THEN 1 ELSE 0 END))AS AF_SA, SUM((CASE WHEN (ACCESS_FACILITIES)='Agree' THEN 1 ELSE 0 END))AS AF_A, SUM((CASE WHEN (ACCESS_FACILITIES)='Neutral' THEN 1 ELSE 0 END))AS AF_N, SUM((CASE WHEN (ACCESS_FACILITIES)='Disagree' THEN 1 ELSE 0 END))AS AF_D, SUM((CASE WHEN (ACCESS_FACILITIES)='Strongly Disagree' THEN 1 ELSE 0 END))AS AF_SD, SUM((CASE WHEN (INTEGRITY)='Strongly Agree' THEN 1 ELSE 0 END))AS INT_SA, SUM((CASE WHEN (INTEGRITY)='Agree' THEN 1 ELSE 0 END))AS INT_A, SUM((CASE WHEN (INTEGRITY)='Neutral' THEN 1 ELSE 0 END))AS INT_N, SUM((CASE WHEN (INTEGRITY)='Disagree' THEN 1 ELSE 0 END))AS INT_D, SUM((CASE WHEN (INTEGRITY)='Strongly Disagree' THEN 1 ELSE 0 END))AS INT_SD, SUM((CASE WHEN (ASSURANCE)='Strongly Agree' THEN 1 ELSE 0 END))AS ASS_SA, SUM((CASE WHEN (ASSURANCE)='Agree' THEN 1 ELSE 0 END))AS ASS_A, SUM((CASE WHEN (ASSURANCE)='Neutral' THEN 1 ELSE 0 END))AS ASS_N, SUM((CASE WHEN (ASSURANCE)='Disagree' THEN 1 ELSE 0 END))AS ASS_D, SUM((CASE WHEN (ASSURANCE)='Strongly Disagree' THEN 1 ELSE 0 END))AS ASS_SD, SUM((CASE WHEN (OVERALL)='Strongly Agree' THEN 1 ELSE 0 END))AS OVL_SA, SUM((CASE WHEN (OVERALL)='Agree' THEN 1 ELSE 0 END))AS OVL_A, SUM((CASE WHEN (OVERALL)='Neutral' THEN 1 ELSE 0 END))AS OVL_N, SUM((CASE WHEN (OVERALL)='Disagree' THEN 1 ELSE 0 END))AS OVL_D, SUM((CASE WHEN (OVERALL)='Strongly Disagree' THEN 1 ELSE 0 END))AS OVL_SD FROM FEEDBACK_NEW a INNER JOIN FEEDBACK_SERVICES b ON a.TRANS_TYPE = b.SERVICE_ID WHERE a.LOCATION_ID = :LOCATION_ID AND TRUNC(a.DATE_CREATED) BETWEEN TRUNC(:CREATED_FROM) AND TRUNC(:CREATED_TO) GROUP BY b.SERVICE_NAME">
                                  <SelectParameters>
           <asp:Parameter Name="LOCATION_ID" DbType="String" />
           <asp:Parameter Name="CREATED_FROM" DbType="Date" />
            <asp:Parameter Name="CREATED_TO" DbType="Date" />
       </SelectParameters>
                                </asp:SqlDataSource>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                </TabPages>

                </dx:ASPxPageControl>

                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>

                    </TabPages>
                </dx:ASPxPageControl>
            </div>
        </div>

     <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:FEEDBACK_prod %>' ProviderName='<%$ ConnectionStrings:FEEDBACK_prod.ProviderName %>'
        SelectCommand="SELECT ft.ID, sf.SERVICE_NAME, lf.LOCATION_NAME, ft.LOCATION_ID, ft.WINDOW_NO, ft.OUTCOME, ft.RELIABILITY, ft.RESPONSIVENESS, ft.COMMUNICATION, ft.COSTS, ft.ACCESS_FACILITIES, ft.INTEGRITY, ft.ASSURANCE,ft.COMMENTS, ft.OVERALL, ft.DATE_CREATED, 
    cd.CUSTOMER_NAME, cd.CUSTOMER_EMAIL, cd.CUSTOMER_CONTACTNO FROM FEEDBACK_NEW ft JOIN FEEDBACK_CUSTOMER_DETAILS cd ON ft.ID = cd.ID 
    JOIN FEEDBACK_SERVICES sf ON ft.TRANS_TYPE=sf.SERVICE_ID JOIN FEEDBACK_LOCATION lf ON ft.LOCATION_ID = lf.LOCATION_ID 
    WHERE lf.LOCATION_NAME = 'MAIN' AND trunc(ft.DATE_CREATED) >= :CREATED_FROM AND trunc(ft.DATE_CREATED) <= :CREATED_TO ORDER BY ft.DATE_CREATED DESC">
        <SelectParameters>
            <asp:Parameter Name="CREATED_FROM" DbType="Date" />
            <asp:Parameter Name="CREATED_TO" DbType="Date" />
        </SelectParameters>
    </asp:SqlDataSource>

     <asp:SqlDataSource runat="server" ID="SqlDataSource2" ConnectionString='<%$ ConnectionStrings:FEEDBACK_prod %>' ProviderName='<%$ ConnectionStrings:FEEDBACK_prod.ProviderName %>'
        SelectCommand="SELECT ft.ID, sf.SERVICE_NAME, lf.LOCATION_NAME, ft.LOCATION_ID, ft.WINDOW_NO, ft.OUTCOME, ft.RELIABILITY, ft.RESPONSIVENESS, ft.COMMUNICATION, ft.COSTS, ft.ACCESS_FACILITIES, ft.INTEGRITY, ft.ASSURANCE,ft.COMMENTS, ft.OVERALL, ft.DATE_CREATED, 
    cd.CUSTOMER_NAME, cd.CUSTOMER_EMAIL, cd.CUSTOMER_CONTACTNO FROM FEEDBACK_NEW ft JOIN FEEDBACK_CUSTOMER_DETAILS cd ON ft.ID = cd.ID 
    JOIN FEEDBACK_SERVICES sf ON ft.TRANS_TYPE=sf.SERVICE_ID JOIN FEEDBACK_LOCATION lf ON ft.LOCATION_ID = lf.LOCATION_ID WHERE ft.LOCATION_ID = :LOCATION_ID AND trunc(ft.DATE_CREATED) >= :CREATED_FROM AND trunc(ft.DATE_CREATED) <= :CREATED_TO ORDER BY ft.DATE_CREATED DESC">
       <SelectParameters>
           <asp:Parameter Name="LOCATION_ID" DbType="String" />
           <asp:Parameter Name="CREATED_FROM" DbType="Date" />
            <asp:Parameter Name="CREATED_TO" DbType="Date" />
       </SelectParameters>
    </asp:SqlDataSource>
    

    <asp:SqlDataSource runat="server" ID="SqlDataSource3" ConnectionString='<%$ ConnectionStrings:FEEDBACK_prod %>' ProviderName='<%$ ConnectionStrings:FEEDBACK_prod.ProviderName %>'
        SelectCommand="SELECT ft.ID, sf.SERVICE_NAME, lf.LOCATION_NAME, ft.LOCATION_ID, ft.WINDOW_NO, ft.OUTCOME, ft.RELIABILITY, ft.RESPONSIVENESS, 
    ft.COMMUNICATION, ft.COSTS, ft.ACCESS_FACILITIES,ft.INTEGRITY, ft.ASSURANCE,ft.COMMENTS, ft.OVERALL, ft.DATE_CREATED, 
    cd.CUSTOMER_NAME, cd.CUSTOMER_EMAIL, cd.CUSTOMER_CONTACTNO  FROM FEEDBACK_NEW ft JOIN FEEDBACK_CUSTOMER_DETAILS cd ON ft.ID = cd.ID 
    JOIN FEEDBACK_SERVICES sf ON ft.TRANS_TYPE=sf.SERVICE_ID JOIN FEEDBACK_LOCATION lf ON ft.LOCATION_ID = lf.LOCATION_ID 
        WHERE ft.LOCATION_ID = :LOCATION_ID AND trunc(ft.DATE_CREATED) >= :CREATED_FROM AND trunc(ft.DATE_CREATED) <= :CREATED_TO ORDER BY ft.DATE_CREATED DESC">
        <SelectParameters>
           <asp:Parameter Name="LOCATION_ID" DbType="String" />
           <asp:Parameter Name="CREATED_FROM" DbType="Date" />
            <asp:Parameter Name="CREATED_TO" DbType="Date" />
       </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="SqlDataSource4" ConnectionString='<%$ ConnectionStrings:FEEDBACK_prod %>' ProviderName='<%$ ConnectionStrings:FEEDBACK_prod.ProviderName %>'
        SelectCommand="SELECT ft.ID, sf.SERVICE_NAME, lf.LOCATION_NAME, ft.LOCATION_ID, ft.WINDOW_NO, ft.OUTCOME, ft.RELIABILITY, ft.RESPONSIVENESS, ft.COMMUNICATION, ft.COSTS, ft.ACCESS_FACILITIES, ft.INTEGRITY, ft.ASSURANCE,ft.COMMENTS, ft.OVERALL, ft.DATE_CREATED, 
    cd.CUSTOMER_NAME, cd.CUSTOMER_EMAIL, cd.CUSTOMER_CONTACTNO FROM FEEDBACK_NEW ft JOIN FEEDBACK_CUSTOMER_DETAILS cd ON ft.ID = cd.ID 
    JOIN FEEDBACK_SERVICES sf ON ft.TRANS_TYPE=sf.SERVICE_ID JOIN FEEDBACK_LOCATION lf ON ft.LOCATION_ID = lf.LOCATION_ID WHERE ft.LOCATION_ID = :LOCATION_ID AND trunc(ft.DATE_CREATED) >= :CREATED_FROM AND trunc(ft.DATE_CREATED) <= :CREATED_TO ORDER BY ft.DATE_CREATED DESC">
         <SelectParameters>
           <asp:Parameter Name="LOCATION_ID" DbType="String" />
           <asp:Parameter Name="CREATED_FROM" DbType="Date" />
            <asp:Parameter Name="CREATED_TO" DbType="Date" />
       </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="sqlLocation" runat="server" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:FEEDBACK_prod %>' ProviderName='<%$ ConnectionStrings:FEEDBACK_prod.ProviderName %>'
        SelectCommand='SELECT "LOCATION_NAME", "LOCATION_ID" FROM "FEEDBACK_LOCATION" ORDER BY "LOCATION_ID"'></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="SqlDataSource5" ConnectionString='<%$ ConnectionStrings:FEEDBACK_prod %>' ProviderName='<%$ ConnectionStrings:FEEDBACK_prod.ProviderName %>'
        SelectCommand="SELECT DISTINCT lf.LOCATION_ID, lf.LOCATION_NAME, lf.LOCATION_CODE  FROM FEEDBACK_LOCATION lf 
        WHERE lf.LOCATION_CODE IN ('5', '6', '80')"></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="SqlDataSource6" ConnectionString='<%$ ConnectionStrings:FEEDBACK_prod %>' ProviderName='<%$ ConnectionStrings:FEEDBACK_prod.ProviderName %>'
        SelectCommand="SELECT * FROM FEEDBACK_LOCATION WHERE LOCATION_CODE  IN ('2', '3', '4', '7', '8', '9', '10', '11', '12', '13', '14', '15')">
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="SqlDataSource7" ConnectionString='<%$ ConnectionStrings:FEEDBACK_prod %>' ProviderName='<%$ ConnectionStrings:FEEDBACK_prod.ProviderName %>'
        SelectCommand="SELECT * FROM FEEDBACK_LOCATION WHERE LOCATION_CODE  IN ('17', '18', '19', '20', '21', '22', '23', '24', '25', '26', '27',
 '28','29', '30', '31', '32', '33', '34', '35', '36', '37', '38', '39', '40', '41', '42', '43', '44', '45', '46', '47', '48', '49', '50', '51', '52',
 '53', '54', '55', '56', '57', '58', '59', '60', '61', '62', '63', '64', '65', '66', '67', '68', '69', '70', '71', '72', '73', '74', '75')">
 </asp:SqlDataSource>

     <asp:SqlDataSource runat="server" ID="SqlDataSource8" ConnectionString='<%$ ConnectionStrings:FEEDBACK_prod %>' ProviderName='<%$ ConnectionStrings:FEEDBACK_prod.ProviderName %>'
        SelectCommand="SELECT ft.ID, sf.SERVICE_NAME, lf.LOCATION_NAME,  ft.WINDOW_NO, ft.OUTCOME, ft.RELIABILITY, ft.RESPONSIVENESS, ft.COMMUNICATION, ft.COSTS, ft.ACCESS_FACILITIES,ft.INTEGRITY, ft.ASSURANCE,ft.COMMENTS, ft.OVERALL, ft.DATE_CREATED, cd.CUSTOMER_NAME, cd.CUSTOMER_EMAIL, cd.CUSTOMER_CONTACTNO  FROM FEEDBACK_NEW ft JOIN FEEDBACK_CUSTOMER_DETAILS cd ON ft.ID = cd.ID JOIN FEEDBACK_SERVICES sf ON ft.TRANS_TYPE=sf.SERVICE_ID JOIN FEEDBACK_LOCATION lf ON ft.LOCATION_ID = lf.LOCATION_ID ORDER BY ft.DATE_CREATED DESC"></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="SqlDataSource100" ConnectionString='<%$ ConnectionStrings:FEEDBACK_prod %>' ProviderName='<%$ ConnectionStrings:FEEDBACK_prod.ProviderName %>'
        SelectCommand="SELECT ft.ID, sf.SERVICE_NAME, lf.LOCATION_NAME, ft.LOCATION_ID, ft.WINDOW_NO, ft.OUTCOME, ft.RELIABILITY, ft.RESPONSIVENESS, ft.COMMUNICATION, ft.COSTS, ft.ACCESS_FACILITIES, ft.INTEGRITY, ft.ASSURANCE,ft.COMMENTS, ft.OVERALL, ft.DATE_CREATED, 
    cd.CUSTOMER_NAME, cd.CUSTOMER_EMAIL, cd.CUSTOMER_CONTACTNO FROM FEEDBACK_NEW ft JOIN FEEDBACK_CUSTOMER_DETAILS cd ON ft.ID = cd.ID 
    JOIN FEEDBACK_SERVICES sf ON ft.TRANS_TYPE=sf.SERVICE_ID JOIN FEEDBACK_LOCATION lf ON ft.LOCATION_ID = lf.LOCATION_ID 
    WHERE lf.LOCATION_NAME = 'MAIN' AND ft.DATE_CREATED >= :CREATED_FROM AND ft.DATE_CREATED <= :CREATED_TO ORDER BY ft.DATE_CREATED DESC">
        <SelectParameters>
            <asp:Parameter Name="CREATED_FROM" DbType="Date" />
            <asp:Parameter Name="CREATED_TO" DbType="Date" />
        </SelectParameters>
    </asp:SqlDataSource>
    
     <asp:SqlDataSource runat="server" ID="SqlDataSource500" ConnectionString='<%$ ConnectionStrings:FEEDBACK_prod %>' ProviderName='<%$ ConnectionStrings:FEEDBACK_prod.ProviderName %>'
        SelectCommand="SELECT DISTINCT lf.LOCATION_NAME, lf.LOCATION_ID FROM FEEDBACK_LOCATION lf WHERE lf.LOCATION_CODE IN ('5', '6', '80')">

     </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="SqlDataSource600" ConnectionString='<%$ ConnectionStrings:FEEDBACK_prod %>' ProviderName='<%$ ConnectionStrings:FEEDBACK_prod.ProviderName %>'
        SelectCommand="SELECT * FROM FEEDBACK_LOCATION WHERE LOCATION_CODE  IN ('2', '3', '4', '7', '8', '9', '10', '11', '12', '13', '14', '15')">
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="SqlDataSource700" ConnectionString='<%$ ConnectionStrings:FEEDBACK_prod %>' ProviderName='<%$ ConnectionStrings:FEEDBACK_prod.ProviderName %>'
        SelectCommand="SELECT * FROM FEEDBACK_LOCATION WHERE LOCATION_CODE  IN ('17', '18', '19', '20', '21', '22', '23', '24', '25', '26', '27',
 '28','29', '30', '31', '32', '33', '34', '35', '36', '37', '38', '39', '40', '41', '42', '43', '44', '45', '46', '47', '48', '49', '50', '51', '52',
 '53', '54', '55', '56', '57', '58', '59', '60', '61', '62', '63', '64', '65', '66', '67', '68', '69', '70', '71', '72', '73', '74', '75')">
    </asp:SqlDataSource>
</asp:Content>
