<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="default.aspx.cs" Inherits="BIIS_PORTAL.administrator.index" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">        
        function OnToolbarItemClick(s, e) {
            if (IsExportToolbarCommand(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }
            if (e.item.name == 'btnResetCredentials') {
                if (confirm("Reset Credentials?")) {
                    e.processOnServer = true;
                } else {
                    e.processOnServer = false;
                }
            }
        }
        function IsExportToolbarCommand(command) {
            return command == "ExportToPDF" || command == "ExportToXLSX" || command == "ExportToXLS";
        }
        function refreshGrdvws() {
            if (typeof gridviewJobGroupItems !== "undefined" && ASPxClientUtils.IsExists(gridviewJobGroupItems)) {
                if (!gridviewJobGroupItems.InCallback()) {
                    cmbxGroup.PerformCallback();
                    gridviewJobGroupItems.Refresh();
                    gridviewJobGroupItems.SetVisible(false);
                }
            }
        }

        function getARISValues(s, e) {
            s.StartEditRow(e.visibleIndex)
            gvaristeller.GetRowValues(gvaristeller.GetFocusedRowIndex(), 'USER_ID', OnGetRowValues);
        }
        function OnGetRowValues(values) {
            hfuserid.Set("userid", values);
            gvaristeller.UpdateEdit();
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row container">
        <div class="col s12 m12 l12">
            <dx:ASPxPageControl ID="pgctrlAdminPortal" runat="server" Width="100%">
                <ClientSideEvents TabClick="function(s,e) { refreshGrdvws(); } " />
                <TabStyle HorizontalAlign="Right"></TabStyle>
                <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                <SettingsLoadingPanel ImagePosition="Top" />
                <LoadingPanelStyle BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanelStyle>
                <TabPages>
                    <dx:TabPage Text="&#xf15b; Pages">
                        <ContentCollection>
                            <dx:ContentControl>
                                <dx:ASPxGridView ID="gridviewPages" runat="server" Width="100%" OnCustomColumnDisplayText="gridviewPages_CustomColumnDisplayText" AutoGenerateColumns="False" DataSourceID="SqlDataSource1" KeyFieldName="ID" OnRowInserting="gridviewPages_RowInserting" OnRowUpdating="gridviewPages_RowUpdating" OnRowDeleting="gridviewPages_RowDeleting">
                                    <Images>
                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                    </Images>
                                    <EditFormLayoutProperties>
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                        <SettingsItemCaptions VerticalAlign="Middle" />
                                    </EditFormLayoutProperties>
                                    <SettingsLoadingPanel ImagePosition="Top" />
                                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                    <SettingsBehavior AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AutoExpandAllGroups="true" />
                                    <SettingsCommandButton>
                                        <CancelButton Text=" Cancel">
                                            <Styles>
                                                <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                            </Styles>
                                        </CancelButton>
                                        <DeleteButton Text="&#xf00d;">
                                            <Styles>
                                                <Style CssClass="red-text" Font-Size="Large"></Style>
                                            </Styles>
                                        </DeleteButton>
                                        <EditButton Text="&#xf040;">
                                            <Styles>
                                                <Style Font-Size="Large"></Style>
                                            </Styles>
                                        </EditButton>
                                        <NewButton Text=" ">
                                            <Styles>
                                                <Style CssClass="fa fa-2x fa-plus-square"></Style>
                                            </Styles>
                                        </NewButton>
                                        <UpdateButton Text=" Save">
                                            <Styles>
                                                <Style CssClass="fa fa-save pull-right"></Style>
                                            </Styles>
                                        </UpdateButton>
                                    </SettingsCommandButton>
                                    <SettingsEditing Mode="EditForm" EditFormColumnCount="2"></SettingsEditing>
                                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20">
                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <SettingsPopup>
                                        <HeaderFilter Height="350" Width="250" />
                                    </SettingsPopup>
                                    <SettingsSearchPanel CustomEditorID="txtSearchPages" />
                                    <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                                    <Styles>
                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                    </Styles>
                                    <Toolbars>
                                        <dx:GridViewToolbar Visible="true">
                                            <Items>
                                                <dx:GridViewToolbarItem>
                                                    <Template>
                                                        <dx:ASPxButtonEdit ID="txtSearchPages" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                    </Template>
                                                </dx:GridViewToolbarItem>
                                                <dx:GridViewToolbarItem Command="New" Text="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                <dx:GridViewToolbarItem Command="FullExpand" BeginGroup="true" DisplayMode="Image" />
                                                <dx:GridViewToolbarItem Command="FullCollapse" DisplayMode="Image" />
                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                            </Items>
                                        </dx:GridViewToolbar>
                                    </Toolbars>
                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false" Caption="Page ID" ReadOnly="True">
                                            <EditFormSettings Visible="False" />
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataComboBoxColumn FieldName="PARENT_ID" GroupIndex="0" Caption="Parent">
                                            <PropertiesComboBox DataSourceID="SqlDataSourcePages" TextField="PAGE_NAME" ValueField="ID">
                                                <ClientSideEvents Init="function(s,e) { s.InsertItem(0, 'ROOT', null); if(s.GetValue() == null) { s.SetSelectedIndex(0); } }" />
                                            </PropertiesComboBox>
                                        </dx:GridViewDataComboBoxColumn>
                                        <dx:GridViewDataTextColumn FieldName="PAGE_NAME" Caption="Page Name" SortIndex="0">
                                            <Settings AllowHeaderFilter="True" FilterMode="DisplayText" />
                                            <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                            <PropertiesTextEdit>
                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                </ValidationSettings>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="PAGE_ADDRESS" Caption="Page Address">
                                            <PropertiesTextEdit NullText="~/directory/page.aspx" NullTextDisplayMode="UnfocusedAndFocused"></PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="APP_NAME" Caption="App Name">
                                            <Settings AllowHeaderFilter="True" FilterMode="DisplayText" />
                                            <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="PAGE_TITLE" Caption="Page Title"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataSpinEditColumn FieldName="POSITION" Caption="Position">
                                            <PropertiesSpinEdit MinValue="0" MaxValue="999" AllowNull="false"></PropertiesSpinEdit>
                                        </dx:GridViewDataSpinEditColumn>
                                        <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Created On">
                                            <EditFormSettings Visible="False" />
                                            <PropertiesDateEdit DisplayFormatString="dd MMM yyyy / hh:mm tt">
                                            </PropertiesDateEdit>
                                        </dx:GridViewDataDateColumn>
                                        <dx:GridViewCommandColumn Caption=" " ShowUpdateButton="true" ShowEditButton="true" ShowDeleteButton="true"></dx:GridViewCommandColumn>
                                    </Columns>
                                </dx:ASPxGridView>
                                <asp:SqlDataSource ID="SqlDataSourcePages" runat="server" ConnectionString='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "ID", "PAGE_NAME" FROM "WEB_CONTENT" ORDER BY "PAGE_NAME"' OldValuesParameterFormatString="original_{0}"></asp:SqlDataSource>
                                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "WEB_CONTENT" WHERE "ID" = :original_ID AND (("PARENT_ID" = :original_PARENT_ID) OR ("PARENT_ID" IS NULL AND :original_PARENT_ID IS NULL)) AND "PAGE_NAME" = :original_PAGE_NAME AND (("PAGE_ADDRESS" = :original_PAGE_ADDRESS) OR ("PAGE_ADDRESS" IS NULL AND :original_PAGE_ADDRESS IS NULL)) AND (("POSITION" = :original_POSITION) OR ("POSITION" IS NULL AND :original_POSITION IS NULL)) AND (("APP_NAME" = :original_APP_NAME) OR ("APP_NAME" IS NULL AND :original_APP_NAME IS NULL)) AND (("PAGE_TITLE" = :original_PAGE_TITLE) OR ("PAGE_TITLE" IS NULL AND :original_PAGE_TITLE IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "WEB_CONTENT" ("PARENT_ID", "PAGE_NAME", "PAGE_ADDRESS", "POSITION", "APP_NAME", "PAGE_TITLE", "UP_BY_USER_ID", "UP_BY_FULLNAME") VALUES (:PARENT_ID, :PAGE_NAME, :PAGE_ADDRESS, :POSITION, :APP_NAME, :PAGE_TITLE, :UP_BY_USER_ID, :UP_BY_FULLNAME)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "WEB_CONTENT" ORDER BY "PAGE_NAME"' UpdateCommand='UPDATE "WEB_CONTENT" SET "PARENT_ID" = :PARENT_ID, "PAGE_NAME" = :PAGE_NAME, "PAGE_ADDRESS" = :PAGE_ADDRESS, "POSITION" = :POSITION, "APP_NAME" = :APP_NAME, "PAGE_TITLE" = :PAGE_TITLE, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "ID" = :original_ID AND (("PARENT_ID" = :original_PARENT_ID) OR ("PARENT_ID" IS NULL AND :original_PARENT_ID IS NULL)) AND "PAGE_NAME" = :original_PAGE_NAME AND (("PAGE_ADDRESS" = :original_PAGE_ADDRESS) OR ("PAGE_ADDRESS" IS NULL AND :original_PAGE_ADDRESS IS NULL)) AND (("POSITION" = :original_POSITION) OR ("POSITION" IS NULL AND :original_POSITION IS NULL)) AND (("APP_NAME" = :original_APP_NAME) OR ("APP_NAME" IS NULL AND :original_APP_NAME IS NULL)) AND (("PAGE_TITLE" = :original_PAGE_TITLE) OR ("PAGE_TITLE" IS NULL AND :original_PAGE_TITLE IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
                                    <DeleteParameters>
                                        <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_PARENT_ID" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_PARENT_ID" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_PAGE_NAME" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_PAGE_ADDRESS" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_PAGE_ADDRESS" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_POSITION" Type="Decimal"></asp:Parameter>
                                        <asp:Parameter Name="original_POSITION" Type="Decimal"></asp:Parameter>
                                        <asp:Parameter Name="original_APP_NAME" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_APP_NAME" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_PAGE_TITLE" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_PAGE_TITLE" Type="String"></asp:Parameter>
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
                                        <asp:Parameter Name="PARENT_ID" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="PAGE_NAME" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="PAGE_ADDRESS" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="POSITION" Type="Decimal"></asp:Parameter>
                                        <asp:Parameter Name="APP_NAME" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="PAGE_TITLE" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                    </InsertParameters>
                                    <UpdateParameters>
                                        <asp:Parameter Name="PARENT_ID" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="PAGE_NAME" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="PAGE_ADDRESS" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="POSITION" Type="Decimal"></asp:Parameter>
                                        <asp:Parameter Name="APP_NAME" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="PAGE_TITLE" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
                                        <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_PARENT_ID" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_PARENT_ID" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_PAGE_NAME" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_PAGE_ADDRESS" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_PAGE_ADDRESS" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_POSITION" Type="Decimal"></asp:Parameter>
                                        <asp:Parameter Name="original_POSITION" Type="Decimal"></asp:Parameter>
                                        <asp:Parameter Name="original_APP_NAME" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_APP_NAME" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_PAGE_TITLE" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_PAGE_TITLE" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
                                        <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
                                    </UpdateParameters>
                                </asp:SqlDataSource>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Text="&#xf0e8; Groups">
                        <ContentCollection>
                            <dx:ContentControl>
                                <dx:ASPxPageControl ID="pgctrlGroups" runat="server" Width="100%">
                                    <ClientSideEvents TabClick="function(s,e) { refreshGrdvws(); } " />
                                    <TabStyle HorizontalAlign="Right"></TabStyle>
                                    <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                    <SettingsLoadingPanel ImagePosition="Top" />
                                    <LoadingPanelStyle BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanelStyle>
                                    <TabPages>
                                        <dx:TabPage Text="Groups">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <dx:ASPxGridView ID="gridviewGroups" runat="server" Width="100%" AutoGenerateColumns="False" OnRowInserting="gridviewGroups_RowInserting" OnRowUpdating="gridviewGroups_RowUpdating" OnRowDeleting="gridviewGroups_RowDeleting" DataSourceID="SqlDataSourceGroups" KeyFieldName="ID">
                                                        <Images>
                                                            <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                        </Images>
                                                        <EditFormLayoutProperties>
                                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                            <SettingsItemCaptions VerticalAlign="Middle" />
                                                        </EditFormLayoutProperties>
                                                        <SettingsLoadingPanel ImagePosition="Top" />
                                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                        <SettingsBehavior AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AllowEllipsisInText="true" />
                                                        <SettingsCommandButton>
                                                            <CancelButton Text=" Cancel">
                                                                <Styles>
                                                                    <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                                </Styles>
                                                            </CancelButton>
                                                            <DeleteButton Text="&#xf056;">
                                                                <Styles>
                                                                    <Style CssClass="red-text" Font-Size="Large"></Style>
                                                                </Styles>
                                                            </DeleteButton>
                                                            <EditButton Text="&#xf044;">
                                                                <Styles>
                                                                    <Style Font-Size="Large"></Style>
                                                                </Styles>
                                                            </EditButton>
                                                            <NewButton Text=" ">
                                                                <Styles>
                                                                    <Style CssClass="fa fa-2x fa-plus-square"></Style>
                                                                </Styles>
                                                            </NewButton>
                                                            <UpdateButton Text=" Save">
                                                                <Styles>
                                                                    <Style CssClass="fa fa-save pull-right"></Style>
                                                                </Styles>
                                                            </UpdateButton>
                                                        </SettingsCommandButton>
                                                        <SettingsEditing Mode="EditForm" EditFormColumnCount="2"></SettingsEditing>
                                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                        </SettingsPager>
                                                        <SettingsPopup>
                                                            <HeaderFilter Height="350" Width="250" />
                                                        </SettingsPopup>
                                                        <SettingsSearchPanel CustomEditorID="txtSearchGroups" />
                                                        <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                                                        <Styles>
                                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                        </Styles>
                                                        <Toolbars>
                                                            <dx:GridViewToolbar Visible="true">
                                                                <Items>
                                                                    <dx:GridViewToolbarItem>
                                                                        <Template>
                                                                            <dx:ASPxButtonEdit ID="txtSearchGroups" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                                        </Template>
                                                                    </dx:GridViewToolbarItem>
                                                                    <dx:GridViewToolbarItem Command="New" Text="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                    <dx:GridViewToolbarItem Command="Edit" BeginGroup="true" DisplayMode="Image" />
                                                                    <dx:GridViewToolbarItem Command="Delete" DisplayMode="Image" />
                                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                </Items>
                                                            </dx:GridViewToolbar>
                                                        </Toolbars>
                                                        <Columns>
                                                            <dx:GridViewDataTextColumn FieldName="ID" Visible="false" Caption="ID" ReadOnly="True">
                                                                <EditFormSettings Visible="False" />
                                                            </dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="GROUP_NAME" Caption="Group Name">
                                                                <PropertiesTextEdit>
                                                                    <ValidationSettings Display="Dynamic">
                                                                        <RequiredField IsRequired="true" />
                                                                    </ValidationSettings>
                                                                </PropertiesTextEdit>
                                                            </dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="GROUP_DESC" Caption="Description"></dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="GROUP_ACCESS_TYPE" Caption="Access Type" Width="100px">
                                                                <EditItemTemplate>
                                                                    <dx:ASPxCheckBoxList runat="server" Width="100%" RepeatDirection="Horizontal">
                                                                        <Items>
                                                                            <dx:ListEditItem Text="Intranet" Value="0" />
                                                                            <dx:ListEditItem Text="Internet" Value="1" />
                                                                        </Items>
                                                                        <ClientSideEvents SelectedIndexChanged="function(s,e){ accessTypeSelectedChanged(s,e, txtAccessType); }" Init="function(s,e){ groupType_Init(s,e,txtAccessType); }" />
                                                                    </dx:ASPxCheckBoxList>
                                                                    <dx:ASPxTextBox runat="server" ID="txtAccessType" ClientVisible="false" Text='<%# Bind("GROUP_ACCESS_TYPE") %>' ClientInstanceName="txtAccessType"></dx:ASPxTextBox>
                                                                </EditItemTemplate>
                                                            </dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Created On" Width="200px">
                                                                <PropertiesDateEdit DisplayFormatString="dd MMM yyyy / hh:mm tt"></PropertiesDateEdit>
                                                                <EditFormSettings Visible="False" />
                                                            </dx:GridViewDataDateColumn>
                                                            <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                                        </Columns>
                                                    </dx:ASPxGridView>
                                                    <script>
                                                        function accessTypeSelectedChanged(s, e, lbl) {
                                                            var items = s.GetSelectedItems();
                                                            var item = '';
                                                            for (var i = 0; i < items.length; i++) {
                                                                item += items[i].value;
                                                            }
                                                            if (item == '') {
                                                                s.SelectIndices([0]);
                                                                item = '0';
                                                            }
                                                            lbl.SetText(item);
                                                        }
                                                        function groupType_Init(s, e, lbl) {
                                                            var gType = lbl.GetText();

                                                            if (gType.indexOf('0') > -1) {
                                                                s.SelectIndices([0]);
                                                            }

                                                            if (gType.indexOf('1') > -1) {
                                                                s.SelectIndices([1]);
                                                            }

                                                            if (gType == '') {
                                                                s.SelectIndices([0]);
                                                                lbl.SetText('0');
                                                            }
                                                        }
                                                    </script>
                                                    <asp:SqlDataSource ID="SqlDataSourceGroups" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "USER_GROUPS" WHERE "ID" = :original_ID AND "GROUP_NAME" = :original_GROUP_NAME AND (("GROUP_DESC" = :original_GROUP_DESC) OR ("GROUP_DESC" IS NULL AND :original_GROUP_DESC IS NULL)) AND (("GROUP_ACCESS_TYPE" = :original_GROUP_ACCESS_TYPE) OR ("GROUP_ACCESS_TYPE" IS NULL AND :original_GROUP_ACCESS_TYPE IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "USER_GROUPS" ("GROUP_NAME", "GROUP_DESC", "GROUP_ACCESS_TYPE", "UP_BY_USER_ID", "UP_BY_FULLNAME") VALUES (:GROUP_NAME, :GROUP_DESC, :GROUP_ACCESS_TYPE, :UP_BY_USER_ID, :UP_BY_FULLNAME)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "USER_GROUPS" ORDER BY "GROUP_NAME"' UpdateCommand='UPDATE "USER_GROUPS" SET "GROUP_NAME" = :GROUP_NAME, "GROUP_DESC" = :GROUP_DESC, "GROUP_ACCESS_TYPE" = :GROUP_ACCESS_TYPE, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "ID" = :original_ID AND "GROUP_NAME" = :original_GROUP_NAME AND (("GROUP_DESC" = :original_GROUP_DESC) OR ("GROUP_DESC" IS NULL AND :original_GROUP_DESC IS NULL)) AND (("GROUP_ACCESS_TYPE" = :original_GROUP_ACCESS_TYPE) OR ("GROUP_ACCESS_TYPE" IS NULL AND :original_GROUP_ACCESS_TYPE IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
                                                        <DeleteParameters>
                                                            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_GROUP_NAME" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_GROUP_DESC" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_GROUP_DESC" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_GROUP_ACCESS_TYPE" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_GROUP_ACCESS_TYPE" Type="String"></asp:Parameter>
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
                                                            <asp:Parameter Name="GROUP_NAME" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="GROUP_DESC" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="GROUP_ACCESS_TYPE" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                                        </InsertParameters>
                                                        <UpdateParameters>
                                                            <asp:Parameter Name="GROUP_NAME" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="GROUP_DESC" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="GROUP_ACCESS_TYPE" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
                                                            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_GROUP_NAME" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_GROUP_DESC" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_GROUP_DESC" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_GROUP_ACCESS_TYPE" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_GROUP_ACCESS_TYPE" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
                                                            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
                                                        </UpdateParameters>
                                                    </asp:SqlDataSource>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:TabPage>
                                        <dx:TabPage Text="Access">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <div class="row container">
                                                        <div class="row">
                                                            <div class="col s12 m6 l4">
                                                                <dx:ASPxComboBox runat="server" ID="cboGroup" Width="100%" Caption="Group" DataSourceID="SqlDataSourceGroup" ValueField="ID" TextField="GROUP_NAME" TextFormatString="{0}" AllowMouseWheel="false" EnableCallbackMode="true">
                                                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                    <Columns>
                                                                        <dx:ListBoxColumn FieldName="GROUP_NAME" Caption="Group Name"></dx:ListBoxColumn>
                                                                        <dx:ListBoxColumn FieldName="GROUP_DESC" Caption="Description"></dx:ListBoxColumn>
                                                                    </Columns>
                                                                    <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                    <ClientSideEvents SelectedIndexChanged="function(s,e){  gridviewGroupsPageAccess.Refresh(); gridviewGroupsPageAccess.SetVisible(true); }" />
                                                                    <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                </dx:ASPxComboBox>
                                                            </div>
                                                        </div>
                                                        <div class="row">
                                                            <div class="col s12">
                                                                <dx:ASPxGridView ID="gridviewGroupsPageAccess" ClientInstanceName="gridviewGroupsPageAccess" runat="server" Width="100%" AutoGenerateColumns="False" OnRowInserting="gridviewGroupsPageAccess_RowInserting" OnRowUpdating="gridviewGroupsPageAccess_RowUpdating" OnRowDeleting="gridviewGroupsPageAccess_RowDeleting" DataSourceID="SqlDataSourceGroupsAccess" KeyFieldName="ID" OnCellEditorInitialize="gridviewGroupsPageAccess_CellEditorInitialize" OnCommandButtonInitialize="gridviewGroupsPageAccess_CommandButtonInitialize">
                                                                    <ClientSideEvents Init="function(s,e) { gridviewGroupsPageAccess.SetVisible(false); }" />
                                                                    <Images>
                                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                    </Images>
                                                                    <EditFormLayoutProperties>
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                        <SettingsItemCaptions VerticalAlign="Middle" />
                                                                    </EditFormLayoutProperties>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AllowEllipsisInText="true" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text=" Cancel">
                                                                            <Styles>
                                                                                <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                                            </Styles>
                                                                        </CancelButton>
                                                                        <DeleteButton Text="&#xf056;">
                                                                            <Styles>
                                                                                <Style CssClass="red-text" Font-Size="Large"></Style>
                                                                            </Styles>
                                                                        </DeleteButton>
                                                                        <EditButton Text="&#xf044;">
                                                                            <Styles>
                                                                                <Style Font-Size="Large"></Style>
                                                                            </Styles>
                                                                        </EditButton>
                                                                        <NewButton Text=" ">
                                                                            <Styles>
                                                                                <Style CssClass="fa fa-2x fa-plus-square"></Style>
                                                                            </Styles>
                                                                        </NewButton>
                                                                        <UpdateButton Text=" Add">
                                                                            <Styles>
                                                                                <Style CssClass="fa fa-plus pull-right"></Style>
                                                                            </Styles>
                                                                        </UpdateButton>
                                                                    </SettingsCommandButton>
                                                                    <SettingsEditing EditFormColumnCount="1"></SettingsEditing>
                                                                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                    </SettingsPager>
                                                                    <SettingsPopup>
                                                                        <HeaderFilter Height="350" Width="250" />
                                                                    </SettingsPopup>
                                                                    <SettingsSearchPanel CustomEditorID="txtSearchGroupsAccess" />
                                                                    <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." ConfirmDelete="Remove page access from group?" />
                                                                    <Styles>
                                                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                    </Styles>
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar Visible="true">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem>
                                                                                    <Template>
                                                                                        <dx:ASPxButtonEdit ID="txtSearchGroupsAccess" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                                                    </Template>
                                                                                </dx:GridViewToolbarItem>
                                                                                <dx:GridViewToolbarItem Command="New" Text="Add" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                                <dx:GridViewToolbarItem Command="Delete" BeginGroup="true" DisplayMode="Image" ToolTip="Remove" />
                                                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="USER_GROUPS_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataComboBoxColumn FieldName="PAGE_ID" Caption="Page">
                                                                            <PropertiesComboBox DataSourceID="SqlDataSourcePage" ValueField="ID" TextField="PAGE_NAME" TextFormatString="{0} [ {1} ]">
                                                                                <ValidationSettings Display="Dynamic">
                                                                                    <RequiredField IsRequired="true" />
                                                                                </ValidationSettings>
                                                                                <Columns>
                                                                                    <dx:ListBoxColumn FieldName="PAGE_NAME" Caption="Page Name" />
                                                                                    <dx:ListBoxColumn FieldName="PAGE_ADDRESS" Caption="Page Address" />
                                                                                </Columns>
                                                                            </PropertiesComboBox>
                                                                        </dx:GridViewDataComboBoxColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Added On" Width="200px">
                                                                            <PropertiesDateEdit DisplayFormatString="dd MMM yyyy / hh:mm tt"></PropertiesDateEdit>
                                                                            <EditFormSettings Visible="False" />
                                                                        </dx:GridViewDataDateColumn>
                                                                    </Columns>
                                                                </dx:ASPxGridView>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <asp:SqlDataSource ID="SqlDataSourceGroup" runat="server" ConnectionString='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "ID", "GROUP_NAME", "GROUP_DESC" FROM "USER_GROUPS" ORDER BY "GROUP_NAME"'></asp:SqlDataSource>

                                                    <asp:SqlDataSource ID="SqlDataSourcePage" runat="server" ConnectionString='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "ID", "PARENT_ID", "PAGE_NAME", "PAGE_ADDRESS" FROM "WEB_CONTENT" ORDER BY "PAGE_NAME"'></asp:SqlDataSource>

                                                    <asp:SqlDataSource ID="SqlDataSourceGroupsAccess" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "USER_GROUPS_PAGE_ACCESS" WHERE "ID" = :original_ID AND (("USER_GROUPS_ID" = :original_USER_GROUPS_ID) OR ("USER_GROUPS_ID" IS NULL AND :original_USER_GROUPS_ID IS NULL)) AND (("PAGE_ID" = :original_PAGE_ID) OR ("PAGE_ID" IS NULL AND :original_PAGE_ID IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "USER_GROUPS_PAGE_ACCESS" ("USER_GROUPS_ID", "PAGE_ID", "UP_BY_USER_ID", "UP_BY_FULLNAME") VALUES (:USER_GROUPS_ID, :PAGE_ID, :UP_BY_USER_ID, :UP_BY_FULLNAME)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "USER_GROUPS_PAGE_ACCESS" WHERE USER_GROUPS_ID = :USER_GROUPS_ID  ORDER BY "PAGE_ID"' UpdateCommand='UPDATE "USER_GROUPS_PAGE_ACCESS" SET "USER_GROUPS_ID" = :USER_GROUPS_ID, "PAGE_ID" = :PAGE_ID, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "ID" = :original_ID AND (("USER_GROUPS_ID" = :original_USER_GROUPS_ID) OR ("USER_GROUPS_ID" IS NULL AND :original_USER_GROUPS_ID IS NULL)) AND (("PAGE_ID" = :original_PAGE_ID) OR ("PAGE_ID" IS NULL AND :original_PAGE_ID IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
                                                        <DeleteParameters>
                                                            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_USER_GROUPS_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_USER_GROUPS_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_PAGE_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_PAGE_ID" Type="String"></asp:Parameter>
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
                                                            <asp:Parameter Name="USER_GROUPS_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="PAGE_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                                        </InsertParameters>
                                                        <UpdateParameters>
                                                            <asp:Parameter Name="USER_GROUPS_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="PAGE_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
                                                            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_USER_GROUPS_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_USER_GROUPS_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_PAGE_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_PAGE_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
                                                            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
                                                        </UpdateParameters>
                                                        <SelectParameters>
                                                            <asp:ControlParameter ControlID="cboGroup" PropertyName="Value" Name="USER_GROUPS_ID" Type="String"></asp:ControlParameter>
                                                        </SelectParameters>
                                                    </asp:SqlDataSource>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:TabPage>
                                    </TabPages>
                                </dx:ASPxPageControl>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Text="&#xf2bb; Users">
                        <ContentCollection>
                            <dx:ContentControl>
                                <dx:ASPxPageControl ID="pgctrlUsers" runat="server" Width="100%">
                                    <ClientSideEvents TabClick="function(s,e) { refreshGrdvws(); } " />
                                    <TabStyle HorizontalAlign="Right"></TabStyle>
                                    <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                    <SettingsLoadingPanel ImagePosition="Top" />
                                    <LoadingPanelStyle BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanelStyle>
                                    <TabPages>
                                        <dx:TabPage Text="Users">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <dx:ASPxGridView ID="gridviewUserAccounts" ClientInstanceName="gridviewUserAccounts" runat="server" Width="100%" AutoGenerateColumns="False" KeyFieldName="UserId" OnRowUpdating="gridviewUserAccounts_RowUpdating" OnRowUpdated="gridviewUserAccounts_RowUpdated" OnToolbarItemClick="gridviewUserAccounts_ToolbarItemClick">
                                                        <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" />
                                                        <Images>
                                                            <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                                        </Images>
                                                        <EditFormLayoutProperties>
                                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="300" />
                                                            <SettingsItemCaptions VerticalAlign="Middle" />
                                                        </EditFormLayoutProperties>
                                                        <SettingsLoadingPanel ImagePosition="Top" />
                                                        <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AllowEllipsisInText="true" />
                                                        <SettingsCommandButton>
                                                            <CancelButton Text=" Cancel">
                                                                <Styles>
                                                                    <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                                </Styles>
                                                            </CancelButton>
                                                            <DeleteButton Text="&#xf056;">
                                                                <Styles>
                                                                    <Style CssClass="red-text" Font-Size="Large"></Style>
                                                                </Styles>
                                                            </DeleteButton>
                                                            <EditButton Text="&#xf044;">
                                                                <Styles>
                                                                    <Style Font-Size="Large"></Style>
                                                                </Styles>
                                                            </EditButton>
                                                            <NewButton Text=" ">
                                                                <Styles>
                                                                    <Style CssClass="fa fa-2x fa-plus-square"></Style>
                                                                </Styles>
                                                            </NewButton>
                                                            <UpdateButton Text=" Save">
                                                                <Styles>
                                                                    <Style CssClass="fa fa-save pull-right"></Style>
                                                                </Styles>
                                                            </UpdateButton>
                                                        </SettingsCommandButton>
                                                        <SettingsEditing EditFormColumnCount="2"></SettingsEditing>
                                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                        </SettingsPager>
                                                        <SettingsPopup>
                                                            <HeaderFilter Height="350" Width="250" />
                                                        </SettingsPopup>
                                                        <SettingsSearchPanel CustomEditorID="txtSearchUsers" />
                                                        <SettingsText SearchPanelEditorNullText="&#xf002; Search Name" />
                                                        <Styles>
                                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                        </Styles>
                                                        <Toolbars>
                                                            <dx:GridViewToolbar Name="tb1" Visible="true">
                                                                <Items>
                                                                    <dx:GridViewToolbarItem Name="txtSearchTB">
                                                                        <Template>
                                                                            <dx:ASPxButtonEdit ID="txtSearchUsers" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search Name">
                                                                            </dx:ASPxButtonEdit>
                                                                        </Template>
                                                                    </dx:GridViewToolbarItem>
                                                                    <dx:GridViewToolbarItem Command="Edit" BeginGroup="true" DisplayMode="Image" />
                                                                    <dx:GridViewToolbarItem Command="Custom" Name="btnResetCredentials" BeginGroup="true" Text="Reset Credentials"></dx:GridViewToolbarItem>
                                                                </Items>
                                                            </dx:GridViewToolbar>
                                                        </Toolbars>
                                                        <Columns>
                                                            <dx:GridViewDataTextColumn FieldName="UserId" EditFormSettings-Visible="False"></dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="FullName" EditFormSettings-Visible="False"></dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="DisplayName" EditFormSettings-Visible="false"></dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="UserName" EditFormSettings-Visible="False"></dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataComboBoxColumn FieldName="IsEnabled">
                                                                <PropertiesComboBox>
                                                                    <Items>
                                                                        <dx:ListEditItem Text="True" Value="true" />
                                                                        <dx:ListEditItem Text="False" Value="false" />
                                                                    </Items>
                                                                </PropertiesComboBox>
                                                            </dx:GridViewDataComboBoxColumn>
                                                        </Columns>
                                                    </dx:ASPxGridView>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:TabPage>
                                        <dx:TabPage Text="Location">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <dx:ASPxGridView ID="gridViewUserAccountEmpLocation" ClientInstanceName="gridViewUserAccountEmpLocation" runat="server" Width="100%" AutoGenerateColumns="False" KeyFieldName="USER_ID;ASSIGNED_LOC" OnRowUpdating="gridViewUserAccountEmpLocation_RowUpdating" OnDataBinding="gridViewUserAccountEmpLocation_DataBinding">
                                                        <Images>
                                                            <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                                        </Images>
                                                        <EditFormLayoutProperties>
                                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="300" />
                                                            <SettingsItemCaptions VerticalAlign="Middle" />
                                                        </EditFormLayoutProperties>
                                                        <SettingsLoadingPanel ImagePosition="Top" />
                                                        <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AllowEllipsisInText="true" />
                                                        <SettingsCommandButton>
                                                            <CancelButton Text=" Cancel">
                                                                <Styles>
                                                                    <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                                </Styles>
                                                            </CancelButton>
                                                            <DeleteButton Text="&#xf056;">
                                                                <Styles>
                                                                    <Style CssClass="red-text" Font-Size="Large"></Style>
                                                                </Styles>
                                                            </DeleteButton>
                                                            <EditButton Text="&#xf044;">
                                                                <Styles>
                                                                    <Style Font-Size="Large"></Style>
                                                                </Styles>
                                                            </EditButton>
                                                            <NewButton Text=" ">
                                                                <Styles>
                                                                    <Style CssClass="fa fa-2x fa-plus-square"></Style>
                                                                </Styles>
                                                            </NewButton>
                                                            <UpdateButton Text=" Save">
                                                                <Styles>
                                                                    <Style CssClass="fa fa-save pull-right"></Style>
                                                                </Styles>
                                                            </UpdateButton>
                                                        </SettingsCommandButton>
                                                        <SettingsEditing EditFormColumnCount="2"></SettingsEditing>
                                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                        </SettingsPager>
                                                        <SettingsPopup>
                                                            <HeaderFilter Height="350" Width="250" />
                                                        </SettingsPopup>
                                                        <SettingsSearchPanel CustomEditorID="txtSearchUsersLocation" />
                                                        <SettingsText SearchPanelEditorNullText="&#xf002; Search Name" />
                                                        <Columns>
                                                            <dx:GridViewDataTextColumn FieldName="USER_ID" ReadOnly="True" VisibleIndex="0" Caption="USER ID">
                                                                <EditFormSettings Visible="False" />
                                                            </dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="FULLNAME" VisibleIndex="1">
                                                                <EditFormSettings Visible="False" />
                                                            </dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataComboBoxColumn FieldName="ASSIGNED_LOC" Caption="LOCATION CODE" VisibleIndex="2">
                                                                <EditCellStyle HorizontalAlign="Center"></EditCellStyle>
                                                                <PropertiesComboBox DataSourceID="LocationDBPortalSQL" ValueField="LOCATION_CODE" TextField="LOCATION_NAME" TextFormatString="{0} [{1}]">
                                                                    <ValidationSettings Display="Dynamic">
                                                                        <RequiredField IsRequired="true" />
                                                                    </ValidationSettings>
                                                                    <Columns>
                                                                        <dx:ListBoxColumn FieldName="LOCATION_CODE" Caption="Location Code" />
                                                                        <dx:ListBoxColumn FieldName="LOCATION_NAME" Caption="Location Name" />
                                                                    </Columns>
                                                                </PropertiesComboBox>
                                                            </dx:GridViewDataComboBoxColumn>
                                                        </Columns>
                                                        <Styles>
                                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                        </Styles>
                                                        <Toolbars>
                                                            <dx:GridViewToolbar Name="tb3" Visible="true">
                                                                <Items>
                                                                    <dx:GridViewToolbarItem Name="txtSearchTBLocation">
                                                                        <Template>
                                                                            <dx:ASPxButtonEdit ID="txtSearchUsersLocation" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search Name">
                                                                            </dx:ASPxButtonEdit>
                                                                        </Template>
                                                                    </dx:GridViewToolbarItem>
                                                                    <dx:GridViewToolbarItem Command="Edit" BeginGroup="true" DisplayMode="Image" />
                                                                </Items>
                                                            </dx:GridViewToolbar>
                                                        </Toolbars>
                                                        <Columns>
                                                        </Columns>
                                                    </dx:ASPxGridView>
                                                    <asp:SqlDataSource runat="server" ID="LocationDBPortalSQL" ConnectionString='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "LOCATION_CODE", "LOCATION_NAME" FROM "LOCATION"'></asp:SqlDataSource>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:TabPage>
                                        <dx:TabPage Text="Access">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <div class="row container">
                                                        <div class="row">
                                                            <div class="col s12 m6 l4">
                                                                <dx:ASPxComboBox runat="server" ID="cboUser" Width="100%" Caption="User:" DataSourceID="SqlDataSourceUser" ValueField="USER_ID" TextField="FULLNAME" EnableCallbackMode="true" AllowMouseWheel="false">
                                                                    <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                    <ClientSideEvents SelectedIndexChanged="function(s,e){  gridviewUserGroups.Refresh(); gridviewUserGroups.SetVisible(true); }" />
                                                                    <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                </dx:ASPxComboBox>
                                                            </div>
                                                        </div>
                                                        <div class="row">
                                                            <div class="col s12">
                                                                <dx:ASPxGridView ID="gridviewUserGroups" ClientInstanceName="gridviewUserGroups" runat="server" Width="100%" AutoGenerateColumns="False" OnRowInserting="gridviewUserGroups_RowInserting" OnRowUpdating="gridviewUserGroups_RowUpdating" OnRowDeleting="gridviewUserGroups_RowDeleting" DataSourceID="SqlDataSourceUserGroups" KeyFieldName="ID" OnCommandButtonInitialize="gridviewUserGroups_CommandButtonInitialize" OnCellEditorInitialize="gridviewUserGroups_CellEditorInitialize">
                                                                    <ClientSideEvents Init="function(s,e) { gridviewUserGroups.SetVisible(false); }" />
                                                                    <Images>
                                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                    </Images>
                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AllowEllipsisInText="true" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text=" Cancel">
                                                                            <Styles>
                                                                                <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                                            </Styles>
                                                                        </CancelButton>
                                                                        <NewButton Text=" ">
                                                                            <Styles>
                                                                                <Style CssClass="fa fa-2x fa-plus-square"></Style>
                                                                            </Styles>
                                                                        </NewButton>
                                                                        <UpdateButton Text=" Add">
                                                                            <Styles>
                                                                                <Style CssClass="fa fa-plus pull-right"></Style>
                                                                            </Styles>
                                                                        </UpdateButton>
                                                                    </SettingsCommandButton>
                                                                    <SettingsEditing EditFormColumnCount="1"></SettingsEditing>
                                                                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                    </SettingsPager>
                                                                    <SettingsPopup>
                                                                        <HeaderFilter Height="350" Width="250" />
                                                                    </SettingsPopup>
                                                                    <SettingsSearchPanel CustomEditorID="txtSearchUserGroups" />
                                                                    <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." ConfirmDelete="Remove user from the selected group?" />
                                                                    <Styles>
                                                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                    </Styles>
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar Visible="true" Name="userGroups">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem>
                                                                                    <Template>
                                                                                        <dx:ASPxButtonEdit ID="txtSearchUserGroups" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                                                    </Template>
                                                                                </dx:GridViewToolbarItem>
                                                                                <dx:GridViewToolbarItem Command="New" Text="Add" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                                <dx:GridViewToolbarItem Command="Delete" BeginGroup="true" DisplayMode="Image" ToolTip="Remove" />
                                                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataComboBoxColumn FieldName="USER_GROUPS_ID" Caption="Group">
                                                                            <PropertiesComboBox DataSourceID="SqlDataSourceSelectGroup" ValueField="ID" TextField="GROUP_NAME" TextFormatString="{0}">
                                                                                <Columns>
                                                                                    <dx:ListBoxColumn FieldName="GROUP_NAME" Caption="Group Name" />
                                                                                    <dx:ListBoxColumn FieldName="GROUP_DESC" Caption="Description" />
                                                                                    <dx:ListBoxColumn FieldName="GROUP_ACCESS_TYPE" Caption="Access Type" />
                                                                                </Columns>
                                                                                <ValidationSettings Display="Dynamic" SetFocusOnError="true">
                                                                                    <RequiredField IsRequired="True" />
                                                                                </ValidationSettings>
                                                                            </PropertiesComboBox>
                                                                        </dx:GridViewDataComboBoxColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Added On">
                                                                            <EditFormSettings Visible="False" />
                                                                        </dx:GridViewDataDateColumn>
                                                                    </Columns>
                                                                </dx:ASPxGridView>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <asp:SqlDataSource ID="SqlDataSourceUser" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "USER_ID", "FULLNAME" FROM "EMP_INFO" ORDER BY "FULLNAME"'></asp:SqlDataSource>
                                                    <asp:SqlDataSource ID="SqlDataSourceSelectGroup" runat="server" ConnectionString='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "ID", "GROUP_NAME", "GROUP_DESC", "GROUP_ACCESS_TYPE" FROM "USER_GROUPS" ORDER BY "GROUP_NAME"'></asp:SqlDataSource>
                                                    <asp:SqlDataSource ID="SqlDataSourceUserGroups" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "USER_GROUPS_ASSIGN" WHERE "ID" = :original_ID AND (("USER_GROUPS_ID" = :original_USER_GROUPS_ID) OR ("USER_GROUPS_ID" IS NULL AND :original_USER_GROUPS_ID IS NULL)) AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "USER_GROUPS_ASSIGN" ("USER_GROUPS_ID", "USER_ID", "UP_BY_USER_ID", "UP_BY_FULLNAME") VALUES (:USER_GROUPS_ID, :USER_ID, :UP_BY_USER_ID, :UP_BY_FULLNAME)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "USER_GROUPS_ASSIGN" WHERE ("USER_ID" = :USER_ID) ORDER BY "USER_GROUPS_ID"' UpdateCommand='UPDATE "USER_GROUPS_ASSIGN" SET "USER_GROUPS_ID" = :USER_GROUPS_ID, "USER_ID" = :USER_ID, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "ID" = :original_ID AND (("USER_GROUPS_ID" = :original_USER_GROUPS_ID) OR ("USER_GROUPS_ID" IS NULL AND :original_USER_GROUPS_ID IS NULL)) AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
                                                        <DeleteParameters>
                                                            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_USER_GROUPS_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_USER_GROUPS_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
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
                                                            <asp:Parameter Name="USER_GROUPS_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                                        </InsertParameters>
                                                        <UpdateParameters>
                                                            <asp:Parameter Name="USER_GROUPS_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
                                                            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_USER_GROUPS_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_USER_GROUPS_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                                            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
                                                            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
                                                        </UpdateParameters>
                                                        <SelectParameters>
                                                            <asp:ControlParameter ControlID="cboUser" PropertyName="Value" Name="USER_ID" />
                                                        </SelectParameters>
                                                    </asp:SqlDataSource>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:TabPage>
                                        <dx:TabPage Text="Teller Code">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <dx:ASPxPageControl runat="server">
                                                        <TabPages>
                                                            <dx:TabPage Text="VIMS">
                                                                <ContentCollection>
                                                                    <dx:ContentControl>
                                                                    </dx:ContentControl>
                                                                </ContentCollection>
                                                            </dx:TabPage>
                                                            <dx:TabPage Text="ARIS">
                                                                <ContentCollection>
                                                                    <dx:ContentControl>
                                                                        <dx:ASPxHiddenField runat="server" ID="hfuserid" ClientInstanceName="hfuserid"></dx:ASPxHiddenField>
                                                                        <dx:ASPxGridView ID="gvaristeller" ClientInstanceName="gvaristeller" runat="server" Width="100%" AutoGenerateColumns="False" KeyFieldName="USER_ID;TELLER_CODE_ARIS" OnRowUpdating="gvaristeller_RowUpdating" OnDataBinding="gvaristeller_DataBinding">
                                                                            <ClientSideEvents CustomButtonClick="getARISValues" />
                                                                            <Images>
                                                                                <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                            </Images>
                                                                            <EditFormLayoutProperties>
                                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="300" />
                                                                                <SettingsItemCaptions VerticalAlign="Middle" />
                                                                            </EditFormLayoutProperties>
                                                                            <SettingsLoadingPanel ImagePosition="Top" />
                                                                            <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AllowEllipsisInText="true" />
                                                                            <SettingsCommandButton>
                                                                                <CancelButton Text=" Cancel">
                                                                                    <Styles>
                                                                                        <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                                                    </Styles>
                                                                                </CancelButton>
                                                                                <DeleteButton Text="&#xf056;">
                                                                                    <Styles>
                                                                                        <Style CssClass="red-text" Font-Size="Large"></Style>
                                                                                    </Styles>
                                                                                </DeleteButton>
                                                                                <EditButton Text="&#xf044;">
                                                                                    <Styles>
                                                                                        <Style Font-Size="Large"></Style>
                                                                                    </Styles>
                                                                                </EditButton>
                                                                                <NewButton Text=" ">
                                                                                    <Styles>
                                                                                        <Style CssClass="fa fa-2x fa-plus-square"></Style>
                                                                                    </Styles>
                                                                                </NewButton>
                                                                                <UpdateButton Text=" Save">
                                                                                    <Styles>
                                                                                        <Style CssClass="fa fa-save pull-right"></Style>
                                                                                    </Styles>
                                                                                </UpdateButton>
                                                                            </SettingsCommandButton>
                                                                            <SettingsEditing EditFormColumnCount="2" Mode="EditFormAndDisplayRow"></SettingsEditing>
                                                                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                            </SettingsPager>
                                                                            <SettingsPopup>
                                                                                <HeaderFilter Height="350" Width="250" />
                                                                            </SettingsPopup>
                                                                            <SettingsSearchPanel CustomEditorID="txtSearchUsersTellerARIS" />
                                                                            <SettingsText SearchPanelEditorNullText="&#xf002; Search Name" />
                                                                            <Columns>
                                                                                <dx:GridViewDataTextColumn FieldName="USER_ID" ReadOnly="True" VisibleIndex="0" Caption="USER ID">
                                                                                    <EditFormSettings Visible="False" />
                                                                                </dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="1">
                                                                                    <EditFormSettings Visible="False" />
                                                                                </dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="TELLER_CODE_ARIS" Caption="TELLER CODE">
                                                                                    <EditFormSettings Visible="False" />
                                                                                </dx:GridViewDataTextColumn>
                                                                                <dx:GridViewCommandColumn Caption=" ">
                                                                                    <CustomButtons>
                                                                                        <dx:GridViewCommandColumnCustomButton Text="&#xf044; Assign Teller Code" Styles-FocusRectStyle-Font-Size="Large">
                                                                                        </dx:GridViewCommandColumnCustomButton>
                                                                                    </CustomButtons>
                                                                                </dx:GridViewCommandColumn>
                                                                            </Columns>
                                                                            <Styles>
                                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                            </Styles>
                                                                            <Toolbars>
                                                                                <dx:GridViewToolbar Name="tb3" Visible="true">
                                                                                    <Items>
                                                                                        <dx:GridViewToolbarItem Name="txtSearchTBTellerAris">
                                                                                            <Template>
                                                                                                <dx:ASPxButtonEdit ID="txtSearchUsersTellerARIS" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search Name">
                                                                                                </dx:ASPxButtonEdit>
                                                                                            </Template>
                                                                                        </dx:GridViewToolbarItem>
                                                                                        <dx:GridViewToolbarItem Command="Edit" BeginGroup="true" DisplayMode="Image" />
                                                                                    </Items>
                                                                                </dx:GridViewToolbar>
                                                                            </Toolbars>
                                                                            <Columns>
                                                                            </Columns>
                                                                        </dx:ASPxGridView>
                                                                        <asp:SqlDataSource runat="server" ID="sqlgvaristeller" ConnectionString='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "LOCATION_CODE", "LOCATION_NAME" FROM "LOCATION"'></asp:SqlDataSource>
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
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                </TabPages>
            </dx:ASPxPageControl>
        </div>
    </div>
</asp:Content>
