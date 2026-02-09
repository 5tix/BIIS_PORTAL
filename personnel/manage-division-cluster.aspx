<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-division-cluster.aspx.cs" Inherits="BIIS_PORTAL.personnel.manage_division_cluster" %>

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
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row container">
        <div class="row">
            <div class="col s12">
                <dx:ASPxGridView ID="gridviewDivCluster" runat="server" Width="100%" AutoGenerateColumns="False" OnRowInserting="gridviewDivCluster_RowInserting" OnRowUpdating="gridviewDivCluster_RowUpdating" OnRowDeleting="gridviewDivCluster_RowDeleting" OnCustomColumnDisplayText="gridviewDivCluster_CustomColumnDisplayText" DataSourceID="SqlDataSource1" KeyFieldName="ID" OnCellEditorInitialize="gridviewDivCluster_CellEditorInitialize" OnToolbarItemClick="gridviewDivCluster_ToolbarItemClick">
                    <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" />
                    <Images>
                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                    </Images>
                    <EditFormLayoutProperties>
                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                        <SettingsItemCaptions VerticalAlign="Middle" />
                    </EditFormLayoutProperties>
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
                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20">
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
                                <dx:GridViewToolbarItem Command="FullExpand" BeginGroup="true" DisplayMode="Image" />
                                <dx:GridViewToolbarItem Command="FullCollapse" DisplayMode="Image" />
                                <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true" ToolTip="Save List">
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
                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataComboBoxColumn FieldName="CLUSTER_PARENT" GroupIndex="0" Caption="Cluster Parent">
                            <PropertiesComboBox DataSourceID="SqlDataSourceClusterParent" ValueField="ID" TextField="CLUSTER_NAME" TextFormatString="{0} ({1})">
                                <Columns>
                                    <dx:ListBoxColumn FieldName="CLUSTER_NAME" Caption="Cluster Name" />
                                    <dx:ListBoxColumn FieldName="CLUSTER_ABBR" Caption="Short Name" />
                                </Columns>
                                <ClientSideEvents Init="function(s,e) { s.InsertItem(0, ['ROOT','NO PARENT'], null); if(s.GetValue() == null) { s.SetSelectedIndex(0); } }" />
                            </PropertiesComboBox>
                        </dx:GridViewDataComboBoxColumn>
                        <dx:GridViewDataTextColumn FieldName="CLUSTER_NAME" Caption="Cluster Name">
                            <PropertiesTextEdit>
                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text">
                                    <RequiredField IsRequired="true" ErrorText="&#xf06a;" />
                                </ValidationSettings>
                            </PropertiesTextEdit>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="CLUSTER_ABBR" Caption="Short Name">
                            <PropertiesTextEdit>
                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text">
                                    <RequiredField IsRequired="true" ErrorText="&#xf06a;" />
                                </ValidationSettings>
                            </PropertiesTextEdit>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="CLUSTER_TYPE" Caption="Type">
                            <PropertiesTextEdit>
                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text">
                                    <RequiredField IsRequired="true" ErrorText="&#xf06a;" />
                                </ValidationSettings>
                            </PropertiesTextEdit>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Created On" Width="200px">
                            <PropertiesDateEdit DisplayFormatString="dd MMM yyyy / hh:mm tt"></PropertiesDateEdit>
                            <EditFormSettings Visible="False" />
                        </dx:GridViewDataDateColumn>
                        <dx:GridViewCommandColumn Caption=" " ShowUpdateButton="true" ShowEditButton="true" ShowDeleteButton="true" Width="75px"></dx:GridViewCommandColumn>
                    </Columns>
                </dx:ASPxGridView>
            </div>
        </div>
    </div>

    <dx:ASPxGridViewExporter ID="xportr" ExportEmptyDetailGrid="false" Landscape="true" ExportSelectedRowsOnly="false" runat="server"></dx:ASPxGridViewExporter>

    <asp:SqlDataSource ID="SqlDataSourceClusterParent" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "ID", "CLUSTER_NAME", "CLUSTER_ABBR" FROM "DIVISION_CLUSTER" ORDER BY "CLUSTER_NAME"'></asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "DIVISION_CLUSTER" WHERE "ID" = :original_ID AND (("CLUSTER_PARENT" = :original_CLUSTER_PARENT) OR ("CLUSTER_PARENT" IS NULL AND :original_CLUSTER_PARENT IS NULL)) AND (("CLUSTER_NAME" = :original_CLUSTER_NAME) OR ("CLUSTER_NAME" IS NULL AND :original_CLUSTER_NAME IS NULL)) AND (("CLUSTER_ABBR" = :original_CLUSTER_ABBR) OR ("CLUSTER_ABBR" IS NULL AND :original_CLUSTER_ABBR IS NULL)) AND (("CLUSTER_TYPE" = :original_CLUSTER_TYPE) OR ("CLUSTER_TYPE" IS NULL AND :original_CLUSTER_TYPE IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "DIVISION_CLUSTER" ("CLUSTER_PARENT", "CLUSTER_NAME", "CLUSTER_ABBR", "CLUSTER_TYPE", "UP_BY_USER_ID", "UP_BY_FULLNAME") VALUES (:CLUSTER_PARENT, :CLUSTER_NAME, :CLUSTER_ABBR, :CLUSTER_TYPE, :UP_BY_USER_ID, :UP_BY_FULLNAME)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "DIVISION_CLUSTER" ORDER BY "CLUSTER_NAME"' UpdateCommand='UPDATE "DIVISION_CLUSTER" SET "CLUSTER_PARENT" = :CLUSTER_PARENT, "CLUSTER_NAME" = :CLUSTER_NAME, "CLUSTER_ABBR" = :CLUSTER_ABBR, "CLUSTER_TYPE" = :CLUSTER_TYPE, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE  WHERE "ID" = :original_ID AND (("CLUSTER_PARENT" = :original_CLUSTER_PARENT) OR ("CLUSTER_PARENT" IS NULL AND :original_CLUSTER_PARENT IS NULL)) AND (("CLUSTER_NAME" = :original_CLUSTER_NAME) OR ("CLUSTER_NAME" IS NULL AND :original_CLUSTER_NAME IS NULL)) AND (("CLUSTER_ABBR" = :original_CLUSTER_ABBR) OR ("CLUSTER_ABBR" IS NULL AND :original_CLUSTER_ABBR IS NULL)) AND (("CLUSTER_TYPE" = :original_CLUSTER_TYPE) OR ("CLUSTER_TYPE" IS NULL AND :original_CLUSTER_TYPE IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CLUSTER_PARENT" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CLUSTER_PARENT" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CLUSTER_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CLUSTER_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CLUSTER_ABBR" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CLUSTER_ABBR" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CLUSTER_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CLUSTER_TYPE" Type="String"></asp:Parameter>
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
            <asp:Parameter Name="CLUSTER_PARENT" Type="String"></asp:Parameter>
            <asp:Parameter Name="CLUSTER_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="CLUSTER_ABBR" Type="String"></asp:Parameter>
            <asp:Parameter Name="CLUSTER_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="CLUSTER_PARENT" Type="String"></asp:Parameter>
            <asp:Parameter Name="CLUSTER_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="CLUSTER_ABBR" Type="String"></asp:Parameter>
            <asp:Parameter Name="CLUSTER_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CLUSTER_PARENT" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CLUSTER_PARENT" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CLUSTER_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CLUSTER_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CLUSTER_ABBR" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CLUSTER_ABBR" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CLUSTER_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CLUSTER_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_UP_DATE" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

</asp:Content>

