<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="local-holidays.aspx.cs" Inherits="BIIS_PORTAL.eservices.local_holidays" %>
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

                <dx:ASPxGridView ID="gridLocalHoliday" ClientInstanceName="gridLocalHoliday" runat="server" AutoGenerateColumns="False" DataSourceID="dtLocalHolidays" KeyFieldName="HOLIDAY_ID" OnRowInserting="gridLocalHoliday_RowInserting" OnRowUpdating="gridLocalHoliday_RowUpdating" OnHtmlDataCellPrepared="gridLocalHoliday_HtmlDataCellPrepared">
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
                        <dx:GridViewDataTextColumn FieldName="HOLIDAY_ID" ReadOnly="True" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>

                        <dx:GridViewDataComboBoxColumn FieldName="OFFICE_ID" Caption="OFFICE" VisibleIndex="1">
                        <PropertiesComboBox DataSourceID="sqldtOffice" TextField="OFFICE_NAME" ValueField="OFFICE_ID" Width="100%">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                <RequiredField IsRequired="true" ErrorText="Required" />
                            </ValidationSettings>
                        </PropertiesComboBox>
                        </dx:GridViewDataComboBoxColumn>

                        <dx:GridViewDataTextColumn FieldName="HOLIDAY_NAME" VisibleIndex="2" Caption="HOLIDAY NAME">
                            <PropertiesTextEdit>
                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                <RequiredField IsRequired="true" ErrorText="Required" />
                            </ValidationSettings>
                            </PropertiesTextEdit>
                        </dx:GridViewDataTextColumn>

                        <dx:GridViewDataDateColumn FieldName="HOLIDAY_DATE" VisibleIndex="3" Caption="HOLIDAY DATE">
                            <PropertiesDateEdit>
                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                    <RequiredField IsRequired="true" />
                                </ValidationSettings>
                            </PropertiesDateEdit>
                        </dx:GridViewDataDateColumn>

                        <dx:GridViewDataComboBoxColumn FieldName="IS_DELETED" Caption="STATUS" VisibleIndex="4">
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

    <%--<asp:SqlDataSource ID="sqldtOffice" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' 
        SelectCommand="SELECT ID, CLUSTER_NAME FROM DIVISION_CLUSTER WHERE CLUSTER_TYPE='OFFICE' ORDER BY CLUSTER_NAME ASC"></asp:SqlDataSource>--%>
    
    <asp:SqlDataSource ID="sqldtOffice" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient.ProviderName %>' 
        SelectCommand="SELECT OFFICE_ID, OFFICE_NAME FROM OFFICES WHERE IS_DELETED='0' ORDER BY OFFICE_NAME ASC"></asp:SqlDataSource>
    
    <asp:SqlDataSource runat="server" ID="dtLocalHolidays" ConnectionString='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient.ProviderName %>' 
        SelectCommand='SELECT * FROM "HOLIDAYS" ORDER BY HOLIDAY_DATE DESC' 
        InsertCommand='INSERT INTO "HOLIDAYS" ("OFFICE_ID", "HOLIDAY_NAME", "HOLIDAY_DATE","IS_DELETED", "DATE_CREATED") VALUES (:OFFICE_ID, :HOLIDAY_NAME, :HOLIDAY_DATE, :IS_DELETED, :DATE_CREATED)' 
        UpdateCommand='UPDATE "HOLIDAYS" SET "OFFICE_ID" = :OFFICE_ID, "HOLIDAY_NAME" = :HOLIDAY_NAME, "HOLIDAY_DATE" = :HOLIDAY_DATE, "IS_DELETED" = :IS_DELETED WHERE "HOLIDAY_ID" = :HOLIDAY_ID'>
        <InsertParameters>
            <asp:Parameter Name="OFFICE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="HOLIDAY_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="HOLIDAY_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="IS_DELETED" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="OFFICE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="HOLIDAY_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="HOLIDAY_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="IS_DELETED" Type="String"></asp:Parameter>
            <asp:Parameter Name="HOLIDAY_ID" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>


</asp:Content>
