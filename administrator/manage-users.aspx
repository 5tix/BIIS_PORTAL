<%@ Page Title="User Accounts" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-users.aspx.cs" Inherits="BIIS_PORTAL.admin.manage_users" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function OnToolbarItemClick(s, e) {            
            if (e.item.name == 'btnResetCredentials') {
                if (confirm("Reset Credentials?")) {
                    e.processOnServer = true;
                } else {
                     e.processOnServer = false;
                }
            }           
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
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
                <SettingsSearchPanel CustomEditorID="txtSearch" />
                <SettingsText SearchPanelEditorNullText="&#xf002; Search Name" />
                <Styles>
                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                </Styles>
                <Toolbars>
                    <dx:GridViewToolbar Name="tb1"   Visible="true">
                        <Items>
                            <dx:GridViewToolbarItem Name="txtSearchTB">
                                <Template>
                                    <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search Name">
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
        </div>
    </div>

    <%-- <dx:ASPxCallback runat="server" ID="cbUpdateAccount" ClientInstanceName="cbUpdateAccount" OnCallback="cbUpdateAccount_Callback">
        <ClientSideEvents CallbackComplete="cbUpdateAccount_CallbackComplete" />
    </dx:ASPxCallback>--%>


    <%--  <dx:ASPxGridViewExporter ID="xportr" GridViewID="gridviewUserAccounts" ExportEmptyDetailGrid="false" Landscape="true" ExportSelectedRowsOnly="true" runat="server"></dx:ASPxGridViewExporter>
    <asp:SqlDataSource ID="SqlDataSourcegridviewUserAccounts" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "USER_ACCOUNTS" WHERE "USER_ID" = :original_USER_ID AND "USERNAME" = :original_USERNAME AND "PASSWORD" = :original_PASSWORD AND (("STATUS" = :original_STATUS) OR ("STATUS" IS NULL AND :original_STATUS IS NULL)) AND (("DISPLAY_NAME" = :original_DISPLAY_NAME) OR ("DISPLAY_NAME" IS NULL AND :original_DISPLAY_NAME IS NULL)) AND (("FULLNAME" = :original_FULLNAME) OR ("FULLNAME" IS NULL AND :original_FULLNAME IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "USER_ACCOUNTS" ("USER_ID", "USERNAME", "PASSWORD", "STATUS", "DISPLAY_NAME", "FULLNAME", "UP_BY_USER_ID", "UP_BY_FULLNAME", "UP_DATE", "DATE_CREATED") VALUES (:USER_ID, :USERNAME, :PASSWORD, :STATUS, :DISPLAY_NAME, :FULLNAME, :UP_BY_USER_ID, :UP_BY_FULLNAME, :UP_DATE, :DATE_CREATED)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "USER_ACCOUNTS"' UpdateCommand='UPDATE "USER_ACCOUNTS" SET "USERNAME" = UPPER(:USERNAME), "PASSWORD" = :PASSWORD, "STATUS" = :STATUS, "DISPLAY_NAME" = :DISPLAY_NAME, "FULLNAME" = :FULLNAME, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE, "DATE_CREATED" = :DATE_CREATED WHERE "USER_ID" = :original_USER_ID AND "USERNAME" = :original_USERNAME AND "PASSWORD" = :original_PASSWORD AND (("STATUS" = :original_STATUS) OR ("STATUS" IS NULL AND :original_STATUS IS NULL)) AND (("DISPLAY_NAME" = :original_DISPLAY_NAME) OR ("DISPLAY_NAME" IS NULL AND :original_DISPLAY_NAME IS NULL)) AND (("FULLNAME" = :original_FULLNAME) OR ("FULLNAME" IS NULL AND :original_FULLNAME IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))'>
        <DeleteParameters>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USERNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_PASSWORD" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DISPLAY_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DISPLAY_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_FULLNAME" Type="String"></asp:Parameter>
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
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="USERNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="PASSWORD" Type="String"></asp:Parameter>
            <asp:Parameter Name="STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="DISPLAY_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="USERNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="PASSWORD" Type="String"></asp:Parameter>
            <asp:Parameter Name="STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="DISPLAY_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_USERNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_PASSWORD" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DISPLAY_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DISPLAY_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>--%>
</asp:Content>
