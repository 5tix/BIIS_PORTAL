<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="swpapproval.aspx.cs" Inherits="BIIS_PORTAL.swp.swpapproval" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxTextBox runat="server" ID="tbcallback" ClientInstanceName="tbcallback" ClientVisible="false"></dx:ASPxTextBox>
    <div class="col s12 row">
        <dx:ASPxCallbackPanel runat="server" ID="cbpmain" ClientInstanceName="cbpmain" OnCallback="cbpmain_Callback">
            <SettingsLoadingPanel ImagePosition="Bottom" />
            <PanelCollection>
                <dx:PanelContent>
                    <dx:ASPxGridView runat="server" ID="gridmain" ClientInstanceName="gridmain" KeyFieldName="APPLIC_ID" EnableRowsCache="true">
                        <Toolbars>
                            <dx:GridViewToolbar ItemAlign="Left">
                                <Items>
                                    <dx:GridViewToolbarItem BeginGroup="true">
                                        <Template>
                                            <div class="col s12 row">
                                                <div class="pull-left">
                                                    <dx:ASPxButtonEdit runat="server" ID="tbToolbarSearch" ClientInstanceName="tbToolbarSearch" NullText="Search" Height="100%" Width="400px">
                                                        <Buttons>
                                                            <dx:SpinButtonExtended Image-IconID="find_find_16x16gray" />
                                                        </Buttons>
                                                    </dx:ASPxButtonEdit>
                                                </div>
                                                <div class="pull-right">
                                                    <dx:ASPxButton runat="server" Text="&#xf02f; Print" AutoPostBack="false" CssClass="btn-flat" Height="59px">
                                                        <ClientSideEvents Click="function(){ tbcallback.SetText('print'); ppcprint.Show(); cbpprint.PerformCallback(); }" />
                                                    </dx:ASPxButton>
                                                    <dx:ASPxButton runat="server" Text="&#xf046; Approve" AutoPostBack="false" CssClass="btn-flat" Height="59px">
                                                        <ClientSideEvents Click="function(){ tbcallback.SetText('approve'); cbpprint.PerformCallback(); gridmain.Refresh(); }" />
                                                    </dx:ASPxButton>
                                                    <dx:ASPxButton runat="server" Text="&#xf00d; Disapprove" AutoPostBack="false" CssClass="btn-flat" Height="59px">
                                                        <ClientSideEvents Click="function(){ tbcallback.SetText('disapprove'); cbpprint.PerformCallback(); gridmain.Refresh(); }" />
                                                    </dx:ASPxButton>
                                                    <dx:ASPxButton runat="server" Text="&#xf013; Subport" AutoPostBack="false" CssClass="btn-flat" Height="59px">
                                                        <ClientSideEvents Click="function(){ ppcsettings.Show(); }" />
                                                    </dx:ASPxButton>
                                                </div>
                                            </div>
                                        </Template>
                                    </dx:GridViewToolbarItem>
                                </Items>
                            </dx:GridViewToolbar>
                        </Toolbars>
                        <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                        <Paddings Padding="19" />
                        <SettingsEditing Mode="EditForm" EditFormColumnCount="3">
                        </SettingsEditing>
                        <EditFormLayoutProperties>
                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                            <SettingsItemCaptions VerticalAlign="Middle" />
                        </EditFormLayoutProperties>
                        <SettingsLoadingPanel ImagePosition="Top" />
                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                        <SettingsBehavior AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" />

                        <SettingsCommandButton>
                            <EditButton Text="&#xf114;">
                                <Styles>
                                    <Style ForeColor="Black" Font-Size="20px" Font-Names="FontAwesome"></Style>
                                </Styles>
                            </EditButton>
                        </SettingsCommandButton>
                        <SettingsEditing EditFormColumnCount="1"></SettingsEditing>
                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10" ShowEmptyDataRows="true">
                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                        </SettingsPager>
                        <SettingsSearchPanel Visible="true" />
                        <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                        <Styles>
                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                        </Styles>
                        <Columns>
                            <dx:GridViewCommandColumn ShowSelectCheckbox="true" SelectAllCheckboxMode="Page" Width="75"></dx:GridViewCommandColumn>
                            <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="Applic No."></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="LASTNAME" Caption="Lastname" SortIndex="0" SortOrder="Ascending"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="FIRSTNAME" Caption="Firstname" SortIndex="1" SortOrder="Ascending"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataDateColumn FieldName="BDATE" Caption="Birthdate"></dx:GridViewDataDateColumn>
                            <dx:GridViewDataTextColumn FieldName="CTRY_CITZ" Caption="CITIZENSHIP"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="GENDER" Caption="Sex"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataDateColumn FieldName="VALIDFROM" Caption="Valid From"></dx:GridViewDataDateColumn>
                            <dx:GridViewDataDateColumn FieldName="VALIDUNTIL" Caption="Valid Until"></dx:GridViewDataDateColumn>
                            <dx:GridViewDataTextColumn FieldName="PET_NAME" Caption="Petitioner"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="REP_NAME" Caption="Representative"></dx:GridViewDataTextColumn>
                        </Columns>
                    </dx:ASPxGridView>
                </dx:PanelContent>
            </PanelCollection>
        </dx:ASPxCallbackPanel>

        <dx:ASPxPopupControl runat="server" ID="ppcsettings" ClientInstanceName="ppcsettings" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowOnPageLoad="true" HeaderText="Options" Width="400px" Height="250px" AllowDragging="true">
            <ContentCollection>
                <dx:PopupControlContentControl>
                    <div class="col s12 row">
                        <div class="col s12 row">
                            <dx:ASPxLabel runat="server" Text="SUBPORT SELECTION"></dx:ASPxLabel>
                        </div>
                        <div class="col s12 row">
                            <dx:ASPxComboBox runat="server" ID="cmbports" ClientInstanceName="cmbports" DataSourceID="sqlports" ValueField="LOCATION_NAME" Width="100%" SelectedIndex="0">
                            </dx:ASPxComboBox>
                        </div>
                        <div class="col s12 row">
                            <dx:ASPxButton runat="server" Text="Change Selection" AutoPostBack="false" Width="100%">
                                <ClientSideEvents Click="function(){ cbpmain.PerformCallback(); }" />
                            </dx:ASPxButton>
                        </div>
                    </div>
                </dx:PopupControlContentControl>
            </ContentCollection>
        </dx:ASPxPopupControl>

        <dx:ASPxPopupControl runat="server" ID="ppcprint" ClientInstanceName="ppcprint" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowOnPageLoad="false" HeaderText="Print Card" Width="965px" Height="720px">
            <ContentCollection>
                <dx:PopupControlContentControl>
                    <dx:ASPxCallbackPanel runat="server" ID="cbpprint" ClientInstanceName="cbpprint" Height="100%" OnCallback="cbpprint_Callback">
                        <SettingsLoadingPanel Enabled="false" />
                        <PanelCollection>
                            <dx:PanelContent>
                                <dx:ASPxSplitter runat="server" Height="100%">
                                    <Panes>
                                        <dx:SplitterPane ContentUrl="transmittal/transmittalpopup.aspx">
                                        </dx:SplitterPane>
                                    </Panes>
                                </dx:ASPxSplitter>
                            </dx:PanelContent>
                        </PanelCollection>
                    </dx:ASPxCallbackPanel>
                </dx:PopupControlContentControl>
            </ContentCollection>
        </dx:ASPxPopupControl>
    </div>
    <asp:SqlDataSource ID="sqlports" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SWP_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SWP_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM LOCATION WHERE TABLE_NAME IS NOT NULL AND PASSWORD IS NOT NULL ORDER BY LOCATION_NAME ASC'></asp:SqlDataSource>
</asp:Content>
