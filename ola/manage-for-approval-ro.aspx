<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-for-approval-ro.aspx.cs" Inherits="BIIS_PORTAL.ola.manage_for_approval_ro" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">        
        function OnToolbarItemClick(s, e) {
            if (IsExportToolbarCommand(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }
            else if (e.item.name == "approveApplic") {
                if (confirm("Confirm cancellation? This action cannot be undone.")) {
                    clbckapproveApplic.PerformCallback();
                }

            }
        }
        function IsExportToolbarCommand(command) {
            return command == "ExportToPDF" || command == "ExportToXLSX" || command == "ExportToXLS";
        }
        function refreshGrdvws() {
            if (typeof grdvwManageLeaves !== "undefined" && ASPxClientUtils.IsExists(grdvwManageLeaves)) {
                if (!grdvwManageLeaves.InCallback()) {
                    grdvwManageLeaves.Refresh();
                }
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12 m12 l12">
            <dx:ASPxLabel ID="lblForApprovStatus" runat="server" Text="PENDING APPROVAL (REC OFF)" CssClass="flow-text"></dx:ASPxLabel>
            <dx:ASPxLabel runat="server" ID="lblMsg" Text="" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
            <dx:ASPxGridView ID="grdvwManageLeaves" ClientInstanceName="grdvwManageLeaves" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcManageLeaves" KeyFieldName="ID" OnRowUpdated="grdvwManageLeaves_RowUpdated" OnToolbarItemClick="grdvwManageLeaves_ToolbarItemClick" OnDetailRowExpandedChanged="grdvwManageLeaves_DetailRowExpandedChanged">
                <SettingsDetail ShowDetailRow="true" AllowOnlyOneMasterRowExpanded="true" />
                <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" SelectionChanged="function(s,e) { onFocusedRowChanged(s,e); }" Init="function(s,e) { grdvwManageLeaves.SetFocusedRowIndex(-1); } " />
                <Images>
                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <EditFormLayoutProperties>
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                    <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                </EditFormLayoutProperties>
                <SettingsLoadingPanel ImagePosition="Top" />
                <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" AllowSelectByRowClick="true" />
                <SettingsDataSecurity AllowEdit="true" AllowInsert="False" AllowDelete="False"></SettingsDataSecurity>
                <SettingsEditing Mode="Batch"></SettingsEditing>
                <SettingsSearchPanel CustomEditorID="txtSearchLeaves" />
                <Settings ColumnMinWidth="90" />
                <SettingsCommandButton>
                    <CancelButton Text=" Cancel">
                        <Styles>
                            <Style CssClass="fa fa-times orange-text pull-right" DisabledStyle-ForeColor="#BBBBBB"></Style>
                        </Styles>
                    </CancelButton>
                    <EditButton Text="&#xf103;">
                        <Styles>
                            <Style Font-Size="20px" Font-Names="FontAwesome"></Style>
                        </Styles>
                    </EditButton>
                    <UpdateButton Text=" Save Changes">
                        <Styles>
                            <Style CssClass="fa fa-save pull-right"></Style>
                        </Styles>
                    </UpdateButton>
                </SettingsCommandButton>
                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <SettingsPopup>
                    <HeaderFilter Height="420" Width="290" />
                </SettingsPopup>
                <SettingsText EmptyDataRow="---" />
                <Styles>
                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                    <LoadingPanel BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanel>
                </Styles>
                <Toolbars>
                    <dx:GridViewToolbar   Name="manageLeaveApplic">
                        <Items>
                            <dx:GridViewToolbarItem>
                                <Template>
                                    <dx:ASPxButtonEdit ID="txtSearchLeaves" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                </Template>
                            </dx:GridViewToolbarItem>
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
                    <dx:GridViewDataTextColumn FieldName="ID" Caption="Applic #">
                        <EditFormSettings Visible="False" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="USER_ID" Caption="Employee">
                        <PropertiesComboBox DataSourceID="datasrcEmpInfo" ValueType="System.String" ValueField="USER_ID" TextField="FULLNAME" TextFormatString="{0}"></PropertiesComboBox>
                        <EditFormSettings Visible="False" />
                        <Settings AllowHeaderFilter="True" />
                        <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataTextColumn FieldName="TYPE" Caption="Type" AdaptivePriority="2">
                        <EditFormSettings Visible="False" />
                        <Settings AllowHeaderFilter="True" />
                        <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="VL_LOCATION" Caption="VL Location">
                        <EditFormSettings Visible="False" />
                        <Settings AllowHeaderFilter="True" />
                        <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                        <PropertiesTextEdit NullDisplayText="---"></PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="SL_LOCATION" Caption="SL Location">
                        <EditFormSettings Visible="False" />
                        <Settings AllowHeaderFilter="True" />
                        <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                        <PropertiesTextEdit NullDisplayText="---"></PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="COMMUTATION" Caption="Commutation">
                        <EditFormSettings Visible="False" />
                        <Settings AllowHeaderFilter="True" />
                        <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="WORKING_DAYS" Caption="No. of Working Days">
                        <EditFormSettings Visible="False" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="APPLIC_STATUS" Caption="Status" AdaptivePriority="1">
                        <CellStyle Font-Bold="true"></CellStyle>
                        <PropertiesComboBox EnableSynchronization="False" AllowMouseWheel="true">
                            <Items>
                                <dx:ListEditItem Text="DISAPPROVED" Value="DISAPPROVED" />
                                <dx:ListEditItem Text="APPROVED" Value="PENDING APPROVAL (LEAVE MGR)" />
                            </Items>
                        </PropertiesComboBox>
                        <Settings AllowHeaderFilter="True" />
                        <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataDateColumn FieldName="UP_DATE" Caption="Updated On">
                        <EditFormSettings Visible="False" />
                        <Settings AllowHeaderFilter="True" />
                        <PropertiesDateEdit DisplayFormatString="dd MMM yyyy / hh:mm tt" NullDisplayText="---"></PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Submitted On" SortIndex="0" SortOrder="Descending" AdaptivePriority="3">
                        <EditFormSettings Visible="False" />
                        <Settings AllowHeaderFilter="True" />
                        <PropertiesDateEdit DisplayFormatString="dd MMM yyyy / hh:mm tt"></PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>
                </Columns>
                <FormatConditions>
                    <dx:GridViewFormatConditionHighlight FieldName="APPLIC_STATUS" Expression="[APPLIC_STATUS] = 'APPROVED'" Format="GreenFillWithDarkGreenText" />
                    <dx:GridViewFormatConditionHighlight FieldName="APPLIC_STATUS" Expression="[APPLIC_STATUS] = 'CANCELLED'" Format="LightRedFillWithDarkRedText" />
                    <dx:GridViewFormatConditionHighlight FieldName="APPLIC_STATUS" Expression="StartsWith([APPLIC_STATUS], 'PENDING')" Format="YellowFillWithDarkYellowText" />
                </FormatConditions>
                <Templates>
                    <DetailRow>
                        <dx:ASPxFormLayout ID="frmlytLeaveDetails" ClientInstanceName="frmlytLeaveDetails" runat="server" Width="100%">
                            <SettingsItemCaptions Location="Top" />
                            <Styles>
                                <LayoutItem>
                                    <Caption Font-Size="Medium" Font-Bold="true"></Caption>
                                    <NestedControlCell Paddings-PaddingLeft="20"></NestedControlCell>
                                </LayoutItem>
                            </Styles>
                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                            <Items>
                                <dx:LayoutGroup Caption="Details" ColCount="3" Width="100%">
                                    <Items>
                                        <dx:LayoutGroup Caption="Application" ColCount="1" ColSpan="1" Width="33%">
                                            <Items>
                                                <dx:LayoutItem FieldName="Applic #">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel runat="server" Text='<%# Eval("ID") %>' />
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                                <dx:LayoutItem FieldName="Leave Type">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel runat="server" Text='<%# Eval("TYPE") %>' />
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                                <dx:LayoutItem FieldName="Leave Type (Others)">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel runat="server" Text='<%# Eval("TYPE_OTHERS") %>' />
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                                <dx:LayoutItem FieldName="Status">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel runat="server" ID="lblStatus" Text='<%# Eval("APPLIC_STATUS") %>' />
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                                <dx:LayoutItem FieldName="Remarks">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel runat="server" Text='<%# Eval("Remarks") %>' />
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                                <dx:LayoutItem FieldName="Commutation">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel runat="server" Text='<%# Eval("COMMUTATION") %>' />
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                                <dx:LayoutItem FieldName="Submitted">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel ID="lblDateCreated" runat="server" Text='<%# Eval("DATE_CREATED", "{0:dd MMM yyyy / hh:mm tt}") %>' />
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                                <dx:LayoutItem FieldName="Last Updated">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel ID="lblUpDate" runat="server" Text='<%# Eval("UP_DATE", "{0:dd MMM yyyy / hh:mm tt}") %>' />
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                            </Items>
                                        </dx:LayoutGroup>
                                        <dx:LayoutGroup Caption="Location" ColCount="1" ColSpan="1" Width="33%">
                                            <Items>
                                                <dx:LayoutItem FieldName="Vacation Leave Location">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel runat="server" Text='<%# Eval("VL_LOCATION") %>' />
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                                <dx:LayoutItem FieldName="Abroad">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel runat="server" Text='<%# Eval("LOCATION_ABROAD") %>' />
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                                <dx:LayoutItem FieldName="Sick Leave Location">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel runat="server" Text='<%# Eval("SL_LOCATION") %>' />
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                                <dx:LayoutItem FieldName="Hospital">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel runat="server" Text='<%# Eval("LOCATION_HOSPITAL") %>' />
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                            </Items>
                                        </dx:LayoutGroup>
                                        <dx:LayoutGroup Caption="Dates" ColCount="1" ColSpan="1" Width="25%">
                                            <Items>
                                                <dx:LayoutItem FieldName="No. of Working Days">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel runat="server" Text='<%# Eval("WORKING_DAYS") %>' />
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                                <dx:LayoutItem FieldName="Inclusive Dates">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxGridView ID="grdvwInclusiveDates" runat="server" DataSourceID="datasrcInclusiveDates" OnCustomColumnDisplayText="grdvwInclusiveDates_CustomColumnDisplayText">
                                                                <SettingsBehavior AllowSort="false" AllowDragDrop="false" />
                                                                <Settings ShowColumnHeaders="false" GridLines="None" />
                                                                <SettingsPager Mode="ShowAllRecords"></SettingsPager>
                                                                <Columns>
                                                                    <dx:GridViewDataTextColumn Caption="No." ReadOnly="true" UnboundType="String"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataDateColumn FieldName="INCL_DATE">
                                                                        <PropertiesDateEdit DisplayFormatString="D"></PropertiesDateEdit>
                                                                    </dx:GridViewDataDateColumn>
                                                                </Columns>
                                                            </dx:ASPxGridView>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                            </Items>
                                        </dx:LayoutGroup>
                                    </Items>
                                </dx:LayoutGroup>
                            </Items>
                        </dx:ASPxFormLayout>
                    </DetailRow>
                </Templates>
            </dx:ASPxGridView>
        </div>
    </div>
    <dx:ASPxGridViewExporter ID="xportr" ExportEmptyDetailGrid="false" Landscape="true" ExportSelectedRowsOnly="false" runat="server" PaperKind="A4" TopMargin="5" RightMargin="5" BottomMargin="5" LeftMargin="5" MaxColumnWidth="150"></dx:ASPxGridViewExporter>
    <asp:SqlDataSource ID="datasrcManageLeaves" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' OldValuesParameterFormatString="original_{0}" UpdateCommand="UPDATE BI_ASIS.OLA_APPLIC SET APPLIC_STATUS = :APPLIC_STATUS WHERE (ID = :original_ID)">
        <UpdateParameters>
            <asp:Parameter Name="APPLIC_STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="Decimal"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="datasrcInclusiveDates" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>'></asp:SqlDataSource>
    <asp:SqlDataSource ID="datasrcEmpInfo" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "USER_ID", "FULLNAME" FROM "EMP_INFO"'></asp:SqlDataSource>
</asp:Content>
