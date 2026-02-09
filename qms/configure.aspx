<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="configure.aspx.cs" Inherits="BIIS_PORTAL.qms.configure" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script>
        function refreshGrdvws() {
            setTimeout(refreshGrdvws, 9000000);
            if (typeof grdvwOfficeTrans !== "undefined" && ASPxClientUtils.IsExists(grdvwOfficeTrans)) {
                if (!grdvwOfficeTrans.InCallback()) {
                    grdvwOfficeTrans.Refresh();
                }
            }
            if (typeof grdvwWindows !== "undefined" && ASPxClientUtils.IsExists(grdvwWindows)) {
                if (!grdvwWindows.InCallback()) {
                    grdvwWindows.Refresh();
                }
            }            
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container">
        <div class="row">
            <div class="col s12">
                <dx:ASPxPageControl ID="pgctrlConfigure" runat="server" Width="100%" TabPosition="Top">
                    <ClientSideEvents TabClick="function (s,e) { refreshGrdvws(); }" />
                    <TabStyle HorizontalAlign="Right"></TabStyle>
                    <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                    <SettingsLoadingPanel Text="" ImagePosition="Top" />
                    <TabPages>
                        <dx:TabPage Text="&#xf1ac; Offices/Transactions">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView ID="grdvwOfficeTrans" ClientInstanceName="grdvwOfficeTrans" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcOfficeTrans" KeyFieldName="ID" OnRowInserting="grdvwOfficeTrans_RowInserting" OnRowUpdating="grdvwOfficeTrans_RowUpdating">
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
                                                    <Style CssClass="fa fa-times orange-text pull-right" DisabledStyle-ForeColor="#BBBBBB"></Style>
                                                </Styles>
                                            </CancelButton>
                                            <UpdateButton Text=" Save Changes">
                                                <Styles>
                                                    <Style CssClass="fa fa-save pull-right"></Style>
                                                </Styles>
                                            </UpdateButton>
                                        </SettingsCommandButton>
                                        <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                        <SettingsEditing Mode="Batch"></SettingsEditing>
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <BatchEditModifiedCell CssClass="black-text" Font-Bold="true"></BatchEditModifiedCell>
                                            <BatchEditDeletedRow CssClass="black-text red lighten-2" Font-Bold="true"></BatchEditDeletedRow>
                                        </Styles>
                                        <Toolbars>
                                            <dx:GridViewToolbar   Visible="true">
                                                <Items>
                                                    <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                    <dx:GridViewToolbarItem Command="Delete" Text="Del" DisplayMode="ImageWithText" />
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="OFFICE_TRANS_NAME" Caption="Office - Transaction" SortOrder="Ascending" SortIndex="0">
                                                <PropertiesTextEdit MaxLength="50">
                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </PropertiesTextEdit>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Created On">
                                                <EditFormSettings Visible="False" />
                                            </dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                        </Columns>
                                    </dx:ASPxGridView>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="&#xf2d0; Windows">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView ID="grdvwWindows" ClientInstanceName="grdvwWindows" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcWindows" KeyFieldName="ID">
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
                                                    <Style CssClass="fa fa-times orange-text pull-right" DisabledStyle-ForeColor="#BBBBBB"></Style>
                                                </Styles>
                                            </CancelButton>
                                            <UpdateButton Text=" Save Changes">
                                                <Styles>
                                                    <Style CssClass="fa fa-save pull-right"></Style>
                                                </Styles>
                                            </UpdateButton>
                                        </SettingsCommandButton>
                                        <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                        <SettingsEditing Mode="Batch"></SettingsEditing>
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <BatchEditModifiedCell CssClass="black-text" Font-Bold="true"></BatchEditModifiedCell>
                                            <BatchEditDeletedRow CssClass="black-text red lighten-2" Font-Bold="true"></BatchEditDeletedRow>
                                        </Styles>
                                        <Toolbars>
                                            <dx:GridViewToolbar   Visible="true">
                                                <Items>
                                                    <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                    <dx:GridViewToolbarItem Command="Delete" Text="Del" DisplayMode="ImageWithText" />
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataComboBoxColumn FieldName="TRANS_OFFICE_ID" Caption="Office - Transaction" SortOrder="Ascending" SortIndex="0">
                                                <PropertiesComboBox DataSourceID="getWindowname" TextField="CLUSTER_NAME" ValueField="ID">
                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </PropertiesComboBox>
                                            </dx:GridViewDataComboBoxColumn>
                                            <dx:GridViewDataComboBoxColumn FieldName="PHASE" Caption="Phase">
                                                <PropertiesComboBox>
                                                    <Items>
                                                        <dx:ListEditItem Text="RECEIVING" Value="RECEIVING" />
                                                        <dx:ListEditItem Text="RELEASING" Value="RELEASING" />
                                                    </Items>
                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </PropertiesComboBox>
                                            </dx:GridViewDataComboBoxColumn>
                                            <dx:GridViewDataTextColumn FieldName="WINDOW" Caption="Window">
                                                <PropertiesTextEdit MaxLength="30">
                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </PropertiesTextEdit>
                                            </dx:GridViewDataTextColumn>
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
    <asp:SqlDataSource ID="datasrcOfficeTrans" runat="server" ConnectionString='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient.ProviderName %>' ConflictDetection="CompareAllValues" DeleteCommand='DELETE FROM "TRANS_OFFICE" WHERE "ID" = :original_ID AND (("OFFICE_TRANS_NAME" = :original_OFFICE_TRANS_NAME) OR ("OFFICE_TRANS_NAME" IS NULL AND :original_OFFICE_TRANS_NAME IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))' InsertCommand='INSERT INTO "TRANS_OFFICE" ("OFFICE_TRANS_NAME", "DATE_CREATED", "UP_BY_USER_ID", "UP_BY_FULLNAME", "UP_DATE") VALUES (:OFFICE_TRANS_NAME, :DATE_CREATED, :UP_BY_USER_ID, :UP_BY_FULLNAME, :UP_DATE)' OldValuesParameterFormatString="original_{0}" SelectCommand='SELECT * FROM "TRANS_OFFICE"' UpdateCommand='UPDATE "TRANS_OFFICE" SET "OFFICE_TRANS_NAME" = :OFFICE_TRANS_NAME, "DATE_CREATED" = :DATE_CREATED, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "ID" = :original_ID AND (("OFFICE_TRANS_NAME" = :original_OFFICE_TRANS_NAME) OR ("OFFICE_TRANS_NAME" IS NULL AND :original_OFFICE_TRANS_NAME IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_OFFICE_TRANS_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_OFFICE_TRANS_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="OFFICE_TRANS_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="OFFICE_TRANS_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_OFFICE_TRANS_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_OFFICE_TRANS_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="datasrcWindows" runat="server" ConnectionString='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_QMS_OracleDataAccessClient.ProviderName %>' ConflictDetection="CompareAllValues" DeleteCommand='DELETE FROM "WINDOW" WHERE "ID" = :original_ID AND (("TRANS_OFFICE_ID" = :original_TRANS_OFFICE_ID) OR ("TRANS_OFFICE_ID" IS NULL AND :original_TRANS_OFFICE_ID IS NULL)) AND (("WINDOW" = :original_WINDOW) OR ("WINDOW" IS NULL AND :original_WINDOW IS NULL)) AND (("PHASE" = :original_PHASE) OR ("PHASE" IS NULL AND :original_PHASE IS NULL))' InsertCommand='INSERT INTO "WINDOW" ("TRANS_OFFICE_ID", "WINDOW", "PHASE") VALUES (:TRANS_OFFICE_ID, :WINDOW, :PHASE)' OldValuesParameterFormatString="original_{0}" SelectCommand='SELECT * FROM "WINDOW"' UpdateCommand='UPDATE "WINDOW" SET "TRANS_OFFICE_ID" = :TRANS_OFFICE_ID, "WINDOW" = :WINDOW, "PHASE" = :PHASE WHERE "ID" = :original_ID AND (("TRANS_OFFICE_ID" = :original_TRANS_OFFICE_ID) OR ("TRANS_OFFICE_ID" IS NULL AND :original_TRANS_OFFICE_ID IS NULL)) AND (("WINDOW" = :original_WINDOW) OR ("WINDOW" IS NULL AND :original_WINDOW IS NULL)) AND (("PHASE" = :original_PHASE) OR ("PHASE" IS NULL AND :original_PHASE IS NULL))'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TRANS_OFFICE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_WINDOW" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_PHASE" Type="String"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="TRANS_OFFICE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="WINDOW" Type="String"></asp:Parameter>
            <asp:Parameter Name="PHASE" Type="String"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="TRANS_OFFICE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="WINDOW" Type="String"></asp:Parameter>
            <asp:Parameter Name="PHASE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_TRANS_OFFICE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_WINDOW" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_PHASE" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>




     <asp:SqlDataSource ID="getWindowname" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT ID, CLUSTER_NAME FROM DIVISION_CLUSTER"></asp:SqlDataSource>




</asp:Content>
