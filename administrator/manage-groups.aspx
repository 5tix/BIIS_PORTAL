<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-groups.aspx.cs" Inherits="BIIS_PORTAL.administrator.manage_groups" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row container">
        <div class="row">
            <div class="col s12">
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
                    <SettingsSearchPanel CustomEditorID="txtSearch" />
                    <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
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
            </div>
        </div>
    </div>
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
</asp:Content>
