<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-site-settings.aspx.cs" Inherits="BIIS_PORTAL.oar.manage_site_settings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container">
        <div class="row">
            <div class="col s12">
                <dx:ASPxPageControl ID="pgctrlSiteContent" runat="server" Width="100%" TabPosition="Left">
                    <TabStyle HorizontalAlign="Right"></TabStyle>
                    <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                    <SettingsLoadingPanel Text="" ImagePosition="Top" />                    
                    <TabPages>
                        <dx:TabPage Text="Transaction Types">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView ID="grdvwTransacTypes" ClientInstanceName="grdvwTransacTypes" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcTransacTypes" KeyFieldName="ID" OnRowUpdating="grdvwTransacTypes_RowUpdating" OnRowInserting="grdvwTransacTypes_RowInserting">
                                        <Images>
                                            <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <EditFormLayoutProperties>
                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                            <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                        </EditFormLayoutProperties>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                        <Settings ColumnMinWidth="90" />
                                        <SettingsCommandButton>
                                            <CancelButton Text=" Cancel">
                                                <Styles>
                                                    <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                </Styles>
                                            </CancelButton>
                                            <UpdateButton Text=" Update">
                                                <Styles>
                                                    <Style CssClass="fa fa-save pull-right"></Style>
                                                </Styles>
                                            </UpdateButton>
                                        </SettingsCommandButton>
                                        <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                        <SettingsEditing EditFormColumnCount="2"></SettingsEditing>
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <SettingsSearchPanel CustomEditorID="txtSearchTransacTypes" />
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        </Styles>
                                        <Toolbars>
                                            <dx:GridViewToolbar   Visible="true">
                                                <Items>
                                                    <dx:GridViewToolbarItem>
                                                        <Template>
                                                            <dx:ASPxButtonEdit ID="txtSearchTransacTypes" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search here..."></dx:ASPxButtonEdit>
                                                        </Template>
                                                    </dx:GridViewToolbarItem>
                                                    <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="Image" />
                                                    <dx:GridViewToolbarItem Command="Edit" DisplayMode="Image" />
                                                    <dx:GridViewToolbarItem Command="Delete" DisplayMode="Image" />
                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="SHORT_DESC" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="LONG_DESC" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="CREATED_BY" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                                        </Columns>
                                    </dx:ASPxGridView>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="Requirements">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView ID="grdvwTransacReqs" ClientInstanceName="grdvwTransacReqs" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcTransacReqs" KeyFieldName="ID" OnRowUpdating="grdvwTransacReqs_RowUpdating" OnRowInserting="grdvwTransacReqs_RowInserting">
                                        <Images>
                                            <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <EditFormLayoutProperties>
                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                            <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                        </EditFormLayoutProperties>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                        <Settings ColumnMinWidth="90" />
                                        <SettingsCommandButton>
                                            <CancelButton Text=" Cancel">
                                                <Styles>
                                                    <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                </Styles>
                                            </CancelButton>
                                            <UpdateButton Text=" Update">
                                                <Styles>
                                                    <Style CssClass="fa fa-save pull-right"></Style>
                                                </Styles>
                                            </UpdateButton>
                                        </SettingsCommandButton>
                                        <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                        <SettingsEditing EditFormColumnCount="2"></SettingsEditing>
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <SettingsSearchPanel CustomEditorID="txtSearchTransacReqs" />                                        
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        </Styles>
                                        <Toolbars>
                                            <dx:GridViewToolbar   Visible="true">
                                                <Items>
                                                    <dx:GridViewToolbarItem>
                                                        <Template>
                                                            <dx:ASPxButtonEdit ID="txtSearchTransacReqs" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search here..."></dx:ASPxButtonEdit>
                                                        </Template>
                                                    </dx:GridViewToolbarItem>
                                                    <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="Image" />
                                                    <dx:GridViewToolbarItem Command="Edit" DisplayMode="Image" />
                                                    <dx:GridViewToolbarItem Command="Delete" DisplayMode="Image" />
                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="TYPE_ID" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ITEM" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="CREATED_BY" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                                        </Columns>
                                    </dx:ASPxGridView>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="Offices">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView ID="grdvwOffices" ClientInstanceName="grdvwOffices" runat="server" Width="100%" AutoGenerateColumns="False" OnRowUpdating="grdvwOffices_RowUpdating" OnRowInserting="grdvwOffices_RowInserting" DataSourceID="datasrcOffices" KeyFieldName="ID">
                                        <Images>
                                            <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <EditFormLayoutProperties>
                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                            <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                        </EditFormLayoutProperties>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                        <Settings ColumnMinWidth="90" />
                                        <SettingsCommandButton>
                                            <CancelButton Text=" Cancel">
                                                <Styles>
                                                    <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                </Styles>
                                            </CancelButton>
                                            <UpdateButton Text=" Update">
                                                <Styles>
                                                    <Style CssClass="fa fa-save pull-right"></Style>
                                                </Styles>
                                            </UpdateButton>
                                        </SettingsCommandButton>
                                        <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                        <SettingsEditing EditFormColumnCount="2"></SettingsEditing>
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <SettingsSearchPanel CustomEditorID="txtSearchOffices" />                                        
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        </Styles>
                                        <Toolbars>
                                            <dx:GridViewToolbar   Visible="true">
                                                <Items>
                                                    <dx:GridViewToolbarItem>
                                                        <Template>
                                                            <dx:ASPxButtonEdit ID="txtSearchOffices" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search here..."></dx:ASPxButtonEdit>
                                                        </Template>
                                                    </dx:GridViewToolbarItem>
                                                    <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="Image" />
                                                    <dx:GridViewToolbarItem Command="Edit" DisplayMode="Image" />
                                                    <dx:GridViewToolbarItem Command="Delete" DisplayMode="Image" />
                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="LOC_CODE" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="LOC_NAME" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="LOC_NAME3" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="LOC_TYPE" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="SCHED_MIN_DAYS" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="SCHED_MAX_DAYS" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="DAILY_QUOTA" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="CREATED_BY" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                                        </Columns>
                                    </dx:ASPxGridView>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                    </TabPages>
                </dx:ASPxPageControl>

            </div>
        </div>
    </div>

    <dx:ASPxGridViewExporter ID="xportr" GridViewID="grdvwParticulars" ExportEmptyDetailGrid="false" Landscape="true" ExportSelectedRowsOnly="true" runat="server"></dx:ASPxGridViewExporter>

    <asp:SqlDataSource ID="datasrcTransacTypes" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ONLINE_REG_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ONLINE_REG_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "TRANSAC_TYPES" ORDER BY "SHORT_DESC"' ConflictDetection="CompareAllValues" DeleteCommand='DELETE FROM "TRANSAC_TYPES" WHERE "ID" = :original_ID AND (("SHORT_DESC" = :original_SHORT_DESC) OR ("SHORT_DESC" IS NULL AND :original_SHORT_DESC IS NULL)) AND (("LONG_DESC" = :original_LONG_DESC) OR ("LONG_DESC" IS NULL AND :original_LONG_DESC IS NULL)) AND (("CREATED_BY" = :original_CREATED_BY) OR ("CREATED_BY" IS NULL AND :original_CREATED_BY IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "TRANSAC_TYPES" ("SHORT_DESC", "LONG_DESC", "CREATED_BY", "UP_BY_USER_ID", "UP_BY_FULLNAME", "UP_DATE", "DATE_CREATED") VALUES (:SHORT_DESC, :LONG_DESC, :CREATED_BY, :UP_BY_USER_ID, :UP_BY_FULLNAME, :UP_DATE, :DATE_CREATED)' OldValuesParameterFormatString="original_{0}" UpdateCommand='UPDATE "TRANSAC_TYPES" SET "SHORT_DESC" = :SHORT_DESC, "LONG_DESC" = :LONG_DESC, "CREATED_BY" = :CREATED_BY, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE, "DATE_CREATED" = :DATE_CREATED WHERE "ID" = :original_ID AND (("SHORT_DESC" = :original_SHORT_DESC) OR ("SHORT_DESC" IS NULL AND :original_SHORT_DESC IS NULL)) AND (("LONG_DESC" = :original_LONG_DESC) OR ("LONG_DESC" IS NULL AND :original_LONG_DESC IS NULL)) AND (("CREATED_BY" = :original_CREATED_BY) OR ("CREATED_BY" IS NULL AND :original_CREATED_BY IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SHORT_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SHORT_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LONG_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LONG_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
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
            <asp:Parameter Name="SHORT_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="LONG_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="SHORT_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="LONG_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SHORT_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SHORT_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LONG_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LONG_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="datasrcTransacReqs" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ONLINE_REG_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ONLINE_REG_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "TRANSAC_REQS" ORDER BY "TYPE_ID"' ConflictDetection="CompareAllValues" DeleteCommand='DELETE FROM "TRANSAC_REQS" WHERE "ID" = :original_ID AND (("TYPE_ID" = :original_TYPE_ID) OR ("TYPE_ID" IS NULL AND :original_TYPE_ID IS NULL)) AND (("ITEM" = :original_ITEM) OR ("ITEM" IS NULL AND :original_ITEM IS NULL)) AND (("CREATED_BY" = :original_CREATED_BY) OR ("CREATED_BY" IS NULL AND :original_CREATED_BY IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "TRANSAC_REQS" ("TYPE_ID", "ITEM", "CREATED_BY", "UP_BY_USER_ID", "UP_BY_FULLNAME", "UP_DATE", "DATE_CREATED") VALUES (:TYPE_ID, :ITEM, :CREATED_BY, :UP_BY_USER_ID, :UP_BY_FULLNAME, :UP_DATE, :DATE_CREATED)' OldValuesParameterFormatString="original_{0}" UpdateCommand='UPDATE "TRANSAC_REQS" SET "TYPE_ID" = :TYPE_ID, "ITEM" = :ITEM, "CREATED_BY" = :CREATED_BY, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE, "DATE_CREATED" = :DATE_CREATED WHERE "ID" = :original_ID AND (("TYPE_ID" = :original_TYPE_ID) OR ("TYPE_ID" IS NULL AND :original_TYPE_ID IS NULL)) AND (("ITEM" = :original_ITEM) OR ("ITEM" IS NULL AND :original_ITEM IS NULL)) AND (("CREATED_BY" = :original_CREATED_BY) OR ("CREATED_BY" IS NULL AND :original_CREATED_BY IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TYPE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TYPE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_ITEM" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_ITEM" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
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
            <asp:Parameter Name="TYPE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="ITEM" Type="String"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="TYPE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="ITEM" Type="String"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TYPE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TYPE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_ITEM" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_ITEM" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="datasrcOffices" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ONLINE_REG_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ONLINE_REG_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "OFFICES" ORDER BY "LOC_NAME"' ConflictDetection="CompareAllValues" DeleteCommand='DELETE FROM "OFFICES" WHERE "ID" = :original_ID AND (("LOC_CODE" = :original_LOC_CODE) OR ("LOC_CODE" IS NULL AND :original_LOC_CODE IS NULL)) AND (("LOC_NAME" = :original_LOC_NAME) OR ("LOC_NAME" IS NULL AND :original_LOC_NAME IS NULL)) AND (("LOC_NAME3" = :original_LOC_NAME3) OR ("LOC_NAME3" IS NULL AND :original_LOC_NAME3 IS NULL)) AND (("LOC_TYPE" = :original_LOC_TYPE) OR ("LOC_TYPE" IS NULL AND :original_LOC_TYPE IS NULL)) AND (("SCHED_MIN_DAYS" = :original_SCHED_MIN_DAYS) OR ("SCHED_MIN_DAYS" IS NULL AND :original_SCHED_MIN_DAYS IS NULL)) AND (("SCHED_MAX_DAYS" = :original_SCHED_MAX_DAYS) OR ("SCHED_MAX_DAYS" IS NULL AND :original_SCHED_MAX_DAYS IS NULL)) AND (("DAILY_QUOTA" = :original_DAILY_QUOTA) OR ("DAILY_QUOTA" IS NULL AND :original_DAILY_QUOTA IS NULL)) AND (("CREATED_BY" = :original_CREATED_BY) OR ("CREATED_BY" IS NULL AND :original_CREATED_BY IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "OFFICES" ("LOC_CODE", "LOC_NAME", "LOC_NAME3", "LOC_TYPE", "SCHED_MIN_DAYS", "SCHED_MAX_DAYS", "DAILY_QUOTA", "CREATED_BY", "UP_BY_USER_ID", "UP_BY_FULLNAME", "UP_DATE", "DATE_CREATED") VALUES (:LOC_CODE, :LOC_NAME, :LOC_NAME3, :LOC_TYPE, :SCHED_MIN_DAYS, :SCHED_MAX_DAYS, :DAILY_QUOTA, :CREATED_BY, :UP_BY_USER_ID, :UP_BY_FULLNAME, :UP_DATE, :DATE_CREATED)' OldValuesParameterFormatString="original_{0}" UpdateCommand='UPDATE "OFFICES" SET "LOC_CODE" = :LOC_CODE, "LOC_NAME" = :LOC_NAME, "LOC_NAME3" = :LOC_NAME3, "LOC_TYPE" = :LOC_TYPE, "SCHED_MIN_DAYS" = :SCHED_MIN_DAYS, "SCHED_MAX_DAYS" = :SCHED_MAX_DAYS, "DAILY_QUOTA" = :DAILY_QUOTA, "CREATED_BY" = :CREATED_BY, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE, "DATE_CREATED" = :DATE_CREATED WHERE "ID" = :original_ID AND (("LOC_CODE" = :original_LOC_CODE) OR ("LOC_CODE" IS NULL AND :original_LOC_CODE IS NULL)) AND (("LOC_NAME" = :original_LOC_NAME) OR ("LOC_NAME" IS NULL AND :original_LOC_NAME IS NULL)) AND (("LOC_NAME3" = :original_LOC_NAME3) OR ("LOC_NAME3" IS NULL AND :original_LOC_NAME3 IS NULL)) AND (("LOC_TYPE" = :original_LOC_TYPE) OR ("LOC_TYPE" IS NULL AND :original_LOC_TYPE IS NULL)) AND (("SCHED_MIN_DAYS" = :original_SCHED_MIN_DAYS) OR ("SCHED_MIN_DAYS" IS NULL AND :original_SCHED_MIN_DAYS IS NULL)) AND (("SCHED_MAX_DAYS" = :original_SCHED_MAX_DAYS) OR ("SCHED_MAX_DAYS" IS NULL AND :original_SCHED_MAX_DAYS IS NULL)) AND (("DAILY_QUOTA" = :original_DAILY_QUOTA) OR ("DAILY_QUOTA" IS NULL AND :original_DAILY_QUOTA IS NULL)) AND (("CREATED_BY" = :original_CREATED_BY) OR ("CREATED_BY" IS NULL AND :original_CREATED_BY IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LOC_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LOC_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LOC_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LOC_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LOC_NAME3" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LOC_NAME3" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LOC_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LOC_TYPE" Type="String"></asp:Parameter>

            <asp:Parameter Name="original_SCHED_MIN_DAYS" Type="Int32"></asp:Parameter>
            <asp:Parameter Name="original_SCHED_MIN_DAYS" Type="Int32"></asp:Parameter>

            <asp:Parameter Name="original_SCHED_MAX_DAYS" Type="Int32"></asp:Parameter>
            <asp:Parameter Name="original_SCHED_MAX_DAYS" Type="Int32"></asp:Parameter>

            <asp:Parameter Name="original_DAILY_QUOTA" Type="Int32"></asp:Parameter>
            <asp:Parameter Name="original_DAILY_QUOTA" Type="Int32"></asp:Parameter>

            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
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
            <asp:Parameter Name="LOC_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="LOC_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="LOC_NAME3" Type="String"></asp:Parameter>
            <asp:Parameter Name="LOC_TYPE" Type="String"></asp:Parameter>

            <asp:Parameter Name="SCHED_MIN_DAYS" Type="Int32"></asp:Parameter>
            <asp:Parameter Name="SCHED_MAX_DAYS" Type="Int32"></asp:Parameter>
            <asp:Parameter Name="DAILY_QUOTA" Type="Int32"></asp:Parameter>


            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="LOC_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="LOC_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="LOC_NAME3" Type="String"></asp:Parameter>
            <asp:Parameter Name="LOC_TYPE" Type="String"></asp:Parameter>

            <asp:Parameter Name="SCHED_MIN_DAYS" Type="Int32"></asp:Parameter>
            <asp:Parameter Name="SCHED_MAX_DAYS" Type="Int32"></asp:Parameter>
            <asp:Parameter Name="DAILY_QUOTA" Type="Int32"></asp:Parameter>

            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LOC_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LOC_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LOC_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LOC_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LOC_NAME3" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LOC_NAME3" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LOC_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_LOC_TYPE" Type="String"></asp:Parameter>

            <asp:Parameter Name="original_SCHED_MIN_DAYS" Type="Int32"></asp:Parameter>
            <asp:Parameter Name="original_SCHED_MIN_DAYS" Type="Int32"></asp:Parameter>

            <asp:Parameter Name="original_SCHED_MAX_DAYS" Type="Int32"></asp:Parameter>
            <asp:Parameter Name="original_SCHED_MAX_DAYS" Type="Int32"></asp:Parameter>

            <asp:Parameter Name="original_DAILY_QUOTA" Type="Int32"></asp:Parameter>
            <asp:Parameter Name="original_DAILY_QUOTA" Type="Int32"></asp:Parameter>

            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

</asp:Content>
