<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="cancel-form.aspx.cs" Inherits="BIIS_PORTAL.downgrading.cancel_form" %>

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
    <div class="row">
        <div class="col s12">
            <dx:ASPxGridView ID="grdvwCancellation" ClientInstanceName="grdvwCancellation" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcCancellation" KeyFieldName="ID" OnRowUpdating="grdvwCancellation_RowUpdating" OnRowInserting="grdvwCancellation_RowInserting" OnToolbarItemClick="grdvwCancellation_ToolbarItemClick">
                <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" />
                <Images>
                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <EditFormLayoutProperties>
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                    <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                </EditFormLayoutProperties>
                <SettingsLoadingPanel ImagePosition="Top" />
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
                <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <SettingsSearchPanel CustomEditorID="txtSearch" />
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
                    <dx:GridViewCommandColumn SelectAllCheckboxMode="AllPages" ShowSelectCheckbox="true" VisibleIndex="0"></dx:GridViewCommandColumn>
                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="RECEIPT_DATE" Caption="Receipt Date">
                        <EditFormSettings VisibleIndex="1" />
                        <PropertiesDateEdit NullDisplayText="--" AllowMouseWheel="false" NullText="MM/DD/YYYY" NullTextDisplayMode="UnfocusedAndFocused">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="RECEIPT_NO" Caption="Receipt No.">
                        <EditFormSettings VisibleIndex="1" />
                        <PropertiesTextEdit NullDisplayText="--" MaxLength="25">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="ORDER_TYPE" Caption="Type">
                        <Settings AllowHeaderFilter="True" />
                        <EditFormSettings VisibleIndex="2" />
                        <PropertiesComboBox NullDisplayText="--" DataSourceID="datasrcOrderType" AllowMouseWheel="false" NullTextDisplayMode="UnfocusedAndFocused" ValueField="TYPE" TextField="TYPE">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataTextColumn FieldName="ORDER_NO" Caption="Order No.">
                        <EditFormSettings VisibleIndex="3" />
                        <PropertiesTextEdit NullDisplayText="--" MaxLength="20">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="F_NAME" Caption="First Name">
                        <EditFormSettings VisibleIndex="4" />
                        <PropertiesTextEdit NullDisplayText="--" MaxLength="50">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="M_NAME" Caption="Middle Name" AdaptivePriority="1">
                        <EditFormSettings VisibleIndex="5" />
                        <PropertiesTextEdit NullDisplayText="--" MaxLength="50"></PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="L_NAME" Caption="Last Name">
                        <EditFormSettings VisibleIndex="6" />
                        <PropertiesTextEdit NullDisplayText="--" MaxLength="50">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="SEX" Caption="Sex">
                        <EditFormSettings VisibleIndex="7" />
                        <PropertiesComboBox NullDisplayText="--" NullText="Select one" AllowMouseWheel="false" NullTextDisplayMode="UnfocusedAndFocused">
                            <Items>
                                <dx:ListEditItem Text="MALE" Value="MALE" />
                                <dx:ListEditItem Text="FEMALE" Value="FEMALE" />
                            </Items>
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="CITZ" Caption="Citizenship">
                        <EditFormSettings VisibleIndex="8" />
                        <PropertiesComboBox NullDisplayText="--" AllowMouseWheel="false" NullText="Select one" NullTextDisplayMode="UnfocusedAndFocused" DataSourceID="datasrcCountry" ValueField="EN_SHORT_NAME" TextField="EN_SHORT_NAME">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataDateColumn FieldName="B_DATE" Caption="Date of Birth">
                        <EditFormSettings VisibleIndex="9" />
                        <PropertiesDateEdit NullDisplayText="--" AllowMouseWheel="false" NullText="MM/DD/YYYY" NullTextDisplayMode="UnfocusedAndFocused">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="PETITIONER" Caption="Petitioner" AdaptivePriority="1">
                        <EditFormSettings VisibleIndex="10" />
                        <PropertiesTextEdit NullDisplayText="--" MaxLength="150">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="CURR_VISA_TYPE" Caption="Current Visa" AdaptivePriority="1">
                        <EditFormSettings VisibleIndex="11" />
                        <PropertiesTextEdit NullDisplayText="--" MaxLength="50">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="VISA_EXPIRY" Caption="Visa Expiration" AdaptivePriority="1">
                        <EditFormSettings VisibleIndex="12" />
                        <PropertiesDateEdit NullDisplayText="--" AllowMouseWheel="false" NullText="MM/DD/YYYY" NullTextDisplayMode="UnfocusedAndFocused"></PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataDateColumn FieldName="IMPLEM_DATE" Caption="Implem. Date" AdaptivePriority="1">
                        <EditFormSettings VisibleIndex="13" />
                        <PropertiesDateEdit NullDisplayText="--" AllowMouseWheel="false" NullText="MM/DD/YYYY" NullTextDisplayMode="UnfocusedAndFocused">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="DG_REASON" Caption="Downgrade Reason" AdaptivePriority="1">
                        <EditFormSettings VisibleIndex="14" />
                        <PropertiesTextEdit NullDisplayText="--" MaxLength="250">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="Remarks" AdaptivePriority="1">
                        <EditFormSettings VisibleIndex="15" />
                        <PropertiesTextEdit NullDisplayText="--" MaxLength="250"></PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="CREATED_BY" Caption="Encoded By" AdaptivePriority="1">
                        <EditFormSettings Visible="False" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date Created" VisibleIndex="0">
                        <Settings AllowHeaderFilter="True" />
                        <EditFormSettings Visible="False" />
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                </Columns>
            </dx:ASPxGridView>
        </div>
    </div>

    <dx:ASPxGridViewExporter ID="xportr" GridViewID="grdvwCancellation" ExportEmptyDetailGrid="false" Landscape="true" ExportSelectedRowsOnly="true" runat="server"></dx:ASPxGridViewExporter>

    <asp:SqlDataSource ID="datasrcOrderType" runat="server" ConnectionString='<%$ ConnectionStrings:BI_DG_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_DG_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "ORDER_TYPE_CANCEL"'></asp:SqlDataSource>

    <asp:SqlDataSource ID="datasrcCountry" runat="server" ConnectionString='<%$ ConnectionStrings:BI_DG_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_DG_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "COUNTRY"'></asp:SqlDataSource>

    <asp:SqlDataSource ID="datasrcCancellation" runat="server" ConnectionString='<%$ ConnectionStrings:BI_DG_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_DG_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "CANCEL_MAIN" ORDER BY "DATE_CREATED" DESC' ConflictDetection="CompareAllValues" DeleteCommand='DELETE FROM "CANCEL_MAIN" WHERE "ID" = :original_ID AND (("RECEIPT_NO" = :original_RECEIPT_NO) OR ("RECEIPT_NO" IS NULL AND :original_RECEIPT_NO IS NULL)) AND (("RECEIPT_DATE" = :original_RECEIPT_DATE) OR ("RECEIPT_DATE" IS NULL AND :original_RECEIPT_DATE IS NULL)) AND (("ORDER_TYPE" = :original_ORDER_TYPE) OR ("ORDER_TYPE" IS NULL AND :original_ORDER_TYPE IS NULL)) AND (("ORDER_NO" = :original_ORDER_NO) OR ("ORDER_NO" IS NULL AND :original_ORDER_NO IS NULL)) AND (("L_NAME" = :original_L_NAME) OR ("L_NAME" IS NULL AND :original_L_NAME IS NULL)) AND (("F_NAME" = :original_F_NAME) OR ("F_NAME" IS NULL AND :original_F_NAME IS NULL)) AND (("M_NAME" = :original_M_NAME) OR ("M_NAME" IS NULL AND :original_M_NAME IS NULL)) AND (("SEX" = :original_SEX) OR ("SEX" IS NULL AND :original_SEX IS NULL)) AND (("CITZ" = :original_CITZ) OR ("CITZ" IS NULL AND :original_CITZ IS NULL)) AND (("B_DATE" = :original_B_DATE) OR ("B_DATE" IS NULL AND :original_B_DATE IS NULL)) AND (("PETITIONER" = :original_PETITIONER) OR ("PETITIONER" IS NULL AND :original_PETITIONER IS NULL)) AND (("CURR_VISA_TYPE" = :original_CURR_VISA_TYPE) OR ("CURR_VISA_TYPE" IS NULL AND :original_CURR_VISA_TYPE IS NULL)) AND (("VISA_EXPIRY" = :original_VISA_EXPIRY) OR ("VISA_EXPIRY" IS NULL AND :original_VISA_EXPIRY IS NULL)) AND (("IMPLEM_DATE" = :original_IMPLEM_DATE) OR ("IMPLEM_DATE" IS NULL AND :original_IMPLEM_DATE IS NULL)) AND (("DG_REASON" = :original_DG_REASON) OR ("DG_REASON" IS NULL AND :original_DG_REASON IS NULL)) AND (("REMARKS" = :original_REMARKS) OR ("REMARKS" IS NULL AND :original_REMARKS IS NULL)) AND (("CREATED_BY" = :original_CREATED_BY) OR ("CREATED_BY" IS NULL AND :original_CREATED_BY IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))' InsertCommand='INSERT INTO "CANCEL_MAIN" ("RECEIPT_NO", "RECEIPT_DATE", "ORDER_TYPE", "ORDER_NO", "L_NAME", "F_NAME", "M_NAME", "SEX", "CITZ", "B_DATE", "PETITIONER", "CURR_VISA_TYPE", "VISA_EXPIRY", "IMPLEM_DATE", "DG_REASON", "REMARKS", "CREATED_BY", "DATE_CREATED", "UP_BY_USER_ID", "UP_BY_FULLNAME", "UP_DATE") VALUES (UPPER(:RECEIPT_NO), :RECEIPT_DATE, :ORDER_TYPE, UPPER(:ORDER_NO), UPPER(:L_NAME), UPPER(:F_NAME), UPPER(:M_NAME), :SEX, :CITZ, :B_DATE, UPPER(:PETITIONER), UPPER(:CURR_VISA_TYPE), :VISA_EXPIRY, :IMPLEM_DATE, UPPER(:DG_REASON), UPPER(:REMARKS), :CREATED_BY, :DATE_CREATED, :UP_BY_USER_ID, :UP_BY_FULLNAME, :UP_DATE)' OldValuesParameterFormatString="original_{0}" UpdateCommand='UPDATE "CANCEL_MAIN" SET "RECEIPT_NO" = UPPER(:RECEIPT_NO), "RECEIPT_DATE" = :RECEIPT_DATE, "ORDER_TYPE" = :ORDER_TYPE, "ORDER_NO" = UPPER(:ORDER_NO), "L_NAME" = UPPER(:L_NAME), "F_NAME" = UPPER(:F_NAME), "M_NAME" = UPPER(:M_NAME), "SEX" = :SEX, "CITZ" = :CITZ, "B_DATE" = :B_DATE, "PETITIONER" = UPPER(:PETITIONER), "CURR_VISA_TYPE" = UPPER(:CURR_VISA_TYPE), "VISA_EXPIRY" = :VISA_EXPIRY, "IMPLEM_DATE" = :IMPLEM_DATE, "DG_REASON" = UPPER(:DG_REASON), "REMARKS" = UPPER(:REMARKS), "CREATED_BY" = :CREATED_BY, "DATE_CREATED" = :DATE_CREATED, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "ID" = :original_ID AND (("RECEIPT_NO" = :original_RECEIPT_NO) OR ("RECEIPT_NO" IS NULL AND :original_RECEIPT_NO IS NULL)) AND (("RECEIPT_DATE" = :original_RECEIPT_DATE) OR ("RECEIPT_DATE" IS NULL AND :original_RECEIPT_DATE IS NULL)) AND (("ORDER_TYPE" = :original_ORDER_TYPE) OR ("ORDER_TYPE" IS NULL AND :original_ORDER_TYPE IS NULL)) AND (("ORDER_NO" = :original_ORDER_NO) OR ("ORDER_NO" IS NULL AND :original_ORDER_NO IS NULL)) AND (("L_NAME" = :original_L_NAME) OR ("L_NAME" IS NULL AND :original_L_NAME IS NULL)) AND (("F_NAME" = :original_F_NAME) OR ("F_NAME" IS NULL AND :original_F_NAME IS NULL)) AND (("M_NAME" = :original_M_NAME) OR ("M_NAME" IS NULL AND :original_M_NAME IS NULL)) AND (("SEX" = :original_SEX) OR ("SEX" IS NULL AND :original_SEX IS NULL)) AND (("CITZ" = :original_CITZ) OR ("CITZ" IS NULL AND :original_CITZ IS NULL)) AND (("B_DATE" = :original_B_DATE) OR ("B_DATE" IS NULL AND :original_B_DATE IS NULL)) AND (("PETITIONER" = :original_PETITIONER) OR ("PETITIONER" IS NULL AND :original_PETITIONER IS NULL)) AND (("CURR_VISA_TYPE" = :original_CURR_VISA_TYPE) OR ("CURR_VISA_TYPE" IS NULL AND :original_CURR_VISA_TYPE IS NULL)) AND (("VISA_EXPIRY" = :original_VISA_EXPIRY) OR ("VISA_EXPIRY" IS NULL AND :original_VISA_EXPIRY IS NULL)) AND (("IMPLEM_DATE" = :original_IMPLEM_DATE) OR ("IMPLEM_DATE" IS NULL AND :original_IMPLEM_DATE IS NULL)) AND (("DG_REASON" = :original_DG_REASON) OR ("DG_REASON" IS NULL AND :original_DG_REASON IS NULL)) AND (("REMARKS" = :original_REMARKS) OR ("REMARKS" IS NULL AND :original_REMARKS IS NULL)) AND (("CREATED_BY" = :original_CREATED_BY) OR ("CREATED_BY" IS NULL AND :original_CREATED_BY IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_RECEIPT_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_RECEIPT_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_RECEIPT_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_RECEIPT_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ORDER_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_ORDER_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_ORDER_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_ORDER_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_L_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_L_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_F_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_F_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_M_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_M_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SEX" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SEX" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CITZ" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CITZ" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_B_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_B_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_PETITIONER" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_PETITIONER" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CURR_VISA_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CURR_VISA_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_VISA_EXPIRY" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_VISA_EXPIRY" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_IMPLEM_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_IMPLEM_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DG_REASON" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DG_REASON" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_REMARKS" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_REMARKS" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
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
            <asp:Parameter Name="RECEIPT_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="RECEIPT_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="ORDER_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="ORDER_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="L_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="F_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="M_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="SEX" Type="String"></asp:Parameter>
            <asp:Parameter Name="CITZ" Type="String"></asp:Parameter>
            <asp:Parameter Name="B_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="PETITIONER" Type="String"></asp:Parameter>
            <asp:Parameter Name="CURR_VISA_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="VISA_EXPIRY" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="IMPLEM_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DG_REASON" Type="String"></asp:Parameter>
            <asp:Parameter Name="REMARKS" Type="String"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="RECEIPT_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="RECEIPT_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="ORDER_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="ORDER_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="L_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="F_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="M_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="SEX" Type="String"></asp:Parameter>
            <asp:Parameter Name="CITZ" Type="String"></asp:Parameter>
            <asp:Parameter Name="B_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="PETITIONER" Type="String"></asp:Parameter>
            <asp:Parameter Name="CURR_VISA_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="VISA_EXPIRY" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="IMPLEM_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DG_REASON" Type="String"></asp:Parameter>
            <asp:Parameter Name="REMARKS" Type="String"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_RECEIPT_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_RECEIPT_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_RECEIPT_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_RECEIPT_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_ORDER_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_ORDER_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_ORDER_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_ORDER_NO" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_L_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_L_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_F_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_F_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_M_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_M_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SEX" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_SEX" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CITZ" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CITZ" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_B_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_B_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_PETITIONER" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_PETITIONER" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CURR_VISA_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CURR_VISA_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_VISA_EXPIRY" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_VISA_EXPIRY" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_IMPLEM_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_IMPLEM_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="original_DG_REASON" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_DG_REASON" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_REMARKS" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_REMARKS" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="original_CREATED_BY" Type="String"></asp:Parameter>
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
</asp:Content>
