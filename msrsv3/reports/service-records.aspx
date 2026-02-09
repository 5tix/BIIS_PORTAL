<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="service-records.aspx.cs" Inherits="BIIS_PORTAL.msrsv3.service_records" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function openprint(s, e) {
            cbpshowprint.PerformCallback();
            gvmain.Refresh();
            gvsub1.Refresh();
            gvsub2.Refresh();
        }
        function myDetails(s, e) {
            s.GetRowValues(e.visibleIndex, 'ID;REQ_THRU;DATETIME_ENCODED;CLUSTER_NAME;REQ_BY_NAME;ENCODED_BY;CONCERN;PERSONNEL;DETAILS;DATETIME_SERVICED', OnGetRowValues);
        }

        function OnGetRowValues(values) {
            var val0 = "../msrsv2/print-form.aspx?";
            var val1 = "val1=" + values[0]; //request id
            var val2 = "&val2=" + values[1]; //requested through
            var val3 = "&val3=" + values[2]; //datetime requested
            var val4 = "&val4=" + values[3]; //requester office
            var val5 = "&val5=" + values[4]; //requester name
            var val6 = "&val6=" + values[5]; //encoder name
            var val7 = "&val7=" + values[6] //problem type
            var val8 = "&val8=" + values[7]; //personnel assigned
            var val9 = "&val9=" + values[8]; //problem details
            var val10 = "&val10=" + values[9]; //datetime assigned
            smain.GetPaneByName('spmain').SetContentUrl(val0.concat(val1, val2, val3, val4, val5, val6, val7, val8, val9, val10));
            ppcprintform.Show();
        }
        function reportcallback() {
            cbpopenwindow.PerformCallback();
        }
        function OpenReportsWindow(values) {

           window.open("service-reports.aspx?c=" + "1" + "&s=b", "_blank")
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <%--callbacks--%>
    <dx:ASPxCallback runat="server" ID="cbpshowprint" ClientInstanceName="cbpshowprint"></dx:ASPxCallback>
    <dx:ASPxCallback runat="server" ID="cbpopenwindow" ClientInstanceName="cbpopenwindow" OnCallback="cbpopenwindow_Callback">
        <ClientSideEvents CallbackComplete="OpenReportsWindow" />
    </dx:ASPxCallback>
    <%--head filter--%>
    <div class="container">
        <div class="row col s12">
            <div class="col s5">
                <dx:ASPxComboBox Caption="UNIT NAME" Width="100%" runat="server" ID="cmboffloc" ClientInstanceName="cmboffloc" AllowNull="false" DataSourceID="sqlunits" TextField="NAME" ValueField="ID">
                    <CaptionStyle Font-Size="Medium" Font-Bold="true"></CaptionStyle>
                    <CaptionSettings Position="Top" />
                </dx:ASPxComboBox>
            </div>
            <div class="col s2">
                <dx:ASPxDateEdit Caption="START DATE" Width="100%" runat="server" ID="destart" ClientInstanceName="deend" AllowNull="false">
                    <CaptionStyle Font-Size="Medium" Font-Bold="true"></CaptionStyle>
                    <CaptionSettings Position="Top" />
                </dx:ASPxDateEdit>
            </div>
            <div class="col s2">
                <dx:ASPxDateEdit Caption="END DATE" Width="100%" runat="server" ID="deend" ClientInstanceName="deend" AllowNull="false">
                    <CaptionStyle Font-Size="Medium" Font-Bold="true"></CaptionStyle>
                    <CaptionSettings Position="Top" />
                    <DateRangeSettings StartDateEditID="destart" />
                </dx:ASPxDateEdit>
            </div>
            <div class="col s1" style="padding-top: 39px">
                <dx:ASPxButton runat="server" AutoPostBack="false" Text="&#xf00c;" Width="100%" Font-Size="Large" Height="58px">
                    <ClientSideEvents Click="openprint" />
                </dx:ASPxButton>
            </div>
            <div class="col s1" style="padding-top: 39px">
            </div>
            <div class="col s1" style="padding-top: 39px">
                <dx:ASPxButton runat="server" AutoPostBack="false" Text="&#xf200;" Width="100%" Font-Size="Large" Height="58px" BackColor="#0095ff">
                    <ClientSideEvents Click='reportcallback' />
                </dx:ASPxButton>
            </div>
        </div>
    </div>
    <%--gridviews of counts--%>
    <div class="container">
        <div class="row col s12">
            <div class="col s12">
                <dx:ASPxLabel runat="server" Text="Counts of Completed Tickets" Font-Bold="true" Font-Size="XX-Large" ForeColor="#008b6b"></dx:ASPxLabel>
            </div>
            <hr />
            <div class="col s6">
                <dx:ASPxGridView Width="100%" runat="server" ID="gvsub1" ClientInstanceName="gvsub1" DataSourceID="sqlsub1">
                    <%--<Paddings Padding="19" />--%>
                    <SettingsLoadingPanel Mode="ShowOnStatusBar" />
                    <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AllowEllipsisInText="true" />
                    <SettingsPager Position="Top" AlwaysShowPager="true" Mode="ShowPager" PageSize="10" ShowEmptyDataRows="true">
                    </SettingsPager>
                    <SettingsPopup>
                        <HeaderFilter Height="350" Width="250" />
                    </SettingsPopup>
                    <SettingsSearchPanel CustomEditorID="bemain" />
                    <SettingsText SearchPanelEditorNullText="&#xf002; Search Name" />
                    <Styles>
                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                    </Styles>
                    <Columns>
                        <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="NAME"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="TOTAL" Caption="COUNT"></dx:GridViewDataTextColumn>
                    </Columns>
                </dx:ASPxGridView>
            </div>
            <div class="col s6">
                <dx:ASPxGridView Width="100%" runat="server" ID="gvsub2" ClientInstanceName="gvsub2" DataSourceID="sqlsub2">
                    <%--<Paddings Padding="19" />--%>
                    <SettingsLoadingPanel Mode="ShowOnStatusBar" />
                    <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AllowEllipsisInText="true" />
                    <SettingsPager Position="Top" AlwaysShowPager="true" Mode="ShowPager" PageSize="10" ShowEmptyDataRows="true">
                    </SettingsPager>
                    <SettingsPopup>
                        <HeaderFilter Height="350" Width="250" />
                    </SettingsPopup>
                    <SettingsSearchPanel CustomEditorID="bemain" />
                    <SettingsText SearchPanelEditorNullText="&#xf002; Search Name" />
                    <Styles>
                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                    </Styles>
                    <Columns>
                        <dx:GridViewDataTextColumn FieldName="ISSUE" Caption="ISSUE"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="CONCERN" Caption="CONCERN"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="TOTAL" Caption="COUNT"></dx:GridViewDataTextColumn>
                    </Columns>
                </dx:ASPxGridView>
            </div>
        </div>
    </div>
    <%--gridview of lists--%>
    <div class="container">
        <div class="row col s12">
            <div class="col s12">
                <dx:ASPxLabel runat="server" Text="List of Closed Tickets" Font-Bold="true" Font-Size="XX-Large" ForeColor="#008b6b"></dx:ASPxLabel>
            </div>
            <hr />
            <dx:ASPxGridView Width="100%" runat="server" ID="gvmain" ClientInstanceName="gvmain" DataSourceID="sqlmain" KeyFieldName="ID">
                <ClientSideEvents CustomButtonClick="myDetails" />
                <%--<Paddings Padding="19" />--%>
                <SettingsLoadingPanel Mode="ShowOnStatusBar" />
                <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AllowEllipsisInText="true" />
                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <SettingsPopup>
                    <HeaderFilter Height="350" Width="250" />
                </SettingsPopup>
                <SettingsSearchPanel CustomEditorID="bemain" />
                <SettingsText SearchPanelEditorNullText="&#xf002; Search Name" />
                <Styles>
                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                </Styles>
				<Toolbars>
                    <dx:GridViewToolbar ItemAlign="Left">
                       <Items>
                            <dx:GridViewToolbarItem BeginGroup="true">
                            <Template>
                                <dx:ASPxButtonEdit runat="server" ID="tbToolbarSearch1" ClientInstanceName="tbToolbarSearch1" NullText="Search" Height="100%" Width="400px">
                                                        <Buttons>
                                                            <dx:SpinButtonExtended Image-IconID="find_find_16x16gray" />
                                                        </Buttons>
                                                    </dx:ASPxButtonEdit>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem Name="ExportToXLS" BeginGroup="true" Command="ExportToXls" />
                                            <dx:GridViewToolbarItem Name="ExportToXLSX" Command="ExportToXlsx" />
						</Items>
                    </dx:GridViewToolbar>
                </Toolbars>
				<SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                <Columns>
                    <dx:GridViewCommandColumn VisibleIndex="0" Width="5%" Caption="PRINT">
                        <CustomButtons>
                            <dx:GridViewCommandColumnCustomButton ID="opendetails" Text="&#xf02f;">
                                <Styles>
                                    <Style ForeColor="Black" Font-Size="20px" Font-Names="FontAwesome"></Style>
                                </Styles>
                            </dx:GridViewCommandColumnCustomButton>
                        </CustomButtons>
                    </dx:GridViewCommandColumn>
                    <dx:GridViewDataTextColumn FieldName="ID" Caption="ID"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="CLUSTER_NAME" Caption="OFFICE"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="REQ_BY_NAME" Caption="REQUESTED BY"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="ENCODED_BY" Caption="ENCODED BY"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="CONCERN" Caption="ISSUE/CONCERN"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="PERSONNEL" Caption="PERSONNEL ASSIGNED"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DETAILS" Caption="DETAILS"></dx:GridViewDataTextColumn>
					<dx:GridViewDataTextColumn FieldName="WORKMANSHIP" Caption="WORKMANSHIP"></dx:GridViewDataTextColumn>
					<dx:GridViewDataTextColumn FieldName="CLEANLINESS" Caption="CLEANLINESS"></dx:GridViewDataTextColumn>
					<dx:GridViewDataTextColumn FieldName="RESPONSE_TIME" Caption="RESPONSE TIME"></dx:GridViewDataTextColumn>
					<dx:GridViewDataTextColumn FieldName="COURTESY" Caption="COURTESY"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DATETIME_ENCODED" Caption="DATE ENCODED"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DATETIME_CLOSED" Caption="DATE CLOSED"></dx:GridViewDataTextColumn>
					
                    <dx:GridViewDataTextColumn FieldName="STATUS" Visible="false" Caption="STATUS"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="REQ_THRU" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DATETIME_SERVICED" Visible="false"></dx:GridViewDataTextColumn>
                </Columns>
            </dx:ASPxGridView>
        </div>
    </div>
    <%--print--%>
    <dx:ASPxPopupControl runat="server" ID="ppcprintform" ClientInstanceName="ppcprintform" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowOnPageLoad="false" HeaderText="Print Service Request Form" Width="965px" Height="850px">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxSplitter ID="smain" ClientInstanceName="smain" runat="server" Height="100%">
                    <Panes>
                        <dx:SplitterPane Name="spmain" ContentUrl="../msrsv2/print-form.aspx?">
                        </dx:SplitterPane>
                    </Panes>
                </dx:ASPxSplitter>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <%--datasource--%>
    <%--main--%>
    <asp:SqlDataSource ID="sqlmain" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT A.ID, B.CLUSTER_NAME, A.REQ_BY_NAME, C.FULLNAME AS ENCODED_BY, D.NAME || ' - ' || E.NAME AS CONCERN, F.FULLNAME AS PERSONNEL, A.DETAILS, G.NAME AS STATUS, A.DATETIME_ENCODED, H.NAME AS REQ_THRU, A.DATETIME_SERVICED, (CASE WHEN A.DATETIME_CLOSED_REQ IS NULL THEN A.DATETIME_CLOSED ELSE A.DATETIME_CLOSED_REQ END) AS DATETIME_CLOSED, A.WORKMANSHIP, A.CLEANLINESS, A.RESPONSE_TIME, A.COURTESY FROM N_REQUEST_MAIN A INNER JOIN BI_ASIS.DIVISION_CLUSTER B ON A.REQ_BY_OFFICE_ID = B.ID INNER JOIN BI_ASIS.EMP_INFO C ON A.ENCODED_BY_ID = C.USER_ID INNER JOIN N_LKP_CONCERN_MAIN D ON A.ISSUE_ID = D.ID INNER JOIN N_LKP_CONCERN_SUB E ON A.CONCERN_ID = E.ID LEFT OUTER JOIN (SELECT USER_ID, FULLNAME FROM BI_ASIS.EMP_INFO UNION SELECT EMP_ID AS USER_ID, TO_CHAR(EMP_FULLNAME) AS FULLNAME FROM UNIT_EMP_LIST) F ON A.EMP_ID = F.USER_ID INNER JOIN N_LKP_STATUS G ON A.STATUS = G.ID INNER JOIN N_LKP_CONTACT_METHOD H ON A.REQ_THRU_ID = H.ID WHERE A.UNIT_ID = :UNIT_ID AND A.STATUS > 1 AND TRUNC(A.DATETIME_ENCODED) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2)">
        <SelectParameters>
            <asp:Parameter Name="UNIT_ID" Type="String" />
            <asp:Parameter Name="DATE1" Type="DateTime" />
            <asp:Parameter Name="DATE2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="sqlsub1" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT B.FULLNAME, COUNT(0) AS TOTAL FROM N_REQUEST_MAIN A INNER JOIN (SELECT USER_ID, FULLNAME FROM BI_ASIS.EMP_INFO UNION SELECT EMP_ID AS USER_ID, TO_CHAR(EMP_FULLNAME) AS FULLNAME FROM UNIT_EMP_LIST) B ON A.EMP_ID = B.USER_ID WHERE A.UNIT_ID = :UNIT_ID AND A.STATUS > 1 AND TRUNC(A.DATETIME_ENCODED) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) GROUP BY B.FULLNAME">
        <SelectParameters>
            <asp:Parameter Name="UNIT_ID" Type="String" />
            <asp:Parameter Name="DATE1" Type="DateTime" />
            <asp:Parameter Name="DATE2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="sqlsub2" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT B.NAME AS ISSUE, C.NAME AS CONCERN, COUNT(0) AS TOTAL FROM N_REQUEST_MAIN A INNER JOIN N_LKP_CONCERN_MAIN B ON A.ISSUE_ID = B.ID INNER JOIN N_LKP_CONCERN_SUB C ON A.CONCERN_ID = C.ID WHERE A.UNIT_ID = :UNIT_ID AND A.STATUS > 1 AND TRUNC(A.DATETIME_ENCODED) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) GROUP BY B.NAME, C.NAME">
        <SelectParameters>
            <asp:Parameter Name="UNIT_ID" Type="String" />
            <asp:Parameter Name="DATE1" Type="DateTime" />
            <asp:Parameter Name="DATE2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>
    <%--combobox--%>
    <asp:SqlDataSource ID="sqlunits" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT ID, NAME FROM N_LKP_UNITS WHERE IS_USED = 1 ORDER BY NAME ASC'></asp:SqlDataSource>
</asp:Content>
