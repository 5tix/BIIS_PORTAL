<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="index-visa.aspx.cs" Inherits="BIIS_PORTAL.Index_Digitization.Admin.index_visa" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">

</script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container">
        <div class="row">
            <div class="col s12">
                <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" DataSourceID="VisaGrid">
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
                        <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false" VisibleIndex="0">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="DOCUMENT_TYPE" Caption="VISA TYPE" VisibleIndex="1">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="DOCUMENT_DESC" Caption="VISA DESCRIPTION" VisibleIndex="1">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                    </Columns>
                    <Styles>
                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                    </Styles>
                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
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
                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                <dx:GridViewToolbarItem Command="New" Text="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                            </Items>
                        </dx:GridViewToolbar>
                    </Toolbars>
                </dx:ASPxGridView>
            </div>
        </div>
    </div>
   <asp:SqlDataSource runat="server" ID="VisaGrid" ConnectionString='<%$ ConnectionStrings:BI_INDEX %>'
        ProviderName='<%$ ConnectionStrings:BI_INDEX.ProviderName %>'
        InsertCommand='INSERT INTO "VISA_TYPE" ("DOCUMENT_TYPE","DOCUMENT_DESC") VALUES (:DOCUMENT_TYPE,:DOCUMENT_DESC)'
        UpdateCommand='UPDATE "VISA_TYPE" SET "DOCUMENT_TYPE" = :DOCUMENT_TYPE , DOCUMENT_DESC = :DOCUMENT_DESC WHERE "ID" = :ID'
        SelectCommand='SELECT * FROM "VISA_TYPE"'>
        <InsertParameters>
            <asp:Parameter Name="DOCUMENT_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="DOCUMENT_DESC" Type="String"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="DOCUMENT_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="DOCUMENT_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>
