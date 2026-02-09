<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-employee.aspx.cs" Inherits="BIIS_PORTAL.personnel.manage_employee" %>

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
        <div class="col s12">
            <dx:ASPxPageControl ID="pgctrlManageEmployees" runat="server" Width="100%" EnableCallBacks="true">
                <TabStyle HorizontalAlign="Right"></TabStyle>
                <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                <SettingsLoadingPanel ImagePosition="Top" Text="Loading" />
                <LoadingPanelStyle BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanelStyle>
                <TabPages>
                    <dx:TabPage Text="Manage Data">
                        <ContentCollection>
                            <dx:ContentControl>
                                <dx:ASPxGridView ID="gridviewEmployee" ClientInstanceName="gridviewEmployee" runat="server" Width="100%" AutoGenerateColumns="False" KeyFieldName="USER_ID" OnToolbarItemClick="gridviewEmployee_ToolbarItemClick" DataSourceID="SqlDataSource1">
                                    <ClientSideEvents CustomButtonClick="function(s,e){ gridviewEmployee_CustomButtonClick(s,e); }" ToolbarItemClick="OnToolbarItemClick" />
                                    <Images>
                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                    </Images>
                                    <SettingsLoadingPanel ImagePosition="Top" Text="Loading" />
                                    <EditFormLayoutProperties>
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                        <SettingsItemCaptions VerticalAlign="Middle" />
                                    </EditFormLayoutProperties>
                                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" />
                                    <SettingsEditing EditFormColumnCount="2"></SettingsEditing>
                                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <SettingsPopup>
                                        <HeaderFilter Height="350" Width="250" />
                                    </SettingsPopup>
                                    <SettingsSearchPanel CustomEditorID="txtSearch"  Delay="99999"  />
                                    <Styles>
                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        <LoadingPanel BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanel>
                                    </Styles>
                                    <Toolbars>
                                        <dx:GridViewToolbar   Visible="true" ItemAlign="Left">
                                            <Items>
                                                <dx:GridViewToolbarItem>
                                                    <Template>
                                                        <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..." Width="300px"></dx:ASPxButtonEdit>
                                                    </Template>
                                                </dx:GridViewToolbarItem>
                                                <dx:GridViewToolbarItem BeginGroup="true">
                                                    <Template>
                                                        <dx:ASPxButton ID="btnAddEmployee" runat="server" Text="&#xf234;" AccessKey="A" ToolTip="Add new record (Alt + A)" CssClass="btn-large white black-text" UseSubmitBehavior="false" AutoPostBack="false" Font-Size="X-Large">
                                                            <ClientSideEvents Click="function(s,e) { newEmployee(); }" />
                                                        </dx:ASPxButton>
                                                    </Template>
                                                </dx:GridViewToolbarItem>
                                                <dx:GridViewToolbarItem Name="GenPDS" Text="PDS" BeginGroup="true"></dx:GridViewToolbarItem>
                                                <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                                    <Items>
                                                        <dx:GridViewToolbarItem Name="ExportToPDF" Text="&#xf1c1; PDF" DisplayMode="Text" />
                                                        <dx:GridViewToolbarItem Name="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                                        <dx:GridViewToolbarItem Name="ExportToXLS" Text="&#xf1c3; XLS" />
                                                    </Items>
                                                </dx:GridViewToolbarItem>
                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                            </Items>
                                        </dx:GridViewToolbar>
                                    </Toolbars>
                                    <Columns>
                                        <dx:GridViewCommandColumn SelectAllCheckboxMode="AllPages" ShowSelectCheckbox="True"></dx:GridViewCommandColumn>
                                        <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="EMP_NO" Caption="Emp. No." Visible="false">
                                            <Settings AllowHeaderFilter="False" />
                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="EMP_ID_NO" Caption="ID No." Visible="false">
                                            <Settings AllowHeaderFilter="False" />
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Name">
                                            <Settings AllowHeaderFilter="False" />
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="SEX" Caption="Sex">
                                            <Settings AllowHeaderFilter="True" />
                                            <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                        </dx:GridViewDataTextColumn>
										<dx:GridViewDataDateColumn FieldName="BIRTHDATE" Caption="Birthdate">
											<Settings AllowHeaderFilter="True" />
                                            <PropertiesDateEdit DisplayFormatString="dd MMM yyyy"></PropertiesDateEdit>
										</dx:GridViewDataDateColumn>
                                        <dx:GridViewBandColumn Caption="Present Assignment">
                                            <Columns>
                                                <dx:GridViewDataComboBoxColumn FieldName="PRESENT_DIV_CLUSTER" Caption="Present Office">
                                                    <Settings AllowHeaderFilter="True" />
                                                    <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                                    <PropertiesComboBox DataSourceID="SqlDataSourceDivisionCluster" ValueField="ID" TextField="CLUSTER_NAME"></PropertiesComboBox>
                                                </dx:GridViewDataComboBoxColumn>
                                                <dx:GridViewDataTextColumn FieldName="DESIGNATION" Caption="Designation">
                                                    <Settings AllowHeaderFilter="False" />
                                                </dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="Employment">
                                            <Columns>
                                                <dx:GridViewDataComboBoxColumn FieldName="NATURE_APPOINT" Caption="Nature of Appt.">
                                                    <Settings AllowHeaderFilter="True" />
                                                    <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                                    <PropertiesComboBox DataSourceID="SqlDataSourceNatureOfAppointment" ValueField="ID" TextField="NATURE_APPOINT"></PropertiesComboBox>
                                                </dx:GridViewDataComboBoxColumn>
                                                <dx:GridViewDataComboBoxColumn FieldName="PLANTILLA" Caption="Plantilla">
                                                    <Settings AllowHeaderFilter="True" />
                                                    <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                                    <PropertiesComboBox DataSourceID="SqlDataSourcePlantilla" ValueField="ID" TextField="PLANTILLA"></PropertiesComboBox>
                                                </dx:GridViewDataComboBoxColumn>
                                                <dx:GridViewDataTextColumn FieldName="TIN" Caption="TIN">
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataDateColumn FieldName="DATE_APPOINT" Caption="Date Appt.">
                                                    <Settings AllowHeaderFilter="True" />
                                                </dx:GridViewDataDateColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewDataTextColumn FieldName="BIRTHPLACE" Caption="Birth Place">
                                            <Settings AllowHeaderFilter="True" />
                                        </dx:GridViewDataTextColumn>										
                                        <dx:GridViewDataTextColumn FieldName="RES_ADDRESS" Caption="Residential Address"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="PERMA_ADDRESS" Caption="Permanent Address"></dx:GridViewDataTextColumn>
                                        <%--<dx:GridViewBandColumn Caption="Residential Address">
                                            <Columns>
                                                <dx:GridViewDataComboBoxColumn FieldName="RES_PROVINCE" Caption="Province">
                                                    <Settings AllowHeaderFilter="True" />
                                                    <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                                    <PropertiesComboBox DataSourceID="SqlDataSourceProvince" ValueField="PROVCODE" TextField="PROVDESC"></PropertiesComboBox>
                                                </dx:GridViewDataComboBoxColumn>
                                                <dx:GridViewDataComboBoxColumn FieldName="RES_CITY_MUN" Caption="City/Municipality">
                                                    <Settings AllowHeaderFilter="True" />
                                                    <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                                    <PropertiesComboBox DataSourceID="SqlDataSourceCityMun" ValueField="CITYMUNCODE" TextField="CITYMUNDESC"></PropertiesComboBox>
                                                </dx:GridViewDataComboBoxColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="Permanent Address">
                                            <Columns>
                                                <dx:GridViewDataComboBoxColumn FieldName="PERMA_PROVINCE" Caption="Province">
                                                    <Settings AllowHeaderFilter="True" />
                                                    <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                                    <PropertiesComboBox DataSourceID="SqlDataSourceProvince" ValueField="PROVCODE" TextField="PROVDESC"></PropertiesComboBox>
                                                </dx:GridViewDataComboBoxColumn>
                                                <dx:GridViewDataComboBoxColumn FieldName="PERMA_CITY_MUN" Caption="City/Municipality">
                                                    <Settings AllowHeaderFilter="True" />
                                                    <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                                    <PropertiesComboBox DataSourceID="SqlDataSourceCityMun" ValueField="CITYMUNCODE" TextField="CITYMUNDESC"></PropertiesComboBox>
                                                </dx:GridViewDataComboBoxColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>--%>
                                        <dx:GridViewDataTextColumn FieldName="EMAIL" Caption="Email"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="MOBILE_NO" Caption="Mobile No."></dx:GridViewDataTextColumn>
                                        <dx:GridViewCommandColumn Caption="View / Edit">
                                            <CustomButtons>
                                                <dx:GridViewCommandColumnCustomButton ID="btnEdit" Text="&#xf044;" Styles-Style-Font-Size="Large" />
                                            </CustomButtons>
                                        </dx:GridViewCommandColumn>
                                    </Columns>
                                </dx:ASPxGridView>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Text="View Education & Eligibility">
                        <ContentCollection>
                            <dx:ContentControl>
                                <dx:ASPxGridView ID="gridviewEmployeeCourses" ClientInstanceName="gridviewEmployeeCourses" runat="server" Width="100%" AutoGenerateColumns="False" KeyFieldName="USER_ID" OnToolbarItemClick="gridviewEmployeeCourses_ToolbarItemClick" DataSourceID="SqlDataSource2">
                                    <ClientSideEvents CustomButtonClick="function(s,e){ gridviewEmployee_CustomButtonClick(s,e); }" ToolbarItemClick="OnToolbarItemClick" />
                                    <Images>
                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                    </Images>
                                    <SettingsLoadingPanel ImagePosition="Top" Text="Loading" />
                                    <EditFormLayoutProperties>
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                        <SettingsItemCaptions VerticalAlign="Middle" />
                                    </EditFormLayoutProperties>
                                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" />
                                    <SettingsCommandButton>
                                        <UpdateButton>
                                            <Styles Style-CssClass="pull-right"></Styles>
                                        </UpdateButton>
                                    </SettingsCommandButton>
                                    <SettingsEditing EditFormColumnCount="2"></SettingsEditing>
                                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <SettingsPopup>
                                        <HeaderFilter Height="350" Width="250" />
                                    </SettingsPopup>
                                    <SettingsSearchPanel CustomEditorID="txtSearchCourses" />
                                    <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                                    <Styles>
                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        <LoadingPanel BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanel>
                                    </Styles>
                                    <Toolbars>
                                        <dx:GridViewToolbar   Visible="true" ItemAlign="Left">
                                            <Items>
                                                <dx:GridViewToolbarItem>
                                                    <Template>
                                                        <dx:ASPxButtonEdit ID="txtSearchCourses" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..." Width="300px"></dx:ASPxButtonEdit>
                                                    </Template>
                                                </dx:GridViewToolbarItem>
                                                <dx:GridViewToolbarItem Name="GenPDS" Text="PDS" BeginGroup="true"></dx:GridViewToolbarItem>
                                                <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                                    <Items>
                                                        <dx:GridViewToolbarItem Name="ExportToPDF" Text="&#xf1c1; PDF" DisplayMode="Text" />
                                                        <dx:GridViewToolbarItem Name="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                                        <dx:GridViewToolbarItem Name="ExportToXLS" Text="&#xf1c3; XLS" />
                                                    </Items>
                                                </dx:GridViewToolbarItem>
                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                            </Items>
                                        </dx:GridViewToolbar>
                                    </Toolbars>
                                    <Columns>
                                        <dx:GridViewCommandColumn SelectAllCheckboxMode="AllPages" ShowSelectCheckbox="True"></dx:GridViewCommandColumn>
                                        <dx:GridViewDataTextColumn FieldName="EMP_NO" Caption="Emp. No." Visible="false">
                                            <Settings AllowHeaderFilter="False" />
                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="EMP_ID_NO" Caption="ID No." Visible="false">
                                            <Settings AllowHeaderFilter="False" />
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Name">
                                            <Settings AllowHeaderFilter="False" />
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="SEX" Caption="Sex">
                                            <Settings AllowHeaderFilter="True" />
                                            <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewBandColumn Caption="Present Assignment">
                                            <Columns>
                                                <dx:GridViewDataComboBoxColumn FieldName="PRESENT_DIV_CLUSTER" Caption="Present Office">
                                                    <Settings AllowHeaderFilter="True" />
                                                    <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                                    <PropertiesComboBox DataSourceID="SqlDataSourceDivisionCluster" ValueField="ID" TextField="CLUSTER_NAME"></PropertiesComboBox>
                                                </dx:GridViewDataComboBoxColumn>
                                                <dx:GridViewDataTextColumn FieldName="DESIGNATION" Caption="Designation">
                                                    <Settings AllowHeaderFilter="False" />
                                                </dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="Employment">
                                            <Columns>
                                                <dx:GridViewDataComboBoxColumn FieldName="NATURE_APPOINT" Caption="Nature of Appt.">
                                                    <Settings AllowHeaderFilter="True" />
                                                    <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                                    <PropertiesComboBox DataSourceID="SqlDataSourceNatureOfAppointment" ValueField="ID" TextField="NATURE_APPOINT"></PropertiesComboBox>
                                                </dx:GridViewDataComboBoxColumn>
                                                <dx:GridViewDataComboBoxColumn FieldName="PLANTILLA" Caption="Plantilla">
                                                    <Settings AllowHeaderFilter="True" />
                                                    <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                                    <PropertiesComboBox DataSourceID="SqlDataSourcePlantilla" ValueField="ID" TextField="PLANTILLA"></PropertiesComboBox>
                                                </dx:GridViewDataComboBoxColumn>
                                                <dx:GridViewDataTextColumn FieldName="TIN" Caption="TIN">
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataDateColumn FieldName="DATE_APPOINT" Caption="Date Appt.">
                                                    <Settings AllowHeaderFilter="True" />
                                                </dx:GridViewDataDateColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="Education">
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
                                        <dx:GridViewDataTextColumn FieldName="LGBTS" Caption="Eligibilities">
                                            <Settings AllowHeaderFilter="True" />
                                            <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                        </dx:GridViewDataTextColumn>
                                    </Columns>
                                </dx:ASPxGridView>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                </TabPages>

            </dx:ASPxPageControl>
        </div>
    </div>

    <script>
        function newEmployee() {
            window.open('edit-employee.aspx?process=new&id=' + createUUID(), '_blank');
        }

        function createUUID() {
            var s = [];
            var hexDigits = "0123456789abcdef";
            for (var i = 0; i < 32; i++) {
                s[i] = hexDigits.substr(Math.floor(Math.random() * 0x10), 1);
            }
            s[14] = "4";  // bits 12-15 of the time_hi_and_version field to 0010
            s[19] = hexDigits.substr((s[19] & 0x3) | 0x8, 1);  // bits 6-7 of the clock_seq_hi_and_reserved to 01
            s[8] = s[13] = s[18] = s[23];

            var uuid = s.join("");
            return uuid;
        }

        function gridviewEmployee_CustomButtonClick(s, e) {
            var i = e.visibleIndex;
            var btnId = e.buttonID;

            if (btnId == 'btnEdit') {
                gridviewEmployee.GetRowValues(i, 'USER_ID', OnGetRowValues);
            }

        }

        function OnGetRowValues(values) {
            window.open('edit-employee.aspx?process=edit&id=' + values);
        }


        function refreshGridEmp() {
            gridviewEmployee.Refresh();
        }

    </script>

    <dx:ASPxCallback runat="server" ClientInstanceName="cbPDS" OnCallback="cbPDS_Callback">
        <ClientSideEvents CallbackComplete="function(s,e){ if(e.result == '1') { window.open('pds.aspx', '_blank'); } }" />
    </dx:ASPxCallback>

    <dx:ASPxGridViewExporter ID="xportr" ExportEmptyDetailGrid="false" Landscape="true" TopMargin="5" RightMargin="5" BottomMargin="5" LeftMargin="5" ExportSelectedRowsOnly="true" runat="server"></dx:ASPxGridViewExporter>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT EMP_INFO.USER_ID, EMP_INFO.EMP_NO, EMP_INFO.EMP_ID_NO, EMP_INFO.FULLNAME, EMP_INFO.NATURE_APPOINT, EMP_INFO.PLANTILLA, PDS_PERSONAL.TIN, PDS_PERSONAL.BIRTHPLACE, PDS_PERSONAL.BIRTHDATE, PDS_PERSONAL.RES_PROVINCE, PDS_PERSONAL.RES_CITY_MUN, PDS_PERSONAL.PERMA_PROVINCE, PDS_PERSONAL.PERMA_CITY_MUN, PDS_PERSONAL.RES_ADDRESS, PDS_PERSONAL.PERMA_ADDRESS, PDS_PERSONAL.EMAIL, PDS_PERSONAL.MOBILE_NO, EMP_INFO.PRESENT_DIV_CLUSTER, EMP_INFO.DESIGNATION, EMP_INFO.DATE_APPOINT, PDS_PERSONAL.SEX FROM EMP_INFO INNER JOIN PDS_PERSONAL ON PDS_PERSONAL.USER_ID = EMP_INFO.USER_ID ORDER BY EMP_INFO.FULLNAME"></asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT EMP_INFO.USER_ID, EMP_INFO.EMP_NO, EMP_INFO.EMP_ID_NO, EMP_INFO.FULLNAME, EMP_INFO.NATURE_APPOINT, EMP_INFO.PLANTILLA, PDS_PERSONAL.TIN, EMP_INFO.PRESENT_DIV_CLUSTER, EMP_INFO.DESIGNATION, EMP_INFO.DATE_APPOINT, PDS_PERSONAL.SEX, EDUC_COURSES.LEVELS, EDUC_COURSES.COURSES, ELIG_NAMES.LGBTS FROM EMP_INFO INNER JOIN PDS_PERSONAL ON PDS_PERSONAL.USER_ID = EMP_INFO.USER_ID INNER JOIN  EDUC_COURSES ON EDUC_COURSES.USER_ID = EMP_INFO.USER_ID FULL OUTER JOIN ELIG_NAMES ON ELIG_NAMES.USER_ID = EMP_INFO.USER_ID ORDER BY EMP_INFO.FULLNAME"></asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceNatureOfAppointment" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "ID", "NATURE_APPOINT" FROM "LK_NATURE_APPOINT" ORDER BY "NATURE_APPOINT"'></asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceEmploymentStatus" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "ID", "EMPLOY_STATUS" FROM "LK_EMPLOY_STATUS" ORDER BY "EMPLOY_STATUS"'></asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourcePlantilla" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "ID", "PLANTILLA" FROM "LK_PLANTILLA" ORDER BY "PLANTILLA"'></asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceDivisionCluster" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "ID", "CLUSTER_NAME" FROM "DIVISION_CLUSTER" ORDER BY "CLUSTER_NAME"'></asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceProvince" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "PROVCODE", "PROVDESC" FROM "LK_PH_PROVINCE" ORDER BY "PROVDESC"'></asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceCityMun" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "CITYMUNCODE", "CITYMUNDESC" FROM "LK_PH_CITY_MUN" ORDER BY "CITYMUNDESC"'></asp:SqlDataSource>

</asp:Content>
