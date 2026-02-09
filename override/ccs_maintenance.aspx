<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ccs_maintenance.aspx.cs" Inherits="BIIS_PORTAL.OVERIDE.ccs_maintenance" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

    <script type="text/javascript">

        function up_travel(s, e) {
            if (ASPxClientEdit.ValidateGroup('travel_update')) {
                cb_update_travel_cert.PerformCallback();

            }
        }

        function clear(s, e) {
            ASPxClientEdit.ClearEditorsInContainerById("fill_update_travel_cert");

        }

        // NTSP-----------------------------------------------//

         function up_NTSP(s, e) {
            if (ASPxClientEdit.ValidateGroup('NTSP_update')) {
                CB_UPDATE_NTSP.PerformCallback();

            }
        }

        function clear_data(s, e) {
            ASPxClientEdit.ClearEditorsInContainerById("NTSP_CLEAR");

        }




    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

   
    <div class="row">
        <div class="col s12">


            <h4>TRAVEL CERT</h4>
            <hr />
            <dx:ASPxPageControl ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" TabPosition="Top">
                <TabPages>
                    <dx:TabPage Text="SEARCH APPLICATION">
                        <ContentCollection>
                            <dx:ContentControl>

                                <div class="row ">
                                    <div class="col l3 m4 s6">
                                        <dx:ASPxTextBox runat="server" ID="txt_application" AutoPostBack="false" ClientInstanceName="txt_application" Font-Bold="true" NullText="APPLIC NO......" Font-Size="Large" NullTextStyle-Font-Italic="true" Width="100%">
                                        </dx:ASPxTextBox>
                                    </div>

                                    <div class="col l3 m4 s6">
                                        <dx:ASPxButton runat="server" ID="btn_application" ClientInstanceName="cmdSearch" Height="60px" Text="SEARCH" Width="30%" AutoPostBack="false">
                                            <ClientSideEvents Click=" function (s,e) { cb_application.PerformCallback();}" />
                                        </dx:ASPxButton>
                                    </div>
                                </div>


                                <dx:ASPxCallbackPanel runat="server" ID="cb_application" ClientInstanceName="cb_application" OnCallback="cb_application_Callback">
                                    <PanelCollection>
                                        <dx:PanelContent>

                                            <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="grid_application" Width="100%" KeyFieldName="APPLIC_ID" DataSourceID="sql_APPLICATION" ClientInstanceName="grid_application" AutoGenerateColumns="False">
                                                <Images>
                                                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                </Images>
                                                <EditFormLayoutProperties>
                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                    <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                </EditFormLayoutProperties>
                                                <SettingsLoadingPanel ImagePosition="Top" />
                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
                                                <Settings ColumnMinWidth="90" />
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
                                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                </SettingsPager>
                                                <SettingsSearchPanel CustomEditorID="txtSearch" />
                                                <Styles>
                                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                </Styles>

                                                <Columns>
                                                    <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC_ID">
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME">
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="PPTNUM" Caption="PASSPORT NO">
                                                    </dx:GridViewDataTextColumn>
                                                </Columns>
                                            </dx:ASPxGridView>


                                        </dx:PanelContent>
                                    </PanelCollection>
                                </dx:ASPxCallbackPanel>




                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Text="SEARCH/UPDATE VERIFIED">
                        <ContentCollection>
                            <dx:ContentControl>


                                <div class="row ">
                                    <div class="col l3 m4 s6">
                                        <dx:ASPxTextBox runat="server" ID="text_verified" AutoPostBack="false" ClientInstanceName="text_verified" Font-Bold="true" NullText="PASSPORT NO......" Font-Size="Large" NullTextStyle-Font-Italic="true" Width="100%">
                                        </dx:ASPxTextBox>
                                    </div>

                                    <div class="col l3 m4 s6">
                                        <dx:ASPxButton runat="server" ID="btn_verified" ClientInstanceName="cmdSearch" Height="60px" Text="SEARCH" Width="30%" AutoPostBack="false">
                                            <ClientSideEvents Click=" function (s,e) { cb_verified.PerformCallback();}" />
                                        </dx:ASPxButton>
                                    </div>
                                </div>

                                <dx:ASPxCallbackPanel runat="server" ID="cb_verified" ClientInstanceName="cb_verified" OnCallback="cb_verified_Callback">
                                    <PanelCollection>
                                        <dx:PanelContent>

                                            <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="GRID_VERIFIED" Width="100%" KeyFieldName="FOLDER_ID" DataSourceID="SQL_VERIFIED_TRAVEL" ClientInstanceName="GRID_VERIFIED" AutoGenerateColumns="False">
                                                <Images>
                                                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                </Images>
                                                <EditFormLayoutProperties>
                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                    <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                </EditFormLayoutProperties>
                                                <SettingsLoadingPanel ImagePosition="Top" />
                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
                                                <Settings ColumnMinWidth="90" />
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
                                                <SettingsPager Position="TopAndBottom" PageSize="100" AlwaysShowPager="true" Mode="ShowPager">
                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                </SettingsPager>
                                                <SettingsSearchPanel CustomEditorID="txtSearch" />
                                                <Styles>
                                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                </Styles>

                                                <Columns>
                                                    <%-- <dx:GridViewDataTextColumn FieldName="ROWID" Caption="ROWID">
                                                    </dx:GridViewDataTextColumn>--%>
                                                    <dx:GridViewDataTextColumn FieldName="FOLDER_ID" Caption="FOLDER ID">
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="TRAVEL_ID" Caption="TRAVEL ID">
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="VERIFIER" Caption="VERIFIER">
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="RECORD_COUNT" Caption="RECORD COUNT">
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME">
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="DATE_VERIFIED" Caption="DATE VERIFIED">
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="TRAVEL_TYPE" Caption="TRAVEL TYPE">
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="APPLIC_ID" SortOrder="Descending" Caption="APPLIC ID">
                                                    </dx:GridViewDataTextColumn>

                                                </Columns>
                                            </dx:ASPxGridView>

                                        </dx:PanelContent>
                                    </PanelCollection>
                                </dx:ASPxCallbackPanel>


                                <dx:ASPxCallbackPanel runat="server" ID="cb_update_travel_cert" ClientInstanceName="cb_update_travel_cert" OnCallback="cb_update_travel_cert_Callback">
                                    <ClientSideEvents EndCallback="clear" />
                                    <PanelCollection>
                                        <dx:PanelContent>

                                            <div class="row " style="margin-top: 50px;" id="fill_update_travel_cert">
                                                <h4>UPDATE TRAVEL CERT</h4>
                                                <div class="col l2 m3 s4">
                                                    <dx:ASPxTextBox runat="server" ID="old_folder_id" Caption="OLD FOLDER ID" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="Black" AutoPostBack="false" ClientInstanceName="old_folder_id" Width="100%">
                                                        <ValidationSettings Display="Dynamic" ValidationGroup="travel_update" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                        </ValidationSettings>
                                                    </dx:ASPxTextBox>
                                                </div>
                                                <div class="col l3 m3 s4">
                                                    <dx:ASPxTextBox runat="server" ID="txt_folder_id" Caption="FOLDER_ID" AutoPostBack="false" ClientInstanceName="txt_folder_id" Width="100%">
                                                    </dx:ASPxTextBox>
                                                </div>
                                                <div class="col l2 m3 s4">
                                                    <dx:ASPxTextBox runat="server" ID="txt_fullname" AutoPostBack="false" Caption="FULLNAME" ClientInstanceName="txt_fullname" Width="100%">
                                                    </dx:ASPxTextBox>
                                                </div>
                                                <div class="col l3 m3 s4">
                                                    <dx:ASPxTextBox runat="server" ID="txt_applic_id" AutoPostBack="false" Caption="APPLIC_ID" ClientInstanceName="txt_applic_id" Width="100%">
                                                    </dx:ASPxTextBox>
                                                </div>
                                                <div class="col l2 m3 s4">
                                                    <dx:ASPxButton runat="server" ID="update_cert" ClientInstanceName="update_cert" Height="60px" Text="UPDATE" Width="30%" AutoPostBack="false">
                                                        <ClientSideEvents Click="up_travel" />
                                                    </dx:ASPxButton>
                                                </div>
                                            </div>

                                        </dx:PanelContent>
                                    </PanelCollection>
                                </dx:ASPxCallbackPanel>

                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>

                </TabPages>
            </dx:ASPxPageControl>

            <h4>NTSP CERT</h4>
            <hr />
            <dx:ASPxPageControl ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" TabPosition="Top">
                <TabPages>
                    <dx:TabPage Text="SEARCH NTSP">
                        <ContentCollection>
                            <dx:ContentControl>




                                <div class="row ">
                                    <div class="col l3 m4 s6">
                                        <dx:ASPxTextBox runat="server" ID="txtsearch_ntsp" AutoPostBack="false" ClientInstanceName="txtsearch_ntsp" Font-Bold="true" NullText="APPLIC NO/FULLNAME/ORDER_REF" Font-Size="Large" NullTextStyle-Font-Italic="true" Width="100%">
                                        </dx:ASPxTextBox>
                                    </div>

                                    <div class="col l3 m4 s6">
                                        <dx:ASPxButton runat="server" ID="btnsearch_ntsp" ClientInstanceName="btnsearch_ntsp" Height="60px" Text="SEARCH" Width="30%" AutoPostBack="false">
                                            <ClientSideEvents Click=" function (s,e) { CB_NTSP.PerformCallback();}" />
                                        </dx:ASPxButton>
                                    </div>
                                </div>


                                <dx:ASPxCallbackPanel runat="server" ID="CB_NTSP" ClientInstanceName="CB_NTSP" OnCallback="CB_NTSP_Callback">
                                    <PanelCollection>
                                        <dx:PanelContent>
                                              <dx:ASPxGridView runat="server" EnableRowsCache="true" ID="grid_ntsp" Width="100%" KeyFieldName="APPLIC_ID" DataSourceID="SQL_NTSP" ClientInstanceName="grid_ntsp" AutoGenerateColumns="False">
                                    <Images>
                                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                                    </Images>
                                    <EditFormLayoutProperties>
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                        <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                    </EditFormLayoutProperties>
                                    <SettingsLoadingPanel ImagePosition="Top" />
                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowSelectByRowClick="true" AllowFocusedRow="true" />
                                    <Settings ColumnMinWidth="90" />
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
                                    <SettingsPager Position="TopAndBottom" PageSize="100" AlwaysShowPager="true" Mode="ShowPager">
                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <SettingsSearchPanel CustomEditorID="txtSearch" />
                                    <Styles>
                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                    </Styles>

                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="NTSP_FOLDER_ID" SortOrder="Descending" Caption="NTSP_FOLDER_ID">
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME">
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="ORD_REF_NO" Caption="ORD_REF_NO">
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="DATE_VERIFIED" Caption="DATE_VERIFIED">
                                        </dx:GridViewDataTextColumn>
                                    </Columns>
                                </dx:ASPxGridView>


                                        </dx:PanelContent>
                                    </PanelCollection>
                                </dx:ASPxCallbackPanel>

                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Text="UPDATE CERT">
                        <ContentCollection>
                            <dx:ContentControl>





                                <dx:ASPxCallbackPanel runat="server" ID="CB_UPDATE_NTSP" ClientInstanceName="CB_UPDATE_NTSP" OnCallback="CB_UPDATE_NTSP_Callback">
                                    <ClientSideEvents EndCallback="clear_data" />
                                    <PanelCollection>
                                        <dx:PanelContent>
                                                 <div class="row " style="margin-top: 50px;" id="NTSP_CLEAR">
                                                <h4>UPDATE TRAVEL CERT</h4>
                                                <div class="col l2 m3 s4">
                                                    <dx:ASPxTextBox runat="server" ID="OLD_NTSP_FOLDER" Caption="OLD NTSP FOLDER ID" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="Black" AutoPostBack="false" ClientInstanceName="old_folder_id" Width="100%">
                                                        <ValidationSettings Display="Dynamic" ValidationGroup="NTSP_update" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                                        </ValidationSettings>
                                                    </dx:ASPxTextBox>
                                                </div>
                                                <div class="col l3 m3 s4">
                                                    <dx:ASPxTextBox runat="server" ID="NEW_FOLDER_ID" Caption="NEW FOLDER ID" AutoPostBack="false" ClientInstanceName="NEW_FOLDER_ID" Width="100%">
                                                    </dx:ASPxTextBox>
                                                </div>
                                               
                                                <div class="col l2 m3 s4">
                                                    <dx:ASPxButton runat="server" ID="NTSP_UPDATE" ClientInstanceName="NTSP_UPDATE" Height="60px" Text="UPDATE" Width="30%" AutoPostBack="false">
                                                        <ClientSideEvents Click="up_NTSP" />
                                                    </dx:ASPxButton>
                                                </div>
                                            </div>


                                        </dx:PanelContent>
                                    </PanelCollection>
                                </dx:ASPxCallbackPanel>



                            

                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>

                </TabPages>
            </dx:ASPxPageControl>

        </div>
    </div>

    <asp:SqlDataSource ID="sql_APPLICATION" runat="server" ConnectionString='<%$ ConnectionStrings:CCS_MAIN_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CCS_MAIN_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>

    <asp:SqlDataSource ID="SQL_VERIFIED_TRAVEL" runat="server" ConnectionString='<%$ ConnectionStrings:CCS_MAIN_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CCS_MAIN_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>

    <asp:SqlDataSource ID="sql_update_travel_cert" runat="server" ConnectionString='<%$ ConnectionStrings:CCS_MAIN_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CCS_MAIN_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>


    <asp:SqlDataSource ID="SQL_NTSP" runat="server" ConnectionString='<%$ ConnectionStrings:BI_APPLIC_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_APPLIC_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>





</asp:Content>
