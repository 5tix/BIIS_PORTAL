<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="DeroImage.aspx.cs" Inherits="BIIS_PORTAL.cqss.DeroImage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

    <script type="text/javascript">


        function get_reference_no(s, e) {
            var i = e.visibleIndex;
            var btnId2 = e.buttonID;
            gridDeroResult.GetRowValues(i, 'REFERENCE_NUMBER', function OnGetRowValues(values) {
            });
            cb_getdocumentpath.PerformCallback();
            alert('pumasok sa callback');
        }

        function _printed(s, e) {
            /// pag new window
            window.open('ImageSlider.aspx');


            //var reportPath = 'ImageSlider.aspx'
            //popup_image_view.Show();
            //popup_image_view.SetContentUrl(reportPath);

            //{
            //   // popup_image_view.Hide();
            //}

        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">   

    <br />
    <div class="row">
        <div class="col s6 offset-s3">
            <div class="col l9 m4 s6">
                <dx:ASPxTextBox runat="server" ID="txt_searchName" Caption="" AutoPostBack="false" ClientInstanceName="txt_searchName" NullText="&#xf002; Name or Reference No......." Font-Bold="true" Font-Size="Larger" Width="100%">
                </dx:ASPxTextBox>
            </div>
            <div class="col l3 m4 s6">
                <dx:ASPxButton runat="server" ID="cmdSearch" ClientInstanceName="cmdSearch" Height="60px" Text="SEARCH" Width="30%" AutoPostBack="false" CausesValidation="false">
                    <ClientSideEvents Click="function (s,e) { cb_search.PerformCallback(); }" />
                </dx:ASPxButton>
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col s12">
            <dx:ASPxCallback runat="server" ID="cb_getdocumentpath" ClientInstanceName="cb_getdocumentpath" OnCallback="cb_getdocumentpath_Callback">
                <ClientSideEvents CallbackComplete="_printed" />
            </dx:ASPxCallback>
            <dx:ASPxCallbackPanel runat="server" ID="cb_search" ClientInstanceName="cb_search" OnCallback="cb_search_Callback">
                <PanelCollection>
                    <dx:PanelContent>
                        <dx:ASPxGridView runat="server" ID="gridDeroResult" Images-LoadingPanel-Width="50px" Width="100%" DataSourceID="Sql_filePath" KeyFieldName="FOLDER_NUMBER" ClientInstanceName="gridDeroResult">
                            <ClientSideEvents CustomButtonClick="get_reference_no" />
                            <EditFormLayoutProperties>
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                            </EditFormLayoutProperties>
                            <SettingsLoadingPanel Mode="Disabled" ShowImage="false" />
                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                            <Settings GridLines="Horizontal" ColumnMinWidth="90" />
                            <SettingsLoadingPanel ShowImage="true" Mode="ShowAsPopup" ImagePosition="Top" />
                            <Images>
                                <LoadingPanel Url="../assets/images/rolling.svg">
                                </LoadingPanel>
                            </Images>
                            <SettingsCommandButton>
                                <CancelButton Text="Cancel">
                                    <Styles>
                                        <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                    </Styles>
                                </CancelButton>
                                <UpdateButton Text=" Save">
                                    <Styles>
                                        <Style CssClass="fa fa-save pull-right"></Style>
                                    </Styles>
                                </UpdateButton>
                            </SettingsCommandButton>
                            <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                            <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager">
                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                            </SettingsPager>
                            <SettingsSearchPanel CustomEditorID="txtSearch" />
                            <Styles>
                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                <Footer Font-Bold="true" Font-Names="Tahoma" Font-Size="Large"></Footer>
                            </Styles>
                            <SettingsDetail ShowDetailRow="false" ShowDetailButtons="false" AllowOnlyOneMasterRowExpanded="true" />
                            <Toolbars>
                                <dx:GridViewToolbar Visible="true">
                                    <Items>
                                        <dx:GridViewToolbarItem>
                                            <Template>
                                                <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                            </Template>
                                        </dx:GridViewToolbarItem>
                                        <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                            <Items>
                                                <dx:GridViewToolbarItem Name="ExportToPDF" Text="&#xf1c1; PDF" DisplayMode="Text" />
                                                <dx:GridViewToolbarItem Name="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                                <dx:GridViewToolbarItem Name="ExportToXLS" Text="&#xf1c3; XLS" />
                                            </Items>
                                        </dx:GridViewToolbarItem>
                                    </Items>
                                </dx:GridViewToolbar>
                            </Toolbars>
                            <Columns>

                                <dx:GridViewDataTextColumn Caption="DOCUMENT TYPE" FieldName="FOLDER_NUMBER" Visible="false"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn Caption="DOCUMENT TYPE" FieldName="RECORD_TYPE" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn Caption="DOCUMENT SUB TYPE" FieldName="RECORD_SUB_TYPE" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn Caption="SUBJECT PROFILE" FieldName="SUBJECT_PROFILE" CellStyle-Font-Bold="true" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn Caption="REFERENCE NUMBER" FieldName="REFERENCE_NUMBER" CellStyle-Font-Bold="true" SortOrder="Ascending" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn Caption="NO. OF PAGES" FieldName="NUMBER_OF_PAGES" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn Caption="DOCUMENT PATH" FieldName="DOCUMENT_PATH" CellStyle-Font-Bold="true" Visible="false" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                <dx:GridViewCommandColumn VisibleIndex="6" Caption="&#xf085;">
                                    <HeaderStyle HorizontalAlign="Center" />
                                    <CustomButtons>
                                        <dx:GridViewCommandColumnCustomButton ID="btnSEL" Text="&#xf1c5;">
                                            <Styles>
                                                <Style Font-Size="20px" ForeColor="ActiveCaptionText"></Style>
                                            </Styles>
                                        </dx:GridViewCommandColumnCustomButton>
                                    </CustomButtons>
                                </dx:GridViewCommandColumn>

                            </Columns>
                        </dx:ASPxGridView>

                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>




            <%-- for image view --%>

            <%--   <dx:ASPxPopupControl ID="popup_image_view" runat="server" Modal="True" ScrollBars="Vertical" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="popup_image_view" EnableViewState="False" HeaderText="Dero Image" HeaderStyle-Font-Size="25px" HeaderStyle-HorizontalAlign="Center" Height="700px" Width="1400px" ShowHeader="True" CloseAction="OuterMouseClick" AutoUpdatePosition="True" ShowCloseButton="False" EnableCallbackAnimation="True" ShowOnPageLoad="False" CssClass="popup-panel" ModalBackgroundStyle-Opacity="-1">
                <HeaderStyle CssClass="popup-header" />
                <ContentCollection>
                    <dx:PopupControlContentControl runat="server">--%>

            <%-- <div style="width: 980px" class="center-block">
                            <dx:ASPxLabel runat="server" Font-Size="50px" Font-Bold="true" ID="reference_no"></dx:ASPxLabel>
                            <div class="col-md-8">

                                <div class="pull-right">

                                    <a href="../">../</a>
                                    <dx:ASPxButton ID="btn_back" ClientInstanceName="btn_back" AutoPostBack="false" runat="server" Text="&#xf060; Back">
                                        <ClientSideEvents Click="function (s,e) { window.close(); }" />
                                    </dx:ASPxButton>

                                    <dx:ASPxButton ID="btn_print" ClientInstanceName="btn_print" AutoPostBack="false" runat="server" Text=" Print Image">
                                        <ClientSideEvents Click="function (s,e) { cb_print.PerformCallback(); }" />
                                    </dx:ASPxButton>

                                    <dx:ASPxButton ID="btn_download" ClientInstanceName="btn_download" AutoPostBack="false" ClientVisible="false" runat="server" Text="&#xf019; Download Image"></dx:ASPxButton>

                                    <dx:ASPxButton ID="btn_search" ClientInstanceName="btn_search" AutoPostBack="false" ClientVisible="false" runat="server" Text="&#xf002; Search">
                                    </dx:ASPxButton>

                                    <dx:ASPxCallback runat="server" ID="cb_print" ClientInstanceName="cb_print" OnCallback="cb_print_Callback">
                                        <ClientSideEvents EndCallback="function (s, e) {  window.open('print.aspx','_blank')  }" />
                                    </dx:ASPxCallback>
                                </div>
                            </div>
                        </div>
                        <dx:ASPxFormLayout runat="server" Width="100%">
                            <Items>
                                <dx:LayoutGroup Caption="" HorizontalAlign="Center">
                                    <Items>
                                        <dx:LayoutItem Caption="">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxImageSlider ID="imageSliderDero" runat="server" ClientInstanceName="imageSliderDero" Width="921" Height="800px">
                                                        <SettingsImageArea ImageSizeMode="ActualSizeOrFit" ShowItemText="False" ItemTextVisibility="None" AnimationType="Fade" NavigationDirection="Horizontal"></SettingsImageArea>
                                                        <SettingsNavigationBar Position="Right" PagingMode="Page" ThumbnailsNavigationButtonPosition="Outside"></SettingsNavigationBar>
                                                        <SettingsBehavior AllowMouseWheel="true" />
                                                    </dx:ASPxImageSlider>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                    </Items>
                                </dx:LayoutGroup>
                            </Items>
                        </dx:ASPxFormLayout>--%>


            <%--    </dx:PopupControlContentControl>
                </ContentCollection>
            </dx:ASPxPopupControl>--%>





            <%-- end image view --%>
        </div>
    </div>
    <asp:SqlDataSource runat="server" ID="Sql_filePath" ConnectionString='<%$ ConnectionStrings:DRVS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:DRVS_OracleDataAccessClient.ProviderName %>' SelectCommand=''></asp:SqlDataSource>
</asp:Content>
