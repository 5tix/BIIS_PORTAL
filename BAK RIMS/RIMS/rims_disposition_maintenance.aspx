<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="rims_disposition_maintenance.aspx.cs" Inherits="BIIS_PORTAL.RIMS.rims_disposition_maintenance" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <dx:ASPxGridView runat="server" Settings-GridLines="Horizontal" Caption=" " OnRowInserting="grid_rec_maintenance_RowInserting" KeyFieldName="ID" OnRowUpdating="grid_rec_maintenance_RowUpdating" OnRowDeleting="grid_rec_maintenance_RowDeleting" DataSourceID="SQL_rec_maintenance" ID="grid_rec_maintenance" Width="100%" ClientInstanceName="grid_rec_maintenance" AutoGenerateColumns="false">
                <Images>
                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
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
                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <SettingsSearchPanel CustomEditorID="title_search" />
                <Toolbars>
                    <dx:GridViewToolbar EnableAdaptivity="true" Visible="true">
                        <Items>
                            <dx:GridViewToolbarItem>
                                <Template>
                                    <dx:ASPxButtonEdit ID="title_search" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                </Template>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="ImageWithText" />
                            <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                            <dx:GridViewToolbarItem Command="Delete" Text="Delete" BeginGroup="true" DisplayMode="ImageWithText" />
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <Styles>
                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                </Styles>
                <Columns>
                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false" Caption="ID">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="APPLIC_CODE" Visible="false" Caption="APPLIC CODE">
                    </dx:GridViewDataTextColumn>

                    <dx:GridViewDataComboBoxColumn PropertiesComboBox-ClientInstanceName="ASA" Name="ASA" FieldName="RECORD_TITLE_DESCRIPTION" Caption="RECORD SERIES TITLE AND DESCRIPTION">
                        <EditFormSettings />
                        <%--  <PropertiesComboBox DataSourceID="SQL_APPLIC_TYPE" ValueField="APPLIC_DESC" TextField="APPLIC_DESC"  ValueType="System.String" DropDownStyle="DropDownList" TextFormatString="{0} |{1}">
                            <Columns>
                                <dx:ListBoxColumn  FieldName="APPLIC_CODE" Caption="APPLIC CODE" />
                                <dx:ListBoxColumn FieldName="APPLIC_DESC" Caption="APPLIC DESC" />
                            </Columns>
                            <%--<ClientSideEvents SelectedIndexChanged="" />
                        </PropertiesComboBox>--%>
                        <EditItemTemplate>
                            <dx:ASPxComboBox runat="server" ID="cbo1" DataSourceID="SQL_APPLIC_TYPE" ValueField="APPLIC_DESC" TextField="APPLIC_DESC" ValueType="System.String" DropDownStyle="DropDownList" TextFormatString="{0} |{1}">
                                <Columns>
                                    <dx:ListBoxColumn FieldName="APPLIC_CODE" Caption="APPLIC CODE" />
                                    <dx:ListBoxColumn FieldName="APPLIC_DESC" Caption="APPLIC DESC" />
                                </Columns>
                            </dx:ASPxComboBox>
                        </EditItemTemplate>
                    </dx:GridViewDataComboBoxColumn>

                    <dx:GridViewBandColumn Caption="RETENTION PERIOD">
                        <Columns>
                            <dx:GridViewDataTextColumn FieldName="RETENTION_ACTIVE" Caption="ACTIVE">
                                <EditFormSettings />
                                <PropertiesTextEdit>
                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                    </ValidationSettings>
                                </PropertiesTextEdit>
                            </dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="RETENTION_STORAGE" Caption="STORAGE">
                                <EditFormSettings />
                                <PropertiesTextEdit>
                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                        <RequiredField IsRequired="True" ErrorText="Required" />
                                    </ValidationSettings>
                                </PropertiesTextEdit>
                            </dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn ReadOnly="true" FieldName="RETENTION_TOTAL" Caption="TOTAL">
                            </dx:GridViewDataTextColumn>
                        </Columns>
                    </dx:GridViewBandColumn>
                    <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="REMARKS">
                        <EditFormSettings />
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
    <asp:SqlDataSource runat="server" ID="SQL_rec_maintenance" ConnectionString='<%$ ConnectionStrings:BI_RIMS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_RIMS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM RECORD_DISPOSITION_SCHED' InsertCommand="INSERT INTO RECORD_DISPOSITION_SCHED (APPLIC_CODE, RECORD_TITLE_DESCRIPTION, RETENTION_ACTIVE, RETENTION_STORAGE, RETENTION_TOTAL, YEAR_MONTH, REMARKS, DATE_CREATED, CREATED_BY) VALUES ( :APPLIC_CODE , :RECORD_TITLE_DESCRIPTION, :RETENTION_ACTIVE, :RETENTION_STORAGE, :RETENTION_TOTAL, :YEAR_MONTH, :REMARKS, :DATE_CREATED, :CREATED_BY)" UpdateCommand="UPDATE RECORD_DISPOSITION_SCHED SET RECORD_TITLE_DESCRIPTION = :RECORD_TITLE_DESCRIPTION, RETENTION_ACTIVE = :RETENTION_ACTIVE, RETENTION_STORAGE = :RETENTION_STORAGE, RETENTION_TOTAL = :RETENTION_TOTAL , YEAR_MONTH = :YEAR_MONTH, REMARKS =  :REMARKS, UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME, UP_DATE = :UP_DATE WHERE ID = :ID">
        <InsertParameters>

            <asp:Parameter Name="APPLIC_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="RECORD_TITLE_DESCRIPTION" Type="String"></asp:Parameter>
            <asp:Parameter Name="RETENTION_ACTIVE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="RETENTION_STORAGE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="RETENTION_TOTAL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="YEAR_MONTH" Type="String"></asp:Parameter>
            <asp:Parameter Name="REMARKS" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>

            <asp:Parameter Name="RECORD_TITLE_DESCRIPTION" Type="String"></asp:Parameter>
            <asp:Parameter Name="RETENTION_ACTIVE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="RETENTION_STORAGE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="RETENTION_TOTAL" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="YEAR_MONTH" Type="String"></asp:Parameter>
            <asp:Parameter Name="REMARKS" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="SQL_APPLIC_TYPE" ConnectionString='<%$ ConnectionStrings:BIVAIS_TEST_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_TEST_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM APPLIC_TYPE'></asp:SqlDataSource>

</asp:Content>
