<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-applicants.aspx.cs" Inherits="BIIS_PORTAL.oja.manage_applicants" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function OnToolbarItemClick(s, e) {
            if (IsExportToolbarCommand(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }
            else if (e.item.name == "GenPDS") {
                cbPDS.PerformCallback();
            }
        }
        function IsExportToolbarCommand(command) {
            return command == "ExportToPDF" || command == "ExportToXLSX" || command == "ExportToXLS";
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col l3 m4 s6">
            <dx:ASPxDateEdit runat="server" Caption="From" ID="dateFrom" UseMaskBehavior="true" AllowMouseWheel="false" ClientInstanceName="dateFrom" Width="100%" DisplayFormatString="MMMM dd, yyyy" EditFormatString="dd/MM/yyyy">
                <ClientSideEvents DateChanged="function(s,e) { gridviewApplicants.Refresh(); }" />
                <CaptionSettings HorizontalAlign="Right" VerticalAlign="Middle" />
                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
            </dx:ASPxDateEdit>
        </div>
        <div class="col l3 m4 s6">
           
            <dx:ASPxDateEdit runat="server" ID="dateTo" Caption="To" UseMaskBehavior="true" AllowMouseWheel="false" ClientInstanceName="dateTo" Width="100%" DisplayFormatString="MMMM dd, yyyy" EditFormatString="dd/MM/yyyy">
                <ClientSideEvents DateChanged="function(s,e) { gridviewApplicants.Refresh(); }" />
                <DateRangeSettings StartDateEditID="dateFrom" />
                <CaptionSettings HorizontalAlign="Right" VerticalAlign="Middle" />
                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
            </dx:ASPxDateEdit>
        </div>
    </div>
    <div class="row">
        <div class="col s12">
            <dx:ASPxGridView ID="gridviewApplicants" ClientInstanceName="gridviewApplicants" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcApplicants" KeyFieldName="APPLIC_ID" OnRowUpdating="gridviewApplicants_RowUpdating">                
                <ClientSideEvents CustomButtonClick="function(s,e) { gridviewApplicants_CustomButtonClick(s,e); }" ToolbarItemClick="function(s,e) { OnToolbarItemClick(s,e); }"  />
                <Images>
                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>                
                <SettingsLoadingPanel ImagePosition="Top" />
                <Settings ShowHeaderFilterButton="true" ColumnMinWidth="90" />
                <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                <SettingsBehavior ColumnResizeMode="Disabled" AutoExpandAllGroups="true" AllowDragDrop="false" ConfirmDelete="true" EnableRowHotTrack="true" />
                <SettingsCommandButton>                    
                    <CancelButton Text=" Cancel">
                        <Styles>
                            <Style CssClass="fa fa-times orange-text pull-right" DisabledStyle-ForeColor="#BBBBBB"></Style>
                        </Styles>
                    </CancelButton>
                    <UpdateButton Text=" Save Changes">
                        <Styles>
                            <Style CssClass="fa fa-save pull-right"></Style>
                        </Styles>
                    </UpdateButton>
                </SettingsCommandButton>
                <SettingsDetail ShowDetailRow="True" ExportMode="All" AllowOnlyOneMasterRowExpanded="true" />
                <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="Default" ExportSelectedRowsOnly="true" FileName="OJAS_APPLICANTS" />
                <%--<SettingsEditing Mode="Batch">
                    <BatchEditSettings EditMode="Cell" StartEditAction="Click" />
                </SettingsEditing>--%>
                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="200">                    
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <SettingsPopup>
                    <HeaderFilter Height="350" Width="250" />
                </SettingsPopup>
                <SettingsSearchPanel CustomEditorID="txtSearch"  Delay="99999"  />
                <SettingsText EmptyDataRow="No applicants for the selected date range." />
                <Styles>
                    <EmptyDataRow Font-Size="X-Large"></EmptyDataRow>
                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                    <LoadingPanel BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanel>
                    <BatchEditModifiedCell CssClass="black-text" Font-Bold="true"></BatchEditModifiedCell>
                </Styles>
                <Toolbars>
                    <dx:GridViewToolbar   Visible="true">
                        <Items>
                            <dx:GridViewToolbarItem BeginGroup="true">
                                <Template>
                                    <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..." Width="300px"></dx:ASPxButtonEdit>
                                </Template>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Command="ExportToXlsx" BeginGroup="true" Text="XLSX" ToolTip="Export data of selected applicants to XLSX" />
                            <dx:GridViewToolbarItem Name="GenPDS" Text="PDS" BeginGroup="true" ToolTip="Generate PDS of selected applicants"></dx:GridViewToolbarItem>
                            <%--<dx:GridViewToolbarItem Name="GenDets" Text="&#xf2bc; Details" BeginGroup="true" ToolTip="View detailed information of selected applicants"></dx:GridViewToolbarItem>--%>
                            <%--<dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true" ToolTip="Create a list of selected applicants in a specific file format">
                                <Items>
                                    <dx:GridViewToolbarItem Name="ExportToPDF" Text="&#xf1c1; PDF" DisplayMode="Text" />
                                    <dx:GridViewToolbarItem Name="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                    <dx:GridViewToolbarItem Name="ExportToXLS" Text="&#xf1c3; XLS" />
                                </Items>
                            </dx:GridViewToolbarItem>--%>
                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <Columns>
                    <dx:GridViewCommandColumn CellStyle-Paddings-Padding="0" SelectAllCheckboxMode="AllPages" ShowSelectCheckbox="True"></dx:GridViewCommandColumn>
                    <dx:GridViewBandColumn Caption="Application">
                        <HeaderStyle HorizontalAlign="Center" />
                        <Columns>
                            <dx:GridViewDataDateColumn FieldName="APPLIC_DATE" Caption="Date" AdaptivePriority="0">
                                <Settings AllowHeaderFilter="False" />
                                <EditFormSettings Visible="False" />
                                <PropertiesDateEdit DisplayFormatString="dd MMM yyyy"></PropertiesDateEdit>
                            </dx:GridViewDataDateColumn>
                            <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="No." AdaptivePriority="1">
                                <Settings AllowHeaderFilter="False" />
                                <EditFormSettings Visible="False" />
                            </dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="JOB_GROUP_NAME" Caption="Group" AdaptivePriority="4">
                                <SettingsHeaderFilter Mode="CheckedList" />
                                <EditFormSettings Visible="False" />
                            </dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="APPLIC_TYPE" Caption="Type">
                                <SettingsHeaderFilter Mode="CheckedList" />
                                <EditFormSettings Visible="False" />
                            </dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="APPLIC_EXAM_LOC" Caption="Exam. Loc." AdaptivePriority="5">
                                <SettingsHeaderFilter Mode="CheckedList" />
                                <EditFormSettings Visible="False" />
                            </dx:GridViewDataTextColumn>                            
                            <dx:GridViewDataTextColumn FieldName="JOB_ITEM_NAME" Caption="Position Applied" >
                                <SettingsHeaderFilter Mode="CheckedList" />
                                <EditFormSettings Visible="False" />
                            </dx:GridViewDataTextColumn>
                            <%--<dx:GridViewDataDateColumn FieldName="DATE_START" Caption="Date Start" Visible="false">
                                <Settings AllowHeaderFilter="False" />
                            </dx:GridViewDataDateColumn>
                            <dx:GridViewDataDateColumn FieldName="DATE_END" Caption="Date End" Visible="false">
                                <Settings AllowHeaderFilter="False" />
                            </dx:GridViewDataDateColumn>--%>
                        </Columns>
                    </dx:GridViewBandColumn>
                    <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewBandColumn Caption="Applicant">
                        <HeaderStyle HorizontalAlign="Center" />
                        <Columns>
                            <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Full Name" AdaptivePriority="2">
                                <Settings AllowHeaderFilter="False" />
                                <EditFormSettings Visible="False" />
                            </dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="EMAIL" Caption="E-mail Addr." AdaptivePriority="6">
                                <EditFormSettings Visible="False" />
                                <Settings AllowHeaderFilter="False" />
                            </dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="MOBILE_NO" Caption="Contact #" AdaptivePriority="3">
                                <EditFormSettings Visible="False" />
                                <Settings AllowHeaderFilter="False" />
                            </dx:GridViewDataTextColumn>
                        </Columns>
                    </dx:GridViewBandColumn>
<%--                    <dx:GridViewBandColumn Caption="Education">
                        <Columns>
                            <dx:GridViewDataTextColumn FieldName="LEVELS" Caption="Level">
                                <Settings AllowHeaderFilter="True" />
                                <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                            </dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="COURSES" Caption="Course">
                                <Settings AllowHeaderFilter="True" />
                                <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                            </dx:GridViewDataTextColumn>
                        </Columns>
                    </dx:GridViewBandColumn>
                    <dx:GridViewDataTextColumn FieldName="LGBTS" Caption="Eligibility">
                        <Settings AllowHeaderFilter="True" />
                        <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                    </dx:GridViewDataTextColumn>--%>
                    <%--<dx:GridViewDataComboBoxColumn FieldName="APPLIC_STATUS" Caption="Status">
                        <CellStyle Font-Bold="true" BackColor="WhiteSmoke"></CellStyle>
                        <SettingsHeaderFilter Mode="CheckedList" />
                        <PropertiesComboBox DataSourceID="SqlDataSourceApplicStatus" ValueField="OJA_STATUS" TextField="OJA_STATUS"></PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>--%>
                    <dx:GridViewCommandColumn Caption="Files">
                        <HeaderStyle HorizontalAlign="Center" />
                        <CustomButtons>
                            <dx:GridViewCommandColumnCustomButton ID="btnDL" Text="&#xf019;">
                            </dx:GridViewCommandColumnCustomButton>
                        </CustomButtons>
                    </dx:GridViewCommandColumn>
                </Columns>
                <Templates>
                    <DetailRow>
                        <dx:ASPxGridView runat="server" ID="gridviewEligibility" Settings-ShowTitlePanel="true" SettingsText-Title="Eligibility" Width="100%" AutoGenerateColumns="False" DataSourceID="SqlDataSourceEligibility" OnBeforePerformDataSelect="gridviewEligibility_BeforePerformDataSelect">
                            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                            <SettingsPager Mode="ShowAllRecords"></SettingsPager>
                            <Columns>
                                <dx:GridViewDataTextColumn FieldName="CS_NAME" Caption="Eligibility"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="RATING" Caption="Rating"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="DATE_EXAM" Caption="Date of Examination / Conferment"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataTextColumn FieldName="PLACE_EXAM" Caption="Place of Examination / Conferment"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="LICENSE_NO" Caption="License No."></dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="DATE_LICENSE" Caption="License Date"></dx:GridViewDataDateColumn>
                            </Columns>
                        </dx:ASPxGridView>
                        <br />
                        <dx:ASPxGridView runat="server" ID="gridviewWorkExperience" Settings-ShowTitlePanel="true" SettingsText-Title="Work Experience" Width="100%" AutoGenerateColumns="False" OnBeforePerformDataSelect="gridviewEligibility_BeforePerformDataSelect" DataSourceID="SqlDataSourceWorkExp">
                            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                            <SettingsPager Mode="ShowAllRecords"></SettingsPager>
                            <Columns>
                                <dx:GridViewDataTextColumn FieldName="POS_TITLE" Caption="Position"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="COMP_NAME" Caption="Company"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="MONTHLY_SALARY" Caption="Monthly Salary"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="DATE_START" Caption="Date Start"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataDateColumn FieldName="DATE_END" Caption="Date End"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataTextColumn FieldName="SALARY_GRADE" Caption="S. Grade"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="STATUS_APPOINT" Caption="Appt. Status"></dx:GridViewDataTextColumn>                                
                                <dx:GridViewDataTextColumn FieldName="IS_GOVT" Caption="Is Gov't"></dx:GridViewDataTextColumn>
                            </Columns>
                        </dx:ASPxGridView>
                        <br />
                        <dx:ASPxGridView runat="server" ID="gridviewEducational" Settings-ShowTitlePanel="true" SettingsText-Title="Educational Background" Width="100%" AutoGenerateColumns="False" OnBeforePerformDataSelect="gridviewEligibility_BeforePerformDataSelect" DataSourceID="SqlDataSourceEducational">
                            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                            <SettingsPager Mode="ShowAllRecords"></SettingsPager>
                            <Columns>
                                <dx:GridViewDataTextColumn FieldName="SCH_LEVEL" Caption="Level"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="SCH_NAME" Caption="School"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="COURSE" Caption="Course"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="DATE_START" Caption="Date Start"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataDateColumn FieldName="DATE_END" Caption="Date End"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataTextColumn FieldName="HIGH_LEVEL" Caption="highes level/unit earned"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="YEAR_GRAD" Caption="Year Grad."></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="HONORS" Caption="Scholarship/ Academic Honors Received"></dx:GridViewDataTextColumn>
                            </Columns>
                        </dx:ASPxGridView>
                        <br /> 
                        <dx:ASPxGridView runat="server" ID="gridviewTraining" Settings-ShowTitlePanel="true" SettingsText-Title="Learning & Development (L&D) Interventions/Training Programs Attended" Width="100%" AutoGenerateColumns="False" OnBeforePerformDataSelect="gridviewEligibility_BeforePerformDataSelect" DataSourceID="SqlDataSourceTraining">
                            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                            <SettingsPager Mode="ShowAllRecords"></SettingsPager>
                            <Columns>
                                <dx:GridViewDataTextColumn FieldName="TITLE" Caption="Title"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="DATE_START" Caption="Date Start"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataDateColumn FieldName="DATE_END" Caption="Date End"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataTextColumn FieldName="NO_OF_HOUR" Caption="No. of Hour"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="LD_TYPE" Caption="LD Type"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="CONDUCTED_BY" Caption="Conducted By"></dx:GridViewDataTextColumn>
                            </Columns>
                        </dx:ASPxGridView>                                               
                    </DetailRow>
                </Templates>
            </dx:ASPxGridView>
        </div>
    </div>
    <script>
        function gridviewApplicants_CustomButtonClick(s, e) {
            var i = e.visibleIndex;
            var btnId = e.buttonID;
            if (btnId == 'btnDL') {
                s.GetRowValues(i, 'USER_ID;FULLNAME', OnGetRowValues);
            }
        }
        function OnGetRowValues(val) {
            window.open('download-applicant-attachment.aspx?id=' + val[0] + '&fullname=' + val[1], '_blank');
        }
    </script>
    <dx:ASPxCallback runat="server" ClientInstanceName="cbPDS" OnCallback="cbPDS_Callback">
        <ClientSideEvents CallbackComplete="function(s,e){ if(e.result == '1') { window.open('pds.aspx', '_blank'); } }" />
    </dx:ASPxCallback>
    <%--<dx:ASPxCallback runat="server" ClientInstanceName="cbDetailReport" OnCallback="cbDetailReport_Callback">
        <ClientSideEvents CallbackComplete="function(s,e){ if(e.result == '1') { window.open('oja-detail-report.aspx', '_blank'); } }" />
    </dx:ASPxCallback>--%>
    <%--<dx:ASPxGridViewExporter ID="xportr" ExportEmptyDetailGrid="false" Landscape="true" ExportSelectedRowsOnly="true" runat="server"></dx:ASPxGridViewExporter>--%>
    <asp:SqlDataSource ID="datasrcApplicants" runat="server" ConnectionString='<%$ ConnectionStrings:BI_OJAS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_OJAS_OracleDataAccessClient.ProviderName %>'
        UpdateCommand='UPDATE "OJA_MSTR" SET "APPLIC_STATUS" = :APPLIC_STATUS, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "APPLIC_ID" = :original_APPLIC_ID AND (("APPLIC_STATUS" = :original_APPLIC_STATUS) OR ("APPLIC_STATUS" IS NULL AND :original_APPLIC_STATUS IS NULL))  AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))' ConflictDetection="CompareAllValues" OldValuesParameterFormatString="original_{0}">
        <UpdateParameters>
            <asp:Parameter Name="APPLIC_STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_APPLIC_ID" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_APPLIC_STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_APPLIC_STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSourceWorkExp" runat="server" ConnectionString='<%$ ConnectionStrings:BI_OJAS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_OJAS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "DATE_START", "DATE_END", "POS_TITLE", "COMP_NAME", "MONTHLY_SALARY", "SALARY_GRADE", "STATUS_APPOINT", "IS_GOVT" FROM "PDS_WORK_EXP" WHERE ("USER_ID" = :USER_ID) ORDER BY "DATE_START" DESC'>
        <SelectParameters>
            <asp:SessionParameter SessionField="OJA_APPLICANT_USER_ID" Name="USER_ID" Type="String"></asp:SessionParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSourceTraining" runat="server" ConnectionString='<%$ ConnectionStrings:BI_OJAS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_OJAS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "TITLE", "DATE_START", "DATE_END", "NO_OF_HOUR", "LD_TYPE", "CONDUCTED_BY" FROM "PDS_TRAINING" WHERE ("USER_ID" = :USER_ID) ORDER BY "DATE_START" DESC'>
        <SelectParameters>
            <asp:SessionParameter SessionField="OJA_APPLICANT_USER_ID" Name="USER_ID" Type="String"></asp:SessionParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSourceEducational" runat="server" ConnectionString='<%$ ConnectionStrings:BI_OJAS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_OJAS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "SCH_LEVEL", "SCH_NAME", "COURSE", "DATE_END", "DATE_START", "HIGH_LEVEL", "YEAR_GRAD", "HONORS" FROM "PDS_STUDY" WHERE ("USER_ID" = :USER_ID) ORDER BY "DATE_START" DESC'>
        <SelectParameters>
            <asp:SessionParameter SessionField="OJA_APPLICANT_USER_ID" Name="USER_ID" Type="String"></asp:SessionParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSourceEligibility" runat="server" ConnectionString='<%$ ConnectionStrings:BI_OJAS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_OJAS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "CS_NAME", "RATING", "DATE_EXAM", "PLACE_EXAM", "LICENSE_NO", "DATE_LICENSE" FROM "PDS_ELIGIBILITY" WHERE ("USER_ID" = :USER_ID) ORDER BY "DATE_EXAM" DESC'>
        <SelectParameters>
            <asp:SessionParameter SessionField="OJA_APPLICANT_USER_ID" Name="USER_ID" Type="String"></asp:SessionParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSourceApplicStatus" runat="server" ConnectionString='<%$ ConnectionStrings:BI_OJAS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_OJAS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "OJA_STATUS" FROM "OJA_STATUS" ORDER BY "OJA_STATUS"'></asp:SqlDataSource>
</asp:Content>
