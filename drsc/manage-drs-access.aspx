<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-drs-access.aspx.cs" Inherits="BIIS_PORTAL.rdb.manage_drs_access" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <dx:ASPxGridView Width="100%" runat="server" ID="gv_group_list" ClientInstanceName="gv_group_list" DataSourceID="sql_user_list" KeyFieldName="ID" OnRowInserting="gv_group_list_RowInserting" OnRowDeleting="gv_group_list_RowDeleting">
                <Toolbars>
                    <dx:GridViewToolbar ItemAlign="Left">
                        <Items>

                            <dx:GridViewToolbarItem BeginGroup="true">
                                <Template>
                                    <dx:ASPxButtonEdit ID="tbToolbarSearch" runat="server" NullText="Search" Height="100%">
                                        <Buttons>
                                            <dx:SpinButtonExtended Image-IconID="find_find_16x16gray" />
                                        </Buttons>
                                    </dx:ASPxButtonEdit>
                                </Template>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Command="New" />
                            <dx:GridViewToolbarItem Command="Edit" />
                            <dx:GridViewToolbarItem Command="Delete" />
                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" />
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>

                <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                <Images>
                    <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <EditFormLayoutProperties>
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                    <SettingsItemCaptions VerticalAlign="Middle" />
                </EditFormLayoutProperties>
                <SettingsLoadingPanel ImagePosition="Top" />
                <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                <%--<SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" AllowFocusedRow="true"/>--%>
                <SettingsBehavior AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" />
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
                    <NewButton Text=" ">
                        <Styles>
                            <Style CssClass="fa fa-2x fa-plus-square"></Style>
                        </Styles>
                    </NewButton>
                    <EditButton Text="&#xf044;">
                        <Styles>
                            <Style Font-Size="Large"></Style>
                        </Styles>
                    </EditButton>
                    <UpdateButton Text=" Save">
                        <Styles>
                            <Style CssClass="fa fa-plus pull-right"></Style>
                        </Styles>
                    </UpdateButton>
                </SettingsCommandButton>
                <SettingsEditing EditFormColumnCount="1"></SettingsEditing>
                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <%--<SettingsSearchPanel Visible="true" />
                <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />--%>
                <Styles>
                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                </Styles>

                <Columns>
                    <%--<dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="USER_ID" Caption="ID">
                        <PropertiesComboBox DataSourceID="sql_asis_emp" TextField="FULLNAME" ValueField="USER_ID">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text">
                                <RequiredField IsRequired="true" ErrorText="Required" />
                            </ValidationSettings>
                            <Columns>
                                <dx:ListBoxColumn FieldName="USER_ID" Caption="ID" />
                                <dx:ListBoxColumn FieldName="FULLNAME" Caption="FULLNAME" />
                            </Columns>
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>--%>

                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>

                    <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>

                    <dx:GridViewDataComboBoxColumn FieldName="FULLNAME" Caption="FULLNAME">
                        <PropertiesComboBox DataSourceID="sql_asis_emp" TextField="FULLNAME" ValueField="USER_ID">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text">
                                <RequiredField IsRequired="true" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>

                    <%--<dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME">
                        <EditFormSettings Visible="false" />
                    </dx:GridViewDataTextColumn>--%>

                    <dx:GridViewDataComboBoxColumn FieldName="GROUP_ID" Caption="USER GROUP">
                        <PropertiesComboBox DataSourceID="sql_group_table" TextField="GROUP_NAME" ValueField="GROUP_ID">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text">
                                <RequiredField IsRequired="true" ErrorText="Required" />
                            </ValidationSettings>
                            <Columns>
                                <dx:ListBoxColumn FieldName="GROUP_ID" Caption="Page Name" />
                                <dx:ListBoxColumn FieldName="GROUP_NAME" Caption="Page Address" />
                            </Columns>
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>

                     <dx:GridViewDataComboBoxColumn FieldName="ACCESS_TYPE" Caption="ACCESS TYPE">
                        <PropertiesComboBox DataSourceID="sql_access_table" TextField="ACCESS_NAME" ValueField="ACCESS_ID">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text">
                                <RequiredField IsRequired="true" ErrorText="Required" />
                            </ValidationSettings>
                            <Columns>
                                <dx:ListBoxColumn FieldName="ACCESS_ID" Caption="ID" />
                                <dx:ListBoxColumn FieldName="ACCESS_NAME" Caption="TYPE" />
                            </Columns>
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>
                </Columns>
            </dx:ASPxGridView>
        </div>
    </div>

     <asp:SqlDataSource ID="sql_access_table" runat="server" ConnectionString='<%$ ConnectionStrings:BI_DRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_DRS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM ACCESS_TABLE'></asp:SqlDataSource>

    <asp:SqlDataSource ID="sql_group_table" runat="server" ConnectionString='<%$ ConnectionStrings:BI_DRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_DRS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM GROUP_TABLE'></asp:SqlDataSource>

    <asp:SqlDataSource ID="sql_asis_emp" runat="server" ConnectionString='<%$ ConnectionStrings:BI_DRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_DRS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT USER_ID, FULLNAME FROM BI_ASIS.EMP_INFO@LINK_ASIS"></asp:SqlDataSource>

    <asp:SqlDataSource ID="sql_user_list" runat="server" ConnectionString='<%$ ConnectionStrings:BI_DRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_DRS_OracleDataAccessClient.ProviderName %>'
        SelectCommand="SELECT ID, USER_ID, FULLNAME, GROUP_ID, ACCESS_TYPE FROM USER_TABLE"
        InsertCommand="INSERT INTO USER_TABLE (ID, USER_ID, FULLNAME, GROUP_ID, ACCESS_TYPE) VALUES (:ID, :USER_ID, :FULLNAME, :GROUP_ID, :ACCESS_TYPE)"
        UpdateCommand="UPDATE USER_TABLE SET FULLNAME = :FULLNAME, GROUP_ID = :GROUP_ID, ACCESS_TYPE = :ACCESS_TYPE WHERE ID = :ID"
        DeleteCommand="DELETE FROM USER_TABLE WHERE ID = :ID">
        <InsertParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="GROUP_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="ACCESS_TYPE" Type="String"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="GROUP_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="ACCESS_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </UpdateParameters>
        <DeleteParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </DeleteParameters>
    </asp:SqlDataSource>
</asp:Content>
