<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="swpmain.aspx.cs" Inherits="BIIS_PORTAL.swp.swpmain" %>


<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style type="text/css">
        dxrd-toolbar-wrapper dxrdp-toolbar-scrollable dx-scrollable dx-scrollview dx-scrollable-customizable-scrollbars dx-scrollable-horizontal dx-scrollable-simulated dx-visibility-change-handler {
            font-family: 'Times New Roman';
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <dx:ASPxCallbackPanel runat="server" ID="cbpmain" ClientInstanceName="cbpmain" OnCallback="cbpmain_Callback">
                <SettingsLoadingPanel ImagePosition="Bottom" />
                <PanelCollection>
                    <dx:PanelContent>
                        <dx:ASPxGridView EnableRowsCache="true" runat="server" ID="gridswpmain" ClientInstanceName="gridswpmain">
                            <Toolbars>
                                <dx:GridViewToolbar ItemAlign="Left">
                                    <Items>
                                        <dx:GridViewToolbarItem BeginGroup="true">
                                            <Template>
                                                <div class="col s12 row">
                                                    <div class="pull-left">
                                                        <dx:ASPxButtonEdit ID="tbToolbarSearch" runat="server" NullText="Search" Height="100%" Width="400px">
                                                            <Buttons>
                                                                <dx:SpinButtonExtended Image-IconID="find_find_16x16gray" />
                                                            </Buttons>
                                                        </dx:ASPxButtonEdit>
                                                    </div>
                                                    <div class="pull-right">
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
                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10"  ShowEmptyDataRows="true">
                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                            </SettingsPager>
                            <SettingsSearchPanel Visible="true" />
                            <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                            <Styles>
                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                <SearchPanel CssClass="col l4 s12"></SearchPanel>
                            </Styles>
                            <Columns>
                                <dx:GridViewDataTextColumn FieldName="APPLIC_ID" VisibleIndex="1" Caption="APPLIC NO." SortIndex="0" SortOrder="Descending"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="SWP_NO" VisibleIndex="1" Caption="SWP NO."></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="FULLANAME" VisibleIndex="1" Caption="FULLNAME"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="CTRY_NAME" VisibleIndex="1" Caption="COUNTRY"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="BDATE" VisibleIndex="1" Caption="BIRTHDATE"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="GENDER" VisibleIndex="1" Caption="SEX"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="PET_NAME" VisibleIndex="1" Caption="PETITIONER"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="MORDATE" VisibleIndex="1" Caption="OR DATE"></dx:GridViewDataDateColumn>

                                <dx:GridViewDataTextColumn FieldName="ADDRESS" Visible="false"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="NATURE" Visible="false"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="PETADDRESS" Visible="false"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="POSITION" Visible="false"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="MORNO" Visible="false"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="EORNO" Visible="false"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="VALIDFROM" Visible="false"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="VALIDUNTIL" Visible="false"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="DATERCVD" Visible="false"></dx:GridViewDataTextColumn>
                            </Columns>
                            <ClientSideEvents RowDblClick="function(){ ppc_print.Show(); cbp_print.PerformCallback(); }" />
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

            <dx:ASPxPopupControl runat="server" ID="ppc_print" ClientInstanceName="ppc_print" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowOnPageLoad="false" HeaderText="Card Preview" Width="965px" Height="720px">
                <ContentCollection>
                    <dx:PopupControlContentControl>
                        <div class="col s12 row" style="height: 650px">
                            <dx:ASPxCallbackPanel runat="server" ID="cbp_print" ClientInstanceName="cbp_print" Height="100%" OnCallback="cbp_print_Callback">
                                <SettingsLoadingPanel Enabled="false" />
                                <PanelCollection>
                                    <dx:PanelContent>
                                        <dx:ASPxSplitter runat="server" Height="100%">
                                            <Panes>
                                                <dx:SplitterPane ContentUrl="carddesign/printpopup.aspx">
                                                </dx:SplitterPane>
                                            </Panes>
                                        </dx:ASPxSplitter>
                                    </dx:PanelContent>
                                </PanelCollection>
                            </dx:ASPxCallbackPanel>
                        </div>
                        <div class="col s12 row">
                            <dx:ASPxLabel runat="server" Text="IMAGE UPLOAD"></dx:ASPxLabel>
                        </div>
                        <div class="col s12 row">
                            <dx:ASPxUploadControl runat="server" ID="uploadtest" ClientInstanceName="uploadtest" ShowProgressPanel="true" OnFileUploadComplete="uploadtest_FileUploadComplete">
                                <ClientSideEvents FileUploadComplete="function(){  ppc_print.Show(); cbp_print.PerformCallback(); }" />
                                <ValidationSettings AllowedFileExtensions=".jpg,.jpeg,.jpe,.gif">
                                </ValidationSettings>
                            </dx:ASPxUploadControl>

                        </div>
                        <div class="col s12 pull-right">
                            <dx:ASPxButton runat="server" ID="btntest" ClientInstanceName="btntest" Text="Upload" AutoPostBack="false">
                                <ClientSideEvents Click="function(){ uploadtest.Upload(); }" />
                            </dx:ASPxButton>
                        </div>
                    </dx:PopupControlContentControl>
                </ContentCollection>
            </dx:ASPxPopupControl>
        </div>
    </div>

    <%-- <asp:SqlDataSource EnableCaching="true" ID="sql_swp" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SWP_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SWP_OracleDataAccessClient.ProviderName %>'
        SelectCommand="SELECT * FROM IDPRINTING_MSTR"></asp:SqlDataSource>--%>
    <asp:SqlDataSource ID="sqlports" runat="server" ConnectionString='<%$ ConnectionStrings:BI_SWP_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_SWP_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM LOCATION WHERE TABLE_NAME IS NOT NULL AND PASSWORD IS NOT NULL ORDER BY LOCATION_NAME ASC'></asp:SqlDataSource>
</asp:Content>
