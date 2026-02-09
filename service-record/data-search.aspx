<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="data-search.aspx.cs" Inherits="BIIS_PORTAL.service_record.data_search" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function print_print_records(s, e) {
            cb_print_service.PerformCallback();
        }
        function cb_print_atbo(s, e) {
            var reportPath = 'print-records.aspx'
            popup_print.Show();
            popup_print.SetContentUrl(reportPath);
            {
                popup_print.Hide();
            }
        }
        function refreshGrdvws() {
            if (typeof grid_employeeinfo !== "undefined" && ASPxClientUtils.IsExists(grid_employeeinfo)) {
                if (!grid_employeeinfo.InCallback()) {
                    grid_employeeinfo.Refresh();
                }
            }
            if (typeof grid_remarks !== "undefined" && ASPxClientUtils.IsExists(grid_remarks)) {
                if (!grid_remarks.InCallback()) {
                    grid_remarks.Refresh();
                }
            }
        }
    </script>
    <style>
        .dxeHFC, .dxeFTM {
            width: 0 !important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxCallback ID="cb_print_service" runat="server" ClientInstanceName="cb_print_service" OnCallback="cb_print_service_Callback">
        <ClientSideEvents CallbackComplete="cb_print_atbo" />
    </dx:ASPxCallback>
    <dx:ASPxPopupControl HeaderText="PRINT ATBO" Font-Names="NewsCycle" CssClass="popup-panel" ScrollBars="None" Width="800" Height="700" AutoUpdatePosition="true" AllowResize="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ID="popup_print" ClientInstanceName="popup_print" runat="server" CloseAction="OuterMouseClick" ShowHeader="false" CloseOnEscape="true">
        <HeaderStyle CssClass="popup-header" />
    </dx:ASPxPopupControl>
    <div class="row">
        <div class="col s12 m6 l4">
            <dx:ASPxComboBox runat="server" AutoPostBack="false" ID="emp_name" ClientInstanceName="emp_name" Width="100%" Caption="Employee Name" DataSourceID="employee_info" ValueField="USER_ID" TextField="USER_ID" TextFormatString="{1}" EnableCallbackMode="true" CallbackPageSize="100">
                <ClientSideEvents SelectedIndexChanged="function(s,e) { refreshGrdvws(); }" GotFocus="function(s, e) { emp_name.SelectAll(); }" />
                <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                <SettingsLoadingPanel ImagePosition="Top" />
                <LoadingPanelStyle BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanelStyle>
                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                <Columns>
                    <dx:ListBoxColumn FieldName="USER_ID" Width="100%" Caption="USER ID"></dx:ListBoxColumn>
                    <dx:ListBoxColumn FieldName="FULLNAME" Width="100%" Caption="Employees"></dx:ListBoxColumn>
                </Columns>
            </dx:ASPxComboBox>
        </div>
    </div>
    <div class="row">
        <div class="col s12">
            <dx:ASPxPageControl ID="tab_sr" ClientInstanceName="tab_sr" TabPosition="Top" ActiveTabIndex="0" Width="100%" runat="server" EnableCallBacks="true">
                <ClientSideEvents TabClick="function(s,e){ refreshGrdvws(); }" />
                <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                <SettingsLoadingPanel ImagePosition="Top" />
                <LoadingPanelStyle BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanelStyle>
                <TabStyle HorizontalAlign="Left" CssClass="left-tab" HoverStyle-CssClass="tab-hover-gray"></TabStyle>
                <TabPages>
                    <dx:TabPage Text="Records">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:ASPxGridView runat="server" ID="grid_employeeinfo" Width="100%" DataSourceID="service_data" KeyFieldName="ID" ClientInstanceName="grid_employeeinfo" AutoGenerateColumns="False" OnRowInserting="grid_employeeinfo_RowInserting" OnRowDeleting="grid_employeeinfo_RowDeleting" OnRowUpdating="grid_employeeinfo_RowUpdating">
                                    <Images>
                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                    </Images>
                                    <EditFormLayoutProperties>
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                    </EditFormLayoutProperties>
                                    <SettingsLoadingPanel ImagePosition="Top" />
                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                    <Settings ColumnMinWidth="90" />
                                    <SettingsCommandButton>
                                        <CancelButton Text=" Cancel">
                                            <Styles>
                                                <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                            </Styles>
                                        </CancelButton>
                                        <UpdateButton Text=" Save">
                                            <Styles>
                                                <Style CssClass="fa fa-save pull-right"></Style>
                                            </Styles>
                                        </UpdateButton>
                                    </SettingsCommandButton>
                                    <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                    <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <SettingsSearchPanel CustomEditorID="txtSearch" />
                                    <Styles>
                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        <LoadingPanel BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanel>
                                    </Styles>
                                    <Toolbars>
                                        <dx:GridViewToolbar   Visible="true">
                                            <Items>
                                                <dx:GridViewToolbarItem>
                                                    <Template>
                                                        <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                    </Template>
                                                </dx:GridViewToolbarItem>
                                                <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                <dx:GridViewToolbarItem Command="Delete" Text="Delete" BeginGroup="true" DisplayMode="ImageWithText" />
                                                <dx:GridViewToolbarItem BeginGroup="true">
                                                    <Template>
                                                        <dx:ASPxButton runat="server" AutoPostBack="false" CssClass="transparent" ForeColor="GrayText" Height="65px" Text="&#xf02f; PRINT RECORDS">
                                                            <ClientSideEvents Click="print_print_records" />
                                                        </dx:ASPxButton>
                                                    </Template>
                                                </dx:GridViewToolbarItem>
                                            </Items>
                                        </dx:GridViewToolbar>
                                    </Toolbars>
                                    <Columns>
                                        <dx:GridViewCommandColumn Visible="false" SelectAllCheckboxMode="AllPages" ShowSelectCheckbox="true" VisibleIndex="0"></dx:GridViewCommandColumn>
                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                        <dx:GridViewBandColumn Caption="Service (Inclusive Dates)">
                                            <Columns>
                                                <dx:GridViewDataDateColumn FieldName="SRVC_FROM" Caption="From">
                                                    <EditFormSettings VisibleIndex="0" />
                                                    <PropertiesDateEdit AllowMouseWheel="false" NullText="MM/DD/YYYY">
                                                    </PropertiesDateEdit>
                                                </dx:GridViewDataDateColumn>
                                                <dx:GridViewDataDateColumn FieldName="SRVC_TO" Caption="To">
                                                    <EditFormSettings VisibleIndex="1" />
                                                    <PropertiesDateEdit AllowMouseWheel="false" NullText="MM/DD/YYYY">
                                                    </PropertiesDateEdit>
                                                </dx:GridViewDataDateColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="Record of Appointment">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="DESIGNATION" Caption="Designation">
                                                    <EditFormSettings VisibleIndex="2" />
                                                    <PropertiesTextEdit>
                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                        </ValidationSettings>
                                                    </PropertiesTextEdit>
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="EMP_STATUS" Caption="Status">
                                                    <EditFormSettings VisibleIndex="3" />
                                                    <PropertiesTextEdit>
                                                    </PropertiesTextEdit>
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="BASIC_SALARY" Caption="Salary (P/A)">
                                                    <EditFormSettings VisibleIndex="4" />
                                                    <PropertiesTextEdit>
                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                        </ValidationSettings>
                                                    </PropertiesTextEdit>
                                                </dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="Office Entity/Division">
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="SERV_AGENCY" Caption="Station/Place of Assignment">
                                                    <EditFormSettings VisibleIndex="5" />
                                                    <PropertiesTextEdit>
                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                        </ValidationSettings>
                                                    </PropertiesTextEdit>
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="BRANCH" Caption="Branch">
                                                    <EditFormSettings VisibleIndex="6" />
                                                    <PropertiesTextEdit>
                                                    </PropertiesTextEdit>
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="LEAVE_WITHOUTPAY" Caption="Leave/Absence w/o Pay">
                                                    <EditFormSettings VisibleIndex="7" />
                                                    <PropertiesTextEdit>
                                                    </PropertiesTextEdit>
                                                </dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewBandColumn Caption="Separation">
                                            <Columns>
                                                <dx:GridViewDataDateColumn FieldName="SEPARATION_DATE" Caption="Date">
                                                    <EditFormSettings VisibleIndex="8" />
                                                    <PropertiesDateEdit AllowMouseWheel="false" NullText="MM/DD/YYYY">
                                                    </PropertiesDateEdit>
                                                </dx:GridViewDataDateColumn>
                                                <dx:GridViewDataTextColumn FieldName="SEPARATION_COUSE" Caption="Cause">
                                                    <EditFormSettings VisibleIndex="9" />
                                                    <PropertiesTextEdit>
                                                    </PropertiesTextEdit>
                                                </dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:GridViewBandColumn>
                                        <dx:GridViewDataTextColumn Visible="false" FieldName="UP_USER_ID" Caption="USER ID">
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn Visible="false" FieldName="UP_FULLNAME" Caption="USER FULLNAME">
                                        </dx:GridViewDataTextColumn>
                                    </Columns>
                                </dx:ASPxGridView>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Text="Remarks">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:ASPxGridView runat="server" ID="grid_remarks" Width="100%" ClientInstanceName="grid_remarks" KeyFieldName="ID" DataSourceID="_remarks" AutoGenerateColumns="False" OnRowInserting="grid_remarks_RowInserting" OnRowUpdating="grid_remarks_RowUpdating">
                                    <Images>
                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                    </Images>
                                    <EditFormLayoutProperties>
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                    </EditFormLayoutProperties>
                                    <SettingsLoadingPanel ImagePosition="Top" />
                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                    <Settings ColumnMinWidth="90" />
                                    <SettingsCommandButton>
                                        <CancelButton Text=" Cancel">
                                            <Styles>
                                                <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                            </Styles>
                                        </CancelButton>
                                        <UpdateButton Text=" Save">
                                            <Styles>
                                                <Style CssClass="fa fa-save pull-right"></Style>
                                            </Styles>
                                        </UpdateButton>
                                    </SettingsCommandButton>
                                    <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                    <SettingsEditing EditFormColumnCount="1"></SettingsEditing>
                                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <SettingsSearchPanel CustomEditorID="txtSearch" />
                                    <Styles>
                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        <LoadingPanel BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanel>
                                    </Styles>
                                    <Toolbars>
                                        <dx:GridViewToolbar   Visible="true">
                                            <Items>
                                                <dx:GridViewToolbarItem>
                                                    <Template>
                                                        <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                    </Template>
                                                </dx:GridViewToolbarItem>
                                                <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                <dx:GridViewToolbarItem Command="Delete" Text="Delete" BeginGroup="true" DisplayMode="ImageWithText" />
                                            </Items>
                                        </dx:GridViewToolbar>
                                    </Toolbars>
                                    <Columns>
                                        <dx:GridViewCommandColumn Visible="true" SelectAllCheckboxMode="AllPages" ShowSelectCheckbox="true" VisibleIndex="0" Width="30"></dx:GridViewCommandColumn>
                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataMemoColumn FieldName="REMARKS" Caption="Remarks">
                                            <EditFormSettings />
                                            <PropertiesMemoEdit>
                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                </ValidationSettings>
                                            </PropertiesMemoEdit>
                                        </dx:GridViewDataMemoColumn>
                                        <dx:GridViewDataTextColumn Visible="false" FieldName="UP_FULLNAME" Caption="USER FULLNAME">
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn Visible="false" FieldName="UP_USER_ID" Caption="USER ID">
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
    <asp:SqlDataSource runat="server" ID="employee_info" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "USER_ID", "FULLNAME" FROM "EMP_INFO" ORDER BY FULLNAME'></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="service_data" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "SERVICE_REC_DATA" WHERE USER_ID = :USER_ID ORDER BY SRVC_FROM DESC' InsertCommand='INSERT INTO SERVICE_REC_DATA (USER_ID, SRVC_FROM, SRVC_TO, DESIGNATION, EMP_STATUS, BASIC_SALARY, SERV_AGENCY, BRANCH, LEAVE_WITHOUTPAY, SEPARATION_DATE, SEPARATION_COUSE, UP_USER_ID, UP_FULLNAME, UP_DATE) VALUES (:USER_ID, :SRVC_FROM, :SRVC_TO, UPPER(:DESIGNATION), UPPER(:EMP_STATUS), :BASIC_SALARY,UPPER(:SERV_AGENCY), UPPER(:BRANCH), UPPER(:LEAVE_WITHOUTPAY), :SEPARATION_DATE, UPPER(:SEPARATION_COUSE), :UP_USER_ID, :UP_FULLNAME, :UP_DATE)' DeleteCommand="DELETE FROM SERVICE_REC_DATA WHERE ID = :ID" UpdateCommand="UPDATE SERVICE_REC_DATA SET SRVC_FROM = :SRVC_FROM, SRVC_TO = :SRVC_TO, DESIGNATION = :DESIGNATION, EMP_STATUS = :EMP_STATUS, BASIC_SALARY = :BASIC_SALARY, SERV_AGENCY = :SERV_AGENCY,  BRANCH = :BRANCH, LEAVE_WITHOUTPAY = :LEAVE_WITHOUTPAY, SEPARATION_DATE = :SEPARATION_DATE, SEPARATION_COUSE = :SEPARATION_COUSE WHERE ID = :ID ">
        <UpdateParameters>
            <asp:Parameter Name="SRVC_FROM" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="SRVC_TO" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DESIGNATION" Type="String"></asp:Parameter>
            <asp:Parameter Name="EMP_STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="BASIC_SALARY" Type="String"></asp:Parameter>
            <asp:Parameter Name="SERV_AGENCY" Type="String"></asp:Parameter>
            <asp:Parameter Name="BRANCH" Type="String"></asp:Parameter>
            <asp:Parameter Name="LEAVE_WITHOUTPAY" Type="String"></asp:Parameter>
            <asp:Parameter Name="SEPARATION_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="SEPARATION_COUSE" Type="String"></asp:Parameter>
        </UpdateParameters>
        <InsertParameters>
            <asp:ControlParameter ControlID="emp_name" PropertyName="Value" Name="USER_ID" Type="String" />
            <asp:Parameter Name="SRVC_FROM" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="SRVC_TO" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DESIGNATION" Type="String"></asp:Parameter>
            <asp:Parameter Name="EMP_STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="BASIC_SALARY" Type="String"></asp:Parameter>
            <asp:Parameter Name="SERV_AGENCY" Type="String"></asp:Parameter>
            <asp:Parameter Name="BRANCH" Type="String"></asp:Parameter>
            <asp:Parameter Name="LEAVE_WITHOUTPAY" Type="String"></asp:Parameter>
            <asp:Parameter Name="SEPARATION_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="SEPARATION_COUSE" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="emp_name" PropertyName="Value" Name="USER_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
        <DeleteParameters>
            <asp:Parameter Name="ID" Type="String" />
        </DeleteParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="_remarks" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM SERVICE_REC_REMARKS WHERE USER_ID = :USER_ID' UpdateCommand="UPDATE SERVICE_REC_REMARKS SET REMARKS = :REMARKS WHERE ID = :ID" InsertCommand="INSERT INTO SERVICE_REC_REMARKS (USER_ID, REMARKS, UP_FULLNAME, UP_USER_ID, UP_DATE) VALUES (:USER_ID, :REMARKS, :UP_FULLNAME, :UP_USER_ID, :UP_DATE) " DeleteCommand="DELETE FROM SERVICE_REC_REMARKS WHERE ID = :ID">
        <UpdateParameters>
            <asp:Parameter Name="REMARKS" Type="String"></asp:Parameter>
        </UpdateParameters>
        <InsertParameters>
            <asp:ControlParameter ControlID="emp_name" PropertyName="Value" Name="USER_ID" Type="String" />
            <asp:Parameter Name="REMARKS" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="emp_name" PropertyName="Value" Name="USER_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
        <DeleteParameters>
            <asp:Parameter Name="ID" Type="String" />
        </DeleteParameters>
    </asp:SqlDataSource>
</asp:Content>
