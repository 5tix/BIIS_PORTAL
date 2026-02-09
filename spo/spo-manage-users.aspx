<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="spo-manage-users.aspx.cs" Inherits="BIIS_PORTAL.spo.spo_manage_users" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <dx:ASPxGridView Width="100%" runat="server" ID="gvspouser" ClientInstanceName="gvspouser" DataSourceID="sqlspouser" KeyFieldName="USER_ID">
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
                <Styles>
                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                </Styles>
                <Columns>
                    <dx:GridViewDataComboBoxColumn FieldName="USER_ID" Caption="USER ID">
                        <PropertiesComboBox DataSourceID="sqlasistable" TextField="FULLNAME" ValueField="USER_ID">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text">
                                <RequiredField IsRequired="true" ErrorText="Required" />
                            </ValidationSettings>
                            <Columns>
                                <dx:ListBoxColumn FieldName="USER_ID" Caption="ID" />
                                <dx:ListBoxColumn FieldName="FULLNAME" Caption="FULLNAME" />
                            </Columns>
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>

                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME">
                        <EditFormSettings Visible="True" />
                    </dx:GridViewDataTextColumn>

                    <%--<dx:GridViewDataComboBoxColumn FieldName="OFFICE_ID" Caption="UNIT">
                        <PropertiesComboBox DataSourceID="sqlofficetable" TextField="OFFICE_NAME" ValueField="OFFICE_ID">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text">
                                <RequiredField IsRequired="true" ErrorText="Required" />
                            </ValidationSettings>
                            <Columns>
                                <dx:ListBoxColumn FieldName="OFFICE_NAME" Caption="Page Name" />
                                <dx:ListBoxColumn FieldName="OFFICE_ID" Caption="Page Address" />
                            </Columns>
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>--%>
                    <dx:GridViewDataComboBoxColumn FieldName="OFFICE_ID" Caption="UNIT">
                        <PropertiesComboBox DataSourceID="sqlofficetable" TextField="OFFICE_NAME" ValueField="OFFICE_ID">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text">
                                <RequiredField IsRequired="true" ErrorText="Required" />
                            </ValidationSettings>
                            <Columns>
                                <dx:ListBoxColumn FieldName="OFFICE_NAME" Caption="Page Name" />
                                <dx:ListBoxColumn FieldName="OFFICE_ID" Caption="Page Address" />
                            </Columns>
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>
                </Columns>
            </dx:ASPxGridView>
        </div>
    </div>


    <%--<asp:SqlDataSource ID="sqlasistable" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient.ProviderName %>'
        SelectCommand='SELECT USER_ID, FULLNAME FROM BI_ASIS.EMP_INFO@LINK_ASIS WHERE USER_ID NOT IN (SELECT USER_ID FROM BI_SPO.USER_CLUSTER)'></asp:SqlDataSource>--%>
    <asp:SqlDataSource ID="sqlasistable" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient.ProviderName %>'
        SelectCommand='SELECT USER_ID, FULLNAME FROM BI_ASIS.EMP_INFO@LINK_ASIS'></asp:SqlDataSource>

    <asp:SqlDataSource ID="sqlofficetable" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient.ProviderName %>'
        SelectCommand='SELECT OFFICE_ID, OFFICE_NAME FROM OFFICE_LOOKUP'></asp:SqlDataSource>

     <%--<asp:SqlDataSource ID="sqlofficetable" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient.ProviderName %>'
        SelectCommand='SELECT CLUSTER_ID, CLUSTER_NAME FROM CLUSTER_TABLE'></asp:SqlDataSource>--%>

    <asp:SqlDataSource ID="sqlspouser" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient.ProviderName %>'
        SelectCommand="SELECT USER_ID, FULLNAME, OFFICE_ID FROM USER_ASSIGNMENT"
        InsertCommand="INSERT INTO USER_ASSIGNMENT (USER_ID, FULLNAME, OFFICE_ID) VALUES (:USER_ID, :FULLNAME, :OFFICE_ID)"
        UpdateCommand="UPDATE USER_ASSIGNMENT SET FULLNAME = :FULLNAMED, OFFICE_ID = :OFFICE_ID WHERE USER_ID = :USER_ID"
        DeleteCommand="DELETE FROM USER_ASSIGNMENT WHERE USER_ID = :USER_ID">
        <InsertParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="OFFICE_ID" Type="String"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="OFFICE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
        </UpdateParameters>
        <DeleteParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
        </DeleteParameters>
    </asp:SqlDataSource>
</asp:Content>
