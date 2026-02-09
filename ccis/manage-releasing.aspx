<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-releasing.aspx.cs" Inherits="BIIS_PORTAL.ccis.manage_releasing" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12 m8 l6">
            <dx:ASPxGridView ID="grdvwForReleasing" ClientInstanceName="grdvwForReleasing" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcForReleasing" KeyFieldName="APPLIC_ID" OnCustomButtonCallback="grdvwForReleasing_CustomButtonCallback">
                <ClientSideEvents EndCallback="function(s,e) { clbkpnlDisplaying.PerformCallback(); } " />
                <Images>
                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                <SettingsLoadingPanel ImagePosition="Top" />
                <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" EnableRowHotTrack="true"  />
                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <SettingsPopup>
                    <HeaderFilter Height="350" Width="250" />
                </SettingsPopup>
                <SettingsSearchPanel CustomEditorID="txtSearch" />
                <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                <Styles>
                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                </Styles>
                <Toolbars>
                    <dx:GridViewToolbar   Visible="true">
                        <Items>
                            <dx:GridViewToolbarItem>
                                <Template>
                                    <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Applic ID, Name"></dx:ASPxButtonEdit>
                                </Template>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <Columns>
                    <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="Applic ID"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="DATERCVD" Caption="Received"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="APPLIC_DESC" Caption="Type"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Name"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="CTRY_CITZ" Caption="Citz"></dx:GridViewDataTextColumn>
                    <dx:GridViewCommandColumn Caption="&#xf045; Display">
                        <CustomButtons>
                            <dx:GridViewCommandColumnCustomButton Text="&#xf26c;">
                                <Styles>
                                    <Style Font-Bold="true" Font-Size="Larger"></Style>
                                </Styles>
                            </dx:GridViewCommandColumnCustomButton>

                        </CustomButtons>
                    </dx:GridViewCommandColumn>
                </Columns>
            </dx:ASPxGridView>

        </div>
        <div class="col s12 m4 l6">
            <span class="flow-text"><i class="fa fa-tv"></i> DISPLAYING:</span>
            <dx:ASPxCallbackPanel ID="clbkpnlDisplaying" ClientInstanceName="clbkpnlDisplaying" runat="server" Width="100%" OnCallback="clbkpnlDisplaying_Callback">
                <PanelCollection>
                    <dx:PanelContent>
                        <dx:ASPxGridView ID="grdvwDisplaying" ClientInstanceName="grdvwDisplaying" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcDisplaying" KeyFieldName="ID" OnCustomButtonCallback="grdvwDisplaying_CustomButtonCallback">
                            <ClientSideEvents EndCallback="function(s,e) { clbkpnlDisplaying.PerformCallback(); } " />
                            <Images>
                                <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                            </Images>
                            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                            <SettingsLoadingPanel ImagePosition="Top" />
                            <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" EnableRowHotTrack="true"  AllowSort="false" />
                            <SettingsPager AlwaysShowPager="false" Mode="ShowAllRecords"></SettingsPager>
                            <SettingsPopup>
                                <HeaderFilter Height="350" Width="250" />
                            </SettingsPopup>
                            <Styles>
                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                            </Styles>
                            <Columns>
                                <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="Applic ID"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Name"></dx:GridViewDataTextColumn>
                                <dx:GridViewCommandColumn Caption=" " Width="80">
                                    <CustomButtons>
                                        <dx:GridViewCommandColumnCustomButton ID="btnDone" Text="&#xf00c;">
                                            <Styles>
                                                <Style Font-Bold="true" Font-Size="Larger"></Style>
                                            </Styles>
                                        </dx:GridViewCommandColumnCustomButton>
                                    </CustomButtons>
                                </dx:GridViewCommandColumn>
                            </Columns>
                        </dx:ASPxGridView>
                        <br />
                        <br />
                        <span class="flow-text"><i class="fa fa-check"></i> DONE:</span>
                        <dx:ASPxGridView ID="grdvwDone" ClientInstanceName="grdvwDone" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcDone" KeyFieldName="ID" OnCustomButtonCallback="grdvwDone_CustomButtonCallback">
                            <ClientSideEvents EndCallback="function(s,e) { clbkpnlDisplaying.PerformCallback(); } " />
                            <Images>
                                <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                            </Images>
                            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                            <SettingsLoadingPanel ImagePosition="Top" />
                            <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" EnableRowHotTrack="true"  AllowSort="false" />
                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                            </SettingsPager>
                            <SettingsPopup>
                                <HeaderFilter Height="350" Width="250" />
                            </SettingsPopup>
                            <Styles>
                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                            </Styles>
                            <Columns>
                                <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="Applic ID"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Name"></dx:GridViewDataTextColumn>
                                <dx:GridViewCommandColumn Caption=" " Width="80">
                                    <CustomButtons>
                                        <dx:GridViewCommandColumnCustomButton Text="&#xf26c;">
                                            <Styles>
                                                <Style Font-Bold="true" Font-Size="Larger"></Style>
                                            </Styles>
                                        </dx:GridViewCommandColumnCustomButton>
                                    </CustomButtons>
                                </dx:GridViewCommandColumn>
                            </Columns>
                        </dx:ASPxGridView>
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>

        </div>
    </div>


    <asp:SqlDataSource ID="datasrcForReleasing" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_CCIS_OracleDataAccessClient %>' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_CCIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM CCS_APPLIC WHERE STATUS_CODE = 051 AND APPLIC_CODE IN (160, 161, 162) ORDER BY "APPLIC_ID"'></asp:SqlDataSource>

    <asp:SqlDataSource ID="datasrcDisplaying" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_CCIS_OracleDataAccessClient %>' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_CCIS_OracleDataAccessClient.ProviderName %>'></asp:SqlDataSource>

    <asp:SqlDataSource ID="datasrcDone" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:BI_CCIS_OracleDataAccessClient %>' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_CCIS_OracleDataAccessClient.ProviderName %>'></asp:SqlDataSource>

</asp:Content>
