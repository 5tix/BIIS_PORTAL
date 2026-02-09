<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="project-maintenance.aspx.cs" Inherits="BIIS_PORTAL.pms.project_maintenance" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link href="css/style.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxCallbackPanel runat="server" ID="cbpAction" ClientInstanceName="cbpAction" OnCallback="cbpAction_Callback">
        <%--<ClientSideEvents EndCallback="cbpActionEndCB" />--%>
        <PanelCollection>
            <dx:PanelContent>

                <asp:HiddenField ID="cbPanelAction" ClientIDMode="Static" runat="server" />

                <div class="container" style="margin-top: 10px;">
                    <div class="row">
                        <h5 style="float: left; color: black; text-align: center; width: 100%; font-weight: lighter; letter-spacing: 1px; font-size: 40px;">Project Management System Maintenance</h5>
                        <dx:ASPxLabel ID="lbl1" ClientInstanceName="lbl1" runat="server" CssClass="lblUserLoc" Text="Management Information Systems Division"></dx:ASPxLabel>
                    </div>

                    <div class="row">
                        <dx:ASPxPageControl ID="TabPages1" ClientInstanceName="TabPages1" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#EEEEEE" ActiveTabStyle-Border-BorderColor="#507DC1" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true" EnableTabScrolling="true">
                            <TabPages>
                                <%--Project Type--%>
                                <dx:TabPage Text="Project Type">
                                    <ContentCollection>
                                        <dx:ContentControl>

                                            <div class="row" style="padding: 20px;">

                                                <dx:ASPxGridView ID="gridProjectType" ClientInstanceName="gridProjectType" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnDataBinding="gridProjectType_DataBinding" OnRowInserting="gridProjectType_RowInserting" OnRowUpdating="gridProjectType_RowUpdating">
                                                    <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />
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

                                                    <SettingsPopup>
                                                        <HeaderFilter Height="350" Width="250" />
                                                    </SettingsPopup>

                                                    <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="TYPE_NAME" Caption="TYPE NAME" VisibleIndex="1" Visible="true" EditFormSettings-CaptionLocation="Top">
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                                                    <RequiredField IsRequired="true" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataComboBoxColumn FieldName="IS_DELETED" Caption="STATUS" VisibleIndex="2" EditFormSettings-CaptionLocation="Top">
                                                            <PropertiesComboBox AllowNull="false">
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                                                    <RequiredField IsRequired="True" />
                                                                </ValidationSettings>
                                                                <Items>
                                                                    <dx:ListEditItem Text="ACTIVE" Value="0" Selected="true" />
                                                                    <dx:ListEditItem Text="INACTIVE" Value="1" />
                                                                </Items>
                                                            </PropertiesComboBox>
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        </dx:GridViewDataComboBoxColumn>

                                                        <dx:GridViewCommandColumn Caption=" " VisibleIndex="6" ShowUpdateButton="false" ShowEditButton="true" ShowDeleteButton="false">
                                                            <CellStyle HorizontalAlign="Center" ForeColor="#333333"></CellStyle>
                                                        </dx:GridViewCommandColumn>
                                                    </Columns>
                                                    <Styles>
                                                        <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                                                        <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                                        <FocusedRow BackColor="#D3E7F0" ForeColor="Black"></FocusedRow>
                                                    </Styles>
                                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                    </SettingsPager>
                                                    <Toolbars>
                                                        <dx:GridViewToolbar Visible="true">
                                                            <Items>
                                                                <dx:GridViewToolbarItem>
                                                                    <Template>
                                                                        <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                        </dx:ASPxButtonEdit>
                                                                    </Template>
                                                                </dx:GridViewToolbarItem>
                                                                <%--<dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />--%>
                                                                <dx:GridViewToolbarItem Command="New" Text="Add Project Type" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                <%--<dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                <dx:GridViewToolbarItem Command="Custom" BeginGroup="true" Name="CreateNewProject" Text="New Project">
                                                                     <Image IconID="actions_addfile_16x16office2013"></Image>
                                                                </dx:GridViewToolbarItem>--%>
                                                            </Items>
                                                        </dx:GridViewToolbar>
                                                    </Toolbars>
                                                </dx:ASPxGridView>

                                            </div>

                                        </dx:ContentControl>
                                    </ContentCollection>
                                </dx:TabPage>


                                <%--Project Type Steps--%>
                                <dx:TabPage Text="Project Type Steps">
                                    <ContentCollection>
                                        <dx:ContentControl>

                                            <div class="row" style="padding: 20px;">
                                                <dx:ASPxGridView ID="gridProjectTypeSteps" ClientInstanceName="gridProjectTypeSteps" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnDataBinding="gridProjectTypeSteps_DataBinding" OnRowInserting="gridProjectTypeSteps_RowInserting" OnRowUpdating="gridProjectTypeSteps_RowUpdating">
                                                    <SettingsLoadingPanel ImagePosition="Top" Text="Loading Transaction....." />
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

                                                    <SettingsPopup>
                                                        <HeaderFilter Height="350" Width="250" />
                                                    </SettingsPopup>

                                                    <SettingsSearchPanel CustomEditorID="txtSearchSteps" Delay="1000" />
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        </dx:GridViewDataTextColumn>

                                                        <dx:GridViewDataComboBoxColumn FieldName="PROJ_TYPE_ID" Caption="PROJECT TYPE" VisibleIndex="1" EditFormSettings-CaptionLocation="Top">
                                                            <PropertiesComboBox DataSourceID="sqldtProjType" TextField="TYPE_NAME" ValueField="ID" Width="100%">
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                                                    <RequiredField IsRequired="true" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesComboBox>
                                                        </dx:GridViewDataComboBoxColumn>

                                                        <dx:GridViewDataTextColumn FieldName="STEP_NAME" Caption="STEP NAME" VisibleIndex="2" Visible="true" EditFormSettings-CaptionLocation="Top">
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                                                    <RequiredField IsRequired="true" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>

                                                        <dx:GridViewDataTextColumn FieldName="POSITION" Caption="POSITION" VisibleIndex="3" Visible="true" EditFormSettings-CaptionLocation="Top">
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                                                    <RequiredField IsRequired="true" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>

                                                        <dx:GridViewDataComboBoxColumn FieldName="IS_DELETED" Caption="STATUS" VisibleIndex="4" EditFormSettings-CaptionLocation="Top">
                                                            <PropertiesComboBox AllowNull="false">
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                                                    <RequiredField IsRequired="True" />
                                                                </ValidationSettings>
                                                                <Items>
                                                                    <dx:ListEditItem Text="ACTIVE" Value="0" Selected="true" />
                                                                    <dx:ListEditItem Text="INACTIVE" Value="1" />
                                                                </Items>
                                                            </PropertiesComboBox>
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        </dx:GridViewDataComboBoxColumn>

                                                        <dx:GridViewCommandColumn Caption=" " VisibleIndex="6" ShowUpdateButton="false" ShowEditButton="true" ShowDeleteButton="false">
                                                            <CellStyle HorizontalAlign="Center" ForeColor="#333333"></CellStyle>
                                                        </dx:GridViewCommandColumn>
                                                    </Columns>
                                                    <Styles>
                                                        <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                                                        <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                                        <FocusedRow BackColor="#D3E7F0" ForeColor="Black"></FocusedRow>
                                                    </Styles>
                                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                    </SettingsPager>
                                                    <Toolbars>
                                                        <dx:GridViewToolbar Visible="true">
                                                            <Items>
                                                                <dx:GridViewToolbarItem>
                                                                    <Template>
                                                                        <dx:ASPxButtonEdit ID="txtSearchSteps" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                        </dx:ASPxButtonEdit>
                                                                    </Template>
                                                                </dx:GridViewToolbarItem>
                                                                <dx:GridViewToolbarItem Command="New" Text="Add Project Type Steps" BeginGroup="true" DisplayMode="ImageWithText" />
                                                            </Items>
                                                        </dx:GridViewToolbar>
                                                    </Toolbars>
                                                </dx:ASPxGridView>

                                                <asp:SqlDataSource ID="sqldtProjType" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MISD_PMS %>' ProviderName='<%$ ConnectionStrings:BI_MISD_PMS.ProviderName %>'
                                                    SelectCommand="SELECT * FROM PROJ_TYPE WHERE IS_DELETED='0' ORDER BY TYPE_NAME ASC"></asp:SqlDataSource>

                                            </div>

                                        </dx:ContentControl>
                                    </ContentCollection>
                                </dx:TabPage>





                                <%--Project Status--%>
                                <dx:TabPage Text="Project Status" Visible="false">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <div class="row" style="padding: 20px;">
                                                <dx:ASPxGridView ID="gridProjectStatus" ClientInstanceName="gridProjectStatus" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnDataBinding="gridProjectStatus_DataBinding" OnRowInserting="gridProjectStatus_RowInserting" OnRowUpdating="gridProjectStatus_RowUpdating">
                                                    <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />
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

                                                    <SettingsPopup>
                                                        <HeaderFilter Height="350" Width="250" />
                                                    </SettingsPopup>

                                                    <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        </dx:GridViewDataTextColumn>

                                                        <dx:GridViewDataComboBoxColumn FieldName="PROJ_TYPE_ID" Caption="PROJECT TYPE" VisibleIndex="1" EditFormSettings-CaptionLocation="Top">
                                                            <PropertiesComboBox DataSourceID="SqlDataSourceProjTypeLists" ValueField="ID" TextField="TYPE_NAME">
                                                                <ValidationSettings Display="Dynamic">
                                                                    <RequiredField IsRequired="true" />
                                                                </ValidationSettings>
                                                            </PropertiesComboBox>
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        </dx:GridViewDataComboBoxColumn>

                                                        <dx:GridViewDataTextColumn FieldName="STATUS" Caption="STATUS NAME" VisibleIndex="2" Visible="true" EditFormSettings-CaptionLocation="Top">
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                            <PropertiesTextEdit>
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                                                    <RequiredField IsRequired="true" />
                                                                </ValidationSettings>
                                                            </PropertiesTextEdit>
                                                        </dx:GridViewDataTextColumn>

                                                        <dx:GridViewDataSpinEditColumn FieldName="PERCENTAGE" Caption="PERCENTAGE" VisibleIndex="3" EditFormSettings-CaptionLocation="Top">
                                                            <PropertiesSpinEdit MinValue="0" MaxValue="100" AllowNull="false"></PropertiesSpinEdit>
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        </dx:GridViewDataSpinEditColumn>

                                                        <dx:GridViewDataSpinEditColumn FieldName="POSITION" Caption="POSITION" VisibleIndex="4" EditFormSettings-CaptionLocation="Top">
                                                            <PropertiesSpinEdit MinValue="0" MaxValue="999" AllowNull="false"></PropertiesSpinEdit>
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        </dx:GridViewDataSpinEditColumn>

                                                        <dx:GridViewDataComboBoxColumn FieldName="IS_DELETED" Caption="STATUS" VisibleIndex="5" EditFormSettings-CaptionLocation="Top">
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                            <PropertiesComboBox AllowNull="false">
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                                                    <RequiredField IsRequired="True" />
                                                                </ValidationSettings>
                                                                <Items>
                                                                    <dx:ListEditItem Text="ACTIVE" Value="0" Selected="true" />
                                                                    <dx:ListEditItem Text="INACTIVE" Value="1" />
                                                                </Items>
                                                            </PropertiesComboBox>
                                                        </dx:GridViewDataComboBoxColumn>

                                                        <dx:GridViewCommandColumn Caption=" " VisibleIndex="6" ShowUpdateButton="false" ShowEditButton="true" ShowDeleteButton="false">
                                                            <CellStyle HorizontalAlign="Center" ForeColor="#333333"></CellStyle>
                                                        </dx:GridViewCommandColumn>
                                                    </Columns>
                                                    <Styles>
                                                        <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                                                        <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                                        <FocusedRow BackColor="#D3E7F0" ForeColor="Black"></FocusedRow>
                                                    </Styles>
                                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                    </SettingsPager>
                                                    <Toolbars>
                                                        <dx:GridViewToolbar Visible="true">
                                                            <Items>
                                                                <dx:GridViewToolbarItem>
                                                                    <Template>
                                                                        <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                        </dx:ASPxButtonEdit>
                                                                    </Template>
                                                                </dx:GridViewToolbarItem>
                                                                <%--<dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />--%>
                                                                <dx:GridViewToolbarItem Command="New" Text="Add Project Status" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                <%--<dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                <dx:GridViewToolbarItem Command="Custom" BeginGroup="true" Name="CreateNewProject" Text="New Project">
                                                                     <Image IconID="actions_addfile_16x16office2013"></Image>
                                                                </dx:GridViewToolbarItem>--%>
                                                            </Items>
                                                        </dx:GridViewToolbar>
                                                    </Toolbars>
                                                </dx:ASPxGridView>
                                                <asp:SqlDataSource ID="SqlDataSourceProjTypeLists" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MISD_PMS %>' ProviderName='<%$ ConnectionStrings:BI_MISD_PMS.ProviderName %>' SelectCommand='SELECT * FROM PROJ_TYPE WHERE IS_DELETED=0'></asp:SqlDataSource>
                                            </div>
                                        </dx:ContentControl>
                                    </ContentCollection>
                                </dx:TabPage>

                            </TabPages>
                        </dx:ASPxPageControl>
                    </div>
                </div>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
</asp:Content>
