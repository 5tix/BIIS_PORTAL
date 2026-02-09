<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="apply-manage-leaves.aspx.cs" Inherits="BIIS_PORTAL.ola.apply_manage_leaves" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function changeLeaveType(s, e) {
            var val = s.GetValue();
            frmlytLeaveApplic.GetItemByName('OtherTypeOfLeave').SetVisible(false);
            frmlytLeaveApplic.GetItemByName('LocationOfVL').SetVisible(false);
            frmlytLeaveApplic.GetItemByName('LocationOfSL').SetVisible(false);
            frmlytLeaveApplic.GetItemByName('SpecifyLocationOfVL').SetVisible(false);
            frmlytLeaveApplic.GetItemByName('SpecifyLocationOfSL').SetVisible(false);
            txtLocationSL.SetValue('');
            txtLocationVL.SetValue('');
            txtOtherLeaveType.SetText('');
            txtLocationAbroad.SetText('');
            txtLocationHospital.SetText('');
            if (val == 'OTHERS') {
                frmlytLeaveApplic.GetItemByName('OtherTypeOfLeave').SetVisible(true);
            }
            else if (val == 'VACATION LEAVE') {

                frmlytLeaveApplic.GetItemByName('LocationOfVL').SetVisible(true);
            }
            else if (val == 'SICK LEAVE') {
                frmlytLeaveApplic.GetItemByName('LocationOfSL').SetVisible(true);
            }
        }
        function changeVLLocation(s, e) {
            var val = s.GetValue();
            frmlytLeaveApplic.GetItemByName('SpecifyLocationOfVL').SetVisible(false);
            txtLocationAbroad.SetText('');
            if (val == 'ABROAD') {
                frmlytLeaveApplic.GetItemByName('SpecifyLocationOfVL').SetVisible(true);
            }
        }
        function changeSLLocation(s, e) {
            var val = s.GetValue();
            frmlytLeaveApplic.GetItemByName('SpecifyLocationOfSL').SetVisible(false);
            txtLocationHospital.SetText('');
            if (val == 'IN HOSPITAL') {
                frmlytLeaveApplic.GetItemByName('SpecifyLocationOfSL').SetVisible(true);
            }
        }
        function uploadComplete(s, e) {
            tokenUploadedFiles.ClearTokenCollection();
            tokenUploadedFiles.AddToken(e.callbackData);
        }
        function submitApplic(s, e) {
            if (ASPxClientEdit.ValidateGroup(null)) {
                if (confirm("Confirm submission of leave application?")) {
                    clbkpnlLeaveForm.PerformCallback();
                }
            }
        }
        function OnToolbarItemClick(s, e) {
            if (IsExportToolbarCommand(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }
            else if (e.item.name == "cancelApplic") {
                grdvwManageLeaves.GetRowValues(grdvwManageLeaves.GetFocusedRowIndex(), "ID;APPLIC_STATUS", onGetRowValues);
            }
        }
        function onGetRowValues(values) {

            if (values[1] == "CANCELLED" || values[1] == null) {
                return;
            }
            else {
                if (confirm("Confirm cancellation? This action cannot be undone.")) {
                    clbckCancelApplic.PerformCallback(values[0]);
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
            if (typeof grdvwViewCredits !== "undefined" && ASPxClientUtils.IsExists(grdvwViewCredits)) {
                if (!grdvwViewCredits.InCallback()) {
                    grdvwViewCredits.Refresh();
                }
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxCallback ID="clbckCancelApplic" ClientInstanceName="clbckCancelApplic" OnCallback="clbckCancelApplic_Callback" runat="server">
        <ClientSideEvents CallbackComplete="function(s,e) { refreshGrdvws(); } " />
    </dx:ASPxCallback>
    <div class="row">
        <div class="col s12 m12 l12">
            <dx:ASPxPageControl ID="pgctrlApplyManageLeaves" runat="server" Width="100%" EnableCallBacks="true" EnableCallbackCompression="true">
                <ClientSideEvents TabClick="function(s,e) { refreshGrdvws(); } " />
                <TabStyle HorizontalAlign="Right"></TabStyle>
                <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                <SettingsLoadingPanel ImagePosition="Top" />
                <LoadingPanelStyle BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanelStyle>
                <TabPages>
                    <dx:TabPage Text="&#xf1d8; Apply Leave">
                        <ContentCollection>
                            <dx:ContentControl>
                                <dx:ASPxCallbackPanel ID="clbkpnlLeaveForm" ClientInstanceName="clbkpnlLeaveForm" OnCallback="clbkpnlLeaveForm_Callback" runat="server">
                                    <Images>
                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                    </Images>
                                    <SettingsLoadingPanel ImagePosition="Top" Text="Submitting..." />
                                    <LoadingPanelStyle BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanelStyle>
                                    <PanelCollection>
                                        <dx:PanelContent>
                                            <dx:ASPxFormLayout ID="frmlytLeaveApplic" ClientInstanceName="frmlytLeaveApplic" runat="server" ColCount="2" Width="100%">
                                                <SettingsItemCaptions Location="Top" />
                                                <Styles>
                                                    <LayoutItem>
                                                        <Caption Font-Size="Medium"></Caption>
                                                    </LayoutItem>
                                                </Styles>
                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                                                <Items>
                                                    <dx:LayoutGroup Caption="Leave Application Form" ColSpan="2" Width="100%">
                                                        <Items>
                                                            <dx:LayoutGroup ShowCaption="False" ColSpan="1" Width="50%" ColCount="1">
                                                                <Items>
                                                                    <dx:LayoutItem Caption="Name of Employee">
                                                                        <LayoutItemNestedControlCollection>
                                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                                <dx:ASPxLabel runat="server" ID="txtEmpName" Font-Bold="true" Font-Size="Large"></dx:ASPxLabel>
                                                                            </dx:LayoutItemNestedControlContainer>
                                                                        </LayoutItemNestedControlCollection>
                                                                    </dx:LayoutItem>
                                                                    <dx:LayoutItem Caption="Type of Leave">
                                                                        <LayoutItemNestedControlCollection>
                                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                                <dx:ASPxComboBox runat="server" Width="100%" ID="txtLeaveType" AllowMouseWheel="false">
                                                                                    <ClientSideEvents SelectedIndexChanged="function(s,e){ changeLeaveType(s,e); }" />
                                                                                    <Items>
                                                                                        <dx:ListEditItem Text="VACATION LEAVE" Value="VACATION LEAVE" />
                                                                                        <dx:ListEditItem Text="SICK LEAVE" Value="SICK LEAVE" />
                                                                                        <dx:ListEditItem Text="MATERNITY/PATERNITY LEAVE" Value="MATERNITY/PATERNITY LEAVE" />
                                                                                        <dx:ListEditItem Text="OTHERS" Value="OTHERS" />
                                                                                    </Items>
                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                </dx:ASPxComboBox>
                                                                            </dx:LayoutItemNestedControlContainer>
                                                                        </LayoutItemNestedControlCollection>
                                                                    </dx:LayoutItem>
                                                                    <dx:LayoutItem Caption="Specify Other Type of Leave" Name="OtherTypeOfLeave" ClientVisible="false">
                                                                        <LayoutItemNestedControlCollection>
                                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                                <dx:ASPxTextBox runat="server" Width="100%" ID="txtOtherLeaveType" ClientInstanceName="txtOtherLeaveType" MaxLength="200">
                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                </dx:ASPxTextBox>
                                                                            </dx:LayoutItemNestedControlContainer>
                                                                        </LayoutItemNestedControlCollection>
                                                                    </dx:LayoutItem>
                                                                    <dx:LayoutItem Caption="Location" Name="LocationOfVL" ClientVisible="false">
                                                                        <LayoutItemNestedControlCollection>
                                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                                <dx:ASPxComboBox runat="server" ClientInstanceName="txtLocationVL" ID="txtLocationVL" AllowMouseWheel="false" Width="100%">
                                                                                    <ClientSideEvents SelectedIndexChanged="function(s,e){ changeVLLocation(s,e); }" />
                                                                                    <Items>
                                                                                        <dx:ListEditItem Text="ABROAD (SPECIFY)" Value="ABROAD" />
                                                                                        <dx:ListEditItem Text="WITHIN THE PHILIPPINES" Value="WITHIN THE PHILIPPINES" />
                                                                                    </Items>
                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                </dx:ASPxComboBox>
                                                                            </dx:LayoutItemNestedControlContainer>
                                                                        </LayoutItemNestedControlCollection>
                                                                    </dx:LayoutItem>
                                                                    <dx:LayoutItem Caption="Location" Name="LocationOfSL" ClientVisible="false">
                                                                        <LayoutItemNestedControlCollection>
                                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                                <dx:ASPxComboBox runat="server" ClientInstanceName="txtLocationSL" ID="txtLocationSL" AllowMouseWheel="false" Width="100%">
                                                                                    <ClientSideEvents SelectedIndexChanged="function(s,e){ changeSLLocation(s,e); }" />
                                                                                    <Items>
                                                                                        <dx:ListEditItem Text="IN HOSPITAL (SPECIFY)" Value="IN HOSPITAL" />
                                                                                        <dx:ListEditItem Text="OUT PATIENT" Value="OUT PATIENT" />
                                                                                    </Items>
                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                </dx:ASPxComboBox>
                                                                            </dx:LayoutItemNestedControlContainer>
                                                                        </LayoutItemNestedControlCollection>
                                                                    </dx:LayoutItem>
                                                                    <dx:LayoutItem Caption="Specify" Name="SpecifyLocationOfVL" ClientVisible="false">
                                                                        <LayoutItemNestedControlCollection>
                                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                                <dx:ASPxTextBox runat="server" Width="100%" ID="txtLocationAbroad" ClientInstanceName="txtLocationAbroad" MaxLength="250">
                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                </dx:ASPxTextBox>
                                                                            </dx:LayoutItemNestedControlContainer>
                                                                        </LayoutItemNestedControlCollection>
                                                                    </dx:LayoutItem>
                                                                    <dx:LayoutItem Caption="Specify" Name="SpecifyLocationOfSL" ClientVisible="false">
                                                                        <LayoutItemNestedControlCollection>
                                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                                <dx:ASPxTextBox runat="server" Width="100%" ID="txtLocationHospital" ClientInstanceName="txtLocationHospital" MaxLength="250">
                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                </dx:ASPxTextBox>
                                                                            </dx:LayoutItemNestedControlContainer>
                                                                        </LayoutItemNestedControlCollection>
                                                                    </dx:LayoutItem>
                                                                    <dx:LayoutItem Caption="Remarks">
                                                                        <LayoutItemNestedControlCollection>
                                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                                <dx:ASPxMemo runat="server" Height="100" Width="100%" ID="txtRemarks" MaxLength="500">
                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                </dx:ASPxMemo>
                                                                            </dx:LayoutItemNestedControlContainer>
                                                                        </LayoutItemNestedControlCollection>
                                                                    </dx:LayoutItem>
                                                                    <dx:LayoutItem Caption="Commutation">
                                                                        <LayoutItemNestedControlCollection>
                                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                                <dx:ASPxComboBox runat="server" Width="100%" ID="txtCommutation" AllowMouseWheel="false" SelectedIndex="1">
                                                                                    <Items>
                                                                                        <dx:ListEditItem Text="REQUESTED" Value="REQUESTED" />
                                                                                        <dx:ListEditItem Text="NOT REQUESTED" Value="NOT REQUESTED" />
                                                                                    </Items>
                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                </dx:ASPxComboBox>
                                                                            </dx:LayoutItemNestedControlContainer>
                                                                        </LayoutItemNestedControlCollection>
                                                                    </dx:LayoutItem>
                                                                </Items>
                                                            </dx:LayoutGroup>
                                                            <dx:LayoutGroup ShowCaption="False" ColSpan="1" Width="50%" ColCount="1">
                                                                <Items>
                                                                    <dx:LayoutItem Caption="Inclusive Dates" HelpText="Hold click and drag your pointer or hold the Shift key and click the start and last date to select a range of dates. Hold the Ctrl key and click to select/deselect specific dates.">
                                                                        <LayoutItemNestedControlCollection>
                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                <dx:ASPxCalendar ID="calInclDates" ShowWeekNumbers="false" EnableMultiSelect="true" runat="server" Width="100%">
                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                    </ValidationSettings>
                                                                                </dx:ASPxCalendar>
                                                                            </dx:LayoutItemNestedControlContainer>
                                                                        </LayoutItemNestedControlCollection>
                                                                    </dx:LayoutItem>
                                                                    <dx:LayoutItem Caption="Supporting Documents (eg. certificates, letters)" HelpText="Multiple documents should be consolidated into 1 PDF file only.">
                                                                        <LayoutItemNestedControlCollection>
                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                <dx:ASPxUploadControl runat="server" ShowProgressPanel="true" AutoStartUpload="true" ID="ucAttachments" ClientInstanceName="ucAttachments" OnFileUploadComplete="ucAttachments_FileUploadComplete" Width="100%">
                                                                                    <ClientSideEvents FileUploadComplete="function(s,e){ uploadComplete(s,e); }" />
                                                                                    <BrowseButton Text="&#xf0c6; Add File"></BrowseButton>
                                                                                    <AdvancedModeSettings EnableMultiSelect="false" EnableDragAndDrop="true" DropZoneText="Upload supporting documents.">
                                                                                    </AdvancedModeSettings>
                                                                                    <ValidationSettings
                                                                                        AllowedFileExtensions=".pdf"
                                                                                        MaxFileSize="100000000">
                                                                                    </ValidationSettings>
                                                                                </dx:ASPxUploadControl>
                                                                                <dx:ASPxTokenBox runat="server" AllowCustomTokens="false" ID="tokenUploadedFiles" Width="100%" ClientInstanceName="tokenUploadedFiles">
                                                                                </dx:ASPxTokenBox>
                                                                            </dx:LayoutItemNestedControlContainer>
                                                                        </LayoutItemNestedControlCollection>
                                                                    </dx:LayoutItem>
                                                                </Items>
                                                            </dx:LayoutGroup>
                                                            <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxButton runat="server" ID="btnSubmit" AutoPostBack="false" Text="&#xf1d9; Submit">
                                                                            <ClientSideEvents Click="function(s,e){
                                                 if (ASPxClientEdit.ValidateGroup(null)) {
                                                        submitApplic(s,e);
                                                    }                                                                                                
                                                   }" />
                                                                        </dx:ASPxButton>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxLabel runat="server" ID="lblMsg" Text="" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                        </Items>
                                                    </dx:LayoutGroup>
                                                </Items>
                                            </dx:ASPxFormLayout>
                                        </dx:PanelContent>
                                    </PanelCollection>
                                </dx:ASPxCallbackPanel>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Text="&#xf073; Manage Leaves">
                        <ContentCollection>
                            <dx:ContentControl>
                                <div class="row">
                                    <div class="col s12">
                                        <dx:ASPxGridView ID="grdvwManageLeaves" ClientInstanceName="grdvwManageLeaves" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcManageLeaves" KeyFieldName="ID" OnToolbarItemClick="grdvwManageLeaves_ToolbarItemClick" OnDetailRowExpandedChanged="grdvwManageLeaves_DetailRowExpandedChanged">
                                            <SettingsDetail ShowDetailRow="true" AllowOnlyOneMasterRowExpanded="true" />
                                            <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" Init="function(s,e) { grdvwManageLeaves.SetFocusedRowIndex(-1); } " />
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
                                            <SettingsDataSecurity AllowEdit="false" AllowInsert="false" AllowDelete="false"></SettingsDataSecurity>
                                            <SettingsSearchPanel CustomEditorID="txtSearchLeaves" />
                                            <Settings ColumnMinWidth="90" />
                                            <SettingsPopup>
                                                <HeaderFilter Height="420" Width="290" />
                                            </SettingsPopup>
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
                                                        <dx:GridViewToolbarItem Name="cancelApplic" Text="&#xf057; Cancel" BeginGroup="true" ToolTip="Cancel selected application">
                                                            <ItemStyle CssClass="red-text" />
                                                        </dx:GridViewToolbarItem>
                                                    </Items>
                                                </dx:GridViewToolbar>
                                            </Toolbars>
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="ID" Caption="Applic #"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="TYPE" Caption="Type" AdaptivePriority="2">
                                                    <Settings AllowHeaderFilter="True" />
                                                    <SettingsHeaderFilter Mode="CheckedList" />
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="VL_LOCATION" Caption="VL Location">
                                                    <Settings AllowHeaderFilter="True" />
                                                    <SettingsHeaderFilter Mode="CheckedList" />
                                                    <PropertiesTextEdit NullDisplayText="---"></PropertiesTextEdit>
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="SL_LOCATION" Caption="SL Location">
                                                    <Settings AllowHeaderFilter="True" />
                                                    <SettingsHeaderFilter Mode="CheckedList" />
                                                    <PropertiesTextEdit NullDisplayText="---"></PropertiesTextEdit>
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="COMMUTATION" Caption="Commutation">
                                                    <Settings AllowHeaderFilter="True" />
                                                    <SettingsHeaderFilter Mode="CheckedList" />
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="WORKING_DAYS" Caption="No. of Working Days"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="APPLIC_STATUS" Caption="Status" AdaptivePriority="1">
                                                    <Settings AllowHeaderFilter="True" />
                                                    <SettingsHeaderFilter Mode="CheckedList" />
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataDateColumn FieldName="UP_DATE" Caption="Updated On">
                                                    <Settings AllowHeaderFilter="True" />
                                                    <PropertiesDateEdit DisplayFormatString="dd MMM yyyy / hh:mm tt" NullDisplayText="---"></PropertiesDateEdit>
                                                </dx:GridViewDataDateColumn>
                                                <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Submitted On" SortIndex="0" SortOrder="Descending" AdaptivePriority="3">
                                                    <Settings AllowHeaderFilter="True" />
                                                    <PropertiesDateEdit DisplayFormatString="dd MMM yyyy / hh:mm tt"></PropertiesDateEdit>
                                                </dx:GridViewDataDateColumn>
                                            </Columns>
                                            <FormatConditions>
                                                <dx:GridViewFormatConditionHighlight FieldName="APPLIC_STATUS" Expression="[APPLIC_STATUS] = 'APPROVED'" Format="GreenFillWithDarkGreenText" />
                                                <dx:GridViewFormatConditionHighlight FieldName="APPLIC_STATUS" Expression="[APPLIC_STATUS] = 'CANCELLED' || [APPLIC_STATUS] = 'DISAPPROVED'" Format="LightRedFillWithDarkRedText" />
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
                                        <asp:SqlDataSource ID="datasrcEmpInfo" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "FULLNAME" FROM "EMP_INFO"'></asp:SqlDataSource>
                                        <asp:SqlDataSource ID="datasrcManageLeaves" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>'></asp:SqlDataSource>
                                        <asp:SqlDataSource ID="datasrcInclusiveDates" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>'></asp:SqlDataSource>
                                    </div>
                                </div>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Text="&#xf271; View Credits">
                        <ContentCollection>
                            <dx:ContentControl>
                                <div class="row">
                                    <div class="col l3 m6 s12">
                                        <dx:ASPxComboBox runat="server" ID="cmbxLeaveType" AllowMouseWheel="false" NullText="SELECT ONE" NullTextDisplayMode="UnfocusedAndFocused" Caption="Leave Type" Width="100%">
                                            <CaptionStyle Font-Bold="true" Font-Size="Large"></CaptionStyle>
                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                            <ClientSideEvents SelectedIndexChanged="function(s,e) { refreshGrdvws(); }" />
                                            <Items>
                                                <dx:ListEditItem Text="VACATION LEAVE" Value="VACATION LEAVE" Selected="true" />
                                                <dx:ListEditItem Text="SICK LEAVE" Value="SICK LEAVE" />
                                                <dx:ListEditItem Text="MATERNITY/PATERNITY LEAVE" Value="MATERNITY/PATERNITY LEAVE" />
                                                <dx:ListEditItem Text="OTHERS" Value="OTHERS" />
                                            </Items>
                                        </dx:ASPxComboBox>
                                    </div>
                                    <div class="col s12">
                                        <dx:ASPxGridView ID="grdvwViewCredits" ClientInstanceName="grdvwViewCredits" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcViewCredits" KeyFieldName="ID" OnToolbarItemClick="grdvwViewCredits_ToolbarItemClick">
                                            <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" />
                                            <Images>
                                                <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                            </Images>
                                            <SettingsLoadingPanel ImagePosition="Top" />
                                            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" />
                                            <SettingsDataSecurity AllowEdit="false" AllowInsert="false" AllowDelete="false"></SettingsDataSecurity>
                                            <Settings ColumnMinWidth="90" />
                                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                            </SettingsPager>
                                            <SettingsText EmptyDataRow="---" />
                                            <Styles>
                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                <LoadingPanel BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanel>
                                            </Styles>
                                            <Toolbars>
                                                <dx:GridViewToolbar   Name="viewCredits">
                                                    <Items>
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
                                                <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataDateColumn FieldName="PERIOD_FROM" Caption="From" SortIndex="0" SortOrder="Descending" AdaptivePriority="4">
                                                    <Settings AllowHeaderFilter="True" />
                                                    <PropertiesDateEdit DisplayFormatString="dd MMM yyyy"></PropertiesDateEdit>
                                                </dx:GridViewDataDateColumn>
                                                <dx:GridViewDataDateColumn FieldName="PERIOD_TO" Caption="To" AdaptivePriority="4">
                                                    <Settings AllowHeaderFilter="True" />
                                                    <PropertiesDateEdit DisplayFormatString="dd MMM yyyy"></PropertiesDateEdit>
                                                </dx:GridViewDataDateColumn>
                                                <dx:GridViewDataTextColumn FieldName="LEAVE_TYPE" Caption="Leave Type" AdaptivePriority="2">
                                                    <Settings AllowHeaderFilter="True" />
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="CREDIT_TYPE" Caption="+ / -" AdaptivePriority="3">
                                                    <Settings AllowHeaderFilter="True" />
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="AMOUNT" Caption="Amount" AdaptivePriority="1"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="Remarks"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Entered On" SortIndex="0" SortOrder="Descending" AdaptivePriority="3">
                                                    <Settings AllowHeaderFilter="True" />
                                                    <PropertiesDateEdit DisplayFormatString="dd MMM yyyy / hh:mm tt"></PropertiesDateEdit>
                                                </dx:GridViewDataDateColumn>
                                            </Columns>
                                            <FormatConditions>
                                                <dx:GridViewFormatConditionHighlight ApplyToRow="true" Expression="[CREDIT_TYPE] = 'EARNING'" Format="GreenFillWithDarkGreenText" />
                                                <dx:GridViewFormatConditionHighlight ApplyToRow="true" Expression="[CREDIT_TYPE] = 'DEDUCTION'" Format="YellowFillWithDarkYellowText" />
                                            </FormatConditions>
                                        </dx:ASPxGridView>
                                        <asp:SqlDataSource ID="datasrcViewCredits" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>'></asp:SqlDataSource>
                                    </div>
                                </div>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                </TabPages>
            </dx:ASPxPageControl>
        </div>
    </div>
    <dx:ASPxGridViewExporter ID="xportr" ExportEmptyDetailGrid="false" Landscape="true" ExportSelectedRowsOnly="false" runat="server" PaperKind="A4" TopMargin="5" RightMargin="5" BottomMargin="5" LeftMargin="5" MaxColumnWidth="150"></dx:ASPxGridViewExporter>
</asp:Content>
