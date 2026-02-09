<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-payroll-data.aspx.cs" Inherits="BIIS_PORTAL.payroll.manage_payroll_data" %>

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
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container">
        <div class="row">
            <div class="col s12">
                <dx:ASPxPageControl ID="pgctrlManagePayrollData" runat="server" Width="100%" TabPosition="Top">
                    <TabStyle HorizontalAlign="Right"></TabStyle>
                    <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                    <SettingsLoadingPanel Text="" ImagePosition="Top" />
                    <TabPages>
                        <dx:TabPage Text="&#xf03a; Particulars">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxPageControl ID="pgctrlParticulars" runat="server" Width="100%" TabPosition="Top">
                                        <TabStyle HorizontalAlign="Right"></TabStyle>
                                        <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                        <SettingsLoadingPanel Text="" ImagePosition="Top" />
                                        <TabPages>
                                            <dx:TabPage Text="Basic">
                                                <ContentCollection>
                                                    <dx:ContentControl>
                                                        <dx:ASPxGridView ID="grdvwParticulars" ClientInstanceName="grdvwParticulars" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcParticulars" KeyFieldName="ID" OnRowUpdating="grdvwParticulars_RowUpdating" OnRowInserting="grdvwParticulars_RowInserting" OnToolbarItemClick="grdvwParticulars_ToolbarItemClick">
                                                            <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" />
                                                            <Images>
                                                                <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                            </Images>
                                                            <EditFormLayoutProperties>
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                            </EditFormLayoutProperties>
                                                            <SettingsLoadingPanel ImagePosition="Top" />
                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                            <Settings ColumnMinWidth="90" />
                                                            <SettingsCommandButton>
                                                                <CancelButton Text=" Cancel">
                                                                    <Styles>
                                                                        <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                                    </Styles>
                                                                </CancelButton>
                                                                <UpdateButton Text=" Update">
                                                                    <Styles>
                                                                        <Style CssClass="fa fa-save pull-right"></Style>
                                                                    </Styles>
                                                                </UpdateButton>
                                                            </SettingsCommandButton>
                                                            <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                                            <SettingsEditing EditFormColumnCount="2"></SettingsEditing>
                                                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                            </SettingsPager>
                                                            <SettingsSearchPanel CustomEditorID="txtSearchPartic" />
                                                            <Styles>
                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                            </Styles>
                                                            <Toolbars>
                                                                <dx:GridViewToolbar   Visible="true" ItemAlign="Right">
                                                                    <Items>
                                                                        <dx:GridViewToolbarItem>
                                                                            <Template>
                                                                                <dx:ASPxButtonEdit ID="txtSearchPartic" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                                            </Template>
                                                                        </dx:GridViewToolbarItem>
                                                                        <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="Image" />
                                                                        <dx:GridViewToolbarItem Command="Edit" DisplayMode="Image" />
                                                                        <dx:GridViewToolbarItem Command="Delete" DisplayMode="Image" />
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
                                                                <dx:GridViewCommandColumn SelectAllCheckboxMode="AllPages" ShowSelectCheckbox="true" VisibleIndex="0" Width="20px"></dx:GridViewCommandColumn>
                                                                <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="SHORT_DESC" Caption="Short Desc">
                                                                    <EditFormSettings VisibleIndex="0" />
                                                                    <PropertiesTextEdit NullDisplayText="--">
                                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                                        </ValidationSettings>
                                                                    </PropertiesTextEdit>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="SHORT_CODE" Caption="Short Code">
                                                                    <EditFormSettings VisibleIndex="2" />
                                                                    <Settings AllowHeaderFilter="False" />
                                                                    <PropertiesTextEdit NullDisplayText="--">
                                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                                        </ValidationSettings>
                                                                    </PropertiesTextEdit>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="LONG_CODE" Caption="Long Code">
                                                                    <EditFormSettings VisibleIndex="3" />
                                                                    <Settings AllowHeaderFilter="False" />
                                                                    <PropertiesTextEdit NullDisplayText="--">
                                                                    </PropertiesTextEdit>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="LONG_DESC" Caption="Long Desc">
                                                                    <EditFormSettings VisibleIndex="1" />
                                                                    <Settings AllowHeaderFilter="False" />
                                                                    <PropertiesTextEdit NullDisplayText="--">
                                                                    </PropertiesTextEdit>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataComboBoxColumn FieldName="TYPE" Caption="Type">
                                                                    <EditFormSettings VisibleIndex="4" />
                                                                    <PropertiesComboBox NullDisplayText="--">
                                                                        <ClientSideEvents ValueChanged="function(s,e) { if (s.GetValue() == 'DEDUCTION') { txtTaxable.SetEnabled(false); txtTaxable.SetValue(''); } else { txtTaxable.SetEnabled(true); txtTaxable.SetValue('NO'); } }" />
                                                                        <Items>
                                                                            <dx:ListEditItem Text="EARNING" Value="EARNING" />
                                                                            <dx:ListEditItem Text="DEDUCTION" Value="DEDUCTION" />
                                                                        </Items>
                                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                                        </ValidationSettings>
                                                                    </PropertiesComboBox>
                                                                </dx:GridViewDataComboBoxColumn>
                                                                <dx:GridViewDataComboBoxColumn FieldName="TAXABLE" Caption="Taxable">
                                                                    <EditFormSettings VisibleIndex="5" />
                                                                    <PropertiesComboBox ClientInstanceName="txtTaxable" NullDisplayText="--">
                                                                        <Items>
                                                                            <dx:ListEditItem Text="YES" Value="YES" />
                                                                            <dx:ListEditItem Text="NO" Value="NO" />
                                                                        </Items>
                                                                    </PropertiesComboBox>
                                                                </dx:GridViewDataComboBoxColumn>
                                                                <dx:GridViewDataComboBoxColumn FieldName="MANDATORY" Caption="Mandatory">
                                                                    <EditFormSettings VisibleIndex="6" />
                                                                    <PropertiesComboBox ClientInstanceName="txtMandatory" NullDisplayText="--">
                                                                        <Items>
                                                                            <dx:ListEditItem Text="YES" Value="YES" />
                                                                            <dx:ListEditItem Text="NO" Value="NO" Selected="true" />
                                                                        </Items>
                                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                                        </ValidationSettings>
                                                                    </PropertiesComboBox>
                                                                </dx:GridViewDataComboBoxColumn>
                                                                <dx:GridViewDataTextColumn FieldName="CREATED_BY" Visible="false"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                                                <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                                                            </Columns>
                                                        </dx:ASPxGridView>
                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:TabPage>
                                            <dx:TabPage Text="Augmented">
                                                <ContentCollection>
                                                    <dx:ContentControl>
                                                        <dx:ASPxGridView ID="grdvwParticularsOT" ClientInstanceName="grdvwParticularsOT" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcParticularsOT" KeyFieldName="ID" OnRowUpdating="grdvwParticularsOT_RowUpdating" OnRowInserting="grdvwParticularsOT_RowInserting" OnToolbarItemClick="grdvwParticularsOT_ToolbarItemClick">
                                                            <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" />
                                                            <Images>
                                                                <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                            </Images>
                                                            <EditFormLayoutProperties>
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                            </EditFormLayoutProperties>
                                                            <SettingsLoadingPanel ImagePosition="Top" />
                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                            <Settings ColumnMinWidth="90" />
                                                            <SettingsCommandButton>
                                                                <CancelButton Text=" Cancel">
                                                                    <Styles>
                                                                        <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                                    </Styles>
                                                                </CancelButton>
                                                                <UpdateButton Text=" Update">
                                                                    <Styles>
                                                                        <Style CssClass="fa fa-save pull-right"></Style>
                                                                    </Styles>
                                                                </UpdateButton>
                                                            </SettingsCommandButton>
                                                            <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                                            <SettingsEditing EditFormColumnCount="2"></SettingsEditing>
                                                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                            </SettingsPager>
                                                            <SettingsSearchPanel CustomEditorID="txtSearchParticOT" />
                                                            <Styles>
                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                            </Styles>
                                                            <Toolbars>
                                                                <dx:GridViewToolbar   Visible="true" ItemAlign="Right">
                                                                    <Items>
                                                                        <dx:GridViewToolbarItem>
                                                                            <Template>
                                                                                <dx:ASPxButtonEdit ID="txtSearchParticOT" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                                            </Template>
                                                                        </dx:GridViewToolbarItem>
                                                                        <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="Image" />
                                                                        <dx:GridViewToolbarItem Command="Edit" DisplayMode="Image" />
                                                                        <dx:GridViewToolbarItem Command="Delete" DisplayMode="Image" />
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
                                                                <dx:GridViewCommandColumn SelectAllCheckboxMode="AllPages" ShowSelectCheckbox="true" VisibleIndex="0" Width="20px"></dx:GridViewCommandColumn>
                                                                <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="SHORT_DESC" Caption="Short Desc">
                                                                    <EditFormSettings VisibleIndex="0" />
                                                                    <PropertiesTextEdit NullDisplayText="--">
                                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                                        </ValidationSettings>
                                                                    </PropertiesTextEdit>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="SHORT_CODE" Caption="Short Code">
                                                                    <EditFormSettings VisibleIndex="2" />
                                                                    <Settings AllowHeaderFilter="False" />
                                                                    <PropertiesTextEdit NullDisplayText="--">
                                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                                        </ValidationSettings>
                                                                    </PropertiesTextEdit>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="LONG_CODE" Caption="Long Code">
                                                                    <EditFormSettings VisibleIndex="3" />
                                                                    <Settings AllowHeaderFilter="False" />
                                                                    <PropertiesTextEdit NullDisplayText="--">
                                                                    </PropertiesTextEdit>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="LONG_DESC" Caption="Long Desc">
                                                                    <EditFormSettings VisibleIndex="1" />
                                                                    <Settings AllowHeaderFilter="False" />
                                                                    <PropertiesTextEdit NullDisplayText="--">
                                                                    </PropertiesTextEdit>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataComboBoxColumn FieldName="TYPE" Caption="Type">
                                                                    <EditFormSettings VisibleIndex="4" />
                                                                    <PropertiesComboBox NullDisplayText="--">
                                                                        <ClientSideEvents ValueChanged="function(s,e) { if (s.GetValue() == 'DEDUCTION') { txtTaxable.SetEnabled(false); txtTaxable.SetValue(''); } else { txtTaxable.SetEnabled(true); txtTaxable.SetValue('NO'); } }" />
                                                                        <Items>
                                                                            <dx:ListEditItem Text="EARNING" Value="EARNING" />
                                                                            <dx:ListEditItem Text="DEDUCTION" Value="DEDUCTION" />
                                                                        </Items>
                                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                                        </ValidationSettings>
                                                                    </PropertiesComboBox>
                                                                </dx:GridViewDataComboBoxColumn>
                                                                <dx:GridViewDataComboBoxColumn FieldName="TAXABLE" Caption="Taxable">
                                                                    <EditFormSettings VisibleIndex="5" />
                                                                    <PropertiesComboBox ClientInstanceName="txtTaxable" NullDisplayText="--">
                                                                        <Items>
                                                                            <dx:ListEditItem Text="YES" Value="YES" />
                                                                            <dx:ListEditItem Text="NO" Value="NO" />
                                                                        </Items>
                                                                    </PropertiesComboBox>
                                                                </dx:GridViewDataComboBoxColumn>
                                                                <dx:GridViewDataComboBoxColumn FieldName="MANDATORY" Caption="Mandatory">
                                                                    <EditFormSettings VisibleIndex="6" />
                                                                    <PropertiesComboBox ClientInstanceName="txtMandatory" NullDisplayText="--">
                                                                        <Items>
                                                                            <dx:ListEditItem Text="YES" Value="YES" />
                                                                            <dx:ListEditItem Text="NO" Value="NO" Selected="true" />
                                                                        </Items>
                                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                                        </ValidationSettings>
                                                                    </PropertiesComboBox>
                                                                </dx:GridViewDataComboBoxColumn>
                                                                <dx:GridViewDataTextColumn FieldName="CREATED_BY" Visible="false"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                                                <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                                                            </Columns>
                                                        </dx:ASPxGridView>
                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:TabPage>
                                        </TabPages>
                                    </dx:ASPxPageControl>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="&#xf21e; PhilHealth">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <%-- PHILHEALTH TABLE --%>
                                    <%--<dx:ASPxGridView ID="grdvwPhilhealthRates" ClientInstanceName="grdvwPhilhealthRates" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcPhilhealthRates" KeyFieldName="ID" OnRowUpdating="grdvwPhilhealthRates_RowUpdating" OnRowInserting="grdvwPhilhealthRates_RowInserting" OnToolbarItemClick="grdvwPhilhealthRates_ToolbarItemClick">
                                        <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" />
                                        <Images>
                                            <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <EditFormLayoutProperties>
                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                            <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                        </EditFormLayoutProperties>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                        <Settings ColumnMinWidth="90" />
                                        <SettingsCommandButton>
                                            <CancelButton Text=" Cancel">
                                                <Styles>
                                                    <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                </Styles>
                                            </CancelButton>
                                            <UpdateButton Text=" Update">
                                                <Styles>
                                                    <Style CssClass="fa fa-save pull-right"></Style>
                                                </Styles>
                                            </UpdateButton>
                                        </SettingsCommandButton>
                                        <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                        <SettingsEditing EditFormColumnCount="2"></SettingsEditing>
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <SettingsSearchPanel CustomEditorID="txtSearch" />
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        </Styles>
                                        <Toolbars>
                                            <dx:GridViewToolbar   Visible="true">
                                                <Items>
                                                    <dx:GridViewToolbarItem>
                                                        <Template>
                                                            <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                        </Template>
                                                    </dx:GridViewToolbarItem>
                                                    <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="Image" />
                                                    <dx:GridViewToolbarItem Command="Edit" DisplayMode="Image" />
                                                    <dx:GridViewToolbarItem Command="Delete" DisplayMode="Image" />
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
                                            <dx:GridViewCommandColumn SelectAllCheckboxMode="AllPages" ShowSelectCheckbox="true" VisibleIndex="0" Width="20px"></dx:GridViewCommandColumn>
                                            <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="SAL_BRACKET" Caption="Bracket" VisibleIndex="1" Width="50px">
                                                <PropertiesTextEdit MaxLength="6">
                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </PropertiesTextEdit>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataSpinEditColumn FieldName="SAL_MIN" Caption="Min Monthly Salary" VisibleIndex="2">
                                                <PropertiesSpinEdit MinValue="0" AllowMouseWheel="false" DisplayFormatString="n2">
                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </PropertiesSpinEdit>
                                            </dx:GridViewDataSpinEditColumn>
                                            <dx:GridViewDataSpinEditColumn FieldName="SAL_MAX" Caption="Max Monthly Salary" VisibleIndex="3">
                                                <PropertiesSpinEdit MinValue="0" AllowMouseWheel="false" DisplayFormatString="n2">
                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </PropertiesSpinEdit>
                                            </dx:GridViewDataSpinEditColumn>
                                            <dx:GridViewDataSpinEditColumn FieldName="EMPLOYEE_SHARE" Caption="Share" VisibleIndex="4">
                                                <PropertiesSpinEdit MinValue="0" AllowMouseWheel="false" DisplayFormatString="n2">
                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </PropertiesSpinEdit>
                                            </dx:GridViewDataSpinEditColumn>
                                            <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="CREATED_BY" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                                        </Columns>
                                    </dx:ASPxGridView>--%>
                                    <%-- PHILHEALTH TABLE 2018--%>
                                    <dx:ASPxGridView ID="grdvwPhilhealthRates2018" ClientInstanceName="grdvwPhilhealthRates2018" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcPhilhealthRates2018" KeyFieldName="ID" OnRowUpdating="grdvwPhilhealthRates2018_RowUpdating" OnRowInserting="grdvwPhilhealthRates2018_RowInserting">
                                        <Images>
                                            <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <EditFormLayoutProperties>
                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                            <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                        </EditFormLayoutProperties>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                        <Settings ColumnMinWidth="90" />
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
                                        <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                        <SettingsEditing Mode="Batch"></SettingsEditing>
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <BatchEditModifiedCell CssClass="black-text" Font-Bold="true"></BatchEditModifiedCell>
                                            <BatchEditDeletedRow CssClass="black-text red lighten-2" Font-Bold="true"></BatchEditDeletedRow>
                                        </Styles>
                                        <Toolbars>
                                            <dx:GridViewToolbar   Visible="true" ItemAlign="Right">
                                                <Items>
                                                    <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                    <dx:GridViewToolbarItem Command="Delete" Text="Del" DisplayMode="ImageWithText" />
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewBandColumn Caption="Monthly Salary">
                                                <Columns>
                                                    <dx:GridViewDataSpinEditColumn FieldName="MIN_MON_SAL" Caption="Min">
                                                        <PropertiesSpinEdit MinValue="0" AllowMouseWheel="false" DisplayFormatString="n2">
                                                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                            </ValidationSettings>
                                                        </PropertiesSpinEdit>
                                                    </dx:GridViewDataSpinEditColumn>
                                                    <dx:GridViewDataSpinEditColumn FieldName="MAX_MON_SAL" Caption="Max">
                                                        <PropertiesSpinEdit MinValue="0" AllowMouseWheel="false" DisplayFormatString="n2">
                                                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                            </ValidationSettings>
                                                        </PropertiesSpinEdit>
                                                    </dx:GridViewDataSpinEditColumn>
                                                </Columns>
                                            </dx:GridViewBandColumn>
                                            <dx:GridViewDataSpinEditColumn FieldName="RATE" Caption="% of Monthly Salary">
                                                <PropertiesSpinEdit DecimalPlaces="4" MinValue="0" Increment=".0001" MaxValue="1" AllowMouseWheel="false" DisplayFormatString="0.00%">
                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </PropertiesSpinEdit>
                                            </dx:GridViewDataSpinEditColumn>
                                            <dx:GridViewDataSpinEditColumn FieldName="EMPLOYEE_SHARE" Caption="Employee Share">
                                                        <PropertiesSpinEdit MinValue="0" AllowMouseWheel="false" DisplayFormatString="n2">
                                                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                            </ValidationSettings>
                                                        </PropertiesSpinEdit>
                                                    </dx:GridViewDataSpinEditColumn>
                                            <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="CREATED_BY" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                                        </Columns>
                                    </dx:ASPxGridView>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="&#xf0ce; Withholding Tax">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <%-- TAX TABLE --%>
                                    <%--<dx:ASPxGridView ID="grdvwTaxRates" ClientInstanceName="grdvwTaxRates" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcTaxRates" KeyFieldName="ID" OnRowUpdating="grdvwTaxRates_RowUpdating">
                                        <Images>
                                            <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <EditFormLayoutProperties>
                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                            <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                        </EditFormLayoutProperties>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                        <SettingsCommandButton>
                                            <CancelButton Text=" Cancel">
                                                <Styles>
                                                    <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                </Styles>
                                            </CancelButton>
                                            <UpdateButton Text=" Update">
                                                <Styles>
                                                    <Style CssClass="fa fa-save pull-right"></Style>
                                                </Styles>
                                            </UpdateButton>
                                        </SettingsCommandButton>
                                        <SettingsDataSecurity AllowEdit="true"></SettingsDataSecurity>
                                        <SettingsEditing EditFormColumnCount="3"></SettingsEditing>
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <SettingsSearchPanel CustomEditorID="txtSearch" />
                                        <SettingsText SearchPanelEditorNullText="&#xf002; Search..." />
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        </Styles>
                                        <Toolbars>
                                            <dx:GridViewToolbar   Visible="true">
                                                <Items>
                                                    <dx:GridViewToolbarItem>
                                                        <Template>
                                                            <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                        </Template>
                                                    </dx:GridViewToolbarItem>
                                                    <dx:GridViewToolbarItem Command="Edit" BeginGroup="true" DisplayMode="Image" />
                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataSpinEditColumn FieldName="BRACKET" Caption="Bracket" SortIndex="0" SortOrder="Ascending">
                                                <PropertiesSpinEdit AllowMouseWheel="false" MaxValue="99">
                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </PropertiesSpinEdit>
                                            </dx:GridViewDataSpinEditColumn>
                                            <dx:GridViewDataSpinEditColumn FieldName="OOOP" Caption="OOOP" SortIndex="1" SortOrder="Ascending">
                                                <PropertiesSpinEdit AllowMouseWheel="false" MaxValue="999.9" DisplayFormatString="n1">
                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </PropertiesSpinEdit>
                                            </dx:GridViewDataSpinEditColumn>
                                            <dx:GridViewDataTextColumn FieldName="STATUS" Caption="Status">
                                                <PropertiesTextEdit MaxLength="20">
                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </PropertiesTextEdit>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataSpinEditColumn FieldName="MONTHLY_SAL" Caption="Monthly Salary">
                                                <PropertiesSpinEdit MaxValue="999999" DisplayFormatString="n2">
                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </PropertiesSpinEdit>
                                            </dx:GridViewDataSpinEditColumn>
                                            <dx:GridViewDataSpinEditColumn FieldName="OVER_RATE" Caption="+% Over">
                                                <PropertiesSpinEdit MaxValue="9.99" DisplayFormatString="n2">
                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </PropertiesSpinEdit>
                                            </dx:GridViewDataSpinEditColumn>
                                            <dx:GridViewDataSpinEditColumn FieldName="TAX_AMNT" Caption="Tax Amount">
                                                <PropertiesSpinEdit MaxValue="999999" DisplayFormatString="n2">
                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </PropertiesSpinEdit>
                                            </dx:GridViewDataSpinEditColumn>
                                            <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                        </Columns>
                                    </dx:ASPxGridView>--%>
                                    <%-- TAX TABLE 2018 --%>
                                    <dx:ASPxGridView ID="grdvwTaxRates2018" ClientInstanceName="grdvwTaxRates2018" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcTaxRates2018" KeyFieldName="ID" OnRowUpdating="grdvwTaxRates2018_RowUpdating" OnRowInserting="grdvwTaxRates2018_RowInserting">
                                        <Images>
                                            <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <EditFormLayoutProperties>
                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                            <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                        </EditFormLayoutProperties>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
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
                                        <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                        <SettingsEditing Mode="Batch"></SettingsEditing>
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <Styles>
                                            <BatchEditModifiedCell CssClass="black-text" Font-Bold="true"></BatchEditModifiedCell>
                                            <BatchEditDeletedRow CssClass="black-text red lighten-2" Font-Bold="true"></BatchEditDeletedRow>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        </Styles>
                                        <Toolbars>
                                            <dx:GridViewToolbar   Visible="true" ItemAlign="Right">
                                                <Items>
                                                    <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                    <dx:GridViewToolbarItem Command="Delete" Text="Del" DisplayMode="ImageWithText" />
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="true" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataSpinEditColumn FieldName="CL" Caption="Compensation Level">
                                                <PropertiesSpinEdit MaxValue="999999" DisplayFormatString="n2">
                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </PropertiesSpinEdit>
                                            </dx:GridViewDataSpinEditColumn>
                                            <dx:GridViewDataSpinEditColumn FieldName="PMWT" Caption="Prescribed Minimum Withholding Tax">
                                                <PropertiesSpinEdit MaxValue="999999" DisplayFormatString="n2">
                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </PropertiesSpinEdit>
                                            </dx:GridViewDataSpinEditColumn>
                                            <dx:GridViewDataSpinEditColumn FieldName="OVER_CL" Caption="+% Over CL">
                                                <PropertiesSpinEdit DecimalPlaces="4" MinValue="0" Increment=".01" MaxValue="1" AllowMouseWheel="false" DisplayFormatString="00.00%">
                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </PropertiesSpinEdit>
                                            </dx:GridViewDataSpinEditColumn>
                                            <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="CREATED_BY" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                                        </Columns>
                                    </dx:ASPxGridView>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                    </TabPages>
                </dx:ASPxPageControl>
            </div>
        </div>
    </div>
    <dx:ASPxGridViewExporter ID="xportr" ExportEmptyDetailGrid="false" Landscape="true" ExportSelectedRowsOnly="true" runat="server"></dx:ASPxGridViewExporter>
    <asp:SqlDataSource ID="datasrcParticulars" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "PYRL_PARTICULARS" ORDER BY "SHORT_DESC"' ConflictDetection="CompareAllValues" DeleteCommand='DELETE FROM "PYRL_PARTICULARS" WHERE "ID" = :original_ID AND (("SHORT_CODE" = :original_SHORT_CODE) OR ("SHORT_CODE" IS NULL AND :original_SHORT_CODE IS NULL)) AND (("LONG_CODE" = :original_LONG_CODE) OR ("LONG_CODE" IS NULL AND :original_LONG_CODE IS NULL)) AND (("SHORT_DESC" = :original_SHORT_DESC) OR ("SHORT_DESC" IS NULL AND :original_SHORT_DESC IS NULL)) AND (("LONG_DESC" = :original_LONG_DESC) OR ("LONG_DESC" IS NULL AND :original_LONG_DESC IS NULL)) AND (("TYPE" = :original_TYPE) OR ("TYPE" IS NULL AND :original_TYPE IS NULL)) AND (("TAXABLE" = :original_TAXABLE) OR ("TAXABLE" IS NULL AND :original_TAXABLE IS NULL)) AND (("MANDATORY" = :original_MANDATORY) OR ("MANDATORY" IS NULL AND :original_MANDATORY IS NULL))  AND (("CREATED_BY" = :original_CREATED_BY) OR ("CREATED_BY" IS NULL AND :original_CREATED_BY IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "PYRL_PARTICULARS" ("SHORT_CODE", "LONG_CODE", "SHORT_DESC", "LONG_DESC", "TYPE", "TAXABLE", "MANDATORY", "CREATED_BY", "UP_BY_USER_ID", "UP_BY_FULLNAME", "UP_DATE", "DATE_CREATED") VALUES (:SHORT_CODE, :LONG_CODE, :SHORT_DESC, :LONG_DESC, :TYPE, :TAXABLE, :MANDATORY, :CREATED_BY, :UP_BY_USER_ID, :UP_BY_FULLNAME, :UP_DATE, :DATE_CREATED)' OldValuesParameterFormatString="original_{0}" UpdateCommand='UPDATE "PYRL_PARTICULARS" SET "SHORT_CODE" = :SHORT_CODE, "LONG_CODE" = :LONG_CODE, "SHORT_DESC" = :SHORT_DESC, "LONG_DESC" = :LONG_DESC, "TYPE" = :TYPE, "TAXABLE" = :TAXABLE, "MANDATORY" = :MANDATORY, "CREATED_BY" = :CREATED_BY, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE, "DATE_CREATED" = :DATE_CREATED WHERE "ID" = :original_ID AND (("SHORT_CODE" = :original_SHORT_CODE) OR ("SHORT_CODE" IS NULL AND :original_SHORT_CODE IS NULL)) AND (("LONG_CODE" = :original_LONG_CODE) OR ("LONG_CODE" IS NULL AND :original_LONG_CODE IS NULL)) AND (("SHORT_DESC" = :original_SHORT_DESC) OR ("SHORT_DESC" IS NULL AND :original_SHORT_DESC IS NULL)) AND (("LONG_DESC" = :original_LONG_DESC) OR ("LONG_DESC" IS NULL AND :original_LONG_DESC IS NULL)) AND (("TYPE" = :original_TYPE) OR ("TYPE" IS NULL AND :original_TYPE IS NULL)) AND (("TAXABLE" = :original_TAXABLE) OR ("TAXABLE" IS NULL AND :original_TAXABLE IS NULL)) AND (("MANDATORY" = :original_MANDATORY) OR ("MANDATORY" IS NULL AND :original_MANDATORY IS NULL)) AND (("CREATED_BY" = :original_CREATED_BY) OR ("CREATED_BY" IS NULL AND :original_CREATED_BY IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SHORT_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SHORT_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LONG_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LONG_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SHORT_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SHORT_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LONG_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LONG_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TAXABLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TAXABLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_MANDATORY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_MANDATORY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="SHORT_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="LONG_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="SHORT_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="LONG_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="TAXABLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="MANDATORY" Type="String"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="SHORT_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="LONG_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="SHORT_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="LONG_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="TAXABLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="MANDATORY" Type="String"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SHORT_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SHORT_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LONG_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LONG_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SHORT_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SHORT_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LONG_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LONG_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TAXABLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TAXABLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_MANDATORY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_MANDATORY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="datasrcParticularsOT" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "PYRL_PARTICULARS_OT" ORDER BY "SHORT_DESC"' ConflictDetection="CompareAllValues" DeleteCommand='DELETE FROM "PYRL_PARTICULARS_OT" WHERE "ID" = :original_ID AND (("SHORT_CODE" = :original_SHORT_CODE) OR ("SHORT_CODE" IS NULL AND :original_SHORT_CODE IS NULL)) AND (("LONG_CODE" = :original_LONG_CODE) OR ("LONG_CODE" IS NULL AND :original_LONG_CODE IS NULL)) AND (("SHORT_DESC" = :original_SHORT_DESC) OR ("SHORT_DESC" IS NULL AND :original_SHORT_DESC IS NULL)) AND (("LONG_DESC" = :original_LONG_DESC) OR ("LONG_DESC" IS NULL AND :original_LONG_DESC IS NULL)) AND (("TYPE" = :original_TYPE) OR ("TYPE" IS NULL AND :original_TYPE IS NULL)) AND (("TAXABLE" = :original_TAXABLE) OR ("TAXABLE" IS NULL AND :original_TAXABLE IS NULL)) AND (("MANDATORY" = :original_MANDATORY) OR ("MANDATORY" IS NULL AND :original_MANDATORY IS NULL)) AND (("CREATED_BY" = :original_CREATED_BY) OR ("CREATED_BY" IS NULL AND :original_CREATED_BY IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "PYRL_PARTICULARS_OT" ("SHORT_CODE", "LONG_CODE", "SHORT_DESC", "LONG_DESC", "TYPE", "TAXABLE", "MANDATORY", "CREATED_BY", "UP_BY_USER_ID", "UP_BY_FULLNAME", "UP_DATE", "DATE_CREATED") VALUES (:SHORT_CODE, :LONG_CODE, :SHORT_DESC, :LONG_DESC, :TYPE, :TAXABLE, :MANDATORY, :CREATED_BY, :UP_BY_USER_ID, :UP_BY_FULLNAME, :UP_DATE, :DATE_CREATED)' OldValuesParameterFormatString="original_{0}" UpdateCommand='UPDATE "PYRL_PARTICULARS_OT" SET "SHORT_CODE" = :SHORT_CODE, "LONG_CODE" = :LONG_CODE, "SHORT_DESC" = :SHORT_DESC, "LONG_DESC" = :LONG_DESC, "TYPE" = :TYPE, "TAXABLE" = :TAXABLE, "MANDATORY" = :MANDATORY, "CREATED_BY" = :CREATED_BY, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE, "DATE_CREATED" = :DATE_CREATED WHERE "ID" = :original_ID AND (("SHORT_CODE" = :original_SHORT_CODE) OR ("SHORT_CODE" IS NULL AND :original_SHORT_CODE IS NULL)) AND (("LONG_CODE" = :original_LONG_CODE) OR ("LONG_CODE" IS NULL AND :original_LONG_CODE IS NULL)) AND (("SHORT_DESC" = :original_SHORT_DESC) OR ("SHORT_DESC" IS NULL AND :original_SHORT_DESC IS NULL)) AND (("LONG_DESC" = :original_LONG_DESC) OR ("LONG_DESC" IS NULL AND :original_LONG_DESC IS NULL)) AND (("TYPE" = :original_TYPE) OR ("TYPE" IS NULL AND :original_TYPE IS NULL)) AND (("TAXABLE" = :original_TAXABLE) OR ("TAXABLE" IS NULL AND :original_TAXABLE IS NULL)) AND (("MANDATORY" = :original_MANDATORY) OR ("MANDATORY" IS NULL AND :original_MANDATORY IS NULL)) AND (("CREATED_BY" = :original_CREATED_BY) OR ("CREATED_BY" IS NULL AND :original_CREATED_BY IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SHORT_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SHORT_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LONG_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LONG_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SHORT_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SHORT_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LONG_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LONG_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TAXABLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TAXABLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_MANDATORY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_MANDATORY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="SHORT_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="LONG_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="SHORT_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="LONG_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="TAXABLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="MANDATORY" Type="String"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="SHORT_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="LONG_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="SHORT_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="LONG_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="TAXABLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="MANDATORY" Type="String"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SHORT_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SHORT_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LONG_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LONG_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SHORT_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SHORT_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LONG_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LONG_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TAXABLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TAXABLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_MANDATORY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_MANDATORY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>
    <%--<asp:SqlDataSource ID="datasrcPhilhealthRates" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "PHILHEALTH_RATES"' ConflictDetection="CompareAllValues" OldValuesParameterFormatString="original_{0}" UpdateCommand='UPDATE "PHILHEALTH_RATES" SET "SAL_BRACKET" = :SAL_BRACKET, "SAL_MIN" = :SAL_MIN, "SAL_MAX" = :SAL_MAX, "EMPLOYEE_SHARE" = :EMPLOYEE_SHARE, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE, "CREATED_BY" = :CREATED_BY, "DATE_CREATED" = :DATE_CREATED WHERE "ID" = :original_ID AND (("SAL_BRACKET" = :original_SAL_BRACKET) OR ("SAL_BRACKET" IS NULL AND :original_SAL_BRACKET IS NULL)) AND (("SAL_MIN" = :original_SAL_MIN) OR ("SAL_MIN" IS NULL AND :original_SAL_MIN IS NULL)) AND (("SAL_MAX" = :original_SAL_MAX) OR ("SAL_MAX" IS NULL AND :original_SAL_MAX IS NULL)) AND (("EMPLOYEE_SHARE" = :original_EMPLOYEE_SHARE) OR ("EMPLOYEE_SHARE" IS NULL AND :original_EMPLOYEE_SHARE IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("CREATED_BY" = :original_CREATED_BY) OR ("CREATED_BY" IS NULL AND :original_CREATED_BY IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' DeleteCommand='DELETE FROM "PHILHEALTH_RATES" WHERE "ID" = :original_ID AND (("SAL_BRACKET" = :original_SAL_BRACKET) OR ("SAL_BRACKET" IS NULL AND :original_SAL_BRACKET IS NULL)) AND (("SAL_MIN" = :original_SAL_MIN) OR ("SAL_MIN" IS NULL AND :original_SAL_MIN IS NULL)) AND (("SAL_MAX" = :original_SAL_MAX) OR ("SAL_MAX" IS NULL AND :original_SAL_MAX IS NULL)) AND (("EMPLOYEE_SHARE" = :original_EMPLOYEE_SHARE) OR ("EMPLOYEE_SHARE" IS NULL AND :original_EMPLOYEE_SHARE IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("CREATED_BY" = :original_CREATED_BY) OR ("CREATED_BY" IS NULL AND :original_CREATED_BY IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "PHILHEALTH_RATES" ("SAL_BRACKET", "SAL_MIN", "SAL_MAX", "EMPLOYEE_SHARE", "UP_BY_USER_ID", "UP_BY_FULLNAME", "UP_DATE", "CREATED_BY", "DATE_CREATED") VALUES (:SAL_BRACKET, :SAL_MIN, :SAL_MAX, :EMPLOYEE_SHARE, :UP_BY_USER_ID, :UP_BY_FULLNAME, :UP_DATE, :CREATED_BY, :DATE_CREATED)'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SAL_BRACKET" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SAL_BRACKET" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SAL_MIN" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_SAL_MIN" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_SAL_MAX" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_SAL_MAX" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_EMPLOYEE_SHARE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_EMPLOYEE_SHARE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="SAL_BRACKET" Type="String"></asp:Parameter>
            <asp:Parameter Name="SAL_MIN" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="SAL_MAX" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="EMPLOYEE_SHARE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="SAL_BRACKET" Type="String"></asp:Parameter>
            <asp:Parameter Name="SAL_MIN" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="SAL_MAX" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="EMPLOYEE_SHARE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SAL_BRACKET" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SAL_BRACKET" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SAL_MIN" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_SAL_MIN" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_SAL_MAX" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_SAL_MAX" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_EMPLOYEE_SHARE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_EMPLOYEE_SHARE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>--%>
    <asp:SqlDataSource ID="datasrcPhilhealthRates2018" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "PYRL_PHILHEALTH_RATES_2018" ORDER BY "MIN_MON_SAL"' ConflictDetection="CompareAllValues" OldValuesParameterFormatString="original_{0}" UpdateCommand='UPDATE "PYRL_PHILHEALTH_RATES_2018" SET "MIN_MON_SAL" = :MIN_MON_SAL, "MAX_MON_SAL" = :MAX_MON_SAL, "RATE" = :RATE, "EMPLOYEE_SHARE" = :EMPLOYEE_SHARE, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE, "CREATED_BY" = :CREATED_BY, "DATE_CREATED" = :DATE_CREATED WHERE "ID" = :original_ID AND (("MIN_MON_SAL" = :original_MIN_MON_SAL) OR ("MIN_MON_SAL" IS NULL AND :original_MIN_MON_SAL IS NULL)) AND (("MAX_MON_SAL" = :original_MAX_MON_SAL) OR ("MAX_MON_SAL" IS NULL AND :original_MAX_MON_SAL IS NULL)) AND (("RATE" = :original_RATE) OR ("RATE" IS NULL AND :original_RATE IS NULL)) AND (("EMPLOYEE_SHARE" = :original_EMPLOYEE_SHARE) OR ("EMPLOYEE_SHARE" IS NULL AND :original_EMPLOYEE_SHARE IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("CREATED_BY" = :original_CREATED_BY) OR ("CREATED_BY" IS NULL AND :original_CREATED_BY IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' DeleteCommand='DELETE FROM "PYRL_PHILHEALTH_RATES_2018" WHERE "ID" = :original_ID AND (("MIN_MON_SAL" = :original_MIN_MON_SAL) OR ("MIN_MON_SAL" IS NULL AND :original_MIN_MON_SAL IS NULL)) AND (("MAX_MON_SAL" = :original_MAX_MON_SAL) OR ("MAX_MON_SAL" IS NULL AND :original_MAX_MON_SAL IS NULL)) AND (("RATE" = :original_RATE) OR ("RATE" IS NULL AND :original_RATE IS NULL)) AND (("EMPLOYEE_SHARE" = :original_EMPLOYEE_SHARE) OR ("EMPLOYEE_SHARE" IS NULL AND :original_EMPLOYEE_SHARE IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("CREATED_BY" = :original_CREATED_BY) OR ("CREATED_BY" IS NULL AND :original_CREATED_BY IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "PYRL_PHILHEALTH_RATES_2018" ("MIN_MON_SAL", "MAX_MON_SAL", "RATE", "EMPLOYEE_SHARE", "UP_BY_USER_ID", "UP_BY_FULLNAME", "UP_DATE", "CREATED_BY", "DATE_CREATED") VALUES (:MIN_MON_SAL, :MAX_MON_SAL, :RATE, :EMPLOYEE_SHARE, :UP_BY_USER_ID, :UP_BY_FULLNAME, :UP_DATE, :CREATED_BY, :DATE_CREATED)'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_MIN_MON_SAL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_MIN_MON_SAL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_MAX_MON_SAL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_MAX_MON_SAL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_RATE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_RATE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_EMPLOYEE_SHARE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_EMPLOYEE_SHARE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="MIN_MON_SAL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="MAX_MON_SAL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="RATE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="EMPLOYEE_SHARE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="MIN_MON_SAL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="MAX_MON_SAL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="RATE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="EMPLOYEE_SHARE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_MIN_MON_SAL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_MIN_MON_SAL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_MAX_MON_SAL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_MAX_MON_SAL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_RATE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_RATE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_EMPLOYEE_SHARE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_EMPLOYEE_SHARE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>
    <%--<asp:SqlDataSource ID="datasrcTaxRates" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "TAX_RATES"' ConflictDetection="CompareAllValues" OldValuesParameterFormatString="original_{0}" UpdateCommand='UPDATE "TAX_RATES" SET "BRACKET" = :BRACKET, "OOOP" = :OOOP, "STATUS" = :STATUS, "MONTHLY_SAL" = :MONTHLY_SAL, "OVER_RATE" = :OVER_RATE, "TAX_AMNT" = :TAX_AMNT, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE (("ID" = :original_ID) OR ("ID" IS NULL AND :original_ID IS NULL)) AND (("BRACKET" = :original_BRACKET) OR ("BRACKET" IS NULL AND :original_BRACKET IS NULL)) AND (("OOOP" = :original_OOOP) OR ("OOOP" IS NULL AND :original_OOOP IS NULL)) AND (("STATUS" = :original_STATUS) OR ("STATUS" IS NULL AND :original_STATUS IS NULL)) AND (("MONTHLY_SAL" = :original_MONTHLY_SAL) OR ("MONTHLY_SAL" IS NULL AND :original_MONTHLY_SAL IS NULL)) AND (("OVER_RATE" = :original_OVER_RATE) OR ("OVER_RATE" IS NULL AND :original_OVER_RATE IS NULL)) AND (("TAX_AMNT" = :original_TAX_AMNT) OR ("TAX_AMNT" IS NULL AND :original_TAX_AMNT IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
        <UpdateParameters>
            <asp:Parameter Name="BRACKET" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="OOOP" Type="String"></asp:Parameter>
            <asp:Parameter Name="STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="MONTHLY_SAL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="OVER_RATE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="TAX_AMNT" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_BRACKET" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_BRACKET" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_OOOP" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_OOOP" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_MONTHLY_SAL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_MONTHLY_SAL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_OVER_RATE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_OVER_RATE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_TAX_AMNT" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_TAX_AMNT" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>--%>
    <asp:SqlDataSource ID="datasrcTaxRates2018" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "PYRL_TAX_RATES_2018" ORDER BY "CL"' ConflictDetection="CompareAllValues" OldValuesParameterFormatString="original_{0}" UpdateCommand='UPDATE "PYRL_TAX_RATES_2018" SET "CL" = :CL, "PMWT" = :PMWT, "OVER_CL" = :OVER_CL, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE, "CREATED_BY" = :CREATED_BY, "DATE_CREATED" = :DATE_CREATED WHERE "ID" = :original_ID AND (("CL" = :original_CL) OR ("CL" IS NULL AND :original_CL IS NULL)) AND (("PMWT" = :original_PMWT) OR ("PMWT" IS NULL AND :original_PMWT IS NULL)) AND (("OVER_CL" = :original_OVER_CL) OR ("OVER_CL" IS NULL AND :original_OVER_CL IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("CREATED_BY" = :original_CREATED_BY) OR ("CREATED_BY" IS NULL AND :original_CREATED_BY IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' DeleteCommand='DELETE FROM "PYRL_TAX_RATES_2018" WHERE "ID" = :original_ID AND (("CL" = :original_CL) OR ("CL" IS NULL AND :original_CL IS NULL)) AND (("PMWT" = :original_PMWT) OR ("PMWT" IS NULL AND :original_PMWT IS NULL)) AND (("OVER_CL" = :original_OVER_CL) OR ("OVER_CL" IS NULL AND :original_OVER_CL IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("CREATED_BY" = :original_CREATED_BY) OR ("CREATED_BY" IS NULL AND :original_CREATED_BY IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "PYRL_TAX_RATES_2018" ("CL", "PMWT", "OVER_CL", "UP_BY_USER_ID", "UP_BY_FULLNAME", "UP_DATE", "CREATED_BY", "DATE_CREATED") VALUES (:CL, :PMWT, :OVER_CL, :UP_BY_USER_ID, :UP_BY_FULLNAME, :UP_DATE, :CREATED_BY, :DATE_CREATED)'>
        <UpdateParameters>            
            <asp:Parameter Name="CL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="PMWT" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="OVER_CL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_CL" Type="Decimal"></asp:Parameter>            
            <asp:Parameter Name="original_PMWT" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_PMWT" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_OVER_CL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_OVER_CL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>            
        </UpdateParameters>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_CL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_PMWT" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_PMWT" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_OVER_CL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_OVER_CL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>            
            <asp:Parameter Name="CL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="PMWT" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="OVER_CL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
        </InsertParameters>
    </asp:SqlDataSource>
</asp:Content>
