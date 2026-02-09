<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="training_calendar.aspx.cs" Inherits="BIIS_PORTAL.BIeti.training_calendar1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="row">
        <div class="col s12">
            <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="grid_training_calendar" Width="100%" KeyFieldName="ID" DataSourceID="SQL_CALENDAR" ClientInstanceName="grid_training_calendar" AutoGenerateColumns="False" OnRowInserting="grid_training_calendar_RowInserting" OnRowUpdating="grid_training_calendar_RowUpdating">
                <Images>
                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <EditFormLayoutProperties>
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                    <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                </EditFormLayoutProperties>
                <SettingsLoadingPanel ImagePosition="Top" />
                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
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
                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager">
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
                            <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="ImageWithText" />
                            <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <Columns>
                    <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" Visible="false">
                        <EditFormSettings Visible="False" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="CODE" Caption="CODE">
                        <EditFormSettings />
                        <PropertiesTextEdit>
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="OFC" Caption="OFC">
                        <EditFormSettings />
                        <PropertiesTextEdit>
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="TITLE" Caption="TITLE">
                        <EditFormSettings />
                        <PropertiesTextEdit>
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="ACTIVITY_DATE_FROM" Caption="DATE FROM">
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataDateColumn FieldName="ACTIVITY_DATE_TO" Caption="DATE TO">
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="VENUE" Caption="VENUE">
                        <EditFormSettings />
                        <PropertiesTextEdit>
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="COURSE_DESCRIPTION" Caption="COURSE DESCRIPTION">
                        <EditFormSettings />
                        <PropertiesTextEdit>
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="ELIGIBILITY" Caption="COURSE ELIGIBILITY">
                        <EditFormSettings />
                        <PropertiesTextEdit>
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="STATUS" Caption="STATUS">
                        <EditFormSettings />
                        <PropertiesTextEdit>
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="" Caption="ACTION">
                        <EditFormSettings Visible="False" />
                        <PropertiesTextEdit>
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                <RequiredField IsRequired="True" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                </Columns>
            </dx:ASPxGridView>
        </div>
    </div>

    <asp:SqlDataSource runat="server" ID="SQL_CALENDAR" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM CTR_TRAINING_CALENDAR' InsertCommand="INSERT INTO CTR_TRAINING_CALENDAR (CODE, OFC, TITLE, ACTIVITY_DATE_FROM, ACTIVITY_DATE_TO, VENUE, STATUS, COURSE_DESCRIPTION, ELIGIBILITY, DATE_CREATED, CREATED_BY ) VALUES (:CODE, :OFC, :TITLE, :ACTIVITY_DATE_FROM, :ACTIVITY_DATE_TO, :VENUE, :STATUS, :COURSE_DESCRIPTION, :ELIGIBILITY, :DATE_CREATED, :CREATED_BY) " UpdateCommand="UPDATE CTR_TRAINING_CALENDAR SET CODE = :CODE, OFC = :OFC, TITLE = :TITLE, ACTIVITY_DATE_FROM = :ACTIVITY_DATE_FROM, ACTIVITY_DATE_TO = :ACTIVITY_DATE_TO, VENUE = :VENUE, STATUS = :STATUS, COURSE_DESCRIPTION = :COURSE_DESCRIPTION, ELIGIBILITY = :ELIGIBILITY, DATE_CREATED = :DATE_CREATED, CREATED_BY = :CREATED_BY WHERE ID = :ID">
        <InsertParameters>
            <asp:Parameter Name="CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="OFC" Type="String"></asp:Parameter>
            <asp:Parameter Name="TITLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="ACTIVITY_DATE_FROM" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="ACTIVITY_DATE_TO" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="VENUE" Type="String"></asp:Parameter>
            <asp:Parameter Name="STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSE_DESCRIPTION" Type="String"></asp:Parameter>
            <asp:Parameter Name="ELIGIBILITY" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="OFC" Type="String"></asp:Parameter>
            <asp:Parameter Name="TITLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="ACTIVITY_DATE_FROM" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="ACTIVITY_DATE_TO" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="VENUE" Type="String"></asp:Parameter>
            <asp:Parameter Name="STATUS" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSE_DESCRIPTION" Type="String"></asp:Parameter>
            <asp:Parameter Name="ELIGIBILITY" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>
