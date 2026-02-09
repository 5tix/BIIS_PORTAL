<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-drs-groups.aspx.cs" Inherits="BIIS_PORTAL.rdb.manage_drs_groups" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
      <div class="row">
        <div class="col s12">
            <dx:ASPxGridView Width="100%" runat="server" ID="gv_group_list" ClientInstanceName="gv_group_list" DataSourceID="sql_group_list" KeyFieldName="GROUP_ID" OnRowInserting="gv_group_list_RowInserting" OnRowDeleting="gv_group_list_RowDeleting">
                <Toolbars>
                    <dx:GridViewToolbar ItemAlign="Left">
                        <Items>

                            <dx:GridViewToolbarItem BeginGroup="true">
                                <Template>
                                    <dx:ASPxButtonEdit ID="tbToolbarSearch" runat="server" NullText="Search" Height="100%">
                                        <Buttons>
                                            <dx:SpinButtonExtended Image-IconID="find_find_16x16gray" />
                                        </Buttons>
                                    </dx:ASPxButtonEdit>
                                </Template>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Command="New" />
                            <dx:GridViewToolbarItem Command="Edit" Visible="false" />
                            <dx:GridViewToolbarItem Command="Delete" />
                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" />
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>

                <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                <Images>
                    <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <EditFormLayoutProperties>
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                    <SettingsItemCaptions VerticalAlign="Middle" />
                </EditFormLayoutProperties>
                <SettingsLoadingPanel ImagePosition="Top" />
                <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                <SettingsBehavior AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" />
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
                    <NewButton Text=" ">
                        <Styles>
                            <Style CssClass="fa fa-2x fa-plus-square"></Style>
                        </Styles>
                    </NewButton>
                    <EditButton Text="&#xf044;">
                        <Styles>
                            <Style Font-Size="Large"></Style>
                        </Styles>
                    </EditButton>
                    <UpdateButton Text=" Save">
                        <Styles>
                            <Style CssClass="fa fa-plus pull-right"></Style>
                        </Styles>
                    </UpdateButton>
                </SettingsCommandButton>
                <SettingsEditing EditFormColumnCount="1"></SettingsEditing>
                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <Styles>
                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                </Styles>

                <Columns>
                    <dx:GridViewDataTextColumn FieldName="GROUP_ID" Visible="false">
                    </dx:GridViewDataTextColumn>

                    <dx:GridViewDataTextColumn FieldName="GROUP_NAME" Caption="GROUP NAME">
                    </dx:GridViewDataTextColumn>

                    <dx:GridViewDataTextColumn FieldName="GROUP_DIRECTORY" Visible="false">
                        <EditFormSettings Visible="False"/>
                    </dx:GridViewDataTextColumn>
                </Columns>
            </dx:ASPxGridView>
        </div>
      </div>

    <asp:SqlDataSource ID="sql_group_portal" runat="server" ConnectionString='<%$ ConnectionStrings:BI_DRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_DRS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT ID, GROUP_NAME FROM USER_GROUPS@DB_LINK1"></asp:SqlDataSource>

    <asp:SqlDataSource ID="sql_group_list" runat="server" ConnectionString='<%$ ConnectionStrings:BI_DRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_DRS_OracleDataAccessClient.ProviderName %>'
        SelectCommand="SELECT GROUP_ID, GROUP_NAME, GROUP_DIRECTORY FROM GROUP_TABLE"
        InsertCommand="INSERT INTO GROUP_TABLE (GROUP_ID, GROUP_NAME, GROUP_DIRECTORY) VALUES (:GROUP_ID, :GROUP_NAME, :GROUP_DIRECTORY)"
        UpdateCommand="UPDATE GROUP_TABLE SET GROUP_NAME = :GROUP_NAME, GROUP_DIRECTORY = :GROUP_DIRECTORY WHERE GROUP_ID = :GROUP_ID"
        DeleteCommand="DELETE FROM GROUP_TABLE WHERE GROUP_ID = :GROUP_ID">
        <InsertParameters>
            <asp:Parameter Name="GROUP_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="GROUP_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="GROUP_DIRECTORY" Type="String"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="GROUP_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="GROUP_DIRECTORY" Type="String"></asp:Parameter>
            <asp:Parameter Name="GROUP_ID" Type="String"></asp:Parameter>
        </UpdateParameters>
        <DeleteParameters>
            <asp:Parameter Name="GROUP_ID" Type="String"></asp:Parameter>
        </DeleteParameters>
    </asp:SqlDataSource>
</asp:Content>
