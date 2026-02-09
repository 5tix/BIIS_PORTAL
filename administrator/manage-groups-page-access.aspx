<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-groups-page-access.aspx.cs" Inherits="BIIS_PORTAL.administrator.manage_groups_page_access" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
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
                <dx:ASPxGridView ID="gridviewGroupsPageAccess" ClientInstanceName="gridviewGroupsPageAccess" runat="server" Width="100%" AutoGenerateColumns="False" OnRowInserting="gridviewGroupsPageAccess_RowInserting" OnRowUpdating="gridviewGroupsPageAccess_RowUpdating" OnRowDeleting="gridviewGroupsPageAccess_RowDeleting" DataSourceID="SqlDataSource1" KeyFieldName="ID" OnCellEditorInitialize="gridviewGroupsPageAccess_CellEditorInitialize" OnCommandButtonInitialize="gridviewGroupsPageAccess_CommandButtonInitialize">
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
                    <SettingsSearchPanel CustomEditorID="txtSearch" />
                    <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." ConfirmDelete="Remove page access from group?" />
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

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "USER_GROUPS_PAGE_ACCESS" WHERE "ID" = :original_ID AND (("USER_GROUPS_ID" = :original_USER_GROUPS_ID) OR ("USER_GROUPS_ID" IS NULL AND :original_USER_GROUPS_ID IS NULL)) AND (("PAGE_ID" = :original_PAGE_ID) OR ("PAGE_ID" IS NULL AND :original_PAGE_ID IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "USER_GROUPS_PAGE_ACCESS" ("USER_GROUPS_ID", "PAGE_ID", "UP_BY_USER_ID", "UP_BY_FULLNAME") VALUES (:USER_GROUPS_ID, :PAGE_ID, :UP_BY_USER_ID, :UP_BY_FULLNAME)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "USER_GROUPS_PAGE_ACCESS" WHERE USER_GROUPS_ID = :USER_GROUPS_ID  ORDER BY "PAGE_ID"' UpdateCommand='UPDATE "USER_GROUPS_PAGE_ACCESS" SET "USER_GROUPS_ID" = :USER_GROUPS_ID, "PAGE_ID" = :PAGE_ID, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "ID" = :original_ID AND (("USER_GROUPS_ID" = :original_USER_GROUPS_ID) OR ("USER_GROUPS_ID" IS NULL AND :original_USER_GROUPS_ID IS NULL)) AND (("PAGE_ID" = :original_PAGE_ID) OR ("PAGE_ID" IS NULL AND :original_PAGE_ID IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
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

</asp:Content>
