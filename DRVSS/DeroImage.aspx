<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="DeroImage.aspx.cs" Inherits="BIIS_PORTAL.DeroImage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

    <script type="text/javascript">


        function get_reference_no(s, e) {
            var i = e.visibleIndex;
            var btnId2 = e.buttonID;
            gridDeroResult.GetRowValues(i, 'REFERENCE_NUMBER', function OnGetRowValues(values) {
            });
            cb_getdocumentpath.PerformCallback();
            //alert('pumasok sa callback');
        }

        function _printed(s, e) {
            /// pag new window
            window.open('imageslider.aspx');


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
                                <dx:GridViewDataTextColumn FieldName="RECORD_TYPE" Caption="Document Type" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="RECORD_SUB_TYPE" Caption="Document Sub-Type" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="BOX_NUMBER" Caption="BOX NUMBER" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="FOLDER_NUMBER" Visible="false" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="REFERENCE_NUMBER" Caption="Reference Number" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="SUBJECT_PROFILE" Caption="Subject Profile" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="NUMBER_OF_PAGES" Visible="false" Caption="No. Of Pages" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="DOCUMENT_CONDITION" Visible="false" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="DOCUMENT_PATH" Visible="false" VisibleIndex="8"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="SERVER" Visible="false" VisibleIndex="9"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="FOLDER" Visible="false" VisibleIndex="10"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="LINK" Visible="false" VisibleIndex="11"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataColumn FieldName="" VisibleIndex="12" CellStyle-HorizontalAlign="Center">
                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                </dx:GridViewDataColumn>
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

        </div>
    </div>
    <asp:SqlDataSource runat="server" ID="Sql_filePath" ConnectionString='<%$ ConnectionStrings:DRVS_OracleDataAccessClient_RECORDS %>' ProviderName='<%$ ConnectionStrings:DRVS_OracleDataAccessClient_RECORDS.ProviderName %>' SelectCommand=''></asp:SqlDataSource>
</asp:Content>
