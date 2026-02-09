<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="spo-manage-office.aspx.cs" Inherits="BIIS_PORTAL.spo.spo_manage_office" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <dx:ASPxGridView Width="100%" runat="server" ID="gvspooffice" ClientInstanceName="gvspooffice" DataSourceID="sqlspooffice" KeyFieldName="OFFICE_ID" OnRowInserting="gvspooffice_RowInserting" OnRowDeleting="gvspooffice_RowDeleting">
                <Toolbars>
                    <dx:GridViewToolbar ItemAlign="Left">
                        <Items>
                            <dx:GridViewToolbarItem BeginGroup="true" >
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
                <SettingsBehavior AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true"/>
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
                    <dx:GridViewDataTextColumn FieldName="OFFICE_ID" Caption="OFFICE ID">
                        <EditFormSettings Visible="false"/>
                    </dx:GridViewDataTextColumn>
                   <dx:GridViewDataTextColumn FieldName="OFFICE_NAME" Caption="OFFICE NAME">
                        <EditFormSettings Visible="True"/>
                    </dx:GridViewDataTextColumn>
                </Columns>
            </dx:ASPxGridView>
        </div>
    </div>

    <asp:SqlDataSource ID="sqlspooffice" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SPO_OracleDataAccessClient.ProviderName %>'
        SelectCommand="SELECT OFFICE_ID, OFFICE_NAME FROM OFFICE_LOOKUP"
        InsertCommand="INSERT INTO OFFICE_LOOKUP (OFFICE_ID, OFFICE_NAME) VALUES (:OFFICE_ID, :OFFICE_NAME)"
        UpdateCommand="UPDATE OFFICE_LOOKUP SET OFFICE_NAME = :OFFICE_NAME WHERE OFFICE_ID = :OFFICE_ID"
        DeleteCommand="DELETE FROM OFFICE_LOOKUP WHERE OFFICE_ID = :OFFICE_ID">
        <InsertParameters>
            <asp:Parameter Name="OFFICE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="OFFICE_NAME" Type="String"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="OFFICE_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="OFFICE_ID" Type="String"></asp:Parameter>
        </UpdateParameters>
        <DeleteParameters>
            <asp:Parameter Name="OFFICE_ID" Type="String"></asp:Parameter>
        </DeleteParameters>
    </asp:SqlDataSource>
</asp:Content>
