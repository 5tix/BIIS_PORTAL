<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-vacancies.aspx.cs" Inherits="BIIS_PORTAL.oja.manage_vacancies" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">        
        function OnToolbarItemClick(s, e) {
            if (IsExportToolbarCommand(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }
        }
        function IsExportToolbarCommand(command) {
            return command == "ExportToPDF" || command == "ExportToXLSX" || command == "ExportToXLS";
        }
        function refreshGrdvws() {
            if (typeof gridviewJobGroupItems !== "undefined" && ASPxClientUtils.IsExists(gridviewJobGroupItems)) {
                if (!gridviewJobGroupItems.InCallback()) {
                    cmbxGroup.PerformCallback();
                    gridviewJobGroupItems.Refresh();
                    gridviewJobGroupItems.SetVisible(false);
                }
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row container">
        <div class="col s12 m12 l12">
            <dx:ASPxPageControl ID="pgctrlManageVacancies" runat="server" Width="100%">
                <ClientSideEvents TabClick="function(s,e) { refreshGrdvws(); } " />
                <TabStyle HorizontalAlign="Right"></TabStyle>
                <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                <SettingsLoadingPanel ImagePosition="Top" />
                <LoadingPanelStyle BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanelStyle>
                <TabPages>
                    <dx:TabPage Text="&#xf298; Group">
                        <ContentCollection>
                            <dx:ContentControl>
                                <div class="row">
                                    <div class="col s12">
                                        <dx:ASPxLabel runat="server" ID="lblMsg" Text="" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                        <dx:ASPxGridView ID="gridviewJobGroup" ClientInstanceName="gridviewJobGroup" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcJobGroups" KeyFieldName="GROUP_ID" OnRowDeleting="gridviewJobGroup_RowDeleting" OnRowInserting="gridviewJobGroup_RowInserting" OnRowUpdating="gridviewJobGroup_RowUpdating" OnCustomButtonInitialize="gridviewJobGroup_CustomButtonInitialize" OnCustomButtonCallback="gridviewJobGroup_CustomButtonCallback">
                                            <FormatConditions>
                                                <dx:GridViewFormatConditionHighlight FieldName="STATUS" ApplyToRow="true" Expression="[STATUS] = 'ACTIVE'" Format="BoldText" />
                                                <dx:GridViewFormatConditionHighlight FieldName="STATUS" Expression="[STATUS] = 'ACTIVE'" Format="GreenFillWithDarkGreenText" />
                                            </FormatConditions>
                                            <Images>
                                                <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                            </Images>
                                            <SettingsLoadingPanel ImagePosition="Top" />
                                            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" AllowSelectByRowClick="true" />
                                            <SettingsCommandButton>
                                                <CancelButton Text=" Cancel">
                                                    <Styles>
                                                        <Style CssClass="fa fa-times orange-text pull-right" DisabledStyle-ForeColor="#BBBBBB"></Style>
                                                    </Styles>
                                                </CancelButton>
                                                <EditButton Text="&#xf103;">
                                                    <Styles>
                                                        <Style Font-Size="20px" Font-Names="FontAwesome"></Style>
                                                    </Styles>
                                                </EditButton>
                                                <UpdateButton Text=" Save Changes">
                                                    <Styles>
                                                        <Style CssClass="fa fa-save pull-right"></Style>
                                                    </Styles>
                                                </UpdateButton>
                                            </SettingsCommandButton>
                                            <SettingsEditing Mode="Batch">
                                                <BatchEditSettings EditMode="Cell" StartEditAction="Click" />
                                            </SettingsEditing>
                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowAllRecords">
                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                            </SettingsPager>
                                            <SettingsPopup>
                                                <HeaderFilter Height="350" Width="250" />
                                            </SettingsPopup>
                                            <SettingsSearchPanel Visible="true" CustomEditorID="txtSearchGroup" />
                                            <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." ConfirmDelete="Confirm update?" />
                                            <Styles>
                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            </Styles>
                                            <Toolbars>
                                                <dx:GridViewToolbar   Visible="true">
                                                    <Items>
                                                        <dx:GridViewToolbarItem>
                                                            <Template>
                                                                <dx:ASPxButtonEdit ID="txtSearchGroup" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                            </Template>
                                                        </dx:GridViewToolbarItem>
                                                        <dx:GridViewToolbarItem Command="New" Text="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                        <dx:GridViewToolbarItem Command="Delete" DisplayMode="Image" />
                                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                    </Items>
                                                </dx:GridViewToolbar>
                                            </Toolbars>
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="GROUP_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="GROUP_NAME" Caption="Group Name">
                                                    <PropertiesTextEdit>
                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                        </ValidationSettings>
                                                    </PropertiesTextEdit>
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataDateColumn FieldName="DATE_START" Caption="Date Start">
                                                    <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" NullText="DD/MM/YYYY">
                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                        </ValidationSettings>
                                                    </PropertiesDateEdit>
                                                </dx:GridViewDataDateColumn>
                                                <dx:GridViewDataDateColumn FieldName="DATE_END" Caption="Date End">
                                                    <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" NullText="DD/MM/YYYY">
                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                        </ValidationSettings>
                                                    </PropertiesDateEdit>
                                                </dx:GridViewDataDateColumn>
                                                <dx:GridViewDataComboBoxColumn FieldName="STATUS" Caption="Status" SortIndex="0" SortOrder="Ascending">
                                                    <PropertiesComboBox>
                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                        </ValidationSettings>
                                                        <Items>
                                                            <dx:ListEditItem Text="ACTIVE" Value="ACTIVE" />
                                                            <dx:ListEditItem Text="INACTIVE" Value="INACTIVE" Selected="true" />
                                                        </Items>
                                                    </PropertiesComboBox>
                                                </dx:GridViewDataComboBoxColumn>
                                                <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                                <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                                            </Columns>
                                        </dx:ASPxGridView>
                                        <asp:SqlDataSource ID="datasrcJobGroups" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_OJAS_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "OJA_GROUP" WHERE "GROUP_ID" = :original_GROUP_ID AND (("GROUP_NAME" = :original_GROUP_NAME) OR ("GROUP_NAME" IS NULL AND :original_GROUP_NAME IS NULL)) AND (("STATUS" = :original_STATUS) OR ("STATUS" IS NULL AND :original_STATUS IS NULL)) AND (("DATE_START" = :original_DATE_START) OR ("DATE_START" IS NULL AND :original_DATE_START IS NULL)) AND (("DATE_END" = :original_DATE_END) OR ("DATE_END" IS NULL AND :original_DATE_END IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "OJA_GROUP" ("GROUP_NAME", "STATUS", "DATE_START", "DATE_END", "UP_BY_USER_ID", "UP_BY_FULLNAME") VALUES (:GROUP_NAME, :STATUS, :DATE_START, :DATE_END, :UP_BY_USER_ID, :UP_BY_FULLNAME)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_OJAS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "OJA_GROUP" ORDER BY "GROUP_NAME"' UpdateCommand='UPDATE "OJA_GROUP" SET "GROUP_NAME" = :GROUP_NAME, "STATUS" = :STATUS, "DATE_START" = :DATE_START, "DATE_END" = :DATE_END, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "GROUP_ID" = :original_GROUP_ID AND (("GROUP_NAME" = :original_GROUP_NAME) OR ("GROUP_NAME" IS NULL AND :original_GROUP_NAME IS NULL)) AND (("STATUS" = :original_STATUS) OR ("STATUS" IS NULL AND :original_STATUS IS NULL)) AND (("DATE_START" = :original_DATE_START) OR ("DATE_START" IS NULL AND :original_DATE_START IS NULL)) AND (("DATE_END" = :original_DATE_END) OR ("DATE_END" IS NULL AND :original_DATE_END IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
                                            <DeleteParameters>
                                                <asp:Parameter Name="original_GROUP_ID" Type="String"></asp:Parameter>
                                                <asp:Parameter Name="original_GROUP_NAME" Type="String"></asp:Parameter>
                                                <asp:Parameter Name="original_GROUP_NAME" Type="String"></asp:Parameter>
                                                <asp:Parameter Name="original_STATUS" Type="String"></asp:Parameter>
                                                <asp:Parameter Name="original_STATUS" Type="String"></asp:Parameter>
                                                <asp:Parameter Name="original_DATE_START" Type="DateTime"></asp:Parameter>
                                                <asp:Parameter Name="original_DATE_START" Type="DateTime"></asp:Parameter>
                                                <asp:Parameter Name="original_DATE_END" Type="DateTime"></asp:Parameter>
                                                <asp:Parameter Name="original_DATE_END" Type="DateTime"></asp:Parameter>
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
                                                <asp:Parameter Name="STATUS" Type="String"></asp:Parameter>
                                                <asp:Parameter Name="DATE_START" Type="DateTime"></asp:Parameter>
                                                <asp:Parameter Name="DATE_END" Type="DateTime"></asp:Parameter>
                                                <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
                                                <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                            </InsertParameters>
                                            <UpdateParameters>
                                                <asp:Parameter Name="GROUP_NAME" Type="String"></asp:Parameter>
                                                <asp:Parameter Name="STATUS" Type="String"></asp:Parameter>
                                                <asp:Parameter Name="DATE_START" Type="DateTime"></asp:Parameter>
                                                <asp:Parameter Name="DATE_END" Type="DateTime"></asp:Parameter>
                                                <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
                                                <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                                <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
                                                <asp:Parameter Name="original_GROUP_ID" Type="String"></asp:Parameter>
                                                <asp:Parameter Name="original_GROUP_NAME" Type="String"></asp:Parameter>
                                                <asp:Parameter Name="original_GROUP_NAME" Type="String"></asp:Parameter>
                                                <asp:Parameter Name="original_STATUS" Type="String"></asp:Parameter>
                                                <asp:Parameter Name="original_STATUS" Type="String"></asp:Parameter>
                                                <asp:Parameter Name="original_DATE_START" Type="DateTime"></asp:Parameter>
                                                <asp:Parameter Name="original_DATE_START" Type="DateTime"></asp:Parameter>
                                                <asp:Parameter Name="original_DATE_END" Type="DateTime"></asp:Parameter>
                                                <asp:Parameter Name="original_DATE_END" Type="DateTime"></asp:Parameter>
                                                <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
                                                <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
                                                <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                                <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                                <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
                                                <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
                                            </UpdateParameters>
                                        </asp:SqlDataSource>
                                    </div>
                                </div>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Text="&#xf0ca; Group Items">
                        <ContentCollection>
                            <dx:ContentControl>
                                <div class="row">
                                    <div class="col s12">
                                        <div class="row">
                                            <div class="col l3 m6 s12">
                                                <dx:ASPxComboBox runat="server" ID="cboGroupId" ClientInstanceName="cmbxGroup" Caption="Group" DataSourceID="SqlDataSourceJobGroup" Width="100%" ValueField="GROUP_ID" TextField="GROUP_NAME" NullText="Select group" NullTextDisplayMode="UnfocusedAndFocused" EnableCallbackMode="true" CallbackPageSize="100" OnCallback="cboGroupId_Callback">
                                                    <CaptionSettings VerticalAlign="Middle" />
                                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                    <ClientSideEvents SelectedIndexChanged="function(s,e){ gridviewJobGroupItems.Refresh(); gridviewJobGroupItems.SetVisible(true); }" />
                                                </dx:ASPxComboBox>
                                            </div>
                                        </div>
                                        <div class="row">
                                            <div class="col l12">
                                                <dx:ASPxGridView ID="gridviewJobGroupItems" ClientInstanceName="gridviewJobGroupItems" runat="server" Width="100%" AutoGenerateColumns="False" OnRowDeleting="gridviewJobGroupItems_RowDeleting" OnRowInserting="gridviewJobGroupItems_RowInserting" OnRowUpdating="gridviewJobGroupItems_RowUpdating" DataSourceID="SqlDataSourceJobGroupItems" KeyFieldName="ID" OnCommandButtonInitialize="gridviewJobGroupItems_CommandButtonInitialize" OnToolbarItemClick="gridviewJobGroupItems_ToolbarItemClick">
                                                    <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" Init="function(s,e) { gridviewJobGroupItems.SetVisible(false); }" />
                                                    <Images>
                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                    </Images>
                                                    <EditFormLayoutProperties>
                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                        <SettingsItemCaptions VerticalAlign="Middle" />
                                                    </EditFormLayoutProperties>
                                                    <Images>
                                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                    </Images>
                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" AllowSelectByRowClick="true" />
                                                    <SettingsCommandButton>
                                                        <CancelButton Text=" Cancel">
                                                            <Styles>
                                                                <Style CssClass="fa fa-times orange-text pull-right" DisabledStyle-ForeColor="#BBBBBB"></Style>
                                                            </Styles>
                                                        </CancelButton>
                                                        <EditButton Text="&#xf103;">
                                                            <Styles>
                                                                <Style Font-Size="20px" Font-Names="FontAwesome"></Style>
                                                            </Styles>
                                                        </EditButton>
                                                        <UpdateButton Text=" Save Changes">
                                                            <Styles>
                                                                <Style CssClass="fa fa-save pull-right"></Style>
                                                            </Styles>
                                                        </UpdateButton>
                                                    </SettingsCommandButton>
                                                    <SettingsEditing EditFormColumnCount="2"></SettingsEditing>
                                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowAllRecords">
                                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                    </SettingsPager>
                                                    <SettingsPopup>
                                                        <HeaderFilter Height="350" Width="250" />
                                                    </SettingsPopup>
                                                    <SettingsSearchPanel Visible="true" CustomEditorID="txtSearchGroupItems" />
                                                    <Styles>
                                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                    </Styles>
                                                    <Toolbars>
                                                        <dx:GridViewToolbar   Visible="true">
                                                            <Items>
                                                                <dx:GridViewToolbarItem>
                                                                    <Template>
                                                                        <dx:ASPxButtonEdit ID="txtSearchGroupItems" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                                    </Template>
                                                                </dx:GridViewToolbarItem>
                                                                <dx:GridViewToolbarItem Name="AddNewItem" Command="New" Text="Add" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                <dx:GridViewToolbarItem Command="Edit" BeginGroup="true" DisplayMode="Image" />
                                                                <dx:GridViewToolbarItem Command="Delete" DisplayMode="Image" />
                                                                <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                                                    <Items>
                                                                        <dx:GridViewToolbarItem Name="ExportToPDF" Text="&#xf1c1; PDF" DisplayMode="Text" />
                                                                        <dx:GridViewToolbarItem Name="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                                                        <dx:GridViewToolbarItem Name="ExportToXLS" Text="&#xf1c3; XLS" />
                                                                    </Items>
                                                                </dx:GridViewToolbarItem>
                                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                            </Items>
                                                        </dx:GridViewToolbar>
                                                    </Toolbars>
                                                    <Columns>
                                                        <dx:GridViewCommandColumn ShowSelectCheckbox="true" SelectAllCheckboxMode="AllPages" Width="2%"></dx:GridViewCommandColumn>
                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="GROUP_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataComboBoxColumn FieldName="JOB_ID" Caption="Plantilla/Position">
                                                            <PropertiesComboBox NullDisplayText="--" NullText="Select Plantilla/Position" NullTextDisplayMode="UnfocusedAndFocused" DataSourceID="SqlDataSourcePlantilla" ValueField="ID" TextField="PLANTILLA" CallbackPageSize="100" EnableCallbackMode="true">
                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                                </ValidationSettings>
                                                            </PropertiesComboBox>
                                                        </dx:GridViewDataComboBoxColumn>
                                                        <dx:GridViewDataSpinEditColumn FieldName="VACANT_SLOT" Caption="No. of Vacant Slots" Width="2%">
                                                            <PropertiesSpinEdit NullDisplayText="--" AllowMouseWheel="false" MinValue="1" MaxValue="9999"></PropertiesSpinEdit>
                                                        </dx:GridViewDataSpinEditColumn>
                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                                                    </Columns>
                                                </dx:ASPxGridView>
                                                <asp:SqlDataSource ID="SqlDataSourceJobGroup" runat="server" ConnectionString='<%$ ConnectionStrings:BI_OJAS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_OJAS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "GROUP_ID", "GROUP_NAME" FROM "OJA_GROUP" ORDER BY "GROUP_NAME"'></asp:SqlDataSource>

                                                <asp:SqlDataSource ID="SqlDataSourcePlantilla" runat="server" ConnectionString='<%$ ConnectionStrings:BI_OJAS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_OJAS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "ID", "PLANTILLA" FROM "OJA_PLANTILLA" ORDER BY "PLANTILLA"'></asp:SqlDataSource>

                                                <asp:SqlDataSource ID="SqlDataSourceJobGroupItems" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_OJAS_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "OJA_GROUP_JOB_LIST" WHERE "ID" = :original_ID AND (("GROUP_ID" = :original_GROUP_ID) OR ("GROUP_ID" IS NULL AND :original_GROUP_ID IS NULL)) AND (("JOB_ID" = :original_JOB_ID) OR ("JOB_ID" IS NULL AND :original_JOB_ID IS NULL)) AND (("VACANT_SLOT" = :original_VACANT_SLOT) OR ("VACANT_SLOT" IS NULL AND :original_VACANT_SLOT IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "OJA_GROUP_JOB_LIST" ("GROUP_ID", "JOB_ID", "VACANT_SLOT", "UP_BY_USER_ID", "UP_BY_FULLNAME") VALUES (:GROUP_ID, :JOB_ID, :VACANT_SLOT, :UP_BY_USER_ID, :UP_BY_FULLNAME)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_OJAS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "OJA_GROUP_JOB_LIST" WHERE ("GROUP_ID" = :GROUP_ID) ORDER BY "GROUP_ID"' UpdateCommand='UPDATE "OJA_GROUP_JOB_LIST" SET "GROUP_ID" = :GROUP_ID, "JOB_ID" = :JOB_ID, "VACANT_SLOT" = :VACANT_SLOT, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "ID" = :original_ID AND (("GROUP_ID" = :original_GROUP_ID) OR ("GROUP_ID" IS NULL AND :original_GROUP_ID IS NULL)) AND (("JOB_ID" = :original_JOB_ID) OR ("JOB_ID" IS NULL AND :original_JOB_ID IS NULL)) AND (("VACANT_SLOT" = :original_VACANT_SLOT) OR ("VACANT_SLOT" IS NULL AND :original_VACANT_SLOT IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
                                                    <DeleteParameters>
                                                        <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
                                                        <asp:Parameter Name="original_GROUP_ID" Type="String"></asp:Parameter>
                                                        <asp:Parameter Name="original_GROUP_ID" Type="String"></asp:Parameter>
                                                        <asp:Parameter Name="original_JOB_ID" Type="String"></asp:Parameter>
                                                        <asp:Parameter Name="original_JOB_ID" Type="String"></asp:Parameter>
                                                        <asp:Parameter Name="original_VACANT_SLOT" Type="Decimal"></asp:Parameter>
                                                        <asp:Parameter Name="original_VACANT_SLOT" Type="Decimal"></asp:Parameter>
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
                                                        <asp:ControlParameter ControlID="cboGroupId" Name="GROUP_ID" Type="String" PropertyName="Value" />
                                                        <asp:Parameter Name="JOB_ID" Type="String"></asp:Parameter>
                                                        <asp:Parameter Name="VACANT_SLOT" Type="Decimal"></asp:Parameter>
                                                        <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
                                                        <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                                    </InsertParameters>
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="cboGroupId" PropertyName="Value" Name="GROUP_ID" Type="String"></asp:ControlParameter>
                                                    </SelectParameters>
                                                    <UpdateParameters>
                                                        <asp:Parameter Name="GROUP_ID" Type="String"></asp:Parameter>
                                                        <asp:Parameter Name="JOB_ID" Type="String"></asp:Parameter>
                                                        <asp:Parameter Name="VACANT_SLOT" Type="Decimal"></asp:Parameter>
                                                        <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
                                                        <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                                        <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
                                                        <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
                                                        <asp:Parameter Name="original_GROUP_ID" Type="String"></asp:Parameter>
                                                        <asp:Parameter Name="original_GROUP_ID" Type="String"></asp:Parameter>
                                                        <asp:Parameter Name="original_JOB_ID" Type="String"></asp:Parameter>
                                                        <asp:Parameter Name="original_JOB_ID" Type="String"></asp:Parameter>
                                                        <asp:Parameter Name="original_VACANT_SLOT" Type="Decimal"></asp:Parameter>
                                                        <asp:Parameter Name="original_VACANT_SLOT" Type="Decimal"></asp:Parameter>
                                                        <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
                                                        <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
                                                        <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                                        <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                                        <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
                                                        <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
                                                    </UpdateParameters>
                                                </asp:SqlDataSource>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Text="&#xf181; Positions">
                        <ContentCollection>
                            <dx:ContentControl>
                                <dx:ASPxGridView ID="gridviewPlantilla" ClientInstanceName="gridviewPlantilla" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcJobItems" KeyFieldName="ID" OnRowDeleting="gridviewPlantilla_RowDeleting" OnRowInserting="gridviewPlantilla_RowInserting" OnRowUpdating="gridviewPlantilla_RowUpdating" OnToolbarItemClick="gridviewPlantilla_ToolbarItemClick">
                                    <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" />
                                    <Images>
                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                    </Images>                                    
                                    <SettingsLoadingPanel ImagePosition="Top" />
                                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                    <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" />
                                    <SettingsCommandButton>
                                        <CancelButton Text=" Cancel">
                                            <Styles>
                                                <Style CssClass="fa fa-times orange-text pull-right" DisabledStyle-ForeColor="#BBBBBB"></Style>
                                            </Styles>
                                        </CancelButton>
                                        <EditButton Text="&#xf103;">
                                            <Styles>
                                                <Style Font-Size="20px" Font-Names="FontAwesome"></Style>
                                            </Styles>
                                        </EditButton>
                                        <UpdateButton Text=" Save Changes">
                                            <Styles>
                                                <Style CssClass="fa fa-save pull-right"></Style>
                                            </Styles>
                                        </UpdateButton>
                                    </SettingsCommandButton>                                    
                                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <SettingsEditing Mode="Batch"></SettingsEditing>
                                    <SettingsPopup>
                                        <HeaderFilter Height="350" Width="250" />
                                    </SettingsPopup>
                                    <SettingsSearchPanel CustomEditorID="txtSearch" />
                                    <SettingsText SearchPanelEditorNullText="&#xf002; Search..." />
                                    <Styles>
                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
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
                                                <dx:GridViewToolbarItem Command="Delete" DisplayMode="Image" />
                                                <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                                    <Items>
                                                        <dx:GridViewToolbarItem Name="ExportToPDF" Text="&#xf1c1; PDF" DisplayMode="Text" />
                                                        <dx:GridViewToolbarItem Name="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                                        <dx:GridViewToolbarItem Name="ExportToXLS" Text="&#xf1c3; XLS" />
                                                    </Items>
                                                </dx:GridViewToolbarItem>
                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                            </Items>
                                        </dx:GridViewToolbar>
                                    </Toolbars>
                                    <Columns>
                                        <dx:GridViewCommandColumn SelectAllCheckboxMode="AllPages" ShowSelectCheckbox="true"></dx:GridViewCommandColumn>
                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="PLANTILLA" Caption="Plantilla">
                                            <PropertiesTextEdit>
                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                </ValidationSettings>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="EDUCATIONAL" Caption="Educational Attainment">
                                            <Settings AllowHeaderFilter="True" />
                                            <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                            <PropertiesTextEdit>
                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                </ValidationSettings>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="EXPERIENCE" Caption="Work Experience">
                                            <Settings AllowHeaderFilter="True" />
                                            <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                            <PropertiesTextEdit>
                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                </ValidationSettings>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TRAINING" Caption="Learning & Development">
                                            <Settings AllowHeaderFilter="True" />
                                            <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                            <PropertiesTextEdit>
                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                </ValidationSettings>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="ELIGIBILITY" Caption="Eligibility">
                                            <Settings AllowHeaderFilter="True" />
                                            <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                            <PropertiesTextEdit>
                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                </ValidationSettings>
                                            </PropertiesTextEdit>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataSpinEditColumn FieldName="S_GRADE" Caption="S. Grade">
                                            <Settings AllowHeaderFilter="False" />
                                            <PropertiesSpinEdit>
                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                </ValidationSettings>
                                            </PropertiesSpinEdit>
                                        </dx:GridViewDataSpinEditColumn>
                                        <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                                    </Columns>
                                </dx:ASPxGridView>
                                <asp:SqlDataSource ID="datasrcJobItems" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_OJAS_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "OJA_PLANTILLA" WHERE "ID" = :original_ID AND (("PLANTILLA" = :original_PLANTILLA) OR ("PLANTILLA" IS NULL AND :original_PLANTILLA IS NULL)) AND (("EDUCATIONAL" = :original_EDUCATIONAL) OR ("EDUCATIONAL" IS NULL AND :original_EDUCATIONAL IS NULL)) AND (("EXPERIENCE" = :original_EXPERIENCE) OR ("EXPERIENCE" IS NULL AND :original_EXPERIENCE IS NULL)) AND (("TRAINING" = :original_TRAINING) OR ("TRAINING" IS NULL AND :original_TRAINING IS NULL)) AND (("ELIGIBILITY" = :original_ELIGIBILITY) OR ("ELIGIBILITY" IS NULL AND :original_ELIGIBILITY IS NULL)) AND (("S_GRADE" = :original_S_GRADE) OR ("S_GRADE" IS NULL AND :original_S_GRADE IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "OJA_PLANTILLA" ("PLANTILLA", "EDUCATIONAL", "EXPERIENCE", "TRAINING", "ELIGIBILITY", "S_GRADE", "UP_BY_USER_ID", "UP_BY_FULLNAME") VALUES (:PLANTILLA, :EDUCATIONAL, :EXPERIENCE, :TRAINING, :ELIGIBILITY, :S_GRADE, :UP_BY_USER_ID, :UP_BY_FULLNAME)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_OJAS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "OJA_PLANTILLA" ORDER BY "PLANTILLA"' UpdateCommand='UPDATE "OJA_PLANTILLA" SET "PLANTILLA" = :PLANTILLA, "EDUCATIONAL" = :EDUCATIONAL, "EXPERIENCE" = :EXPERIENCE, "TRAINING" = :TRAINING, "ELIGIBILITY" = :ELIGIBILITY, "S_GRADE" = :S_GRADE, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "ID" = :original_ID AND (("PLANTILLA" = :original_PLANTILLA) OR ("PLANTILLA" IS NULL AND :original_PLANTILLA IS NULL)) AND (("EDUCATIONAL" = :original_EDUCATIONAL) OR ("EDUCATIONAL" IS NULL AND :original_EDUCATIONAL IS NULL)) AND (("EXPERIENCE" = :original_EXPERIENCE) OR ("EXPERIENCE" IS NULL AND :original_EXPERIENCE IS NULL)) AND (("TRAINING" = :original_TRAINING) OR ("TRAINING" IS NULL AND :original_TRAINING IS NULL)) AND (("ELIGIBILITY" = :original_ELIGIBILITY) OR ("ELIGIBILITY" IS NULL AND :original_ELIGIBILITY IS NULL)) AND (("S_GRADE" = :original_S_GRADE) OR ("S_GRADE" IS NULL AND :original_S_GRADE IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
                                    <DeleteParameters>
                                        <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_PLANTILLA" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_PLANTILLA" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_EDUCATIONAL" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_EDUCATIONAL" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_EXPERIENCE" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_EXPERIENCE" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_TRAINING" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_TRAINING" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_ELIGIBILITY" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_ELIGIBILITY" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_S_GRADE" Type="Decimal"></asp:Parameter>
                                        <asp:Parameter Name="original_S_GRADE" Type="Decimal"></asp:Parameter>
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
                                        <asp:Parameter Name="PLANTILLA" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="EDUCATIONAL" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="EXPERIENCE" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="TRAINING" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="ELIGIBILITY" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="S_GRADE" Type="Decimal"></asp:Parameter>
                                        <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                    </InsertParameters>
                                    <UpdateParameters>
                                        <asp:Parameter Name="PLANTILLA" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="EDUCATIONAL" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="EXPERIENCE" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="TRAINING" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="ELIGIBILITY" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="S_GRADE" Type="Decimal"></asp:Parameter>
                                        <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
                                        <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_PLANTILLA" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_PLANTILLA" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_EDUCATIONAL" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_EDUCATIONAL" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_EXPERIENCE" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_EXPERIENCE" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_TRAINING" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_TRAINING" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_ELIGIBILITY" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_ELIGIBILITY" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_S_GRADE" Type="Decimal"></asp:Parameter>
                                        <asp:Parameter Name="original_S_GRADE" Type="Decimal"></asp:Parameter>
                                        <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
                                        <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
                                    </UpdateParameters>
                                </asp:SqlDataSource>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                </TabPages>
            </dx:ASPxPageControl>
        </div>
    </div>    
    <dx:ASPxGridViewExporter ID="xportr" ExportEmptyDetailGrid="false" Landscape="true" ExportSelectedRowsOnly="true" runat="server" PaperKind="A4" TopMargin="5" RightMargin="5" BottomMargin="5" LeftMargin="5" MaxColumnWidth="150"></dx:ASPxGridViewExporter>
</asp:Content>
