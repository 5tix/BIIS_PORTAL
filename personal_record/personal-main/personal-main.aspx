<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="personal-main.aspx.cs" Inherits="BIIS_PORTAL.personal_record.personal_main.personal_main" Async="true" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
     <script type="text/javascript">
         function OnButtonClickPrint(s, e) {
        
             if (e.item.name == "CustomInformation") {
             

                 window.open('../report/MedicalGenerate.aspx');
             }
         }
     </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
       <div class="container">
        <div class="row">
            <div class="col s12">
                <dx:ASPxGridView ID="mycourselist" ClientInstanceName="mycourselist" runat="server" AutoGenerateColumns="False" Width="100%">
                    <ClientSideEvents ToolbarItemClick="OnButtonClickPrint" />
                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                    <Settings ColumnMinWidth="90" />
                    <SettingsPopup>
                        <HeaderFilter Height="350" Width="250" />
                    </SettingsPopup>

                    <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                    <Styles>
                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                        <SearchPanel CssClass="col l4 s12"></SearchPanel>
                        <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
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
                                <dx:GridViewToolbarItem BeginGroup="true" Name="CustomInformation" Text="PRINT DETAILS" DisplayMode="ImageWithText">
                                    <Image IconID="support_info_16x16office2013"></Image>
                                </dx:GridViewToolbarItem>
                            </Items>
                        </dx:GridViewToolbar>
                    </Toolbars>
                    <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />
                    <Columns>
                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                         <dx:GridViewDataTextColumn FieldName="DOSE_COUNT" Caption="DOSE COUNT" VisibleIndex="0">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataDateColumn FieldName="GIVEN_DATE" Caption="DATE GIVEN" VisibleIndex="1">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                            <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                        </dx:GridViewDataDateColumn>
                        <dx:GridViewDataTextColumn FieldName="GIVEN_BY" Caption="GIVEN BY" VisibleIndex="2">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="LOT_NO" Caption="LOT #" VisibleIndex="3">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataDateColumn FieldName="EXPIRY_DATE" Caption="EXPIRY DATE"  VisibleIndex="4">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                            <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                        </dx:GridViewDataDateColumn>
                        <dx:GridViewDataTextColumn FieldName="BRAND" Caption="BRAND" VisibleIndex="4">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                    </Columns>
                </dx:ASPxGridView>
            </div>
        </div>
    </div>
</asp:Content>
