<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="services.aspx.cs" Inherits="BIIS_PORTAL.eservices.maintenance.services" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function OnRbDBClick(s, e) {
            s.StartEditRow(e.visibleIndex);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="container">

        <div class="row">

            <div class="col s12">
                <dx:ASPxGridView ID="ASPxGridView1" ClientInstanceName="ASPxGridView1" runat="server" AutoGenerateColumns="False" DataSourceID="dtServices" KeyFieldName="SERVICE_ID" OnRowInserting="ASPxGridView1_RowInserting" OnRowUpdating="ASPxGridView1_RowUpdating" OnHtmlDataCellPrepared="ASPxGridView1_HtmlDataCellPrepared">
                <Images>
                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <EditFormLayoutProperties>
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                    <SettingsItemCaptions VerticalAlign="Middle" />
                </EditFormLayoutProperties>
                <ClientSideEvents RowDblClick="OnRbDBClick" />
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
                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="15">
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
                        </Items>
                        
                    </dx:GridViewToolbar>
                </Toolbars>
                    <Columns>
                        <dx:GridViewDataTextColumn FieldName="SERVICE_ID" ReadOnly="True" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                        
                        <%--<dx:GridViewDataComboBoxColumn FieldName="OFFICE_ID" Caption="OFFICE" VisibleIndex="1">
                        <PropertiesComboBox DataSourceID="sqldtOffice" TextField="CLUSTER_NAME" ValueField="ID" Width="100%">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                <RequiredField IsRequired="true" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesComboBox>
                        </dx:GridViewDataComboBoxColumn>--%>

                        <dx:GridViewDataComboBoxColumn FieldName="OFFICE_ID" Caption="OFFICE" VisibleIndex="1">
                        <PropertiesComboBox DataSourceID="sqldtOffice" TextField="OFFICE_NAME" ValueField="OFFICE_ID" Width="100%">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                <RequiredField IsRequired="true" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesComboBox>
                        </dx:GridViewDataComboBoxColumn>

                        <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" VisibleIndex="2" Caption="SERVICE NAME">
                            <PropertiesTextEdit>
                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                <RequiredField IsRequired="true" ErrorText="Required" />
                            </ValidationSettings>
                            </PropertiesTextEdit>
                        </dx:GridViewDataTextColumn>

                        <dx:GridViewDataTextColumn FieldName="DESCRIPTION" VisibleIndex="3"></dx:GridViewDataTextColumn>

                        <dx:GridViewDataTextColumn FieldName="SERVICE_LOCATION" Caption="SERVICE LOCATION" VisibleIndex="4"></dx:GridViewDataTextColumn>

                        <dx:GridViewDataSpinEditColumn FieldName="MIN_BUSINESS_DAYS" Caption="MIN BUSINESS DAYS" VisibleIndex="5">
                            <PropertiesSpinEdit AllowNull="false" MinValue="1" MaxValue="31" ValidationSettings-RequiredField-IsRequired="true">
                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                    <RequiredField IsRequired="true" />
                                </ValidationSettings>
                            </PropertiesSpinEdit>
                        </dx:GridViewDataSpinEditColumn>

                        <dx:GridViewDataSpinEditColumn FieldName="MAX_BUSINESS_DAYS" Caption="MAX BUSINESS DAYS" VisibleIndex="6">
                            <PropertiesSpinEdit AllowNull="false" MinValue="1" MaxValue="31" ValidationSettings-RequiredField-IsRequired="true">
                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                    <RequiredField IsRequired="true" />
                                </ValidationSettings>
                            </PropertiesSpinEdit>
                        </dx:GridViewDataSpinEditColumn>

                        <%--<dx:GridViewDataComboBoxColumn FieldName="ACCOUNT_TYPE" Caption="ACCOUNT TYPE" VisibleIndex="7">
                            <PropertiesComboBox AllowNull="false">
                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                    <RequiredField IsRequired="True" />
                                </ValidationSettings>
                                <Items>
                                    <dx:ListEditItem Value="ALL" Selected="true" />
                                    <dx:ListEditItem Value="INDIVIDUAL" />
                                    <dx:ListEditItem Value="LIASON OFFICER" />
                                </Items>
                            </PropertiesComboBox>
                        </dx:GridViewDataComboBoxColumn>--%>


                        <dx:GridViewDataComboBoxColumn FieldName="ACCOUNT_TYPE_ID" Caption="ACCOUNT TYPE" VisibleIndex="7">
                        <PropertiesComboBox DataSourceID="sqlAccType" TextField="ACCOUNT_TYPE_NAME" ValueField="ACCOUNT_TYPE_ID" Width="100%">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                <RequiredField IsRequired="true" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesComboBox>
                        </dx:GridViewDataComboBoxColumn>



                       <dx:GridViewDataComboBoxColumn FieldName="IS_DELETED" Caption="STATUS" VisibleIndex="8">
                            <PropertiesComboBox AllowNull="false">
                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                    <RequiredField IsRequired="True" />
                                </ValidationSettings>
                                <Items>
                                    <dx:ListEditItem Text="ACTIVE" Value="0" Selected="true" />
                                    <dx:ListEditItem Text="INACTIVE" Value="1" />
                                </Items>
                            </PropertiesComboBox>
                        </dx:GridViewDataComboBoxColumn>
                    </Columns>
                    
                </dx:ASPxGridView>


            </div>

        </div>

    </div>

   <%-- <asp:SqlDataSource ID="sqldtOffice" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' 
        SelectCommand="SELECT ID, CLUSTER_NAME FROM DIVISION_CLUSTER WHERE CLUSTER_TYPE='OFFICE' ORDER BY CLUSTER_NAME ASC"></asp:SqlDataSource>
    --%>
    <asp:SqlDataSource ID="sqldtOffice" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient.ProviderName %>' 
        SelectCommand="SELECT OFFICE_ID, OFFICE_NAME FROM OFFICES WHERE IS_DELETED='0' ORDER BY OFFICE_NAME ASC"></asp:SqlDataSource>
    
    <asp:SqlDataSource ID="sqlAccType" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient.ProviderName %>' 
        SelectCommand="SELECT ACCOUNT_TYPE_ID, ACCOUNT_TYPE_NAME FROM ACCOUNT_TYPE WHERE IS_DELETED='0' ORDER BY ACCOUNT_TYPE_NAME ASC"></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="dtServices" ConnectionString='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient.ProviderName %>' 
        SelectCommand='SELECT * FROM "SERVICES" ORDER BY SERVICE_NAME ASC' 
        InsertCommand='INSERT INTO "SERVICES" ("OFFICE_ID", "SERVICE_NAME", "DESCRIPTION", "MIN_BUSINESS_DAYS", "MAX_BUSINESS_DAYS", "SERVICE_LOCATION", "ACCOUNT_TYPE_ID", "IS_DELETED", "DATE_CREATED") VALUES (:OFFICE_ID, :SERVICE_NAME, :DESCRIPTION, :MIN_BUSINESS_DAYS, :MAX_BUSINESS_DAYS, :SERVICE_LOCATION, :ACCOUNT_TYPE_ID, :IS_DELETED, :DATE_CREATED)' 
        UpdateCommand='UPDATE "SERVICES" SET "OFFICE_ID" = :OFFICE_ID, "SERVICE_NAME" = :SERVICE_NAME, "DESCRIPTION" = :DESCRIPTION, "MIN_BUSINESS_DAYS" = :MIN_BUSINESS_DAYS, "MAX_BUSINESS_DAYS" = :MAX_BUSINESS_DAYS, "SERVICE_LOCATION" = :SERVICE_LOCATION, "ACCOUNT_TYPE_ID" = :ACCOUNT_TYPE_ID, "IS_DELETED" = :IS_DELETED WHERE "SERVICE_ID" = :SERVICE_ID'>
        <InsertParameters>
            <asp:Parameter Name="OFFICE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="SERVICE_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="DESCRIPTION" Type="String"></asp:Parameter>
            <asp:Parameter Name="MIN_BUSINESS_DAYS" Type="String"></asp:Parameter>
            <asp:Parameter Name="MAX_BUSINESS_DAYS" Type="String"></asp:Parameter>
            <asp:Parameter Name="SERVICE_LOCATION" Type="String"></asp:Parameter>
            <asp:Parameter Name="ACCOUNT_TYPE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="IS_DELETED" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="OFFICE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="SERVICE_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="DESCRIPTION" Type="String"></asp:Parameter>
            <asp:Parameter Name="MIN_BUSINESS_DAYS" Type="String"></asp:Parameter>
            <asp:Parameter Name="MAX_BUSINESS_DAYS" Type="String"></asp:Parameter>
            <asp:Parameter Name="SERVICE_LOCATION" Type="String"></asp:Parameter>
            <asp:Parameter Name="ACCOUNT_TYPE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="IS_DELETED" Type="String"></asp:Parameter>
            <asp:Parameter Name="SERVICE_ID" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>


</asp:Content>
