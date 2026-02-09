<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="gratis-encoding.aspx.cs" Inherits="BIIS_PORTAL.ccs_gratis.gratis_encoding" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

    <script type="text/javascript">

        function print_print_records(s, e) {

            cb_print_service.PerformCallback();
        }
        function cb_print_atbo(s, e) {
            var reportPath = 'print-mltpl-gratis.aspx'
            popup_print.Show();
            popup_print.SetContentUrl(reportPath);
            {
                popup_print.Hide();
            }
        }

        function clear_txt(s, e) {
           
            ASPxClientEdit.ClearEditorsInContainerById("clear");
        }


    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxCallback ID="cb_print_service" runat="server" ClientInstanceName="cb_print_service" OnCallback="cb_print_service_Callback">
        <ClientSideEvents CallbackComplete="cb_print_atbo" />
    </dx:ASPxCallback>
    <dx:ASPxPopupControl HeaderText="PRINT ATBO" Font-Names="NewsCycle" CssClass="popup-panel" ScrollBars="None" Width="800" Height="700" AutoUpdatePosition="true" AllowResize="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ID="popup_print" ClientInstanceName="popup_print" runat="server" CloseAction="OuterMouseClick" ShowHeader="false" CloseOnEscape="true">
        <HeaderStyle CssClass="popup-header" />
    </dx:ASPxPopupControl>


    <dx:ASPxCallbackPanel runat="server" ID="cb_submit" ClientInstanceName="cb_submit" OnCallback="cb_submit_Callback">
        <ClientSideEvents EndCallback="" />
        <PanelCollection>
            <dx:PanelContent>
                <div class="row">
                    <div id="clear" class="col l6 m4 s12">
                        <dx:ASPxCallbackPanel runat="server" ID="new_applic_id" ClientInstanceName="new_applic_id" OnCallback="new_applic_id_Callback">
                            <ClientSideEvents BeginCallback="clear_txt" />
                            <PanelCollection>
                                <dx:PanelContent>
                                    <dx:ASPxFormLayout ID="formpassportdetails" Width="100%" Styles-LayoutItem-Caption-Font-Bold="true" runat="server">
                                        <SettingsItemCaptions Location="Top" />
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                                        <Items>
                                            <dx:LayoutGroup ColCount="2" Caption="PROFILE ENCODING" GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxStyle-Caption-BackColor="Transparent" GroupBoxDecoration="HeadingLine">
                                                <Items>
                                                    <dx:LayoutItem FieldName="" Caption="GROUP ID">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer runat="server">

                                                                <dx:ASPxTextBox ID="group_id" AutoPostBack="false" Width="100%" runat="server">
                                                                    <ClientSideEvents TextChanged="function(s, e) {grid_inbox.Refresh(); }" />
                                                                </dx:ASPxTextBox>

                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem Caption="LASTNAME">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                <dx:ASPxTextBox ID="lastname" AutoPostBack="false" Width="100%" runat="server"></dx:ASPxTextBox>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem Caption="FIRSTNAME">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                <dx:ASPxTextBox ID="firstname" AutoPostBack="false" Width="100%" runat="server"></dx:ASPxTextBox>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem Caption="MIDDLENAME">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                <dx:ASPxTextBox ID="middlename" AutoPostBack="false" Width="100%" runat="server"></dx:ASPxTextBox>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem FieldName="" Caption="DATE OF BIRTH">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                <dx:ASPxDateEdit ID="bdate" NullText="MM/DD/YYYY" DisplayFormatString="dd MMM yyyy" NullTextDisplayMode="UnfocusedAndFocused" AutoPostBack="false" runat="server" Width="100%">
                                                                </dx:ASPxDateEdit>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem FieldName="" Caption="GENDER">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                <dx:ASPxComboBox ID="gender" Width="100%" AutoPostBack="false" runat="server">
                                                                    <Items>
                                                                        <dx:ListEditItem Text="MALE" Value="MALE" />
                                                                        <dx:ListEditItem Text="FEMALE" Value="FEMALE" />
                                                                    </Items>
                                                                </dx:ASPxComboBox>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>


                                                    <dx:LayoutItem Width="100%" FieldName="" Caption="CERT DETAILS">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer runat="server" Width="100%">
                                                                <dx:ASPxMemo ID="req_purpose" AutoPostBack="false" runat="server" Width="100%" Height="100px"></dx:ASPxMemo>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem FieldName="" Caption="TRAVEL FROM">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                <dx:ASPxDateEdit ID="tdate_from" AutoPostBack="false" DisplayFormatString="dd MMM yyyy" NullTextDisplayMode="UnfocusedAndFocused" NullText="MM/DD/YYYY" runat="server" Width="100%">
                                                                </dx:ASPxDateEdit>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem FieldName="" Caption="TRAVEL TO">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                <dx:ASPxDateEdit ID="tdate_to" AutoPostBack="false" DisplayFormatString="dd MMM yyyy" NullTextDisplayMode="UnfocusedAndFocused" NullText="MM/DD/YYYY" runat="server" Width="100%">
                                                                </dx:ASPxDateEdit>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem FieldName="" Caption="VERIFIED BY">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                <dx:ASPxTextBox ID="verified_by" AutoPostBack="false" Width="100%" runat="server"></dx:ASPxTextBox>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem FieldName="" Caption="DATE VERIFIED">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                <dx:ASPxDateEdit ID="date_verified" AutoPostBack="false" NullText="MM/DD/YYYY" DisplayFormatString="dd MMM yyyy" NullTextDisplayMode="UnfocusedAndFocused" runat="server" Width="100%">
                                                                </dx:ASPxDateEdit>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem FieldName="" Caption="" Width="100%">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                                <dx:ASPxButton runat="server" Text="NEW GROUP ID" Width="50%" AutoPostBack="false">
                                                                    <ClientSideEvents Click="function(s, e) { new_applic_id.PerformCallback(); }" />
                                                                </dx:ASPxButton>
                                                                <dx:ASPxButton runat="server" Text="GROUP SAVE" Width="49.5%" AutoPostBack="false">
                                                                    <ClientSideEvents Click="function(s, e) { cb_submit.PerformCallback(); }" />
                                                                </dx:ASPxButton>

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
                    </div>
                    <div class="col l6 m4 s12">
                        <dx:ASPxGridView runat="server" Settings-GridLines="Horizontal" Caption="INBOX" ID="grid_inbox" DataSourceID="SQL_GRATIS_INBOX" KeyFieldName="PROFILE_ID;GROUP_ID" Width="100%" OnRowDeleting="grid_inbox_RowDeleting" ClientInstanceName="grid_inbox" AutoGenerateColumns="False">
                            <Images>
                                <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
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
                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager">
                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                            </SettingsPager>
                            <SettingsSearchPanel CustomEditorID="expr_search" />
                            <Columns>


                              <%--   <dx:GridViewCommandColumn SelectAllCheckboxMode="AllPages" ShowSelectCheckbox="true" VisibleIndex="0"></dx:GridViewCommandColumn>--%>
                                <dx:GridViewDataTextColumn FieldName="GROUP_ID" Caption="GROUP ID" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="PROFILE_ID"  VisibleIndex="0"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="FULLNAME" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="BDATE" Caption="DATE OF BIRTH" VisibleIndex="3"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataTextColumn FieldName="GENDER" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="VERIFIED_BY" VisibleIndex="5" Visible="false"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="DATE_VERIFIED" VisibleIndex="6" Visible="false"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataTextColumn FieldName="USER_ID" VisibleIndex="7" Visible="false"></dx:GridViewDataTextColumn>
                            </Columns>
                            <Styles>
                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                <Footer Font-Bold="true" Font-Names="Tahoma" Font-Size="Large"></Footer>
                            </Styles>
                            <Toolbars>
                                <dx:GridViewToolbar   Visible="true">
                                    <Items>
                                        <dx:GridViewToolbarItem>
                                            <Template>
                                                <dx:ASPxButtonEdit ID="expr_search" runat="server" AutoPostBack="false" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                            </Template>
                                        </dx:GridViewToolbarItem>
                                        <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                            <Items>
                                                <dx:GridViewToolbarItem Name="ExportToPDF" Text="&#xf1c1; PDF" DisplayMode="Text" />
                                                <dx:GridViewToolbarItem Name="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                                <dx:GridViewToolbarItem Name="ExportToXLS" Text="&#xf1c3; XLS" />
                                            </Items>
                                        </dx:GridViewToolbarItem>
                                        <dx:GridViewToolbarItem Command="Delete" DisplayMode="Image" />
                                        <dx:GridViewToolbarItem BeginGroup="true">
                                            <Template>
                                                <dx:ASPxButton runat="server" AutoPostBack="false" CssClass="transparent" ForeColor="GrayText" Height="65px" Text="&#xf02f; PRINT CERT">
                                                    <ClientSideEvents Click="print_print_records " />
                                                </dx:ASPxButton>
                                            </Template>
                                        </dx:GridViewToolbarItem>
                                    </Items>
                                </dx:GridViewToolbar>
                            </Toolbars>
                        </dx:ASPxGridView>
                    </div>
                </div>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
    <asp:SqlDataSource runat="server" ID="SQL_GRATIS_INBOX" ConnectionString='<%$ ConnectionStrings:CCS_GRATIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CCS_GRATIS_OracleDataAccessClient.ProviderName %>' SelectCommand='' DeleteCommand="DELETE FROM GRATIS_PROFILE_DATA WHERE PROFILE_ID = :PROFILE_ID AND GROUP_ID = :GROUP_ID"> 
        <DeleteParameters>
            <asp:Parameter Name="GROUP_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="PROFILE_ID" Type="String"></asp:Parameter>
        </DeleteParameters>
    </asp:SqlDataSource>

    <%-- <asp:SqlDataSource runat="server" ID="SQL_GRATIS_INBOX" ConnectionString='<%$ ConnectionStrings:CCS_GRATIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CCS_GRATIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM GRATIS_PROFILE_DATA'>
        <SelectParameters>
            <asp:SessionParameter SessionField="GROUP_NAME" />
        </SelectParameters>
    </asp:SqlDataSource>--%>
</asp:Content>
