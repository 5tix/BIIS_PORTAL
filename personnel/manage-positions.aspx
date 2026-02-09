<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-positions.aspx.cs" Inherits="BIIS_PORTAL.personnel.manage_positions" %>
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
            <dx:ASPxGridView ID="gridviewPositions" ClientInstanceName="gridviewPositions" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcPositions" KeyFieldName="ID" OnRowDeleting="gridviewPositions_RowDeleting" OnRowInserting=
               "gridviewPositions_RowInserting" OnRowUpdating="gridviewPositions_RowUpdating" OnToolbarItemClick="gridviewPositions_ToolbarItemClick">
                <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" />
                <Images>
                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <EditFormLayoutProperties>
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="300" />
                    <SettingsItemCaptions VerticalAlign="Middle" />
                </EditFormLayoutProperties>
                <SettingsLoadingPanel ImagePosition="Top" />                
                <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AllowEllipsisInText="true" />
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
                    <EditButton Text="&#xf044;">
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
                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <SettingsPopup>
                    <HeaderFilter Height="350" Width="250" />
                </SettingsPopup>
                <SettingsSearchPanel CustomEditorID="txtSearch" />
                <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." ConfirmDelete="Confirm update?" />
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
                    <dx:GridViewCommandColumn SelectAllCheckboxMode="AllPages" ShowSelectCheckbox="true" Width="4%"></dx:GridViewCommandColumn>
                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="PLANTILLA" Caption="Plantilla Item">
                        <PropertiesTextEdit>
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="EDUCATIONAL" Caption="Educational Attainment">
                        <Settings AllowHeaderFilter="True" />
                        <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                        <%--<PropertiesTextEdit>
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>--%>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="EXPERIENCE" Caption="Work Experience">
                        <Settings AllowHeaderFilter="True" />
                        <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                        <%--<PropertiesTextEdit>
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>--%>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="TRAINING" Caption="Learning & Development">
                        <Settings AllowHeaderFilter="True" />
                        <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                        <%--<PropertiesTextEdit>
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>--%>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="ELIGIBILITY" Caption="Eligibility">
                        <Settings AllowHeaderFilter="True" />
                        <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                        <%--<PropertiesTextEdit>
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>--%>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataSpinEditColumn FieldName="S_GRADE" Caption="Salary Grade" Width="5%">
                        <Settings AllowHeaderFilter="False" />
                        <%--<PropertiesSpinEdit>
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesSpinEdit>--%>
                    </dx:GridViewDataSpinEditColumn>
                    <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false"></dx:GridViewDataDateColumn>
                </Columns>
            </dx:ASPxGridView>
        </div>
    </div>
    <dx:ASPxGridViewExporter ID="xportr" GridViewID="gridviewPositions" ExportEmptyDetailGrid="false" Landscape="true" ExportSelectedRowsOnly="true" runat="server"></dx:ASPxGridViewExporter>
    <asp:SqlDataSource ID="datasrcPositions" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "LK_PLANTILLA" WHERE "ID" = :original_ID AND (("PLANTILLA" = :original_PLANTILLA) OR ("PLANTILLA" IS NULL AND :original_PLANTILLA IS NULL)) AND (("EDUCATIONAL" = :original_EDUCATIONAL) OR ("EDUCATIONAL" IS NULL AND :original_EDUCATIONAL IS NULL)) AND (("EXPERIENCE" = :original_EXPERIENCE) OR ("EXPERIENCE" IS NULL AND :original_EXPERIENCE IS NULL)) AND (("TRAINING" = :original_TRAINING) OR ("TRAINING" IS NULL AND :original_TRAINING IS NULL)) AND (("ELIGIBILITY" = :original_ELIGIBILITY) OR ("ELIGIBILITY" IS NULL AND :original_ELIGIBILITY IS NULL)) AND (("S_GRADE" = :original_S_GRADE) OR ("S_GRADE" IS NULL AND :original_S_GRADE IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL)) AND (("DATE_CREATED" = :original_DATE_CREATED) OR ("DATE_CREATED" IS NULL AND :original_DATE_CREATED IS NULL))' InsertCommand='INSERT INTO "LK_PLANTILLA" ("PLANTILLA", "EDUCATIONAL", "EXPERIENCE", "TRAINING", "ELIGIBILITY", "S_GRADE", "UP_BY_USER_ID", "UP_BY_FULLNAME") VALUES (:PLANTILLA, :EDUCATIONAL, :EXPERIENCE, :TRAINING, :ELIGIBILITY, :S_GRADE, :UP_BY_USER_ID, :UP_BY_FULLNAME)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "LK_PLANTILLA" ORDER BY "PLANTILLA"' UpdateCommand='UPDATE "LK_PLANTILLA" SET "PLANTILLA" = :PLANTILLA, "EDUCATIONAL" = :EDUCATIONAL, "EXPERIENCE" = :EXPERIENCE, "TRAINING" = :TRAINING, "ELIGIBILITY" = :ELIGIBILITY, "S_GRADE" = :S_GRADE, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "ID" = :original_ID AND (("PLANTILLA" = :original_PLANTILLA) OR ("PLANTILLA" IS NULL AND :original_PLANTILLA IS NULL)) AND (("EDUCATIONAL" = :original_EDUCATIONAL) OR ("EDUCATIONAL" IS NULL AND :original_EDUCATIONAL IS NULL)) AND (("EXPERIENCE" = :original_EXPERIENCE) OR ("EXPERIENCE" IS NULL AND :original_EXPERIENCE IS NULL)) AND (("TRAINING" = :original_TRAINING) OR ("TRAINING" IS NULL AND :original_TRAINING IS NULL)) AND (("ELIGIBILITY" = :original_ELIGIBILITY) OR ("ELIGIBILITY" IS NULL AND :original_ELIGIBILITY IS NULL)) AND (("S_GRADE" = :original_S_GRADE) OR ("S_GRADE" IS NULL AND :original_S_GRADE IS NULL)) AND (("UP_BY_USER_ID" = :original_UP_BY_USER_ID) OR ("UP_BY_USER_ID" IS NULL AND :original_UP_BY_USER_ID IS NULL)) AND (("UP_BY_FULLNAME" = :original_UP_BY_FULLNAME) OR ("UP_BY_FULLNAME" IS NULL AND :original_UP_BY_FULLNAME IS NULL)) AND (("UP_DATE" = :original_UP_DATE) OR ("UP_DATE" IS NULL AND :original_UP_DATE IS NULL))'>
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
</asp:Content>
