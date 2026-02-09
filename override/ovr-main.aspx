<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ovr-main.aspx.cs" Inherits="BIIS_PORTAL.OVERIDE.ovr_main" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row ">
        <div class="col l3 m4 s6">
            <dx:ASPxTextBox runat="server" ID="txt_searchNumber" AutoPostBack="false" ClientInstanceName="txt_searchNumber" Font-Bold="true" NullText="APPLIC NO....." Font-Size="Large" NullTextStyle-Font-Italic="true" Width="100%">
            </dx:ASPxTextBox>
        </div>
        <div class="col l2 m3 s6">
            <dx:ASPxComboBox runat="server" ID="cboConnectionString" Font-Bold="true" DataSourceID="sql_location" NullText="OFFICE LOCATION" ValueField="LOCATION_NAME" ClientInstanceName="cboConnectionString" Width="100%" SelectedIndex="0">
            </dx:ASPxComboBox>
        </div>
        <div class="col l3 m4 s6">
            <dx:ASPxButton runat="server" ID="cmdSearch" ClientInstanceName="cmdSearch" Height="60px" Text="SEARCH" Width="30%" AutoPostBack="false">
                <ClientSideEvents Click=" function (s,e) { cb_getdata.PerformCallback();}" />
            </dx:ASPxButton>
        </div>
    </div>
    <div class="row">
        <div class="col s12">
            <dx:ASPxCallbackPanel runat="server" ID="cb_getdata" ClientInstanceName="cb_getdata" OnCallback="cb_getdata_Callback">
                <PanelCollection>
                    <dx:PanelContent>
                        <dx:ASPxPageControl ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" TabPosition="Top">
                            <TabPages>
                                <dx:TabPage Text="APPLICATION INFORMATION">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <dx:ASPxPageControl ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" TabPosition="Left">
                                                <TabPages>
                                                    <dx:TabPage Text="APPLIC MSTR">
                                                        <ContentCollection>
                                                            <dx:ContentControl>
                                                                <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="grid_applic_mstr" Width="100%" KeyFieldName="APPLIC_ID" DataSourceID="SQL_APPLIC_MSTR" ClientInstanceName="grid_applic_mstr" AutoGenerateColumns="False" OnToolbarItemClick="grid_applic_mstr_ToolbarItemClick" OnRowUpdating="grid_applic_mstr_RowUpdating">
                                                                    <Images>
                                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                    </Images>
                                                                    <EditFormLayoutProperties>
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                    </EditFormLayoutProperties>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text="Cancel">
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
                                                                    </Styles>
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar   Visible="true">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="PROFILE_ID" Caption="PROFILE_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataComboBoxColumn FieldName="APPLIC_CODE" Caption="APPLIC_CODE">
                                                                            <PropertiesComboBox DataSourceID="sql_applic_type" ValueField="APPLIC_CODE" TextField="APPLIC_CODE" ValueType="System.String" DropDownStyle="DropDownList" TextFormatString="{0} | {1}">
                                                                                <Columns>
                                                                                    <dx:ListBoxColumn FieldName="APPLIC_CODE" Width="25%" Caption="APPLIC CODE" />
                                                                                    <dx:ListBoxColumn FieldName="APPLIC_DESC" Width="75%" Caption="APPLIC DESCRIPTION" />
                                                                                </Columns>
                                                                            </PropertiesComboBox>
                                                                        </dx:GridViewDataComboBoxColumn>
                                                                        <dx:GridViewDataComboBoxColumn FieldName="STATUS_CODE" Caption="STATUS_CODE">
                                                                            <PropertiesComboBox DataSourceID="sql_applic_status" ValueField="STATUS_CODE" TextField="STATUS_CODE" ValueType="System.String" DropDownStyle="DropDownList" TextFormatString="{0} | {1}">
                                                                                <Columns>
                                                                                    <dx:ListBoxColumn FieldName="STATUS_CODE" Width="25%" Caption="STATUS CODE" />
                                                                                    <dx:ListBoxColumn FieldName="STATUS_DESC" Width="75%" Caption="STATUS DESCRIPTION" />
                                                                                </Columns>
                                                                            </PropertiesComboBox>
                                                                        </dx:GridViewDataComboBoxColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="DATERCVD" Caption="DATERCVD">
                                                                            <EditFormSettings Visible="False" />
                                                                            <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" AllowMouseWheel="false" NullText="DD/MM/YYYY">
                                                                            </PropertiesDateEdit>
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="TIMERCVD" Caption="TIMERCVD">
                                                                            <EditFormSettings Visible="False" />
                                                                        </dx:GridViewDataTextColumn>
                                                                    </Columns>
                                                                </dx:ASPxGridView>

                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                    <dx:TabPage Text="OPSMISC">
                                                        <ContentCollection>
                                                            <dx:ContentControl>

                                                                <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="grid_opsmisc" KeyFieldName="MOPSNO" Width="100%" DataSourceID="SQL_GRID_OPSMISC" ClientInstanceName="grid_opsmisc" AutoGenerateColumns="False" OnRowUpdating="grid_opsmisc_RowUpdating">

                                                                    <Images>
                                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                    </Images>
                                                                    <EditFormLayoutProperties>
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                    </EditFormLayoutProperties>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" AllowSelectByRowClick="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text="Cancel">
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
                                                                    </Styles>
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar   Visible="true">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="MOPSNO" Caption="MOPSNO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="MOPSSTAT" Caption="MOPSSTAT">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="MOPSAMT" Caption="MOPSAMT">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="TRANS_ID" Caption="TRANS_ID">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="MOPSDATE" Caption="MOPSDATE">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="MOPSTIME" Caption="MOPSTIME">
                                                                        </dx:GridViewDataTextColumn>
                                                                    </Columns>
                                                                </dx:ASPxGridView>


                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                    <dx:TabPage Text="OPSEXPR">
                                                        <ContentCollection>
                                                            <dx:ContentControl>
                                                                <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="GRID_OPSEXPR" Width="100%" DataSourceID="SQL_GRID_OPSEXPR" KeyFieldName="EOPSNO" ClientInstanceName="GRID_OPSEXPR" AutoGenerateColumns="False" OnRowUpdating="GRID_OPSEXPR_RowUpdating">
                                                                    <Images>
                                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                    </Images>
                                                                    <EditFormLayoutProperties>
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                    </EditFormLayoutProperties>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" AllowSelectByRowClick="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text="Cancel">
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
                                                                    </Styles>
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar   Visible="true">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="EOPSNO" Caption="EOPSNO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="EOPSSTAT" Caption="EOPSSTAT">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="EOPSAMT" Caption="EOPSAMT">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="TRANS_ID" Caption="TRANS_ID">
                                                                        </dx:GridViewDataTextColumn>
                                                                    </Columns>
                                                                </dx:ASPxGridView>
                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                    <dx:TabPage Text="ORMISC">
                                                        <ContentCollection>
                                                            <dx:ContentControl>
                                                                <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="GRID_ORMISC" KeyFieldName="MORNO" Width="100%" DataSourceID="SQL_GRID_ORMISC" ClientInstanceName="GRID_ORMISC" AutoGenerateColumns="False" OnRowUpdating="GRID_ORMISC_RowUpdating" OnRowInserting="GRID_ORMISC_RowInserting">

                                                                    <Images>
                                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                    </Images>
                                                                    <EditFormLayoutProperties>
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                    </EditFormLayoutProperties>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" AllowSelectByRowClick="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text="Cancel">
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
                                                                    </Styles>
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar   Visible="true">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem Command="New" Text="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="MORNO" Caption="MORNO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="MOPSNO" Caption="MOPSNO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="MORDATE" Caption="MORDATE">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="MORTIME" Caption="MORTIME">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="MORSTAT" Caption="MORSTAT">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="MORAMT" Caption="MORAMT">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="TELLER" Caption="TELLER">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="PAYTYPE" Caption="PAYTYPE">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="PAYTYPENO" Caption="PAYTYPENO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="TRANS_ID" Caption="TRANS_ID">
                                                                        </dx:GridViewDataTextColumn>
                                                                    </Columns>
                                                                </dx:ASPxGridView>


                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                    <dx:TabPage Text="OREXPR">
                                                        <ContentCollection>
                                                            <dx:ContentControl>

                                                                <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="GRID_OREXPR" Width="100%" KeyFieldName="APPLIC_ID" DataSourceID="SQL_GRID_OREXPR" OnRowUpdating="GRID_OREXPR_RowUpdating" ClientInstanceName="GRID_OREXPR" AutoGenerateColumns="False" OnRowInserting="GRID_OREXPR_RowInserting">
                                                                    <Images>
                                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                    </Images>
                                                                    <EditFormLayoutProperties>
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                    </EditFormLayoutProperties>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" AllowSelectByRowClick="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text="Cancel">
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
                                                                    </Styles>
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar   Visible="true">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem Command="New" Text="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <Columns>

                                                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="EORNO" Caption="EORNO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="EOPSNO" Caption="EOPSNO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="EORSTAT" Caption="EORSTAT">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="EORAMT" Caption="EORAMT">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="TELLER" Caption="TELLER">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="PAYTYPE" Caption="PAYTYPE">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="PAYTYPENO" Caption="PAYTYPENO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="EORDATE" Caption="EORDATE">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="EORTIME" Caption="EORTIME">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="TRANS_ID" Caption="TRANS_ID">
                                                                        </dx:GridViewDataTextColumn>

                                                                    </Columns>
                                                                </dx:ASPxGridView>


                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                    <dx:TabPage Text="ASSESS ITEMS">
                                                        <ContentCollection>
                                                            <dx:ContentControl>
                                                                <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="GRID_ASSESITEMS" Width="100%" KeyFieldName="APPLIC_ID;ITEM_ID" DataSourceID="SQL_GRID_ASSESSITEMS" ClientInstanceName="GRID_ASSESITEMS" AutoGenerateColumns="False" OnRowUpdating="GRID_ASSESITEMS_RowUpdating" OnRowDeleting="GRID_ASSESITEMS_RowDeleting">
                                                                    <%--<ClientSideEvents EndCallback="function (s, e) { assessitem_panel.Refresh(); }" />--%>
                                                                    <Images>
                                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                    </Images>
                                                                    <EditFormLayoutProperties>
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                    </EditFormLayoutProperties>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" AllowSelectByRowClick="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text="Cancel">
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
                                                                    </Styles>
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar   Visible="true">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                                <dx:GridViewToolbarItem Command="Delete" Text="Delete" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <Columns>

                                                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="OPSNO" Caption="OPSNO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="ITEM_ID" Caption="ITEM_ID">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="ITEM_QTY" Caption="ITEM_QTY">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="ITEM_FEE" Caption="ITEM_FEE">
                                                                        </dx:GridViewDataTextColumn>
                                                                    </Columns>
                                                                </dx:ASPxGridView>
                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                    <dx:TabPage Text="VISAEXTNAPPL">
                                                        <ContentCollection>
                                                            <dx:ContentControl>
                                                                <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="GRID_VISAEXTNAPPL" Width="100%" KeyFieldName="APPLIC_ID;ORDERID" DataSourceID="SQL_VISAEXTNAPPL" ClientInstanceName="GRID_VISAEXTNAPPL" AutoGenerateColumns="False" OnRowUpdating="GRID_VISAEXTNAPPL_RowUpdating">

                                                                    <Images>
                                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                    </Images>
                                                                    <EditFormLayoutProperties>
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                    </EditFormLayoutProperties>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text="Cancel">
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
                                                                    </Styles>
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar   Visible="true">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="PROFILE_ID" Caption="PROFILE_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="ARRDATE" Caption="ARRDATE">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="ORDERID" Caption="ORDERID">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="VALIDUNTIL" Caption="VALIDUNTIL">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="NEXTLEVEL" Caption="NEXTLEVEL">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="MOPSNO" Caption="MOPSNO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="EOPSNO" Caption="EOPSNO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="DAYSOVRSTY" Caption="DAYSOVRSTY">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="DAYSEXTEND" Caption="DAYSEXTEND">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="MONEXTN" Caption="MONEXTN">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="MANUAL_INPUT" Caption="MANUAL_INPUT">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="USER_ID" Caption="USER_ID">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="LOCATION_CODE" Caption="LOCATION_CODE">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="UPDATED_BY" Caption="UPDATED_BY">
                                                                        </dx:GridViewDataTextColumn>

                                                                    </Columns>
                                                                </dx:ASPxGridView>
                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                    <dx:TabPage Text="LAST ADMIT">
                                                        <ContentCollection>
                                                            <dx:ContentControl>
                                                                <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="grid_last_admit" Width="100%" KeyFieldName="PROFILE_ID" DataSourceID="SQL_LAST_ADMIT" ClientInstanceName="grid_last_admit" AutoGenerateColumns="False" OnRowUpdating="grid_last_admit_RowUpdating">
                                                                    <Images>
                                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                    </Images>
                                                                    <EditFormLayoutProperties>
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                    </EditFormLayoutProperties>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text="Cancel">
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
                                                                    </Styles>
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar   Visible="true">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="PROFILE_ID" Caption="PROFILE_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="ARRDATE" Caption="ARRDATE">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="FLIGHTNO" Caption="FLIGHTNO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="IMMIGSTAT" Caption="IMMIGSTAT">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="OFFICER" Caption="OFFICER">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="PPTNO" Caption="PPTNO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="ALWDSTAY" Caption="ALWDSTAY">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="ACRITEM" Caption="ACRITEM">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="USER_ID" Caption="USER_ID">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="DATENTRD" Caption="DATENTRD">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="ANNREP" Caption="ANNREP">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <%--    <dx:GridViewDataTextColumn FieldName="LOCATION_CODE" Caption="LOCATION_CODE">
                                                                        </dx:GridViewDataTextColumn>--%>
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
                                <dx:TabPage Text="SUBJECT INFORMATION">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <dx:ASPxPageControl ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" TabPosition="Left">
                                                <TabPages>
                                                    <dx:TabPage Text="PROFILE MSTR">
                                                        <ContentCollection>
                                                            <dx:ContentControl>
                                                                <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="grid_profile_mstr" Width="100%" KeyFieldName="PROFILE_ID" DataSourceID="SQL_PROFILE_MSTR" ClientInstanceName="grid_profile_mstr" AutoGenerateColumns="False" OnRowUpdating="grid_profile_mstr_RowUpdating">
                                                                    <Images>
                                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                    </Images>
                                                                    <EditFormLayoutProperties>
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                    </EditFormLayoutProperties>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text="Cancel">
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
                                                                    </Styles>
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar   Visible="true">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="PROFILE_ID" Caption="PROFILE_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="LASTNAME" Caption="LASTNAME">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="FIRSTNAME" Caption="FIRSTNAME">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="MIDDLENAME" Caption="MIDDLENAME">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="CTRY_CITZ" Caption="CTRY_CITZ">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="BDATE" Caption="BDATE">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="GENDER" Caption="GENDER">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME">
                                                                        </dx:GridViewDataTextColumn>
                                                                    </Columns>
                                                                </dx:ASPxGridView>
                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                    <dx:TabPage Text="PASSPORT DETAILS">
                                                        <ContentCollection>
                                                            <dx:ContentControl>
                                                                <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="grid_passport_details" Width="100%" KeyFieldName="APPLIC_ID" DataSourceID="SQL_PASSPORT_DETAILS" ClientInstanceName="grid_passport_details" AutoGenerateColumns="False" OnRowUpdating="grid_passport_details_RowUpdating">
                                                                    <Images>
                                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                    </Images>
                                                                    <EditFormLayoutProperties>
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                    </EditFormLayoutProperties>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text="Cancel">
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
                                                                    </Styles>
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar   Visible="true">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <Columns>

                                                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="PPTNUM" Caption="PPTNUM">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="ISSUEDATE" Caption="ISSUEDATE">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="EXPIRYDATE" Caption="EXPIRYDATE">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="COUNTRY" Caption="COUNTRY">
                                                                        </dx:GridViewDataTextColumn>

                                                                        <%--<dx:GridViewDataTextColumn FieldName="USER_ID" Caption="USER_ID">
                                                                        </dx:GridViewDataTextColumn>--%>
                                                                    </Columns>
                                                                </dx:ASPxGridView>

                                                            </dx:ContentControl>
                                                        </ContentCollection>

                                                    </dx:TabPage>
                                                    <dx:TabPage Text="PERSONAL INFORMATION">
                                                        <ContentCollection>
                                                            <dx:ContentControl>


                                                                <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="grid_personal_information" Width="100%" KeyFieldName="APPLIC_ID" DataSourceID="SQL_PERSONAL_INFORMATION" ClientInstanceName="grid_personal_information" AutoGenerateColumns="False" OnRowUpdating="grid_personal_information_RowUpdating">
                                                                    <Images>
                                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                    </Images>
                                                                    <EditFormLayoutProperties>
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                    </EditFormLayoutProperties>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text="Cancel">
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
                                                                    </Styles>
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar   Visible="true">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <Columns>

                                                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="CIVIL_STATUS" Caption="CIVIL_STATUS">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="BIRTHPLACE" Caption="BIRTHPLACE">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="OCCUPATION" Caption="OCCUPATION">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="HEIGHT" Caption="HEIGHT">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="WEIGHT" Caption="WEIGHT">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="HAIR_COLOR" Caption="HAIR_COLOR">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="EYE_COLOR" Caption="EYE_COLOR">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="RACE" Caption="RACE">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="COMPLEXION" Caption="COMPLEXION">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="MARKS" Caption="MARKS">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="USER_ID" Caption="USER_ID">
                                                                        </dx:GridViewDataTextColumn>
                                                                    </Columns>
                                                                </dx:ASPxGridView>

                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                    <dx:TabPage Text="PHIL ADDRS">
                                                        <ContentCollection>
                                                            <dx:ContentControl>

                                                                <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="grid_philppine_address" Width="100%" KeyFieldName="APPLIC_ID" DataSourceID="SQL_PHIL_ADDRS" ClientInstanceName="grid_philppine_address" AutoGenerateColumns="False" OnRowUpdating="grid_philppine_address_RowUpdating">
                                                                    <Images>
                                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                    </Images>
                                                                    <EditFormLayoutProperties>
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                    </EditFormLayoutProperties>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text="Cancel">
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
                                                                    </Styles>
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar   Visible="true">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <Columns>

                                                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="PROVINCE" Caption="PROVINCE">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="CTYMUN" Caption="CTYMUN">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="VILLAGE" Caption="VILLAGE">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="NO_STREET" Caption="NO_STREET">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="ZIPCODE" Caption="ZIPCODE">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="TELNO" Caption="TELNO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="CELNO" Caption="CELNO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="EMAIL_ADDRS" Caption="EMAIL_ADDRS">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="USER_ID" Caption="USER_ID">
                                                                        </dx:GridViewDataTextColumn>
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
                                <dx:TabPage Text="IMPLEMENTATION / VISA STICKER DETAILS">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <dx:ASPxPageControl ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" TabPosition="Left">
                                                <TabPages>
                                                    <dx:TabPage Text="IMPLEMENTATION">
                                                        <ContentCollection>
                                                            <dx:ContentControl>

                                                                <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="grid_implementation" Width="100%" KeyFieldName="APPLIC_ID" DataSourceID="SQL_IMPLEMENTATION" ClientInstanceName="grid_passport_details" AutoGenerateColumns="False" OnRowUpdating="grid_implementation_RowUpdating">
                                                                    <Images>
                                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                    </Images>
                                                                    <EditFormLayoutProperties>
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                    </EditFormLayoutProperties>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text="Cancel">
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
                                                                    </Styles>
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar   Visible="true">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <Columns>

                                                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="VISAEXTNO" Caption="VISAEXTNO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="FORMNO" Caption="FORMNO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="CTRLNO" Caption="CTRLNO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="IMPLBY" Caption="IMPLBY">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="IMPLDAT" Caption="IMPLDAT">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="IMPLTIME" Caption="IMPLTIME">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="REMARKS">
                                                                        </dx:GridViewDataTextColumn>
                                                                    </Columns>
                                                                </dx:ASPxGridView>

                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                    <dx:TabPage Text="VISA STICKER DETAILS">
                                                        <ContentCollection>
                                                            <dx:ContentControl>

                                                                <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="grid_visa_sticker_details" Width="100%" KeyFieldName="APPLIC_ID" DataSourceID="SQL_VISA_STICKER_DETAILS" ClientInstanceName="grid_visa_sticker_details" AutoGenerateColumns="False" OnRowUpdating="grid_visa_sticker_details_RowUpdating">
                                                                    <Images>
                                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                    </Images>
                                                                    <EditFormLayoutProperties>
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                    </EditFormLayoutProperties>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text="Cancel">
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
                                                                    </Styles>
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar   Visible="true">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <Columns>

                                                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="PROFILE_ID" Caption="PROFILE_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="SERIAL_NUMBER" Caption="SERIAL_NUMBER">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="VISA_STICKER_NO" Caption="VISA_STICKER_NO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="VISA_VALIDITY" Caption="VISA_VALIDITY">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="VISA_STATUS" Caption="VISA_STATUS">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="PASSPORT_NO" Caption="PASSPORT_NO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="IMPLEMENTED_BY" Caption="IMPLEMENTED_BY">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="IMPLEMENTED_DATE" Caption="IMPLEMENTED_DATE">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="IMPLEMENTED_TIME" Caption="IMPLEMENTED_TIME">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="PRINTED_BY" Caption="PRINTED_BY">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="PRINTED_DATE" Caption="PRINTED_DATE">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="PRINTED_TIME" Caption="PRINTED_TIME">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="REASON_CANCELLED" Caption="REASON_CANCELLED">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="CANCELLED_BY" Caption="CANCELLED_BY">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="CANCELLED_DATE" Caption="CANCELLED_DATE">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="CANCELLED_TIME" Caption="CANCELLED_TIME">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="UPDATED_BY" Caption="UPDATED_BY">
                                                                        </dx:GridViewDataTextColumn>
                                                                    </Columns>
                                                                </dx:ASPxGridView>

                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>

                                                    <dx:TabPage Text="VISA STICKER SEQ">
                                                        <ContentCollection>
                                                            <dx:ContentControl>

                                                                <div class="col l3 m4 s6">

                                                                    <dx:ASPxTextBox runat="server" ID="txt_visastickerseq" AutoPostBack="false" ClientInstanceName="txt_visastickerseq" Font-Bold="true" NullText="SERIAL NO SEQ....." Font-Size="Large" NullTextStyle-Font-Italic="true" Width="100%">
                                                                    </dx:ASPxTextBox>

                                                                </div>

                                                                <div class="col l3 m4 s6">
                                                                    <dx:ASPxButton runat="server" ID="btn_visa_seq" ClientInstanceName="btn_visa_seq" Height="60px" Text="SEARCH" Width="30%" AutoPostBack="false">
                                                                        <%--  <ClientSideEvents Click=" function (s,e) { grid_applic_mstr.Refresh();}" />--%>
                                                                        <ClientSideEvents Click=" function (s,e) { CB_VISA_SEQ.PerformCallback();}" />
                                                                    </dx:ASPxButton>
                                                                </div>

                                                                <dx:ASPxCallbackPanel runat="server" ID="CB_VISA_SEQ" ClientInstanceName="CB_VISA_SEQ" OnCallback="CB_VISA_SEQ_Callback">
                                                                    <PanelCollection>
                                                                        <dx:PanelContent>

                                                                            <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="grid_visastickerseq" Width="100%" KeyFieldName="SERIAL_NO_SEQ" DataSourceID="SQL_VISA_STICKER_SEQ" OnRowUpdating="grid_visastickerseq_RowUpdating" ClientInstanceName="grid_visastickerseq" AutoGenerateColumns="False">
                                                                                <Images>
                                                                                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                                </Images>
                                                                                <EditFormLayoutProperties>
                                                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                                    <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                                </EditFormLayoutProperties>
                                                                                <SettingsLoadingPanel ImagePosition="Top" />
                                                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
                                                                                <Settings ColumnMinWidth="90" />
                                                                                <SettingsCommandButton>
                                                                                    <CancelButton Text="Cancel">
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
                                                                                <%--  <SettingsSearchPanel CustomEditorID="txt_visastickerseq" />--%>
                                                                                <Styles>
                                                                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                </Styles>
                                                                                <Toolbars>
                                                                                    <dx:GridViewToolbar   Visible="true">
                                                                                        <Items>
                                                                                            <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                                        </Items>
                                                                                    </dx:GridViewToolbar>
                                                                                </Toolbars>
                                                                                <Columns>

                                                                                    <dx:GridViewDataTextColumn FieldName="SERIAL_NO_SEQ" Caption="SERIAL_NO_SEQ">
                                                                                        <EditFormSettings />
                                                                                        <PropertiesTextEdit>
                                                                                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                            </ValidationSettings>
                                                                                        </PropertiesTextEdit>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="STATUS" Caption="STATUS">
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="REMARKS">
                                                                                    </dx:GridViewDataTextColumn>

                                                                                </Columns>
                                                                            </dx:ASPxGridView>

                                                                        </dx:PanelContent>
                                                                    </PanelCollection>
                                                                </dx:ASPxCallbackPanel>










                                                            </dx:ContentControl>
                                                        </ContentCollection>


                                                    </dx:TabPage>
                                                </TabPages>
                                            </dx:ASPxPageControl>
                                        </dx:ContentControl>
                                    </ContentCollection>
                                </dx:TabPage>
                                <dx:TabPage Text="RECOMMENDATION RAFFLE INFORMATION">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <dx:ASPxPageControl ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" TabPosition="Left">
                                                <TabPages>
                                                    <dx:TabPage Text="RECOMMENDATION">
                                                        <ContentCollection>
                                                            <dx:ContentControl>

                                                                <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="grid_recommendation" Width="100%" KeyFieldName="APPLIC_ID" DataSourceID="SQL_RECOMMENDATION" ClientInstanceName="grid_recommendation" AutoGenerateColumns="False" OnRowUpdating="grid_recommendation_RowUpdating">
                                                                    <Images>
                                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                    </Images>
                                                                    <EditFormLayoutProperties>
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                    </EditFormLayoutProperties>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text="Cancel">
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
                                                                    </Styles>
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar   Visible="true">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="ORDREF_ID" Caption="ORDREF_ID">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="OFFICER_ID" Caption="OFFICER_ID">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="ACTION" Caption="ACTION">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="VALIDFROM" Caption="VALIDFROM">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="VALIDUNTIL" Caption="VALIDUNTIL">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="DATEPRPD" Caption="DATEPRPD">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="REMARKS">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="STATUS" Caption="STATUS">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="FOR_DOJ" Caption="FOR_DOJ">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="UPDATED_BY" Caption="UPDATED_BY">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="INTERVIEWING_OFFICER" Caption="INTERVIEWING_OFFICER">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="REVIEWING_OFFICER" Caption="REVIEWING_OFFICER">
                                                                        </dx:GridViewDataTextColumn>
                                                                    </Columns>
                                                                </dx:ASPxGridView>

                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                    <dx:TabPage Text="RAFFLE">
                                                        <ContentCollection>
                                                            <dx:ContentControl>

                                                                <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="grid_raffle" Width="100%" KeyFieldName="APPLIC_ID" DataSourceID="SQL_RAFFLE" ClientInstanceName="grid_raffle" AutoGenerateColumns="False" OnRowUpdating="grid_raffle_RowUpdating">
                                                                    <Images>
                                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                    </Images>
                                                                    <EditFormLayoutProperties>
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                    </EditFormLayoutProperties>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text="Cancel">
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
                                                                    </Styles>
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar   Visible="true">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="OFFICER_ID" Caption="OFFICER_ID">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="DATEPRPD" Caption="DATEPRPD">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="HEARING_DATE" Caption="HEARING_DATE">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="HEARING_TIME" Caption="HEARING_TIME">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="HO_INDEX" Caption="HO_INDEX">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="EVALUATED" Caption="EVALUATED">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="HO_TYPE" Caption="HO_TYPE">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="SEC_HEARING_DATE" Caption="SEC_HEARING_DATE">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="IMPLEM_DATE" Caption="IMPLEM_DATE">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="BIOMETRICS_TIME" Caption="BIOMETRICS_TIME">
                                                                        </dx:GridViewDataTextColumn>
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
                                <dx:TabPage Text="APPROVAL AGENDA AND AGENDA LIST">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <dx:ASPxPageControl ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" TabPosition="Left">
                                                <TabPages>
                                                    <dx:TabPage Text="AGENDA">
                                                        <ContentCollection>
                                                            <dx:ContentControl>

                                                                <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="grid_agenda" Width="100%" KeyFieldName="APPLIC_ID" DataSourceID="SQL_AGENDA" ClientInstanceName="grid_agenda" AutoGenerateColumns="False" OnRowUpdating="grid_agenda_RowUpdating">
                                                                    <Images>
                                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                    </Images>
                                                                    <EditFormLayoutProperties>
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                    </EditFormLayoutProperties>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text="Cancel">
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
                                                                    </Styles>
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar   Visible="true">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="AGENDA_ID" Caption="AGENDA_ID">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="USER_ID" Caption="USER_ID">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="PRPDDATE" Caption="PRPDDATE">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="AGENDADATE" Caption="AGENDADATE">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="BOC1_ID" Caption="BOC1_ID">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="BOC2_ID" Caption="BOC2_ID">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="BOC3_ID" Caption="BOC3_ID">
                                                                        </dx:GridViewDataTextColumn>
                                                                    </Columns>
                                                                </dx:ASPxGridView>

                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                    <dx:TabPage Text="APPROVAL">
                                                        <ContentCollection>
                                                            <dx:ContentControl>

                                                                <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="grid_approval" Width="100%" KeyFieldName="APPLIC_ID" DataSourceID="SQL_APPROVAL" ClientInstanceName="grid_approval" AutoGenerateColumns="False" OnRowUpdating="grid_approval_RowUpdating">
                                                                    <Images>
                                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                    </Images>
                                                                    <EditFormLayoutProperties>
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                    </EditFormLayoutProperties>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text="Cancel">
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
                                                                    </Styles>
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar   Visible="true">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="USER_ID" Caption="USER_ID">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="APPRVD_BY" Caption="APPRVD_BY">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="ACTION" Caption="ACTION">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="DATEPRPD" Caption="DATEPRPD">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="DATEACTION" Caption="DATEACTION">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="VALIDFROM" Caption="VALIDFROM">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="VALIDUNTIL" Caption="VALIDUNTIL">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="REMARKS">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="STATUS" Caption="STATUS">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="DATE_ENCODED" Caption="DATE_ENCODED">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="TIME_ENCODED" Caption="TIME_ENCODED">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="UPDATED_BY" Caption="UPDATED_BY">
                                                                        </dx:GridViewDataTextColumn>
                                                                    </Columns>
                                                                </dx:ASPxGridView>
                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                    <dx:TabPage Text="AGENDA LIST">
                                                        <ContentCollection>
                                                            <dx:ContentControl>

                                                                <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="grid_agenda_list" Width="100%" KeyFieldName="APPLIC_ID" DataSourceID="SQL_AGENDA_LIST" ClientInstanceName="grid_agenda_list" AutoGenerateColumns="False" OnRowUpdating="grid_agenda_list_RowUpdating">
                                                                    <Images>
                                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                    </Images>
                                                                    <EditFormLayoutProperties>
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                    </EditFormLayoutProperties>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text="Cancel">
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
                                                                    </Styles>
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar   Visible="true">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="FOLDER_NO" Caption="FOLDER_NO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="APPLICANT_NAME" Caption="APPLICANT_NAME">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="NATIONALITY" Caption="NATIONALITY">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="PETITIONER" Caption="PETITIONER">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="NAME_DEPENDENTS" Caption="NAME_DEPENDENTS">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="VISA_TYPE" Caption="VISA_TYPE">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="VALIDITY" Caption="VALIDITY">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="HEARING_OFFICER" Caption="HEARING_OFFICER">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="OFFICE" Caption="OFFICE">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="AGENDA_DATE" Caption="AGENDA_DATE">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="AGENDA_ID" Caption="AGENDA_ID">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="LOCATION_ID" Caption="LOCATION_ID">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="PREPARED_BY" Caption="PREPARED_BY">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="PREPARED_DATE" Caption="PREPARED_DATE">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="PREPARED_TIME" Caption="PREPARED_TIME">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="ORDATE" Caption="ORDATE">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="BDATE" Caption="BDATE">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="NO_DEPENDENTS" Caption="NO_DEPENDENTS">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="YRS_VALIDITY" Caption="YRS_VALIDITY">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="DEPENDENT" Caption="DEPENDENT">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="GROUP_NO" Caption="GROUP_NO">
                                                                        </dx:GridViewDataTextColumn>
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
                                <dx:TabPage Text="RELEASING">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <dx:ASPxPageControl ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" TabPosition="Left">
                                                <TabPages>
                                                    <dx:TabPage Text="RELEASING">
                                                        <ContentCollection>
                                                            <dx:ContentControl>

                                                                <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="grid_releasing" Width="100%" KeyFieldName="APPLIC_ID" DataSourceID="sql_releasing_" ClientInstanceName="grid_releasing" AutoGenerateColumns="False" OnRowUpdating="grid_releasing_RowUpdating">
                                                                    <Images>
                                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                    </Images>
                                                                    <EditFormLayoutProperties>
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                    </EditFormLayoutProperties>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text="Cancel">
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
                                                                    </Styles>
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar   Visible="true">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC_ID">
                                                                            <EditFormSettings />
                                                                            <PropertiesTextEdit>
                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                                </ValidationSettings>
                                                                            </PropertiesTextEdit>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="RLSDTO" Caption="RLSDTO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="ACCRID" Caption="ACCRID">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="NAME" Caption="NAME">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="RELATION" Caption="RELATION">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="ADDRESS" Caption="ADDRESS">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="CONTACTNO" Caption="CONTACTNO">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="DATERLSD" Caption="DATERLSD">
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="TIMERLSD" Caption="TIMERLSD">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="USER_ID" Caption="USER_ID">
                                                                        </dx:GridViewDataTextColumn>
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
                            </TabPages>
                        </dx:ASPxPageControl>
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>
        </div>
    </div>

    <asp:SqlDataSource ID="sql_location" runat="server" ConnectionString='<%$ ConnectionStrings:BIVAIS_CONSO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_CONSO_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM LOCATION_MSTR WHERE USERNAME IS NOT NULL AND PASSWORD IS NOT NULL ORDER BY LOCATION_NAME ASC'></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="SQL_VISA_STICKER_SEQ" ConnectionString='<%$ ConnectionStrings:sample_connection %>' ProviderName='<%$ ConnectionStrings:sample_connection.ProviderName %>' SelectCommand='' UpdateCommand="UPDATE VISA_STICKER_SEQ  SET STATUS = :STATUS, REMARKS = :REMARKS WHERE SERIAL_NO_SEQ = :SERIAL_NO_SEQ ">
        <UpdateParameters>
            <asp:Parameter Name="SERIAL_NO_SEQ" Type="String"></asp:Parameter>
            <asp:Parameter Name="STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="REMARKS" Type="String"></asp:Parameter>
        </UpdateParameters>
        <%--  <SelectParameters>

           <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="SERIAL_NO_SEQ" Type="String"></asp:ControlParameter>
        </SelectParameters>--%>
    </asp:SqlDataSource>
    <%-- APPLIC_MSTR --%>
    <asp:SqlDataSource runat="server" ID="SQL_APPLIC_MSTR" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:sample_connection %>' ProviderName='<%$ ConnectionStrings:sample_connection.ProviderName %>' SelectCommand='SELECT * FROM APPLIC_MSTR  WHERE APPLIC_ID = :APPLIC_ID' UpdateCommand='UPDATE APPLIC_MSTR  SET APPLIC_CODE = :APPLIC_CODE , STATUS_CODE = :STATUS_CODE WHERE APPLIC_ID = :APPLIC_ID'>
        <UpdateParameters>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="APPLIC_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="STATUS_CODE" Type="String"></asp:Parameter>
        </UpdateParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="txt_searchNumber" Name="APPLIC_ID" ConvertEmptyStringToNull="true"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <%-- OPS_MISC --%>
    <asp:SqlDataSource runat="server" ID="SQL_GRID_OPSMISC" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:sample_connection %>' ProviderName='<%$ ConnectionStrings:sample_connection.ProviderName %>' SelectCommand='SELECT * FROM OPSMISC  WHERE APPLIC_ID = :APPLIC_ID' UpdateCommand="UPDATE OPSMISC  SET MOPSSTAT = :MOPSSTAT, MOPSAMT = :MOPSAMT, TRANS_ID = :TRANS_ID WHERE APPLIC_ID = :APPLIC_ID AND MOPSNO = :MOPSNO ">
        <UpdateParameters>
            <asp:Parameter Name="MOPSSTAT" Type="String"></asp:Parameter>
            <asp:Parameter Name="MOPSAMT" Type="String"></asp:Parameter>
            <asp:Parameter Name="TRANS_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="MOPSNO" Type="String"></asp:Parameter>
        </UpdateParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <%-- OPS_EXPR --%>
    <asp:SqlDataSource runat="server" ID="SQL_GRID_OPSEXPR" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:sample_connection %>' ProviderName='<%$ ConnectionStrings:sample_connection.ProviderName %>' SelectCommand='SELECT * FROM OPSEXPR  WHERE APPLIC_ID = :APPLIC_ID' UpdateCommand="UPDATE OPSEXPR  SET EOPSSTAT = :EOPSSTAT, EOPSAMT = :EOPSAMT, TRANS_ID = :TRANS_ID WHERE APPLIC_ID = :APPLIC_ID AND EOPSNO = :EOPSNO">
        <UpdateParameters>
            <asp:Parameter Name="EOPSSTAT" Type="String"></asp:Parameter>
            <asp:Parameter Name="EOPSAMT" Type="String"></asp:Parameter>
            <asp:Parameter Name="TRANS_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="EOPSNO" Type="String"></asp:Parameter>
        </UpdateParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <%-- OR MISC --%>
    <asp:SqlDataSource runat="server" ID="SQL_GRID_ORMISC" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:sample_connection %>' ProviderName='<%$ ConnectionStrings:sample_connection.ProviderName %>' SelectCommand='SELECT * FROM ORMISC  WHERE APPLIC_ID = :APPLIC_ID' UpdateCommand="UPDATE ORMISC  SET MOPSNO = :MOPSNO, MORDATE = :MORDATE, MORTIME = :MORTIME, MORSTAT = :MORSTAT, MORAMT = :MORAMT, PAYTYPE = :PAYTYPE, PAYTYPENO = :PAYTYPENO, TRANS_ID = :TRANS_ID WHERE APPLIC_ID = :APPLIC_ID AND MORNO = :MORNO" InsertCommand="INSERT INTO ORMISC (APPLIC_ID, MORNO, MOPSNO, MORDATE, MORTIME, MORSTAT, MORAMT, TELLER, PAYTYPE, PAYTYPENO, TRANS_ID) VALUES (:APPLIC_ID, :MORNO, :MOPSNO, :MORDATE, :MORTIME, :MORSTAT, :MORAMT, :TELLER, :PAYTYPE, :PAYTYPENO, :TRANS_ID)">
        <InsertParameters>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="MORNO" Type="String"></asp:Parameter>
            <asp:Parameter Name="MOPSNO" Type="String"></asp:Parameter>
            <asp:Parameter Name="MORDATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="MORTIME" Type="String"></asp:Parameter>
            <asp:Parameter Name="MORSTAT" Type="String"></asp:Parameter>
            <asp:Parameter Name="MORAMT" Type="Double"></asp:Parameter>
            <asp:Parameter Name="TELLER" Type="String"></asp:Parameter>
            <asp:Parameter Name="PAYTYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="PAYTYPENO" Type="String"></asp:Parameter>
            <asp:Parameter Name="TRANS_ID" Type="String"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="MOPSNO" Type="String"></asp:Parameter>
            <asp:Parameter Name="MORDATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="MORTIME" Type="String"></asp:Parameter>
            <asp:Parameter Name="MORSTAT" Type="String"></asp:Parameter>
            <asp:Parameter Name="MORAMT" Type="String"></asp:Parameter>
            <asp:Parameter Name="PAYTYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="PAYTYPENO" Type="String"></asp:Parameter>
            <asp:Parameter Name="TRANS_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="MORNO" Type="String"></asp:Parameter>
        </UpdateParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <%-- OR EXPR --%>
    <asp:SqlDataSource runat="server" ID="SQL_GRID_OREXPR" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:sample_connection %>' ProviderName='<%$ ConnectionStrings:sample_connection.ProviderName %>' SelectCommand='SELECT * FROM OREXPR  WHERE APPLIC_ID = :APPLIC_ID' UpdateCommand="UPDATE OREXPR  SET EOPSNO = :EOPSNO, EORDATE = :EORDATE, EORTIME = :EORTIME, EORSTAT = :EORSTAT, EORAMT = :EORAMT, PAYTYPE = :PAYTYPE, PAYTYPENO = :PAYTYPENO, TRANS_ID = :TRANS_ID WHERE  EORNO = :EORNO AND APPLIC_ID = :APPLIC_ID " InsertCommand="INSERT INTO OREXPR (APPLIC_ID ,EORNO, EOPSNO, EORDATE, EORTIME, EORSTAT, EORAMT, TELLER, PAYTYPE, PAYTYPENO, TRANS_ID ) VALUES (:APPLIC_ID , :EORNO, :EOPSNO, :EORDATE, :EORTIME, :EORSTAT, :EORAMT, :TELLER, :PAYTYPE, :PAYTYPENO ,:TRANS_ID)">
        <InsertParameters>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="EORNO" Type="String"></asp:Parameter>
            <asp:Parameter Name="EOPSNO" Type="String"></asp:Parameter>
            <asp:Parameter Name="EORDATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="EORTIME" Type="String"></asp:Parameter>
            <asp:Parameter Name="EORSTAT" Type="String"></asp:Parameter>
            <asp:Parameter Name="EORAMT" Type="Double"></asp:Parameter>
            <asp:Parameter Name="TELLER" Type="String"></asp:Parameter>
            <asp:Parameter Name="PAYTYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="PAYTYPENO" Type="String"></asp:Parameter>
            <asp:Parameter Name="TRANS_ID" Type="String"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="EOPSNO" Type="String"></asp:Parameter>
            <asp:Parameter Name="EORDATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="EORTIME" Type="String"></asp:Parameter>
            <asp:Parameter Name="EORSTAT" Type="String"></asp:Parameter>
            <asp:Parameter Name="EORAMT" Type="String"></asp:Parameter>
            <asp:Parameter Name="PAYTYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="PAYTYPENO" Type="String"></asp:Parameter>
            <asp:Parameter Name="TRANS_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="EORNO" Type="String"></asp:Parameter>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
        </UpdateParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <%-- ASSESS ITEMS --%>
    <asp:SqlDataSource runat="server" ID="SQL_GRID_ASSESSITEMS" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:sample_connection %>' ProviderName='<%$ ConnectionStrings:sample_connection.ProviderName %>' SelectCommand='SELECT * FROM ASSESS_ITEMS  WHERE APPLIC_ID = :APPLIC_ID' UpdateCommand="UPDATE ASSESS_ITEMS  SET ITEM_QTY = :ITEM_QTY, ITEM_FEE = :ITEM_FEE WHERE APPLIC_ID = :APPLIC_ID AND ITEM_ID = :ITEM_ID" DeleteCommand='DELETE FROM ASSESS_ITEMS  WHERE "APPLIC_ID" = :APPLIC_ID AND "ITEM_ID" = :ITEM_ID'>

        <SelectParameters>
            <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="ITEM_QTY" Type="Double"></asp:Parameter>
            <asp:Parameter Name="ITEM_FEE" Type="Double"></asp:Parameter>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="ITEM_ID" Type="String"></asp:Parameter>
        </UpdateParameters>
        <DeleteParameters>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="ITEM_ID" Type="String"></asp:Parameter>
        </DeleteParameters>
    </asp:SqlDataSource>

    <%-- last update --------------------------------------------- --%>



    <%-- VISAEXTNAPPL --%>
    <asp:SqlDataSource runat="server" ID="SQL_VISAEXTNAPPL" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:sample_connection %>' ProviderName='<%$ ConnectionStrings:sample_connection.ProviderName %>' SelectCommand='SELECT * FROM VISAEXTNAPPL  WHERE APPLIC_ID = :APPLIC_ID' UpdateCommand="UPDATE VISAEXTNAPPL SET VALIDUNTIL = :VALIDUNTIL WHERE APPLIC_ID = :APPLIC_ID AND ORDERID = :ORDERID">
        <UpdateParameters>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="ORDERID" Type="Int16"></asp:Parameter>
            <asp:Parameter Name="VALIDUNTIL" Type="DateTime"></asp:Parameter>

        </UpdateParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <%--<asp:Parameter Name="ORDERID" Type="Int16"></asp:Parameter>--%>
    <%-- <asp:Parameter Name="NEXTLEVEL" Type="Int16"></asp:Parameter>
            <asp:Parameter Name="DAYSOVRSTY" Type="Int32"></asp:Parameter>
            <asp:Parameter Name="DAYSEXTEND" Type="Int32"></asp:Parameter>
            <asp:Parameter Name="MONEXTN" Type="Int16"></asp:Parameter>--%>



    <%-- NO UPDATE     --%>
    <%-- LAST_ADMIT --%>
    <asp:SqlDataSource runat="server" ID="SQL_LAST_ADMIT" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:sample_connection %>' ProviderName='<%$ ConnectionStrings:sample_connection.ProviderName %>' SelectCommand='SELECT * FROM LAST_ADMIT  WHERE PROFILE_ID IN (SELECT PROFILE_ID FROM APPLIC_MSTR  WHERE  APPLIC_ID = :APPLIC_ID)' UpdateCommand="UPDATE LAST_ADMIT  SET ARRDATE = :ARRDATE, FLIGHTNO =:FLIGHTNO, IMMIGSTAT = :IMMIGSTAT, PPTNO = :PPTNO, ALWDSTAY = :ALWDSTAY, ACRITEM = :ACRITEM, DATENTRD = :DATENTRD, ANNREP = :ANNREP WHERE PROFILE_ID = :PROFILE_ID ">
        <UpdateParameters>
            <asp:Parameter Name="ARRDATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="FLIGHTNO" Type="String"></asp:Parameter>
            <asp:Parameter Name="IMMIGSTAT" Type="String"></asp:Parameter>
            <asp:Parameter Name="PPTNO" Type="String"></asp:Parameter>
            <asp:Parameter Name="ALWDSTAY" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="ACRITEM" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATENTRD" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="ANNREP" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="PROFILE_ID" Type="String"></asp:Parameter>
        </UpdateParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <%-- PROFILE_MSTR --%>
    <asp:SqlDataSource runat="server" ID="SQL_PROFILE_MSTR" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:sample_connection %>' ProviderName='<%$ ConnectionStrings:sample_connection.ProviderName %>' SelectCommand='SELECT * FROM PROFILE_MSTR  WHERE PROFILE_ID IN (SELECT PROFILE_ID FROM APPLIC_MSTR  WHERE  APPLIC_ID = :APPLIC_ID)' UpdateCommand="UPDATE PROFILE_MSTR  SET  LASTNAME = :LASTNAME, FIRSTNAME = :FIRSTNAME, MIDDLENAME = :MIDDLENAME, CTRY_CITZ = :CTRY_CITZ, BDATE = :BDATE, GENDER = :GENDER, FULLNAME = :FULLNAME WHERE PROFILE_ID = :PROFILE_ID">
        <UpdateParameters>
            <asp:Parameter Name="LASTNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="FIRSTNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="MIDDLENAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="CTRY_CITZ" Type="String"></asp:Parameter>
            <asp:Parameter Name="BDATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="GENDER" Type="String"></asp:Parameter>
            <asp:Parameter Name="FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="PROFILE_ID" Type="String"></asp:Parameter>

        </UpdateParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <%-- NO UPDATE     --%>

    <%-- PASSPORT_DETAILS --%>
    <asp:SqlDataSource runat="server" ID="SQL_PASSPORT_DETAILS" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:sample_connection %>' ProviderName='<%$ ConnectionStrings:sample_connection.ProviderName %>' SelectCommand='SELECT * FROM PASSPORT_DETAILS  WHERE  APPLIC_ID = :APPLIC_ID' UpdateCommand="UPDATE PASSPORT_DETAILS  SET PPTNUM = :PPTNUM, ISSUEDATE = :ISSUEDATE, EXPIRYDATE = :EXPIRYDATE, COUNTRY = :COUNTRY WHERE APPLIC_ID = :APPLIC_ID">
        <UpdateParameters>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="PPTNUM" Type="String"></asp:Parameter>
            <asp:Parameter Name="ISSUEDATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="EXPIRYDATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="COUNTRY" Type="String"></asp:Parameter>
        </UpdateParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <%-- PERSONAL_INFORMATION --%>
    <asp:SqlDataSource runat="server" ID="SQL_PERSONAL_INFORMATION" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:sample_connection %>' ProviderName='<%$ ConnectionStrings:sample_connection.ProviderName %>' SelectCommand='SELECT * FROM PERSONAL_INFORMATION  WHERE  APPLIC_ID = :APPLIC_ID' UpdateCommand="UPDATE PERSONAL_INFORMATION  SET CIVIL_STATUS = :CIVIL_STATUS, BIRTHPLACE = :BIRTHPLACE, OCCUPATION = :OCCUPATION, HEIGHT = :HEIGHT, WEIGHT = :WEIGHT, HAIR_COLOR = :HAIR_COLOR, EYE_COLOR = :EYE_COLOR, RACE = :RACE, COMPLEXION = :COMPLEXION, MARKS = :MARKS WHERE APPLIC_ID = :APPLIC_ID">
        <UpdateParameters>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="CIVIL_STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="BIRTHPLACE" Type="String"></asp:Parameter>
            <asp:Parameter Name="OCCUPATION" Type="String"></asp:Parameter>
            <asp:Parameter Name="HEIGHT" Type="String"></asp:Parameter>
            <asp:Parameter Name="WEIGHT" Type="String"></asp:Parameter>
            <asp:Parameter Name="HAIR_COLOR" Type="String"></asp:Parameter>
            <asp:Parameter Name="EYE_COLOR" Type="String"></asp:Parameter>
            <asp:Parameter Name="RACE" Type="String"></asp:Parameter>
            <asp:Parameter Name="COMPLEXION" Type="String"></asp:Parameter>
            <asp:Parameter Name="MARKS" Type="String"></asp:Parameter>
        </UpdateParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <%-- phil address --%>
    <asp:SqlDataSource runat="server" ID="SQL_PHIL_ADDRS" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:sample_connection %>' ProviderName='<%$ ConnectionStrings:sample_connection.ProviderName %>' SelectCommand='SELECT * FROM PHIL_ADDRS  WHERE  APPLIC_ID = :APPLIC_ID' UpdateCommand="UPDATE PHIL_ADDRS  SET PROVINCE = :PROVINCE, CTYMUN = :CTYMUN, VILLAGE = :VILLAGE, NO_STREET = :NO_STREET, ZIPCODE = :ZIPCODE, TELNO = :TELNO, CELNO = :CELNO, EMAIL_ADDRS = :EMAIL_ADDRS WHERE APPLIC_ID = :APPLIC_ID">
        <UpdateParameters>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="PROVINCE" Type="String"></asp:Parameter>
            <asp:Parameter Name="CTYMUN" Type="String"></asp:Parameter>
            <asp:Parameter Name="VILLAGE" Type="String"></asp:Parameter>
            <asp:Parameter Name="NO_STREET" Type="String"></asp:Parameter>
            <asp:Parameter Name="ZIPCODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="TELNO" Type="String"></asp:Parameter>
            <asp:Parameter Name="CELNO" Type="String"></asp:Parameter>
            <asp:Parameter Name="EMAIL_ADDRS" Type="String"></asp:Parameter>
        </UpdateParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <%-- IMPLEMENTATION --%>
    <asp:SqlDataSource runat="server" ID="SQL_IMPLEMENTATION" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:sample_connection %>' ProviderName='<%$ ConnectionStrings:sample_connection.ProviderName %>' SelectCommand='SELECT * FROM IMPLEMENTATION  WHERE  APPLIC_ID = :APPLIC_ID' UpdateCommand="UPDATE IMPLEMENTATION  SET VISAEXTNO = :VISAEXTNO, FORMNO = :FORMNO, CTRLNO =:CTRLNO WHERE APPLIC_ID = :APPLIC_ID">
        <UpdateParameters>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="VISAEXTNO" Type="String"></asp:Parameter>
            <asp:Parameter Name="FORMNO" Type="String"></asp:Parameter>
            <asp:Parameter Name="CTRLNO" Type="String"></asp:Parameter>
        </UpdateParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <%-- VISA_STICKER_DETAILS --%>
    <asp:SqlDataSource runat="server" ID="SQL_VISA_STICKER_DETAILS" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:sample_connection %>' ProviderName='<%$ ConnectionStrings:sample_connection.ProviderName %>' SelectCommand='SELECT * FROM VISA_STICKER_DETAILS  WHERE  APPLIC_ID = :APPLIC_ID' UpdateCommand="UPDATE VISA_STICKER_DETAILS  SET SERIAL_NUMBER = :SERIAL_NUMBER, VISA_STICKER_NO = :VISA_STICKER_NO, VISA_VALIDITY = :VISA_VALIDITY, VISA_STATUS = :VISA_STATUS, PASSPORT_NO = :PASSPORT_NO, REASON_CANCELLED = :REASON_CANCELLED WHERE APPLIC_ID = :APPLIC_ID ">
        <UpdateParameters>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="SERIAL_NUMBER" Type="String"></asp:Parameter>
            <asp:Parameter Name="VISA_STICKER_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="VISA_VALIDITY" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="VISA_STATUS" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="PASSPORT_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="REASON_CANCELLED" Type="String"></asp:Parameter>
        </UpdateParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <%-- RECOMMENDATION --%>
    <asp:SqlDataSource runat="server" ID="SQL_RECOMMENDATION" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:sample_connection %>' ProviderName='<%$ ConnectionStrings:sample_connection.ProviderName %>' SelectCommand='SELECT * FROM RECOMMENDATION  WHERE  APPLIC_ID = :APPLIC_ID' UpdateCommand="UPDATE RECOMMENDATION  SET ORDREF_ID = :ORDREF_ID, OFFICER_ID = :OFFICER_ID, ACTION = :ACTION, VALIDFROM = :VALIDFROM, VALIDUNTIL = :VALIDUNTIL, DATEPRPD = :DATEPRPD, STATUS = :STATUS, UPDATED_BY = :UPDATED_BY, INTERVIEWING_OFFICER = :INTERVIEWING_OFFICER, REVIEWING_OFFICER = :REVIEWING_OFFICER WHERE APPLIC_ID = :APPLIC_ID">
        <UpdateParameters>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="ORDREF_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="OFFICER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="ACTION" Type="String"></asp:Parameter>
            <asp:Parameter Name="VALIDFROM" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="VALIDUNTIL" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATEPRPD" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPDATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="INTERVIEWING_OFFICER" Type="String"></asp:Parameter>
            <asp:Parameter Name="REVIEWING_OFFICER" Type="String"></asp:Parameter>
        </UpdateParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <%-- RAFFLE --%>
    <asp:SqlDataSource runat="server" ID="SQL_RAFFLE" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:sample_connection %>' ProviderName='<%$ ConnectionStrings:sample_connection.ProviderName %>' SelectCommand='SELECT * FROM RAFFLE  WHERE  APPLIC_ID = :APPLIC_ID' UpdateCommand="UPDATE RAFFLE  SET OFFICER_ID = :OFFICER_ID, DATEPRPD = :DATEPRPD, HEARING_DATE = :HEARING_DATE, HEARING_TIME = :HEARING_TIME, HO_INDEX = :HO_INDEX, EVALUATED = :EVALUATED, HO_TYPE = :HO_TYPE, SEC_HEARING_DATE = :SEC_HEARING_DATE, IMPLEM_DATE = :IMPLEM_DATE, BIOMETRICS_TIME = :BIOMETRICS_TIME WHERE APPLIC_ID = :APPLIC_ID">
        <UpdateParameters>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="OFFICER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATEPRPD" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="HEARING_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="HEARING_TIME" Type="String"></asp:Parameter>
            <asp:Parameter Name="HO_INDEX" Type="String"></asp:Parameter>
            <asp:Parameter Name="EVALUATED" Type="String"></asp:Parameter>
            <asp:Parameter Name="HO_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="SEC_HEARING_DATE" Type="String"></asp:Parameter>
            <asp:Parameter Name="IMPLEM_DATE" Type="String"></asp:Parameter>
            <asp:Parameter Name="BIOMETRICS_TIME" Type="String"></asp:Parameter>
        </UpdateParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <%-- AGENDA --%>
    <asp:SqlDataSource runat="server" ID="SQL_AGENDA" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:sample_connection %>' ProviderName='<%$ ConnectionStrings:sample_connection.ProviderName %>' SelectCommand='SELECT * FROM AGENDA  WHERE APPLIC_ID = :APPLIC_ID' UpdateCommand="UPDATE AGENDA  SET AGENDA_ID = :AGENDA_ID, PRPDDATE = :PRPDDATE, AGENDADATE = :AGENDADATE, BOC1_ID = :BOC1_ID, BOC2_ID = :BOC2_ID, BOC3_ID = :BOC3_ID WHERE APPLIC_ID = :APPLIC_ID">
        <UpdateParameters>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="AGENDA_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="PRPDDATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="AGENDADATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="BOC1_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="BOC2_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="BOC3_ID" Type="String"></asp:Parameter>
        </UpdateParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <%-- APPROVAL --%>
    <asp:SqlDataSource runat="server" ID="SQL_APPROVAL" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:sample_connection %>' ProviderName='<%$ ConnectionStrings:sample_connection.ProviderName %>' SelectCommand='SELECT * FROM APPROVAL  WHERE  APPLIC_ID = :APPLIC_ID' UpdateCommand="UPDATE APPROVAL  SET APPRVD_BY = :APPRVD_BY, ACTION = :ACTION, DATEPRPD = :DATEPRPD, DATEACTION = :DATEACTION, VALIDFROM = :VALIDFROM, VALIDUNTIL = :VALIDUNTIL, REMARKS = :REMARKS, STATUS = :STATUS, DATE_ENCODED = :DATE_ENCODED, TIME_ENCODED = :TIME_ENCODED WHERE APPLIC_ID = :APPLIC_ID">
        <UpdateParameters>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="APPRVD_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="ACTION" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATEPRPD" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATEACTION" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="VALIDFROM" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="VALIDUNTIL" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="REMARKS" Type="String"></asp:Parameter>
            <asp:Parameter Name="STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_ENCODED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="TIME_ENCODED" Type="String"></asp:Parameter>
        </UpdateParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <%-- AGENDA_LIST --%>
    <asp:SqlDataSource runat="server" ID="SQL_AGENDA_LIST" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:sample_connection %>' ProviderName='<%$ ConnectionStrings:sample_connection.ProviderName %>' SelectCommand='SELECT * FROM AGENDA_LIST  WHERE  APPLIC_ID = :APPLIC_ID' UpdateCommand="UPDATE AGENDA_LIST  SET FOLDER_NO = :FOLDER_NO, APPLICANT_NAME = :APPLICANT_NAME, NATIONALITY = :NATIONALITY, PETITIONER = :PETITIONER, NAME_DEPENDENTS = :NAME_DEPENDENTS, VISA_TYPE = :VISA_TYPE, VALIDITY = :VALIDITY, HEARING_OFFICER = :HEARING_OFFICER, OFFICE = :OFFICE, AGENDA_DATE = :AGENDA_DATE, AGENDA_ID = :AGENDA_ID, LOCATION_ID = :LOCATION_ID, PREPARED_BY = :PREPARED_BY, PREPARED_DATE = :PREPARED_DATE, PREPARED_TIME = :PREPARED_TIME, ORDATE = :ORDATE, BDATE = :BDATE, NO_DEPENDENTS = :NO_DEPENDENTS, YRS_VALIDITY = :YRS_VALIDITY, DEPENDENT = :DEPENDENT, GROUP_NO = :GROUP_NO WHERE APPLIC_ID = :APPLIC_ID">
        <UpdateParameters>
            <asp:Parameter Name="FOLDER_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="APPLICANT_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="NATIONALITY" Type="String"></asp:Parameter>
            <asp:Parameter Name="PETITIONER" Type="String"></asp:Parameter>
            <asp:Parameter Name="NAME_DEPENDENTS" Type="String"></asp:Parameter>
            <asp:Parameter Name="VISA_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="VALIDITY" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="HEARING_OFFICER" Type="String"></asp:Parameter>
            <asp:Parameter Name="OFFICE" Type="String"></asp:Parameter>
            <asp:Parameter Name="AGENDA_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="AGENDA_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="LOCATION_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="PREPARED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="PREPARED_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="PREPARED_TIME" Type="String"></asp:Parameter>
            <asp:Parameter Name="ORDATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="BDATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="NO_DEPENDENTS" Type="String"></asp:Parameter>
            <asp:Parameter Name="YRS_VALIDITY" Type="String"></asp:Parameter>
            <asp:Parameter Name="DEPENDENT" Type="String"></asp:Parameter>
            <asp:Parameter Name="GROUP_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
        </UpdateParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <%-- RELEASING --%>
    <asp:SqlDataSource runat="server" ID="sql_releasing_" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:sample_connection %>' ProviderName='<%$ ConnectionStrings:sample_connection.ProviderName %>' SelectCommand='SELECT * FROM releasing  WHERE APPLIC_ID = :APPLIC_ID' UpdateCommand="UPDATE RELEASING  SET RLSDTO = :RLSDTO, ACCRID = :ACCRID, NAME = :NAME, RELATION = :RELATION, ADDRESS = :ADDRESS, CONTACTNO = :CONTACTNO, DATERLSD = :DATERLSD, TIMERLSD = :TIMERLSD WHERE APPLIC_ID = :APPLIC_ID">
        <UpdateParameters>
            <asp:Parameter Name="APPLIC_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="RLSDTO" Type="String"></asp:Parameter>
            <asp:Parameter Name="ACCRID" Type="String"></asp:Parameter>
            <asp:Parameter Name="NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="RELATION" Type="String"></asp:Parameter>
            <asp:Parameter Name="ADDRESS" Type="String"></asp:Parameter>
            <asp:Parameter Name="CONTACTNO" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATERLSD" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="TIMERLSD" Type="String"></asp:Parameter>
        </UpdateParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="APPLIC_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="sql_applic_status" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:BIVAIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM APPLIC_STATUS  ORDER BY STATUS_DESC ASC'></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="sql_applic_type" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:BIVAIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM APPLIC_TYPE  ORDER BY APPLIC_DESC ASC'></asp:SqlDataSource>
</asp:Content>
