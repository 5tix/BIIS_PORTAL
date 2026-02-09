<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="attachments-usergroup.aspx.cs" Inherits="BIIS_PORTAL.E_Learning.attachments_usergroup" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="container">
        <div class="row">

            <dx:ASPxGridView ID="gridAttachmentUserGroup" ClientInstanceName="gridAttachmentUserGroup" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnDataBinding="gridAttachmentUserGroup_DataBinding" OnRowInserting="gridAttachmentUserGroup_RowInserting" OnRowUpdating="gridAttachmentUserGroup_RowUpdating">
                <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading....." />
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

                    <dx:GridViewDataTextColumn FieldName="GROUP_NAME" Caption="GROUP NAME" VisibleIndex="1" Visible="true">
                        <CellStyle HorizontalAlign="Left"></CellStyle>
                        <PropertiesTextEdit>
                            <ValidationSettings RequiredField-IsRequired="true"></ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>       

                    <dx:GridViewCommandColumn Caption=" " VisibleIndex="6" ShowUpdateButton="false" ShowEditButton="true" ShowDeleteButton="false">
                        <CellStyle HorizontalAlign="Left" ForeColor="#333333"></CellStyle>
                    </dx:GridViewCommandColumn>
                </Columns>
                <Styles>
                    <Header Font-Bold="false" HorizontalAlign="Left" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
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
                            <dx:GridViewToolbarItem Command="New" Text="Add New Attachment User Group" BeginGroup="true" DisplayMode="ImageWithText" />
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
            </dx:ASPxGridView>

        </div>
    </div>

</asp:Content>
