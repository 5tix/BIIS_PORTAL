<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="offices.aspx.cs" Inherits="BIIS_PORTAL.eservices.maintenance.offices" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function OnRbDBClick(s, e) {
            s.StartEditRow(e.visibleIndex);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">


    <div class="container">

        <div class="row">

            <div class="col s12">
                <dx:ASPxGridView ID="ASPxGridView1" ClientInstanceName="ASPxGridView1" runat="server" AutoGenerateColumns="False" DataSourceID="dtOffice" KeyFieldName="OFFICE_ID" OnRowInserting="ASPxGridView1_RowInserting" OnRowUpdating="ASPxGridView1_RowUpdating" OnHtmlDataCellPrepared="ASPxGridView1_HtmlDataCellPrepared">
                <Images>
                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <EditFormLayoutProperties>
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                    <SettingsItemCaptions VerticalAlign="Middle" />
                </EditFormLayoutProperties>
                <ClientSideEvents RowDblClick="OnRbDBClick" />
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
                <SettingsEditing EditFormColumnCount="2"></SettingsEditing>
                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="15">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <SettingsPopup>
                    <HeaderFilter Height="350" Width="250" />
                </SettingsPopup>
                <SettingsSearchPanel CustomEditorID="txtSearch" Delay="99999" />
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
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                    <Columns>
                        <dx:GridViewDataTextColumn FieldName="OFFICE_ID" ReadOnly="True" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                        
                        <dx:GridViewDataTextColumn FieldName="OFFICE_NAME" VisibleIndex="1" Caption="OFFICE NAME">
                            <PropertiesTextEdit>
                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                <RequiredField IsRequired="true" ErrorText="Required" />
                            </ValidationSettings>
                            </PropertiesTextEdit>
                        </dx:GridViewDataTextColumn>

                        <dx:GridViewDataTextColumn FieldName="LOCATION_CODE" VisibleIndex="2" Caption="LOC CODE">
                        </dx:GridViewDataTextColumn>

                        <dx:GridViewDataTextColumn FieldName="ADDRESS" VisibleIndex="3">
                        </dx:GridViewDataTextColumn>

                        <dx:GridViewDataSpinEditColumn FieldName="SLOTS" Caption="SLOTS" VisibleIndex="4">
                            <PropertiesSpinEdit AllowNull="false" MinValue="1" MaxValue="9999" ValidationSettings-RequiredField-IsRequired="true">
                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                    <RequiredField IsRequired="true" />
                                </ValidationSettings>
                            </PropertiesSpinEdit>
                        </dx:GridViewDataSpinEditColumn>

                        <dx:GridViewDataSpinEditColumn FieldName="MIN_BUSINESS_DAYS" Caption="MIN BUSINESS DAYS" VisibleIndex="5">
                            <PropertiesSpinEdit AllowNull="false" MinValue="1" MaxValue="31" ValidationSettings-RequiredField-IsRequired="true">
                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                    <RequiredField IsRequired="true" />
                                </ValidationSettings>
                            </PropertiesSpinEdit>
                        </dx:GridViewDataSpinEditColumn>

                        <dx:GridViewDataSpinEditColumn FieldName="MAX_BUSINESS_DAYS" Caption="MAX BUSINESS DAYS" VisibleIndex="6">
                            <PropertiesSpinEdit AllowNull="false" MinValue="1" MaxValue="31" ValidationSettings-RequiredField-IsRequired="true">
                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                    <RequiredField IsRequired="true" />
                                </ValidationSettings>
                            </PropertiesSpinEdit>
                        </dx:GridViewDataSpinEditColumn>



                        <dx:GridViewDataComboBoxColumn FieldName="IS_DELETED" Caption="STATUS" VisibleIndex="7">
                            <PropertiesComboBox AllowNull="false">
                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                    <RequiredField IsRequired="True" />
                                </ValidationSettings>
                                <Items>
                                    <dx:ListEditItem Text="ACTIVE" Value="0" Selected="true" />
                                    <dx:ListEditItem Text="INACTIVE" Value="1" />
                                </Items>
                            </PropertiesComboBox>
                        </dx:GridViewDataComboBoxColumn>

                    </Columns>
                    
                </dx:ASPxGridView>


            </div>

        </div>

    </div>


    <asp:SqlDataSource runat="server" ID="dtOffice" ConnectionString='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient.ProviderName %>' 
        SelectCommand='SELECT * FROM "OFFICES" ORDER BY OFFICE_NAME ASC' 
        InsertCommand='INSERT INTO "OFFICES" ("OFFICE_NAME", "LOCATION_CODE", "ADDRESS", "IS_DELETED", "DATE_CREATED", "SLOTS", "MIN_BUSINESS_DAYS", "MAX_BUSINESS_DAYS") VALUES (:OFFICE_NAME, :LOCATION_CODE, :ADDRESS, :IS_DELETED, :DATE_CREATED, :SLOTS, :MIN_BUSINESS_DAYS, :MAX_BUSINESS_DAYS)' 
        UpdateCommand='UPDATE "OFFICES" SET "OFFICE_NAME" = :OFFICE_NAME, "LOCATION_CODE" = :LOCATION_CODE, "ADDRESS" = :ADDRESS, "IS_DELETED" = :IS_DELETED, "SLOTS" = :SLOTS, "MIN_BUSINESS_DAYS" = :MIN_BUSINESS_DAYS, "MAX_BUSINESS_DAYS" = :MAX_BUSINESS_DAYS  WHERE "OFFICE_ID" = :OFFICE_ID'>
        <InsertParameters>
            <asp:Parameter Name="OFFICE_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="LOCATION_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="ADDRESS" Type="String"></asp:Parameter>
            <asp:Parameter Name="IS_DELETED" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="SLOTS" Type="String"></asp:Parameter>
            <asp:Parameter Name="MIN_BUSINESS_DAYS" Type="String"></asp:Parameter>
            <asp:Parameter Name="MAX_BUSINESS_DAYS" Type="String"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="OFFICE_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="LOCATION_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="ADDRESS" Type="String"></asp:Parameter>
            <asp:Parameter Name="IS_DELETED" Type="String"></asp:Parameter>
            <asp:Parameter Name="OFFICE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="SLOTS" Type="String"></asp:Parameter>
            <asp:Parameter Name="MIN_BUSINESS_DAYS" Type="String"></asp:Parameter>
            <asp:Parameter Name="MAX_BUSINESS_DAYS" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

</asp:Content>
