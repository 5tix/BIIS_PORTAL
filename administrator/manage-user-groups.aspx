<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-user-groups.aspx.cs" Inherits="BIIS_PORTAL.administrator.manage_user_groups" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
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
                <dx:ASPxGridView ID="gridviewUserGroups" ClientInstanceName="gridviewUserGroups" runat="server" Width="100%" AutoGenerateColumns="False" OnRowInserting="gridviewUserGroups_RowInserting" OnRowUpdating="gridviewUserGroups_RowUpdating" OnRowDeleting="gridviewUserGroups_RowDeleting" DataSourceID="SqlDataSource1" KeyFieldName="ID" OnCommandButtonInitialize="gridviewUserGroups_CommandButtonInitialize" OnCellEditorInitialize="gridviewUserGroups_CellEditorInitialize">
                    <ClientSideEvents Init="function(s,e) { gridviewUserGroups.SetVisible(false); }" />
                    <Images>
                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg" ></LoadingPanel>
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
                    <SettingsSearchPanel CustomEditorID="txtSearch" />
                    <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." ConfirmDelete="Remove user from the selected group?" />
                    <Styles>
                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>                        
                    </Styles>
                    <Toolbars>
                        <dx:GridViewToolbar   Visible="true" Name="userGroups">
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
                        <dx:GridViewDataComboBoxColumn FieldName="USER_GROUPS_ID" Caption="Group">
                            <PropertiesComboBox DataSourceID="SqlDataSourceGroup" ValueField="ID" TextField="GROUP_NAME" TextFormatString="{0}">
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
    <asp:SqlDataSource ID="SqlDataSourceGroup" runat="server" ConnectionString='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "ID", "GROUP_NAME", "GROUP_DESC", "GROUP_ACCESS_TYPE" FROM "USER_GROUPS" ORDER BY "GROUP_NAME"'></asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "USER_GROUPS_ASSIGN" WHERE "ID" = :original_ID AND (("USER_GROUPS_ID" = :original_USER_GROUPS_ID) OR ("USER_GROUPS_ID" IS NULL AND :original_USER_GROUPS_ID IS NULL)) AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "USER_GROUPS_ASSIGN" ("USER_GROUPS_ID", "USER_ID", "UP_BY_USER_ID", "UP_BY_FULLNAME") VALUES (:USER_GROUPS_ID, :USER_ID, :UP_BY_USER_ID, :UP_BY_FULLNAME)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "USER_GROUPS_ASSIGN" WHERE ("USER_ID" = :USER_ID) ORDER BY "USER_GROUPS_ID"' UpdateCommand='UPDATE "USER_GROUPS_ASSIGN" SET "USER_GROUPS_ID" = :USER_GROUPS_ID, "USER_ID" = :USER_ID, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "ID" = :original_ID AND (("USER_GROUPS_ID" = :original_USER_GROUPS_ID) OR ("USER_GROUPS_ID" IS NULL AND :original_USER_GROUPS_ID IS NULL)) AND (("USER_ID" = :original_USER_ID) OR ("USER_ID" IS NULL AND :original_USER_ID IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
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
</asp:Content>
