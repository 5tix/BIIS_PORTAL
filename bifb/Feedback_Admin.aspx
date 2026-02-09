<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="Feedback_Admin.aspx.cs" Inherits="BIIS_PORTAL.bifb.Feedback_Admin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

    <script type="text/javascript">

        function OnToolbarItemClick(s, e) {
            if (IsExportToolbarCommand(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }
        }
        function IsExportToolbarCommand(command) {
            return command == "ExportToPDF" || command == "ExportToXLSX" || command == "ExportToXLS";
        }

        function refreshGrdvws(s, e) {
            if (typeof grdvwFeedback !== "undefined" && ASPxClientUtils.IsExists(grdvwFeedback)) {
                if (!grdvwFeedback.InCallback()) {
                    grdvwFeedback.Refresh();
                }
            }
            //if (typeof grdvwDetailed !== "undefined" && ASPxClientUtils.IsExists(grdvwDetailed)) {
            //    if (!grdvwDetailed.InCallback()) {
            //        grdvwDetailed.Refresh();
            //    }
            //}

        }
         function btncallback() {
            callbackchangedate.PerformCallback();
            grdvwDetailed.Refresh();
        }
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
     <dx:ASPxCallback runat="server" ID="callbackchangedate" ClientInstanceName="callbackchangedate"></dx:ASPxCallback>

    <div class="row">
        <div class="col s12 m12 l12">

            <dx:ASPxPageControl ID="pgctrlFeedback" runat="server" Width="100%" EnableCallBacks="true" ActiveTabIndex="0">
                <ClientSideEvents TabClick="refreshGrdvws" />
                <TabStyle HorizontalAlign="Right"></TabStyle>
                <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                <SettingsLoadingPanel ImagePosition="Top" />
                <LoadingPanelStyle BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanelStyle>
                 <TabPages>
                    <dx:TabPage Text="Comments Tab">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:ASPxGridView ID="grdvwFeedback" ClientInstanceName="grdvwFeedback" runat="server" AutoGenerateColumns="false" DataSourceID="feedbackDataSource" Width="100%" KeyFieldName="ID">
                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                    <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" />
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
                                        <dx:GridViewDataTextColumn FieldName="SPEED" Caption="SPEED"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="QUEUE" Caption="QUEUE"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="COURTESY" Caption="COURTESY"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="FACILITIES" Caption="FACILITIES"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="PROCESS" Caption="PROCESS"></dx:GridViewDataTextColumn>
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
                    <dx:TabPage Text="Filtered Tab">
                        <ContentCollection>
                            <dx:ContentControl>
                                <div class="row">
                                    <div class="col l3 m6 s12">
                                        <dx:ASPxComboBox runat="server" ID="cmbxLocation" Width="100%" Caption="Location" DataSourceID="sqlLocation" ValueField="LOCATION_ID" TextField="LOCATION_NAME" EnableCallbackMode="true" AllowMouseWheel="false" TextFormatString="{0}" ClientInstanceName="cmbxLocation">
                                            <CaptionSettings Position="Top" />
                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                            <%--<ClientSideEvents SelectedIndexChanged="refreshGrdvws" />--%>
                                            <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                            <SettingsLoadingPanel ImagePosition="Top" />
                                        </dx:ASPxComboBox>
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
                                        <dx:ASPxButton Height="57px" runat="server" ID="buttonmain" ClientInstanceName="buttonmain" Text="&#xf058;" AutoPostBack="false" Font-Size="X-Large">
                                            <ClientSideEvents Click="btncallback" />
                                        </dx:ASPxButton>
                                    </div>
                                </div>

                                <div class="col s12 row">
                                    <dx:ASPxGridView ID="grdvwDetailed" runat="server" AutoGenerateColumns="False" DataSourceID="sqldatasrcDetailed" ClientInstanceName="grdvwDetailed" KeyFieldName="LOCATION_ID" OnToolbarItemClick="grdvwDetailed_ToolbarItemClick">
                                        <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" />
                                        <Toolbars>
                                            <dx:GridViewToolbar ItemAlign="Left">
                                                <Items>
                                                    <dx:GridViewToolbarItem Command="ExportToXLS" />
                                                    <dx:GridViewToolbarItem Command="ExportToXLSX" />
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                        <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG"/>
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" VisibleIndex="0" Caption="SERVICE NAME"></dx:GridViewDataTextColumn>
                                            <dx:GridViewBandColumn Caption="SPEED" HeaderStyle-HorizontalAlign="Center">
                                                <Columns>
                                                    <dx:GridViewDataTextColumn FieldName="SPD_S" VisibleIndex="1" Caption="SATISFIED" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="SPD_D" VisibleIndex="2" Caption="DISSATISFIED" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                </Columns>
                                            </dx:GridViewBandColumn>
                                            <dx:GridViewBandColumn Caption="QUEUE" HeaderStyle-HorizontalAlign="Center">
                                                <Columns>
                                                    <dx:GridViewDataTextColumn FieldName="QUE_S" VisibleIndex="3" Caption="SATISFIED" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="QUE_D" VisibleIndex="4" Caption="DISSATISFIED" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                </Columns>
                                            </dx:GridViewBandColumn>
                                            <dx:GridViewBandColumn Caption="COURTESY" HeaderStyle-HorizontalAlign="Center">
                                                <Columns>
                                                    <dx:GridViewDataTextColumn FieldName="COR_S" VisibleIndex="5" Caption="SATISFIED" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="COR_D" VisibleIndex="6" Caption="DISSATISFIED" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                </Columns>
                                            </dx:GridViewBandColumn>
                                            <dx:GridViewBandColumn Caption="PROCESS" HeaderStyle-HorizontalAlign="Center">
                                                <Columns>
                                                    <dx:GridViewDataTextColumn FieldName="PRO_S" VisibleIndex="7" Caption="SATISFIED" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="PRO_D" VisibleIndex="8" Caption="DISSATISFIED" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                </Columns>
                                            </dx:GridViewBandColumn>
                                            <dx:GridViewBandColumn Caption="FACILITIES" HeaderStyle-HorizontalAlign="Center">
                                                <Columns>
                                                    <dx:GridViewDataTextColumn FieldName="FAC_S" VisibleIndex="9" Caption="SATISFIED" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="FAC_D" VisibleIndex="10" Caption="DISSATISFIED" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                </Columns>
                                            </dx:GridViewBandColumn>
                                            <dx:GridViewBandColumn Caption="OVERALL" HeaderStyle-HorizontalAlign="Center">
                                                <Columns>
                                                    <dx:GridViewDataTextColumn FieldName="OVE_B" VisibleIndex="9" Caption="BAD" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="OVE_G" VisibleIndex="10" Caption="GOOD" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="OVE_E" VisibleIndex="10" Caption="EXCELLENT" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                                </Columns>
                                            </dx:GridViewBandColumn>
                                        </Columns>
                                    </dx:ASPxGridView>
                                    <asp:SqlDataSource runat="server" ID="sqldatasrcDetailed" ConnectionString='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient.ProviderName %>' 
                                        SelectCommand="SELECT b.SERVICE_NAME, SUM((CASE WHEN (SPEED)='SATISFIED' THEN 1 ELSE 0 END))AS SPD_S, SUM((CASE WHEN (SPEED)='DISSATISFIED' THEN 1 ELSE 0 END))AS SPD_D,SUM((CASE WHEN (QUEUE)='SATISFIED' THEN 1 ELSE 0 END))AS QUE_S, SUM((CASE WHEN (QUEUE)='DISSATISFIED' THEN 1 ELSE 0 END))AS QUE_D,SUM((CASE WHEN (COURTESY)='SATISFIED' THEN 1 ELSE 0 END))AS COR_S, SUM((CASE WHEN (COURTESY)='DISSATISFIED' THEN 1 ELSE 0 END))AS COR_D,SUM((CASE WHEN (PROCESS)='SATISFIED' THEN 1 ELSE 0 END))AS PRO_S, SUM((CASE WHEN (PROCESS)='DISSATISFIED' THEN 1 ELSE 0 END))AS PRO_D, SUM((CASE WHEN (FACILITIES)='SATISFIED' THEN 1 ELSE 0 END))AS FAC_S, SUM((CASE WHEN (FACILITIES)='DISSATISFIED' THEN 1 ELSE 0 END))AS FAC_D, SUM((CASE WHEN (OVERALL)='BAD' THEN 1 ELSE 0 END))AS OVE_B, SUM((CASE WHEN (OVERALL)='GOOD' THEN 1 ELSE 0 END))AS OVE_G, SUM((CASE WHEN (OVERALL)='EXCELLENT' THEN 1 ELSE 0 END))AS OVE_E FROM FEEDBACK a INNER JOIN FEEDBACK_SERVICES b ON a.TRANS_TYPE = b.SERVICE_ID WHERE a.LOCATION_ID = :LOCATION_ID AND TRUNC(a.DATE_CREATED) BETWEEN TRUNC(:DATE_CREATED) AND TRUNC(:DATE_CREATED2) GROUP BY b.SERVICE_NAME">
                                        <SelectParameters>
                                            <asp:ControlParameter ControlID="cmbxLocation" PropertyName="Value" Name="LOCATION_ID" Type="String"></asp:ControlParameter>
                                             <asp:ControlParameter ControlID="dateeditmain" Name="DATE_CREATED" Type="DateTime"></asp:ControlParameter>
                                             <asp:ControlParameter ControlID="dateeditmain2" Name="DATE_CREATED2" Type="DateTime"></asp:ControlParameter>
                                        </SelectParameters>
                                    </asp:SqlDataSource>
                                </div>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                </TabPages>

            </dx:ASPxPageControl>
            
            <asp:SqlDataSource runat="server" ID="feedbackDataSource" ConnectionString='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient.ProviderName %>' 
                SelectCommand='SELECT ft.ID, sf.SERVICE_NAME, lf.LOCATION_NAME, ft.WINDOW_NO, ft.SPEED, ft.QUEUE, ft.COURTESY, ft.COURTESY, ft.FACILITIES, ft.PROCESS, ft.COMMENTS, ft.OVERALL, ft.DATE_CREATED, cd.CUSTOMER_NAME, cd.CUSTOMER_EMAIL, cd.CUSTOMER_CONTACTNO FROM FEEDBACK ft JOIN FEEDBACK_CUSTOMER_DETAILS cd ON ft.ID = cd.ID JOIN FEEDBACK_SERVICES sf ON ft.TRANS_TYPE=sf.SERVICE_ID JOIN FEEDBACK_LOCATION lf ON ft.LOCATION_ID = lf.LOCATION_ID ORDER BY ft.DATE_CREATED DESC'>
            </asp:SqlDataSource>

            <dx:ASPxGridViewExporter ID="xportr" ExportEmptyDetailGrid="false" Landscape="true" ExportSelectedRowsOnly="false" runat="server"  GridViewID="grdvwDetailed"></dx:ASPxGridViewExporter>

            <asp:SqlDataSource ID="sqlLocation" runat="server" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient.ProviderName %>'
                SelectCommand='SELECT "LOCATION_NAME", "LOCATION_ID" FROM "FEEDBACK_LOCATION" ORDER BY "LOCATION_ID"'></asp:SqlDataSource>
        </div>
    </div>
</asp:Content>
