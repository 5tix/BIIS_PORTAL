<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-dropdowns.aspx.cs" Inherits="BIIS_PORTAL.msrsv3.mainte.manage_dropdowns" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row container">
        <div class="row">
            <%--systems lookup--%>
            <dx:ASPxRoundPanel runat="server" Width="100%" ShowCollapseButton="true" HeaderText="Systems" AllowCollapsingByHeaderClick="true" Collapsed="true">
                <HeaderStyle Font-Size="Large" Font-Bold="true" />
                <PanelCollection>
                    <dx:PanelContent>
                        <div class="col s12">
                            <dx:ASPxLabel runat="server" Text="BI Systems" Font-Bold="true" Font-Size="X-Large" ForeColor="#008b6b"></dx:ASPxLabel>
                            <hr />
                            <%--gridview--%>
                            <dx:ASPxGridView ID="gvsystems" ClientInstanceName="gvsystems" runat="server" Width="100%" KeyFieldName="ID" DataSourceID="sqlsystems">
                                <Images>
                                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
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
                                <SettingsEditing EditFormColumnCount="1" Mode="EditFormAndDisplayRow"></SettingsEditing>
                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsPopup>
                                    <HeaderFilter Height="350" Width="250" />
                                </SettingsPopup>
                                <SettingsSearchPanel CustomEditorID="besystems" />
                                <SettingsText SearchPanelEditorNullText="&#xf002; Search Name" />
                                <Toolbars>
                                    <dx:GridViewToolbar Visible="true" Name="userGroups">
                                        <Items>
                                            <dx:GridViewToolbarItem>
                                                <Template>
                                                    <dx:ASPxButtonEdit ID="besystems" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem Command="Refresh" Text="Refresh" BeginGroup="true" DisplayMode="ImageWithText" />
                                            <dx:GridViewToolbarItem Command="New" Text="Add" BeginGroup="true" DisplayMode="ImageWithText" />
                                            <dx:GridViewToolbarItem Command="Edit" Text="Edit" DisplayMode="ImageWithText" />
                                            <%--<dx:GridViewToolbarItem Command="Delete" Text="Delete" DisplayMode="ImageWithText" ToolTip="Remove" />--%>
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="NAME" Caption="Name"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="ABBRE" Caption="Abbreviation"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataComboBoxColumn FieldName="IS_USED" Caption="Is Used">
                                        <PropertiesComboBox>
                                            <Items>
                                                <dx:ListEditItem Text="Yes" Value="1" />
                                                <dx:ListEditItem Text="No" Value="0" />
                                            </Items>
                                        </PropertiesComboBox>
                                    </dx:GridViewDataComboBoxColumn>
                                </Columns>
                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                </Styles>
                            </dx:ASPxGridView>
                            <%--main datasource--%>
                            <asp:SqlDataSource ID="sqlsystems" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>'
                                SelectCommand="SELECT * FROM N_LKP_SYSTEMS ORDER BY NAME ASC"
                                InsertCommand="INSERT INTO N_LKP_SYSTEMS (NAME, ABBRE, IS_USED) VALUES (:NAME, :ABBRE, :IS_USED)"
                                UpdateCommand="UPDATE N_LKP_SYSTEMS SET NAME = :NAME, ABBRE = :ABBRE, IS_USED = :IS_USED WHERE ID = :ID"
                                DeleteCommand="DELETE FROM N_LKP_SYSTEMS WHERE ID = :ID">
                                <InsertParameters>
                                    <asp:Parameter Name="NAME" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="ABBRE" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="IS_USED" Type="String"></asp:Parameter>
                                </InsertParameters>
                                <UpdateParameters>
                                    <asp:Parameter Name="NAME" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="ABBRE" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="IS_USED" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                </UpdateParameters>
                                <DeleteParameters>
                                    <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                </DeleteParameters>
                            </asp:SqlDataSource>
                        </div>
                        <dx:ASPxLabel runat="server" Text="." ForeColor="Transparent"></dx:ASPxLabel>
                        <br />
                        <br />
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxRoundPanel>
            <br />
            <%--concern lookup--%>
            <dx:ASPxRoundPanel runat="server" Width="100%" ShowCollapseButton="true" HeaderText="Concerns" AllowCollapsingByHeaderClick="true" Collapsed="true">
                <HeaderStyle Font-Size="Large" Font-Bold="true" />
                <PanelCollection>
                    <dx:PanelContent>
                        <%--concern main lookup--%>
                        <div class="col s6">
                            <dx:ASPxLabel runat="server" Text="Main Category" Font-Bold="true" Font-Size="X-Large" ForeColor="#008b6b"></dx:ASPxLabel>
                            <hr />
                            <%--gridview--%>
                            <dx:ASPxGridView ID="gvconcernmain" ClientInstanceName="gvconcernmain" runat="server" Width="100%" KeyFieldName="ID" DataSourceID="sqlconcernmain">
                                <Images>
                                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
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
                                <SettingsEditing EditFormColumnCount="1" Mode="EditFormAndDisplayRow"></SettingsEditing>
                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsPopup>
                                    <HeaderFilter Height="350" Width="250" />
                                </SettingsPopup>
                                <SettingsSearchPanel CustomEditorID="beconcernmain" />
                                <SettingsText SearchPanelEditorNullText="&#xf002; Search Name" />
                                <Toolbars>
                                    <dx:GridViewToolbar Visible="true" Name="userGroups">
                                        <Items>
                                            <dx:GridViewToolbarItem>
                                                <Template>
                                                    <dx:ASPxButtonEdit ID="beconcernmain" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem Command="Refresh" Text="Refresh" BeginGroup="true" DisplayMode="ImageWithText" />
                                            <dx:GridViewToolbarItem Command="New" Text="Add" BeginGroup="true" DisplayMode="ImageWithText" />
                                            <dx:GridViewToolbarItem Command="Edit" Text="Edit" DisplayMode="ImageWithText" />
                                            <%--<dx:GridViewToolbarItem Command="Delete" Text="Delete" DisplayMode="ImageWithText" ToolTip="Remove" />--%>
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="NAME" Caption="Name"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataComboBoxColumn FieldName="IS_USED" Caption="Is Used">
                                        <PropertiesComboBox>
                                            <Items>
                                                <dx:ListEditItem Text="Yes" Value="1" />
                                                <dx:ListEditItem Text="No" Value="0" />
                                            </Items>
                                        </PropertiesComboBox>
                                    </dx:GridViewDataComboBoxColumn>
                                </Columns>
                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                </Styles>
                            </dx:ASPxGridView>
                            <%--main datasource--%>
                            <asp:SqlDataSource ID="sqlconcernmain" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>'
                                SelectCommand="SELECT * FROM N_LKP_CONCERN_MAIN WHERE ID NOT IN ('1', '2', '3', '4', '5') ORDER BY NAME ASC"
                                InsertCommand="INSERT INTO N_LKP_CONCERN_MAIN (NAME, IS_USED) VALUES (:NAME, :IS_USED)"
                                UpdateCommand="UPDATE N_LKP_CONCERN_MAIN SET NAME = :NAME, IS_USED = :IS_USED WHERE ID = :ID"
                                DeleteCommand="DELETE FROM N_LKP_CONCERN_MAIN WHERE ID = :ID">
                                <InsertParameters>
                                    <asp:Parameter Name="NAME" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="IS_USED" Type="String"></asp:Parameter>
                                </InsertParameters>
                                <UpdateParameters>
                                    <asp:Parameter Name="NAME" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="IS_USED" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                </UpdateParameters>
                                <DeleteParameters>
                                    <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                </DeleteParameters>
                            </asp:SqlDataSource>
                        </div>
                        <%--concern sub lookup--%>
                        <div class="col s6">
                            <dx:ASPxLabel runat="server" Text="Sub Category" Font-Bold="true" Font-Size="X-Large"></dx:ASPxLabel>
                            <hr />
                            <%--gridview--%>
                            <dx:ASPxGridView ID="gvconcernsub" ClientInstanceName="gvconcernsub" runat="server" Width="100%" KeyFieldName="ID" DataSourceID="sqlconcernsub">
                                <Images>
                                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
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
                                <SettingsEditing EditFormColumnCount="1" Mode="EditFormAndDisplayRow"></SettingsEditing>
                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsPopup>
                                    <HeaderFilter Height="350" Width="250" />
                                </SettingsPopup>
                                <SettingsSearchPanel CustomEditorID="beconcernsub" />
                                <SettingsText SearchPanelEditorNullText="&#xf002; Search Name" />
                                <Toolbars>
                                    <dx:GridViewToolbar Visible="true" Name="userGroups">
                                        <Items>
                                            <dx:GridViewToolbarItem>
                                                <Template>
                                                    <dx:ASPxButtonEdit ID="beconcernsub" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem Command="Refresh" Text="Refresh" BeginGroup="true" DisplayMode="ImageWithText" />
                                            <dx:GridViewToolbarItem Command="New" Text="Add" BeginGroup="true" DisplayMode="ImageWithText" />
                                            <dx:GridViewToolbarItem Command="Edit" Text="Edit" DisplayMode="ImageWithText" />
                                            <%--<dx:GridViewToolbarItem Command="Delete" Text="Delete" DisplayMode="ImageWithText" ToolTip="Remove" />--%>
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataComboBoxColumn FieldName="MAIN_ID" Caption="Parent">
                                        <PropertiesComboBox DataSourceID="sqlcmbconcernmain" TextField="NAME" ValueField="ID"></PropertiesComboBox>
                                    </dx:GridViewDataComboBoxColumn>
                                    <dx:GridViewDataTextColumn FieldName="NAME" Caption="Name"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataComboBoxColumn FieldName="IS_USED" Caption="Is Used">
                                        <PropertiesComboBox>
                                            <Items>
                                                <dx:ListEditItem Text="Yes" Value="1" />
                                                <dx:ListEditItem Text="No" Value="0" />
                                            </Items>
                                        </PropertiesComboBox>
                                    </dx:GridViewDataComboBoxColumn>
                                </Columns>
                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                </Styles>
                            </dx:ASPxGridView>
                            <%--main datasource--%>
                            <asp:SqlDataSource ID="sqlconcernsub" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>'
                                SelectCommand="SELECT * FROM N_LKP_CONCERN_SUB WHERE ID NOT IN ('1', '2', '3', '4', '5') ORDER BY NAME ASC"
                                InsertCommand='INSERT INTO N_LKP_CONCERN_SUB (MAIN_ID, NAME, IS_USED) VALUES (:MAIN_ID, :NAME, :IS_USED)'
                                UpdateCommand='UPDATE N_LKP_CONCERN_SUB SET MAIN_ID = :MAIN_ID, NAME = :NAME, IS_USED = :IS_USED WHERE ID = :ID'
                                DeleteCommand='DELETE FROM N_LKP_CONCERN_SUB WHERE ID = :ID'>
                                <InsertParameters>
                                    <asp:Parameter Name="MAIN_ID" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="NAME" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="IS_USED" Type="String"></asp:Parameter>
                                </InsertParameters>
                                <UpdateParameters>
                                    <asp:Parameter Name="MAIN_ID" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="NAME" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="IS_USED" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                </UpdateParameters>
                                <DeleteParameters>
                                    <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                </DeleteParameters>
                            </asp:SqlDataSource>
                            <%--dropdown datasource--%>
                            <asp:SqlDataSource ID="sqlcmbconcernmain" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>'
                                SelectCommand='SELECT * FROM N_LKP_CONCERN_MAIN WHERE IS_USED = 1 ORDER BY NAME ASC'></asp:SqlDataSource>
                        </div>
                        <dx:ASPxLabel runat="server" Text="." ForeColor="Transparent"></dx:ASPxLabel>
                        <br />
                        <br />
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxRoundPanel>
            <br />
            <%--personnel lookup--%>
            <dx:ASPxRoundPanel runat="server" Width="100%" ShowCollapseButton="true" HeaderText="Units and Personnel" AllowCollapsingByHeaderClick="true" Collapsed="true">
                <HeaderStyle Font-Size="Large" Font-Bold="true" />
                <PanelCollection>
                    <dx:PanelContent>
                        <%--tss units lookup--%>
                        <div class="col s6">
                            <dx:ASPxLabel runat="server" Text="Units" Font-Bold="true" Font-Size="X-Large" ForeColor="#008b6b"></dx:ASPxLabel>
                            <hr />
                            <%--gridview--%>
                            <dx:ASPxGridView ID="gvunitmain" ClientInstanceName="gvunit" runat="server" Width="100%" KeyFieldName="ID" DataSourceID="sqlunit">
                                <Images>
                                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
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
                                <SettingsEditing EditFormColumnCount="1" Mode="EditFormAndDisplayRow"></SettingsEditing>
                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsPopup>
                                    <HeaderFilter Height="350" Width="250" />
                                </SettingsPopup>
                                <SettingsSearchPanel CustomEditorID="beunit" />
                                <SettingsText SearchPanelEditorNullText="&#xf002; Search Name" />
                                <Toolbars>
                                    <dx:GridViewToolbar Visible="true" Name="userGroups">
                                        <Items>
                                            <dx:GridViewToolbarItem>
                                                <Template>
                                                    <dx:ASPxButtonEdit ID="beunit" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem Command="Refresh" Text="Refresh" BeginGroup="true" DisplayMode="ImageWithText" />
                                            <dx:GridViewToolbarItem Command="New" Text="Add" BeginGroup="true" DisplayMode="ImageWithText" />
                                            <dx:GridViewToolbarItem Command="Edit" Text="Edit" DisplayMode="ImageWithText" />
                                            <%--<dx:GridViewToolbarItem Command="Delete" Text="Delete" DisplayMode="ImageWithText" ToolTip="Remove" />--%>
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="NAME" Caption="Name" Width="55%"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="ABBRE" Caption="Abbreviation"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataComboBoxColumn FieldName="IS_USED" Caption="Is Used">
                                        <PropertiesComboBox>
                                            <Items>
                                                <dx:ListEditItem Text="Yes" Value="1" />
                                                <dx:ListEditItem Text="No" Value="0" />
                                            </Items>
                                        </PropertiesComboBox>
                                    </dx:GridViewDataComboBoxColumn>
                                    <dx:GridViewDataComboBoxColumn FieldName="IS_MAIN_OFFICE" Caption="Office Type">
                                        <PropertiesComboBox DataSourceID="sqlcmbofficetype" TextField="NAME" ValueField="ID"></PropertiesComboBox>
                                    </dx:GridViewDataComboBoxColumn>
                                </Columns>
                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                </Styles>
                            </dx:ASPxGridView>
                            <%--datasource--%>
                            <asp:SqlDataSource ID="sqlunit" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>'
                                SelectCommand="SELECT * FROM N_LKP_UNITS ORDER BY NAME ASC"
                                InsertCommand="INSERT INTO N_LKP_UNITS (NAME, ABBRE, IS_USED, IS_MAIN_OFFICE) VALUES (:NAME, :ABBRE, :IS_USED, :IS_MAIN_OFFICE)"
                                UpdateCommand="UPDATE N_LKP_UNITS SET NAME = :NAME, ABBRE = :ABBRE, IS_USED = :IS_USED, IS_MAIN_OFFICE = :IS_MAIN_OFFICE WHERE ID = :ID"
                                DeleteCommand="DELETE FROM N_LKP_UNITS WHERE ID = :ID">
                                <InsertParameters>
                                    <asp:Parameter Name="NAME" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="ABBRE" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="IS_USED" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="IS_MAIN_OFFICE" Type="String"></asp:Parameter>
                                </InsertParameters>
                                <UpdateParameters>
                                    <asp:Parameter Name="NAME" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="ABBRE" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="IS_USED" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="IS_MAIN_OFFICE" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                </UpdateParameters>
                                <DeleteParameters>
                                    <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                </DeleteParameters>
                            </asp:SqlDataSource>
                        </div>
                        <%--tss personnel lookup--%>
                        <div class="col s6">
                            <dx:ASPxLabel runat="server" Text="Personnel" Font-Bold="true" Font-Size="X-Large"></dx:ASPxLabel>
                            <hr />
                            <%--gridview--%>
                            <dx:ASPxGridView ID="gvpersonnel" ClientInstanceName="gvpersonnel" runat="server" Width="100%" KeyFieldName="ID" DataSourceID="sqlpersonnel">
                                <Images>
                                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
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
                                <SettingsEditing EditFormColumnCount="1" Mode="EditFormAndDisplayRow"></SettingsEditing>
                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsPopup>
                                    <HeaderFilter Height="350" Width="250" />
                                </SettingsPopup>
                                <SettingsSearchPanel CustomEditorID="bepersonnel" />
                                <SettingsText SearchPanelEditorNullText="&#xf002; Search Name" />
                                <Toolbars>
                                    <dx:GridViewToolbar Visible="true" Name="userGroups">
                                        <Items>
                                            <dx:GridViewToolbarItem>
                                                <Template>
                                                    <dx:ASPxButtonEdit ID="bepersonnel" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem Command="Refresh" Text="Refresh" BeginGroup="true" DisplayMode="ImageWithText" />
                                            <dx:GridViewToolbarItem Command="New" Text="Add" BeginGroup="true" DisplayMode="ImageWithText" />
                                            <dx:GridViewToolbarItem Command="Edit" Text="Edit" DisplayMode="ImageWithText" />
                                            <%--<dx:GridViewToolbarItem Command="Delete" Text="Delete" DisplayMode="ImageWithText" ToolTip="Remove" />--%>
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataComboBoxColumn FieldName="EMP_ID" Caption="Name">
                                        <PropertiesComboBox DataSourceID="sqlcmbpersonnel" TextField="FULLNAME" ValueField="USER_ID"></PropertiesComboBox>
                                    </dx:GridViewDataComboBoxColumn>
                                    <dx:GridViewDataComboBoxColumn FieldName="UNIT_ID" Caption="Unit">
                                        <PropertiesComboBox DataSourceID="sqlcmbunit" TextField="NAME" ValueField="ID"></PropertiesComboBox>
                                    </dx:GridViewDataComboBoxColumn>
                                    <dx:GridViewDataComboBoxColumn FieldName="CAN_MANAGE_TICKET" Caption="Is Encoder">
                                        <PropertiesComboBox>
                                            <Items>
                                                <dx:ListEditItem Text="No" Value="0" />
                                                <dx:ListEditItem Text="Yes" Value="1" />
                                            </Items>
                                        </PropertiesComboBox>
                                    </dx:GridViewDataComboBoxColumn>
                                    <dx:GridViewDataComboBoxColumn FieldName="CAN_CLOSE_TICKET" Caption="Can Close">
                                        <PropertiesComboBox>
                                            <Items>
                                                <dx:ListEditItem Text="No" Value="0" />
                                                <dx:ListEditItem Text="Yes" Value="1" />
                                            </Items>
                                        </PropertiesComboBox>
                                    </dx:GridViewDataComboBoxColumn>
                                    <dx:GridViewDataComboBoxColumn FieldName="IS_USED" Caption="Is Used">
                                        <PropertiesComboBox>
                                            <Items>
                                                <dx:ListEditItem Text="Yes" Value="1" />
                                                <dx:ListEditItem Text="No" Value="0" />
                                            </Items>
                                        </PropertiesComboBox>
                                    </dx:GridViewDataComboBoxColumn>
                                </Columns>
                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                </Styles>
                            </dx:ASPxGridView>
                            <%--datasource--%>
                            <asp:SqlDataSource ID="sqlpersonnel" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>'
                                SelectCommand="SELECT * FROM N_LKP_EMP_LIST"
                                InsertCommand='INSERT INTO N_LKP_EMP_LIST (EMP_ID, UNIT_ID, CAN_MANAGE_TICKET, CAN_CLOSE_TICKET, IS_USED) VALUES (:EMP_ID, :UNIT_ID, :CAN_CLOSE_TICKET, :CAN_MANAGE_TICKET, :IS_USED)'
                                UpdateCommand='UPDATE N_LKP_EMP_LIST SET EMP_ID = :EMP_ID, UNIT_ID = :UNIT_ID, CAN_MANAGE_TICKET = :CAN_MANAGE_TICKET, CAN_CLOSE_TICKET = :CAN_CLOSE_TICKET, IS_USED = :IS_USED WHERE ID = :ID'
                                DeleteCommand='DELETE FROM N_LKP_EMP_LIST WHERE ID = :ID'>
                                <InsertParameters>
                                    <asp:Parameter Name="EMP_ID" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="UNIT_ID" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="CAN_MANAGE_TICKET" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="CAN_CLOSE_TICKET" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="IS_USED" Type="String"></asp:Parameter>
                                </InsertParameters>
                                <UpdateParameters>
                                    <asp:Parameter Name="EMP_ID" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="UNIT_ID" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="CAN_MANAGE_TICKET" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="CAN_CLOSE_TICKET" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="IS_USED" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                </UpdateParameters>
                                <DeleteParameters>
                                    <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                </DeleteParameters>
                            </asp:SqlDataSource>
                            <%--dropdown datasource--%>
                            <asp:SqlDataSource ID="sqlcmbpersonnel" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>'
                                SelectCommand="SELECT USER_ID, FULLNAME FROM BI_ASIS.EMP_INFO WHERE PRESENT_DIV_CLUSTER = 'BA681BBEEAD643CCA7AA11707353065D' ORDER BY FULLNAME ASC"></asp:SqlDataSource>
                            <asp:SqlDataSource ID="sqlcmbunit" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>'
                                SelectCommand='SELECT * FROM N_LKP_UNITS WHERE IS_USED = 1 ORDER BY NAME ASC'></asp:SqlDataSource>
                            <asp:SqlDataSource ID="sqlcmbofficetype" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>'
                                SelectCommand='SELECT * FROM N_LKP_OFFICE_TYPE ORDER BY NAME ASC'></asp:SqlDataSource>
                        </div>
                        <dx:ASPxLabel runat="server" Text="." ForeColor="Transparent"></dx:ASPxLabel>
                        <br />
                        <br />
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxRoundPanel>
            <br />
            <%--contact lookup--%>
            <dx:ASPxRoundPanel runat="server" Width="100%" ShowCollapseButton="true" HeaderText="Receiving" AllowCollapsingByHeaderClick="true" Collapsed="true">
                <HeaderStyle Font-Size="Large" Font-Bold="true" />
                <PanelCollection>
                    <dx:PanelContent>
                        <div class="col s12">
                            <dx:ASPxLabel runat="server" Text="Requested Through" Font-Bold="true" Font-Size="X-Large" ForeColor="#008b6b"></dx:ASPxLabel>
                            <hr />
                            <%--gridview--%>
                            <dx:ASPxGridView ID="gvcontacts" ClientInstanceName="gvcontacts" runat="server" Width="100%" KeyFieldName="ID" DataSourceID="sqlcontacts">
                                <Images>
                                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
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
                                <SettingsEditing EditFormColumnCount="1" Mode="EditFormAndDisplayRow"></SettingsEditing>
                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsPopup>
                                    <HeaderFilter Height="350" Width="250" />
                                </SettingsPopup>
                                <SettingsSearchPanel CustomEditorID="becontacts" />
                                <SettingsText SearchPanelEditorNullText="&#xf002; Search Name" />
                                <Toolbars>
                                    <dx:GridViewToolbar Visible="true" Name="userGroups">
                                        <Items>
                                            <dx:GridViewToolbarItem>
                                                <Template>
                                                    <dx:ASPxButtonEdit ID="becontacts" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem Command="Refresh" Text="Refresh" BeginGroup="true" DisplayMode="ImageWithText" />
                                            <dx:GridViewToolbarItem Command="New" Text="Add" BeginGroup="true" DisplayMode="ImageWithText" />
                                            <dx:GridViewToolbarItem Command="Edit" Text="Edit" DisplayMode="ImageWithText" />
                                            <%--<dx:GridViewToolbarItem Command="Delete" Text="Delete" DisplayMode="ImageWithText" ToolTip="Remove" />--%>
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="NAME" Caption="Name"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataComboBoxColumn FieldName="IS_USED" Caption="Is Used">
                                        <PropertiesComboBox>
                                            <Items>
                                                <dx:ListEditItem Text="Yes" Value="1" />
                                                <dx:ListEditItem Text="No" Value="0" />
                                            </Items>
                                        </PropertiesComboBox>
                                    </dx:GridViewDataComboBoxColumn>
                                </Columns>
                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                </Styles>
                            </dx:ASPxGridView>
                            <%--main datasource--%>
                            <asp:SqlDataSource ID="sqlcontacts" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>'
                                SelectCommand="SELECT * FROM N_LKP_CONTACT_METHOD ORDER BY NAME ASC"
                                InsertCommand="INSERT INTO N_LKP_CONTACT_METHOD (NAME, IS_USED) VALUES (:NAME, :IS_USED)"
                                UpdateCommand="UPDATE N_LKP_CONTACT_METHOD SET NAME = :NAME, IS_USED = :IS_USED WHERE ID = :ID"
                                DeleteCommand="DELETE FROM N_LKP_CONTACT_METHOD WHERE ID = :ID">
                                <InsertParameters>
                                    <asp:Parameter Name="NAME" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="IS_USED" Type="String"></asp:Parameter>
                                </InsertParameters>
                                <UpdateParameters>
                                    <asp:Parameter Name="NAME" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="IS_USED" Type="String"></asp:Parameter>
                                    <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                </UpdateParameters>
                                <DeleteParameters>
                                    <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                </DeleteParameters>
                            </asp:SqlDataSource>
                        </div>
                        <dx:ASPxLabel runat="server" Text="." ForeColor="Transparent"></dx:ASPxLabel>
                        <br />
                        <br />
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxRoundPanel>
            <br />
        </div>
    </div>
</asp:Content>
