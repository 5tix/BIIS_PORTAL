<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="cancel-appointment.aspx.cs" Inherits="BIIS_PORTAL.eservices.cancel_appointment" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function OnRbDBClick(s, e) {
            s.StartEditRow(e.visibleIndex);
        }
    </script>

    <style>
        input, textarea{
            color:#333333 !important;
            font-weight:bold !important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="container">

        <div class="row">

            <div class="col s12">

                <dx:ASPxGridView ID="grid1" ClientInstanceName="grid1" runat="server" AutoGenerateColumns="False" DataSourceID="dtTransactions" KeyFieldName="TRANSACTION_ID" OnRowUpdating="grid1_RowUpdating" OnHtmlDataCellPrepared="grid1_HtmlDataCellPrepared">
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
                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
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
                            
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                    <Columns>
                        <dx:GridViewDataTextColumn FieldName="TRANSACTION_ID" ReadOnly="True" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>

                        <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" VisibleIndex="1" ReadOnly="true" Caption="REFERENCE NO"></dx:GridViewDataTextColumn>

                        <dx:GridViewDataTextColumn FieldName="USERNAME" VisibleIndex="2" ReadOnly="true" Caption="EMAIL"></dx:GridViewDataTextColumn>

                        <dx:GridViewDataTextColumn FieldName="APPOINTMENT_DATE" VisibleIndex="3" ReadOnly="true" Caption="APPOINTMENT DATE"></dx:GridViewDataTextColumn>

                        <dx:GridViewDataComboBoxColumn FieldName="IS_DELETED" Caption="STATUS" VisibleIndex="4">
                            <PropertiesComboBox AllowNull="false">
                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                    <RequiredField IsRequired="True" />
                                </ValidationSettings>
                                <Items>
                                    <dx:ListEditItem Text="ACTIVE" Value="0"/>
                                    <dx:ListEditItem Text="INACTIVE" Value="1" />
                                </Items>
                            </PropertiesComboBox>
                        </dx:GridViewDataComboBoxColumn>

                    </Columns>
                    
                </dx:ASPxGridView>

            </div>

        </div>

    </div>

    <asp:SqlDataSource runat="server" ID="dtTransactions" ConnectionString='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient.ProviderName %>' 
        SelectCommand='SELECT t.TRANSACTION_ID, t.REFERENCE_NO, u.USERNAME, a.APPOINTMENT_DATE, t.IS_DELETED FROM TRANSACTIONS t LEFT JOIN USERS u ON u.USER_ID=t.USER_ID LEFT JOIN APPOINTMENTS a ON a.APPOINTMENT_ID = T.APPOINTMENT_ID' 
        UpdateCommand='UPDATE TRANSACTIONS SET IS_DELETED = :IS_DELETED WHERE TRANSACTION_ID = :TRANSACTION_ID'>
        
        <UpdateParameters>
            <asp:Parameter Name="IS_DELETED" Type="String"></asp:Parameter>
            <asp:Parameter Name="TRANSACTION_ID" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>


</asp:Content>
