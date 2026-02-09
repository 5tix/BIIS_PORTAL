<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-pages.aspx.cs" Inherits="BIIS_PORTAL.administrator.manage_pages" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row container">
        <div class="col s12 m12 l12">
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
                <SettingsSearchPanel CustomEditorID="txtSearch" />
                <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                <Styles>
                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                    <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                </Styles>
                <Toolbars>
                    <dx:GridViewToolbar   Visible="true">
                        <Items>
                            <dx:GridViewToolbarItem>
                                <Template>
                                    <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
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
        </div>
    </div>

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
</asp:Content>
