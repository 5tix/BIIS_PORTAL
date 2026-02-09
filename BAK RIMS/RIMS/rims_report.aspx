<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="rims_report.aspx.cs" Inherits="BIIS_PORTAL.RIMS.rims_report" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function toolbarclick_records(s, e) {
            if (Export(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }
        }

        function Export(command) {
            return command == "ExportToPDF" || command == "ExportToXLSX" || command == "ExportToXLS";
        }


        function print_records(s, e) {

            cb_printrecords.PerformCallback();


        } 
         function cb_print_records(s, e) {
            var reportPath = 'rims_transmittal.aspx'
            popup_records.Show();
            popup_records.SetContentUrl(reportPath);
            {
                popup_records.Hide();
            }
        }

        
          </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
     
    
    <dx:ASPxPopupControl HeaderText="TRANSMITTAL" Font-Names="NewsCycle" CssClass="popup-panel" ScrollBars="None" Width="800" Height="700" AutoUpdatePosition="true" AllowResize="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ID="popup_records" ClientInstanceName="popup_records" runat="server" CloseAction="OuterMouseClick" ShowHeader="false" CloseOnEscape="true">
        <HeaderStyle CssClass="popup-header" />
    </dx:ASPxPopupControl>



    <div class="row">
        <div class="col s12 ">

            <div class="col s12 m6 l4 left">
                <dx:ASPxFormLayout Font-Bold="true" runat="server" Width="100%" CssClass="center-block">
                    <Items>
                        <dx:LayoutGroup Caption="" ColCount="4" GroupBoxStyle-Border-BorderStyle="None">
                            <Items>
                                <dx:LayoutItem Caption=" ">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxDateEdit ID="date_from" Caption="DATE FROM" ClientInstanceName="date_from" DisplayFormatString="dd MMM yyyy" EditFormatString="MM/dd/yyyy" NullText="MM/dd/yyyy" runat="server">
                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                            </dx:ASPxDateEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption=" ">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxDateEdit ID="date_to" Caption="DATE TO" ClientInstanceName="date_to" DateRangeSettings-StartDateEditID="date_from" runat="server" DisplayFormatString="dd MMM yyyy" EditFormatString="MM/dd/yyyy" NullText="MM/dd/yyyy">
                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                            </dx:ASPxDateEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption=" ">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxButton runat="server" ID="btn_search" AutoPostBack="false" Text="SEARCH">
                                                <ClientSideEvents Click=" function (s, e) { grid_PROFILE_info.Refresh();}" />
                                            </dx:ASPxButton>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
            </div>

       

<%--        <dx:ASPxCallbackPanel runat="server" ID="cb_generate" ClientInstanceName="cb_generate" OnCallback="cb_generate_Callback">
              
                <PanelCollection>
                    <dx:PanelContent>--%>


            <dx:ASPxCallback runat="server" ID="cb_printrecords" ClientInstanceName="cb_printrecords" OnCallback="cb_printrecords_Callback">
                <ClientSideEvents  CallbackComplete="cb_print_records"/>
            </dx:ASPxCallback>

                        <dx:ASPxGridViewExporter ID="expo_records" GridViewID="grid_PROFILE_info" FileName="ITEM RECORS" ExportSelectedRowsOnly="true" ExportEmptyDetailGrid="false" runat="server"></dx:ASPxGridViewExporter>
                        <dx:ASPxGridView runat="server" ID="grid_PROFILE_info" Width="100%" DataSourceID="SQL_VIMS_data" KeyFieldName="APPLIC_ID" OnToolbarItemClick="grid_PROFILE_info_ToolbarItemClick" ClientInstanceName="grid_PROFILE_info" AutoGenerateColumns="false">
                             <ClientSideEvents ToolbarItemClick="toolbarclick_records" />
                           
                            <Images>
                                <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                            </Images>
                            <EditFormLayoutProperties>
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                            </EditFormLayoutProperties>
                            <SettingsLoadingPanel ImagePosition="Top" />
                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                            <Settings ColumnMinWidth="90" />
                            <SettingsCommandButton>
                                <CancelButton Text=" Cancel">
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
                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                            </SettingsPager>
                            <SettingsSearchPanel CustomEditorID="txtSearch" />

                            <Styles>
                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                            </Styles>
                            <Toolbars>
                                <dx:GridViewToolbar EnableAdaptivity="true" Visible="true">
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

                                        <dx:GridViewToolbarItem BeginGroup="true">
                                            <Template>
                                                <dx:ASPxButton runat="server" AutoPostBack="false" CssClass="transparent" ForeColor="GrayText" Height="65px" Text="&#xf02f; PRINT RECORDS">
                                                <ClientSideEvents Click="print_records" />
                                                </dx:ASPxButton>
                                            </Template>
                                        </dx:GridViewToolbarItem>
                                    </Items>
                                </dx:GridViewToolbar>
                            </Toolbars>
                            <Columns>
                                <dx:GridViewCommandColumn SelectAllCheckboxMode="Page" ShowSelectCheckbox="true" VisibleIndex="0"></dx:GridViewCommandColumn>
                                <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC ID" SortOrder="Descending" VisibleIndex="1" ReadOnly="True"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="2" ReadOnly="True"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="APPLIC_DESC" Caption="APPLICATION DESC" Settings-AllowHeaderFilter="True" SettingsHeaderFilter-Mode="List" VisibleIndex="3" ReadOnly="True"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="BDATE" Caption="DATE OF BIRTH" VisibleIndex="4" ReadOnly="True"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataTextColumn FieldName="GENDER" Caption="GENDER" VisibleIndex="5" ReadOnly="True"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="CTRY_CITZ" Caption="CITIZENSHIP" VisibleIndex="6" ReadOnly="True"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="TRANS_DESC" Caption="TRANSACTION DESC" VisibleIndex="7" ReadOnly="True"></dx:GridViewDataTextColumn>
                                  <dx:GridViewDataTextColumn FieldName="VALIDUNTIL" Caption="VALIDUNTIL" VisibleIndex="8" ReadOnly="True"></dx:GridViewDataTextColumn>
                            </Columns>
                        </dx:ASPxGridView>

            <div></div>
               <div class="col s12 m8 l8 left">
                <dx:ASPxFormLayout Font-Bold="true" runat="server" Width="100%" CssClass="center-block">
                    <Items>
                        <dx:LayoutGroup Caption="" ColCount="3" GroupBoxStyle-Border-BorderStyle="None">
                            <Items>
                                <dx:LayoutItem Caption="NOTED BY">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                           <dx:ASPxComboBox runat="server" ID="notename" Font-Bold="true" DataSourceID="cbxempfullname" NullText="OFFICE LOCATION" ValueField="FULLNAME" TextField="FULLNAME" ClientInstanceName="notename" Width="100%" SelectedIndex="0">
            </dx:ASPxComboBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="ITEM DESC">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                           
                                              <dx:ASPxTextBox runat="server" ID="txt_desc" AutoPostBack="false" ClientInstanceName="txt_desc"  Width="100%">
            </dx:ASPxTextBox>


                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption=" ">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                           



                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
            </div>



























        
        </div>

    </div>
    <asp:SqlDataSource ID="cbxempfullname" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "USER_ID", "FULLNAME" FROM "EMP_INFO"'></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="SQL_VIMS_data" ConnectionString='<%$ ConnectionStrings:BIVAIS_TEST_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_TEST_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>

</asp:Content>
