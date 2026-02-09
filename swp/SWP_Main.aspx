<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="SWP_Main.aspx.cs" Inherits="BIIS_PORTAL.SWP.SWP_Main" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function recommendation_validate_submit(s, e) {
            if (ASPxClientEdit.ValidateGroup('recommendation_detail')) {
                cb_save_recommendation.PerformCallback();
               cb_getprofile_data.PerformCallback();


            }
        }
        function approval_validate_submit(s, e) {
            if (ASPxClientEdit.ValidateGroup('approval_detail')) {
                CB_swp_number.PerformCallback();
              cb_getprofile_data.PerformCallback();
            }

        }
        function clear_txt(s, e) {
            ASPxClientEdit.ClearEditorsInContainerById("clear_swp_dok");

        }
    </script>
    <script type="text/javascript">

        function print_cert(s, e) {

            print_cert_swp.PerformCallback();

        }
        function cb_print_swp(s, e) {
            var reportPath = 'report_first.aspx'
            popup_print.Show();
            popup_print.SetContentUrl(reportPath);
            {
                popup_print.Hide();
            }
        }
        function print_cert_final(s, e) {

            print_cert_swp_FINAL.PerformCallback();

        }
        function cb_print_swp_FINAL(s, e) {
            var reportPath = 'report_final.aspx'
            popup_print.Show();
            popup_print.SetContentUrl(reportPath);
            {
                popup_print.Hide();
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxCallback ID="print_cert_swp_FINAL" runat="server" ClientInstanceName="print_cert_swp_FINAL" OnCallback="print_cert_swp_FINAL_Callback">
        <ClientSideEvents CallbackComplete="cb_print_swp_FINAL" />
    </dx:ASPxCallback>

    <dx:ASPxCallback ID="print_cert_swp" runat="server" ClientInstanceName="print_cert_swp" OnCallback="print_cert_swp_Callback">
        <ClientSideEvents CallbackComplete="cb_print_swp" />
    </dx:ASPxCallback>


    <dx:ASPxPopupControl HeaderText="PRINT SWP" Font-Names="NewsCycle" CssClass="popup-panel" ScrollBars="None" Width="800" Height="700" AutoUpdatePosition="true" AllowResize="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ID="popup_print" ClientInstanceName="popup_print" runat="server" CloseAction="OuterMouseClick" ShowHeader="false" CloseOnEscape="true">
        <HeaderStyle CssClass="popup-header" />
    </dx:ASPxPopupControl>

    <div class="row">
        <div class="col s12 ">




            <div class="center-align">
                <dx:ASPxLabel ID="lblMsg" runat="server" Text=" " CssClass="flow-text" Font-Bold="true"></dx:ASPxLabel>
            </div>



            <div class="row ">
                <div class="col l3 m4 s6">
                    <dx:ASPxTextBox runat="server" ID="txt_searchNumber" Caption="" AutoPostBack="false" ClientInstanceName="txt_searchNumber" NullText="&#xf002; APPLICATION ID......" Font-Bold="true" Font-Size="Larger" Width="100%">
                    </dx:ASPxTextBox>
                </div>
                <div class="col l3 m4 s6">
                    <dx:ASPxButton runat="server" ID="cmdSearch" ClientInstanceName="cmdSearch" Height="60px" Text="SEARCH" Width="30%" AutoPostBack="false" CausesValidation="false">
                        <ClientSideEvents Click="function (s,e) { cb_getprofile_data.PerformCallback();  cb_update_date.PerformCallback();}" />

                        <%--   <ClientSideEvents DateChanged="function(s, e) { cb_update_date.PerformCallback(); }" />--%>
                    </dx:ASPxButton>
                </div>
                <div class="col l4 right " style="margin-top: 1.5%;">
                    <dx:ASPxCallbackPanel ID="CB_swp_number" ClientInstanceName="CB_swp_number" OnCallback="CB_swp_number_Callback" runat="server">
                        <ClientSideEvents EndCallback="function (s, e) { cb_save_approval.PerformCallback(); }" />
                        <PanelCollection>
                            <dx:PanelContent>
                                <dx:ASPxLabel runat="server" Text="SWP NO."></dx:ASPxLabel>
                                &nbsp
                         &nbsp
                         <div id="clear_swp_dok" class="col l4 right">

                             <dx:ASPxTextBox runat="server" ClientInstanceName="txt_docket_no" Font-Size="30px" ForeColor="Black" ID="txt_docket_no" Width="100%">
                                 <ValidationSettings Display="Dynamic" ValidationGroup="approval_detail" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                     <RequiredField IsRequired="true" ErrorText="Required" />
                                 </ValidationSettings>
                             </dx:ASPxTextBox>
                         </div>
                                <div class="col l6 right">
                                    <dx:ASPxTextBox runat="server" Enabled="false" NullText="000-000/000-00-" ClientInstanceName="txt_swp" Font-Size="30px" ForeColor="Black" ID="txt_swp" Width="100%">
                                        <ValidationSettings Display="Dynamic" ValidationGroup="approval_detail" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                            <RequiredField IsRequired="true" ErrorText="Required" />
                                        </ValidationSettings>
                                    </dx:ASPxTextBox>
                                </div>
                            </dx:PanelContent>
                        </PanelCollection>
                    </dx:ASPxCallbackPanel>
                </div>
            </div>

            <dx:ASPxCallbackPanel runat="server" ID="cb_getprofile_data" ClientInstanceName="cb_getprofile_data" OnCallback="cb_getprofile_data_Callback">
                <ClientSideEvents EndCallback="clear_txt" />
                <PanelCollection>
                    <dx:PanelContent>
                          <%-- <dx:ASPxCallbackPanel ID="status_update" ClientInstanceName="status_update" runat="server" OnCallback="status_update_Callback">
                                                        <PanelCollection>
                                                            <dx:PanelContent>--%>
                        <dx:ASPxFormLayout ColCount="1" ID="form_profile" ClientInstanceName="form_profile" Width="100%" runat="server" DataSourceID="SQL_profiledata">
                            <SettingsItemCaptions Location="Left" />
                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                            <Items>
                                <dx:LayoutGroup Caption="PASSPORT IMAGE" GroupBoxDecoration="HeadingLine" Width="30%">
                                    <Items>
                                        <dx:LayoutItem FieldName="" Caption="">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxBinaryImage ID="PASSPORT_IMAGE" Width="100%" EmptyImage-Url="../assets/images/Globe_01-01.png" runat="server"></dx:ASPxBinaryImage>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                    </Items>
                                </dx:LayoutGroup>
                                <dx:LayoutGroup ColCount="1" Caption="PROFILE DETAILS" GroupBoxDecoration="HeadingLine" Width="30%">
                                    <Items>

                                        <dx:LayoutItem FieldName="LASTNAME" Caption="LASTNAME" Visible="false">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer>
                                                    <dx:ASPxLabel runat="server" Font-Bold="true" Font-Size="Larger" Width="100%" ID="LASTNAME" Text="------------------------"></dx:ASPxLabel>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>

                                        <dx:LayoutItem FieldName="FIRSTNAME" Caption="FIRSTNAME" Visible="false">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer>
                                                    <dx:ASPxLabel runat="server" Font-Bold="true" Font-Size="Larger" Width="100%" ID="FIRSTNAME" Text="------------------------"></dx:ASPxLabel>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>

                                        <dx:LayoutItem FieldName="MIDDLENAME" Caption="MIDDLENAME" Visible="false">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer>
                                                    <dx:ASPxLabel runat="server" Font-Bold="true" Font-Size="Larger" Width="100%" ID="MIDDLENAME" Text="------------------------"></dx:ASPxLabel>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem FieldName="APPLIC_ID" Caption="APPLIC NO.">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxLabel runat="server" Font-Bold="true" Font-Size="Larger" Width="100%" ID="txt_applic_no" Text="------------------------"></dx:ASPxLabel>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>

                                        <dx:LayoutItem Caption=""></dx:LayoutItem>
                                        <dx:LayoutItem FieldName="APPLIC_DESC" Caption="APPLICATION TYPE">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxLabel runat="server" Width="100%" Font-Bold="true" ID="txt_application_type" Text="------------------------"></dx:ASPxLabel>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>

                                        <dx:LayoutItem Caption=""></dx:LayoutItem>
                                        <dx:LayoutItem FieldName="FULLNAMEPROFILE" Caption="FULLNAME">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxLabel runat="server" Width="100%" Font-Bold="true" ID="txt_fullname" Text="------------------------"></dx:ASPxLabel>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>

                                        <dx:LayoutItem Caption=""></dx:LayoutItem>
                                        <dx:LayoutItem FieldName="FULLNAME" Caption="RECIEVED BY">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxLabel runat="server" Width="100%" ID="txt_recieved_by" Text="------------------------"></dx:ASPxLabel>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption=""></dx:LayoutItem>
                                        <dx:LayoutItem FieldName="CTRY_CITZ" Caption="CITY OF CITZ">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxLabel runat="server" Width="100%" ID="txt_city_of_citz" Text="------------------------"></dx:ASPxLabel>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption=""></dx:LayoutItem>
                                        <dx:LayoutItem FieldName="STATUS_DESC" Caption="APPLICATION STATUS">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">

                                                 


                                                                <dx:ASPxLabel runat="server" Width="100%" ID="txt_application_status" Text="------------------------"></dx:ASPxLabel>


                                                         

                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption=""></dx:LayoutItem>
                                        <dx:LayoutItem FieldName="BDATE" Caption="DATE OF BIRTH">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxLabel runat="server" Width="100%" ID="txt_date_of_birth" Text="------------------------"></dx:ASPxLabel>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>

                                        <dx:LayoutItem Caption=""></dx:LayoutItem>
                                        <dx:LayoutItem FieldName="" Caption="">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxLabel runat="server" Visible="false" Width="100%" ID="txt_transaction_mode" Text="------------------------"></dx:ASPxLabel>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>


                                        <dx:LayoutItem FieldName="GENDER" Caption="GENDER">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxLabel runat="server" Width="100%" ID="txt_gender" Text="------------------------"></dx:ASPxLabel>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                    </Items>
                                </dx:LayoutGroup>
                                <dx:LayoutGroup ColCount="1" Caption="TRANSACTION HISTORY" GroupBoxDecoration="HeadingLine" Width="40%">
                                    <Items>
                                        <dx:LayoutItem FieldName="" Caption="">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxGridView runat="server" ID="TRANSACTION_GRID" DataSourceID="SQL_transaction" Width="100%" KeyFieldName="ID" ClientInstanceName="TRANSACTION_GRID" AutoGenerateColumns="False">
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
                                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                        </SettingsPager>
                                                        <SettingsSearchPanel CustomEditorID="txtSearch" />
                                                        <Styles>
                                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                        </Styles>

                                                        <Columns>

                                                            <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="APPLIC ID" VisibleIndex="1">
                                                            </dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="FULLNAMEPROFILE" Caption="FULLNAME" VisibleIndex="2">
                                                            </dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataDateColumn FieldName="BDATE" Caption="DATE OF BIRTH" VisibleIndex="3">
                                                            </dx:GridViewDataDateColumn>
                                                            <dx:GridViewDataTextColumn FieldName="GENDER" Caption="GENDER" VisibleIndex="4">
                                                            </dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="CTRY_CITZ" Caption="CITIZENSHIP" VisibleIndex="5">
                                                            </dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="APPLIC_DESC" Caption="APPLICATION" VisibleIndex="6">
                                                            </dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataDateColumn FieldName="VALID_FROM" Caption="VALID FROM" VisibleIndex="7">
                                                            </dx:GridViewDataDateColumn>
                                                            <dx:GridViewDataDateColumn FieldName="VALID_UNTIL" Caption="VALID UNTIL" VisibleIndex="8">
                                                            </dx:GridViewDataDateColumn>
                                                        </Columns>
                                                    </dx:ASPxGridView>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                    </Items>
                                </dx:LayoutGroup>
                            </Items>
                        </dx:ASPxFormLayout>
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>
              <%-- </dx:PanelContent>
                                                        </PanelCollection>

                                                    </dx:ASPxCallbackPanel>--%>
            <dx:ASPxPageControl ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" TabPosition="Top">
                <TabPages>
                    <dx:TabPage Text="&#xf0c1; RECOMMENDATION">
                        <ContentCollection>
                            <dx:ContentControl>

                                <dx:ASPxCallbackPanel runat="server" ClientInstanceName="cb_save_recommendation" ID="cb_save_recommendation" OnCallback="cb_save_recommendation_Callback">
                                    <ClientSideEvents EndCallback="function (s, e) { alert('SUBMITTED')}" />
                                    <PanelCollection>
                                        <dx:PanelContent>

                                            <dx:ASPxFormLayout ID="formrecommendation" Width="100%" runat="server">
                                                <SettingsItemCaptions Location="Top" />
                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                                                <Items>
                                                    <dx:LayoutGroup ColCount="3" Caption="RECOMMENDATION" GroupBoxDecoration="HeadingLine">
                                                        <Items>
                                                            <dx:LayoutItem FieldName="" Caption="NATURE OF BUSINESS">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxTextBox runat="server" Width="100%" ID="txt_nature_of_business">
                                                                        </dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="NAME OF PETITIONER/COMPANY">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxTextBox runat="server" Width="100%" ID="txt_petitioner_company"></dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="POSITION APPLIED">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxTextBox runat="server" Width="100%" ID="txt_position_applied">
                                                                            <ValidationSettings Display="Dynamic" ValidationGroup="recommendation_detail" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                                            </ValidationSettings>
                                                                        </dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="ADDRESS">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxTextBox runat="server" Width="100%" ID="txt_address">
                                                                            <ValidationSettings Display="Dynamic" ValidationGroup="recommendation_detail" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                                            </ValidationSettings>
                                                                        </dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="VALID FROM">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxDateEdit runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="dd/MM/yyyy" ClientInstanceName="txt_valid_from" Width="100%" ID="txt_valid_from">
                                                                            <%--   <ClientSideEvents DateChanged="function(s, e) { cb_update_date.PerformCallback(); }" />--%>
                                                                        </dx:ASPxDateEdit>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="VALID UNTIL">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">


                                                                        <dx:ASPxCallbackPanel runat="server" ID="cb_update_date" ClientInstanceName="cb_update_date" OnCallback="cb_update_date_Callback">
                                                                            <PanelCollection>
                                                                                <dx:PanelContent>

                                                                                    <dx:ASPxDateEdit runat="server" ClientInstanceName="txt_valid_until" DisplayFormatString="MMMM dd, yyyy" EditFormatString="dd/MM/yyyy" Width="100%" ID="txt_valid_until"></dx:ASPxDateEdit>

                                                                                </dx:PanelContent>
                                                                            </PanelCollection>
                                                                        </dx:ASPxCallbackPanel>


                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="NOTE">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxTextBox runat="server" Width="100%" ID="txt_note"></dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="RECOMMENDED BY">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">

                                                                        <dx:ASPxComboBox runat="server" Width="100%" ID="txt_recommended" DataSourceID="sql_recommend_id" ValueField="OFFICER_ID" TextField="OFFICER_NAME">
                                                                            <ValidationSettings Display="Dynamic" ValidationGroup="recommendation_detail" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                <RequiredField IsRequired="True" ErrorText="Required" />
                                                                            </ValidationSettings>
                                                                        </dx:ASPxComboBox>


                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="DATE PREPARED">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxDateEdit runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="dd/MM/yyyy" Width="100%" ID="txt_date_prepared"></dx:ASPxDateEdit>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="PREPARED BY">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxTextBox runat="server" Width="100%" Enabled="false" ID="txt_prepared_by"></dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="RECOMMENDATION">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxComboBox runat="server" Width="100%" ID="txt_recommendation">
                                                                            <Items>
                                                                                <dx:ListEditItem Value="061" Text="FOR APPROVAL" />
                                                                                <dx:ListEditItem Value="" Text="FOR DISAPPROVAL" />
                                                                            </Items>
                                                                        </dx:ASPxComboBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="">
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="">
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="">
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <div class="col l6 m4 s3 right">
                                                                            <dx:ASPxButton runat="server" Width="100%" ID="recommendation_save" Text="&#xf0c7; SAVE" AutoPostBack="false">
                                                                                <ClientSideEvents Click="recommendation_validate_submit" />
                                                                                <%-- <ClientSideEvents Click="function (s, e) {cb_save_recommendation.PerformCallback();}" />--%>
                                                                            </dx:ASPxButton>
                                                                        </div>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                        </Items>
                                                    </dx:LayoutGroup>
                                                </Items>
                                            </dx:ASPxFormLayout>
                                        </dx:PanelContent>
                                    </PanelCollection>
                                </dx:ASPxCallbackPanel>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Text="&#xf00c; APPROVAL">
                        <ContentCollection>
                            <dx:ContentControl ID="approval_tab">
                                <div class="col l2 m4 s6 right " style="margin-top: 1.5%;">
                                    <dx:ASPxButton runat="server" Width="100%" ID="FINAL_SWP" Text="&#xf0c7; FINAL SWP" AutoPostBack="false">
                                        <ClientSideEvents Click="print_cert_final" />
                                    </dx:ASPxButton>

                                </div>
                                <div class="col l2 m2 s6 right " style="margin-top: 1.5%;">
                                    <dx:ASPxButton runat="server" Width="100%" ID="FIRST_SWP" Text="&#xf0c7; FIRST SWP" AutoPostBack="false">
                                        <ClientSideEvents Click="print_cert" />
                                    </dx:ASPxButton>
                                </div>

                                <dx:ASPxCallbackPanel runat="server" ClientInstanceName="cb_save_approval" ID="cb_save_approval" OnCallback="cb_save_approval_Callback">
                                    <ClientSideEvents EndCallback="function (s, e) { alert('SUBMITTED'); }" />
                                    <%-- CB_swp_number.PerformCallback(); --%>
                                    <PanelCollection>
                                        <dx:PanelContent>

                                            <dx:ASPxFormLayout ID="formapproval" Width="100%" runat="server">
                                                <SettingsItemCaptions Location="Top" />
                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                                                <Items>
                                                    <dx:LayoutGroup ColCount="3" Caption="APPROVAL" GroupBoxDecoration="HeadingLine">
                                                        <Items>
                                                            <dx:LayoutItem FieldName="" Caption="DATE PREPARED(Recommendation Date)">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxDateEdit runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="dd/MM/yyyy" Width="100%" ID="txt_prepared"></dx:ASPxDateEdit>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="APPROVED BY">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">

                                                                        <dx:ASPxComboBox runat="server" Width="100%" ID="txt_approved" DataSourceID="sql_recommend_id" ValueField="OFFICER_ID" TextField="OFFICER_NAME">
                                                                            <ValidationSettings Display="Dynamic" ValidationGroup="approval_detail" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                <RequiredField IsRequired="true" ErrorText="Required" />
                                                                            </ValidationSettings>
                                                                        </dx:ASPxComboBox>

                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="DATE APPROVED">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxDateEdit runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="dd/MM/yyyy" Width="100%" ID="txt_date_approved"></dx:ASPxDateEdit>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="NOTES">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxTextBox runat="server" Width="100%" ID="txt_notes_approval"></dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="PREPARED BY">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxTextBox runat="server" Enabled="false" Width="100%" ID="txt_approval_prepared"></dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="FINAL ACTION">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxComboBox runat="server" Width="100%" ID="ASPxComboBox1">
                                                                            <Items>
                                                                                <dx:ListEditItem Value="081" Text="APPROVED" />
                                                                                <dx:ListEditItem Value="" Text="DENIED" />
                                                                                <dx:ListEditItem Value="" Text="DISMISSED" />
                                                                            </Items>
                                                                        </dx:ASPxComboBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="">
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="">
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <div class="col l6 m4 s3 right">
                                                                            <dx:ASPxButton runat="server" Width="100%" ID="approval_save" Text="&#xf0c7; SAVE" AutoPostBack="false">
                                                                                <ClientSideEvents Click="approval_validate_submit" />
                                                                                <%--<ClientSideEvents Click="function (s, e) { cb_save_approval.PerformCallback(); alert('SUBMITTED');}" />--%>
                                                                            </dx:ASPxButton>
                                                                        </div>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                        </Items>
                                                    </dx:LayoutGroup>
                                                </Items>
                                            </dx:ASPxFormLayout>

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

    <asp:SqlDataSource runat="server" ID="SQL_transaction" ConnectionString='<%$ ConnectionStrings:BIVAIS_TEST_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_TEST_OracleDataAccessClient.ProviderName %>' SelectCommand=''></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="SQL_profiledata" ConnectionString='<%$ ConnectionStrings:BIVAIS_TEST_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_TEST_OracleDataAccessClient.ProviderName %>' SelectCommand=''></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="SQL_image_passport" ConnectionString='<%$ ConnectionStrings:ICARDDB26_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:ICARDDB26_OracleDataAccessClient.ProviderName %>' SelectCommand=''></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="sql_recommend_id" ConnectionString='<%$ ConnectionStrings:BIVAIS_TEST_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_TEST_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT OFFICER_ID , OFFICER_NAME FROM SWP_OFFICER WHERE STATUS = '1' AND ACTIVE = '1'"></asp:SqlDataSource>



</asp:Content>
