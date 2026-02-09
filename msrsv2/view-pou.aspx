<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="view-pou.aspx.cs" Inherits="BIIS_PORTAL.msrs.view_pou" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        var canrefresh = true;
        function js_submit() {
            if (tb_concerned_name.GetText() != "" && cmb_contact_type.GetText() != "" && cmb_concern_type.GetText() != "" && cmb_unit.GetText() != "") {
                cb_submit.PerformCallback();
            }
      
        }

        function js_submit_end() {
            gv_request_list.Refresh();
            ASPxClientEdit.ClearEditorsInContainerById('div_editor');
        }

        function js_gotfocus() {
            canrefresh = false;
        }

        function js_lostfocus() {
            canrefresh = true;
        }

        function js_tick() {
            if (canrefresh) {
                gv_request_list.Refresh();
            }
        }

        function js_btn_click1(s, e) {
            tb_btn_click.SetText("Update");

            gv_request_list.UpdateEdit();
        }

        function js_btn_click2(s, e) {
            tb_btn_click.SetText("Close");

            gv_request_list.UpdateEdit();
        }

        function js_btn_click3(s, e) {
            ppc_print.Show();
            cbp_print.PerformCallback();
        }

        function js_tab_change() {
            gv_request_list.Refresh();
            //gv_employee_main.Refresh();
        }
    </script>

    <style type="text/css">
        .dxsplPane_Material, .dxsplPaneCollapsed_Material {
            background-color: white;
            border: 0px solid #E4E5E7;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxTextBox runat="server" ID="tb_btn_click" ClientInstanceName="tb_btn_click" ClientVisible="false"></dx:ASPxTextBox>

    <dx:ASPxTimer runat="server" ID="t_refresh" ClientInstanceName="t_refresh" Interval="9000">
        <ClientSideEvents Tick="js_tick" />
    </dx:ASPxTimer>

    <dx:ASPxCallback runat="server" ID="cb_submit" ClientInstanceName="cb_submit" OnCallback="cb_submit_Callback">
        <ClientSideEvents CallbackComplete="js_submit_end" />
    </dx:ASPxCallback>

    <div style="width: 100%; padding: 0 10px;">
        <div class="row">
            <dx:ASPxPageControl runat="server" ID="pc_main" ClientInstanceName="pc_main" Width="100%">
                <ClientSideEvents ActiveTabChanged="js_tab_change" />
                <TabPages>
                    <dx:TabPage Text="Create">
                        <ContentCollection>
                            <dx:ContentControl>
                                <div>
                                    <div class="col s12">
                                        <div class="pull-right" style="padding-right: 40px;">
                                            <div class="col">
                                                <dx:ASPxLabel runat="server" Text="&#xf0c8;"></dx:ASPxLabel>
                                                <dx:ASPxLabel runat="server" Text="-Ongoing"></dx:ASPxLabel>
                                            </div>
                                            <div class="col">
                                                <dx:ASPxLabel runat="server" Text="&#xf0c8;" ForeColor="#dfdfdf"></dx:ASPxLabel>
                                                <dx:ASPxLabel runat="server" Text="-Delayed"></dx:ASPxLabel>
                                            </div>
                                            <div class="col">
                                                <dx:ASPxLabel runat="server" Text="&#xf0c8;" ForeColor="#ff0000"></dx:ASPxLabel>
                                                <dx:ASPxLabel runat="server" Text="-Cancelled"></dx:ASPxLabel>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col s12">
                                        <div class="col s4" id="div_editor">
                                            <dx:ASPxFormLayout runat="server" Width="100%">
                                                <SettingsItemCaptions Location="Top" />
                                                <Items>
                                                    <dx:LayoutGroup Caption="Create New Request" ColCount="2" Width="100%" Height="100%">
                                                        <SettingsItemCaptions Location="Top" />
                                                        <Items>
                                                            <dx:LayoutItem Caption="Person Concerned:" ColSpan="2" Width="100%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxTextBox Width="100%" runat="server" ID="tb_concerned_name" ClientInstanceName="tb_concerned_name" MaxLength="150">
                                                                            <ValidationSettings ErrorDisplayMode="None">
                                                                                <RequiredField IsRequired="true" />
                                                                            </ValidationSettings>
                                                                        </dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>

                                                            <dx:LayoutItem Caption="Local No.:" ColSpan="2" Width="100%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxTextBox Width="100%" runat="server" ID="tb_local_no" ClientInstanceName="tb_local_no" MaxLength="30">
                                                                        </dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>


                                                            <dx:LayoutItem Caption="Requested Through:" Width="50%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxComboBox Width="100%" runat="server" ID="cmb_contact_type" ClientInstanceName="cmb_contact_type" DataSourceID="sql_contact_table" TextField="CONTACT_TYPE_NAME" ValueField="CONTACT_TYPE_ID">
                                                                            <ValidationSettings ErrorDisplayMode="None">
                                                                                <RequiredField IsRequired="true" />
                                                                            </ValidationSettings>
                                                                        </dx:ASPxComboBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>

                                                            <dx:LayoutItem Caption="Issue/Concern Type:" Width="50%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxComboBox Width="100%" runat="server" ID="cmb_concern_type" ClientInstanceName="cmb_concern_type" DataSourceID="sql_concern_table" TextField="CONCERN_TYPE_NAME" ValueField="CONCERN_TYPE_ID">
                                                                            <ValidationSettings ErrorDisplayMode="None">
                                                                                <RequiredField IsRequired="true" />
                                                                            </ValidationSettings>
                                                                        </dx:ASPxComboBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>

                                                            <dx:LayoutItem Caption="Issue/Concern Details (max.600 characters):" ColSpan="2" Width="100%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxMemo runat="server" ID="mm_concern_details" ClientInstanceName="mm_concern_details" Rows="5" MaxLength="600"></dx:ASPxMemo>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>

                                                            <dx:LayoutItem Caption="Personnel" ColSpan="2" Width="100%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxComboBox Width="100%" runat="server" ID="cmb_unit" ClientInstanceName="cmb_unit" DataSourceID="sql_unit_table" TextField="EMP_FULLNAME" ValueField="EMP_ID">
                                                                            <ValidationSettings ErrorDisplayMode="None">
                                                                                <RequiredField IsRequired="true" />
                                                                            </ValidationSettings>
                                                                        </dx:ASPxComboBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>

                                                            <dx:LayoutItem Caption="" ColSpan="2" Width="100%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxButton runat="server" Text="Submit" CssClass="pull-right" AutoPostBack="false">
                                                                            <ClientSideEvents Click="js_submit" />
                                                                        </dx:ASPxButton>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>

                                                        </Items>
                                                    </dx:LayoutGroup>
                                                </Items>
                                            </dx:ASPxFormLayout>
                                        </div>
                                        <div class="col s8">
                                            <dx:ASPxGridView Width="100%" runat="server" ID="gv_request_list" ClientInstanceName="gv_request_list" DataSourceID="sql_request_main" KeyFieldName="REQUEST_ID" OnHtmlRowPrepared="gv_request_list_HtmlRowPrepared" OnRowUpdating="gv_request_list_RowUpdating" AutoGenerateColumns="False">
                                                <SettingsLoadingPanel Mode="Disabled" />
                                                <Paddings Padding="19" />

                                                <SettingsEditing Mode="EditForm">
                                                </SettingsEditing>
                                                <SettingsCommandButton>
                                                    <EditButton Text="&#xf115;">
                                                        <Styles>
                                                            <Style ForeColor="Black" Font-Size="20px" Font-Names="FontAwesome"></Style>
                                                        </Styles>
                                                    </EditButton>
                                                </SettingsCommandButton>
                                                <Columns>
                                                    <dx:GridViewCommandColumn ShowEditButton="true" VisibleIndex="0" Width="5%" Caption="DETAILS"></dx:GridViewCommandColumn>
                                                    <dx:GridViewDataTextColumn FieldName="REQUEST_ID" VisibleIndex="1" Caption="REQUEST NO." SortIndex="0" SortOrder="Descending"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="REQUESTER_NAME" VisibleIndex="2" Caption="REQUESTED BY." Visible="false"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="REQUESTER_OFFICE" VisibleIndex="3" Caption="OFFICE" Visible="false"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="OFFICE_LOCAL_NO" VisibleIndex="4" Caption="LOCAL NO." Visible="false"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="EMP_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" VisibleIndex="6" Caption="ASSIGNED TO"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="UNIT_NAME" VisibleIndex="5" Caption="SENT TO"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="CONCERN_TYPE_NAME" Visible="false"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="TICKET_STATUS_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                </Columns>

                                                <Templates>
                                                    <EditForm>
                                                        <div class="row col s12 pull-left">
                                                            <dx:ASPxTextBox runat="server" ID="etb_request_id" Text='<%# BIND("REQUEST_ID")%>' ClientVisible="false"></dx:ASPxTextBox>
                                                            <dx:ASPxTextBox runat="server" ID="etb_receiver_name" Text='<%# BIND("RECEIVER_NAME")%>' ClientVisible="false"></dx:ASPxTextBox>
                                                            <dx:ASPxTextBox runat="server" ID="etb_emp_id" Text='<%# BIND("EMP_ID")%>' ClientVisible="false"></dx:ASPxTextBox>
                                                            <dx:ASPxTextBox runat="server" ID="etb_emp_name" Text='<%# BIND("FULLNAME")%>' ClientVisible="false"></dx:ASPxTextBox>
                                                            <dx:ASPxTextBox runat="server" ID="etb_datetime_assignedu" Text='<%# BIND("DATETIME_ASSIGNED_U")%>' ClientVisible="false"></dx:ASPxTextBox>
                                                            <dx:ASPxTextBox runat="server" ID="etb_assistant_unit" Text='<%# BIND("ASSISTANT_UNIT")%>' ClientVisible="false"></dx:ASPxTextBox>
                                                            <dx:ASPxTextBox runat="server" ID="etb_unit_name" Text='<%# BIND("UNIT_NAME")%>' ClientVisible="false"></dx:ASPxTextBox>
                                                            <dx:ASPxTextBox runat="server" ID="etb_datetime_closed" Text='<%# BIND("DATETIME_CLOSED")%>' ClientVisible="false"></dx:ASPxTextBox>
                                                            <dx:ASPxTextBox runat="server" ID="etb_status" Text='<%# BIND("TICKET_STATUS_ID")%>' ClientVisible="false"></dx:ASPxTextBox>

                                                            <dx:ASPxButton runat="server" Text="&#xf114;" AutoPostBack="False" CausesValidation="false" CssClass="btn btn-light btn-xs" Font-Size="20px">
                                                                <ClientSideEvents Click="function(s, e){ gv_request_list.CancelEdit(); }" />
                                                            </dx:ASPxButton>
                                                        </div>
                                                        <div class="row col s12">
                                                            <dx:ASPxRoundPanel runat="server" ID="erp_main" Collapsed="false" HeaderText="Request Details" ShowCollapseButton="false" AllowCollapsingByHeaderClick="false">
                                                                <PanelCollection>
                                                                    <dx:PanelContent>
                                                                        <dx:ASPxFormLayout Width="100%" Height="100%" runat="server" ID="efl_main" ColCount="3">
                                                                            <SettingsItemCaptions Location="Top" />
                                                                            <Items>
                                                                                <dx:LayoutItem Caption="Person Concerned:" Width="33%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxTextBox Width="100%" runat="server" ID="etb_concerned_name" Text='<%# BIND("REQUESTER_NAME")%>' ReadOnly="true">
                                                                                                <ReadOnlyStyle ForeColor="Black">
                                                                                                </ReadOnlyStyle>
                                                                                            </dx:ASPxTextBox>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>

                                                                                <dx:LayoutItem Caption="Office:" Width="33%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxTextBox Width="100%" runat="server" ID="etb_requester_office" Text='<%# BIND("REQUESTER_OFFICE")%>' ReadOnly="true">
                                                                                                <ReadOnlyStyle ForeColor="Black">
                                                                                                </ReadOnlyStyle>
                                                                                            </dx:ASPxTextBox>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>

                                                                                <dx:LayoutItem Caption="Local No.:" Width="33%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxTextBox Width="100%" runat="server" ID="etb_local_no" Text='<%# BIND("OFFICE_LOCAL_NO")%>' ReadOnly="true">
                                                                                                <ReadOnlyStyle ForeColor="Black">
                                                                                                </ReadOnlyStyle>
                                                                                            </dx:ASPxTextBox>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>

                                                                                <dx:LayoutItem Caption="Requested Through:" Width="33%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxTextBox Width="100%" runat="server" ID="etb_contact_type" Text='<%# BIND("CONTACT_TYPE_NAME")%>' ReadOnly="true">
                                                                                                <ReadOnlyStyle ForeColor="Black">
                                                                                                </ReadOnlyStyle>
                                                                                            </dx:ASPxTextBox>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>

                                                                                <dx:LayoutItem Caption="Date/Time Requested:" Width="33%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxTextBox Width="100%" runat="server" ID="etb_date_requested" Text='<%# BIND("DATETIME_RECEIVED")%>' ReadOnly="true">
                                                                                                <ReadOnlyStyle ForeColor="Black">
                                                                                                </ReadOnlyStyle>
                                                                                            </dx:ASPxTextBox>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>

                                                                                <dx:LayoutItem Caption="Issue/Concern Type:" Width="33%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxTextBox Width="100%" runat="server" ID="etb_concern_type" Text='<%# BIND("CONCERN_TYPE_NAME")%>' ReadOnly="true">
                                                                                                <ReadOnlyStyle ForeColor="Black">
                                                                                                </ReadOnlyStyle>
                                                                                            </dx:ASPxTextBox>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>

                                                                                <dx:LayoutItem Caption="ASSIGNED TO:" Width="33%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxComboBox Width="100%" runat="server" Value='<%# BIND("FULLNAME")%>' ID="ecmb_unit_name" DataSourceID="sql_unit_table" TextField='EMP_FULLNAME' ValueField="EMP_ID">
                                                                                                <ClientSideEvents GotFocus="js_gotfocus" LostFocus="js_lostfocus" />
                                                                                                <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text">
                                                                                                    <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                                </ValidationSettings>
                                                                                            </dx:ASPxComboBox>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>

                                                                                <dx:LayoutItem Caption="Issue/Concern Details:" ColSpan="3" Width="100%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxMemo runat="server" ID="emm_details" Text='<%# BIND("CONCERN_DETAILS")%>' Rows="5" ReadOnly="true">
                                                                                                <ReadOnlyStyle ForeColor="Black">
                                                                                                </ReadOnlyStyle>
                                                                                            </dx:ASPxMemo>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>

                                                                                <dx:LayoutItem Caption="" ColSpan="3" Width="100%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <div class="pull-right">
                                                                                                <div class="pull-right" style="margin-left: 10px;">
                                                                                                    <dx:ASPxButton runat="server" Text="&#xf0c7;" Font-Size="20px" AutoPostBack="false" CausesValidation="false">
                                                                                                        <ClientSideEvents Click="js_btn_click1" />
                                                                                                    </dx:ASPxButton>
                                                                                                </div>
                                                                                                <div class="pull-right">
                                                                                                    <dx:ASPxButton runat="server" Text="&#xf02f;" Font-Size="20px" AutoPostBack="false" CausesValidation="false">
                                                                                                        <ClientSideEvents Click="js_btn_click3" />
                                                                                                    </dx:ASPxButton>
                                                                                                </div>
                                                                                            </div>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>
                                                                            </Items>
                                                                        </dx:ASPxFormLayout>
                                                                    </dx:PanelContent>
                                                                </PanelCollection>
                                                            </dx:ASPxRoundPanel>
                                                        </div>
                                                        <div class="row col s12">
                                                            <dx:ASPxRoundPanel runat="server" ID="erp_client" ShowCollapseButton="true" Collapsed="true" HeaderText="Client Feedback" AllowCollapsingByHeaderClick="true">
                                                                <PanelCollection>
                                                                    <dx:PanelContent>
                                                                        <dx:ASPxFormLayout runat="server" ID="fl_client" ColCount="1" Width="100%">
                                                                            <SettingsItemCaptions Location="Left" />
                                                                            <Items>
                                                                                <dx:LayoutItem Caption="Workmanship" Width="100%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxRadioButtonList Width="50%" runat="server" ID="erbl_workmanship" RepeatDirection="Horizontal" SelectedIndex="5">
                                                                                                <Border BorderStyle="None" />
                                                                                                <Items>
                                                                                                    <dx:ListEditItem Text="N/A" Value="0" />
                                                                                                    <dx:ListEditItem Text="1" Value="1" />
                                                                                                    <dx:ListEditItem Text="2" Value="2" />
                                                                                                    <dx:ListEditItem Text="3" Value="3" />
                                                                                                    <dx:ListEditItem Text="4" Value="4" />
                                                                                                    <dx:ListEditItem Text="5" Value="5" />
                                                                                                </Items>
                                                                                            </dx:ASPxRadioButtonList>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>

                                                                                <dx:LayoutItem Caption="Cleanliness" Width="100%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxRadioButtonList Width="50%" runat="server" ID="erbl_cleanliness" RepeatDirection="Horizontal" SelectedIndex="5">
                                                                                                <Border BorderStyle="None" />
                                                                                                <Items>
                                                                                                    <dx:ListEditItem Text="N/A" Value="0" />
                                                                                                    <dx:ListEditItem Text="1" Value="1" />
                                                                                                    <dx:ListEditItem Text="2" Value="2" />
                                                                                                    <dx:ListEditItem Text="3" Value="3" />
                                                                                                    <dx:ListEditItem Text="4" Value="4" />
                                                                                                    <dx:ListEditItem Text="5" Value="5" />
                                                                                                </Items>
                                                                                            </dx:ASPxRadioButtonList>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>

                                                                                <dx:LayoutItem Caption="Response Time" Width="100%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxRadioButtonList Width="50%" runat="server" ID="erbl_response_time" RepeatDirection="Horizontal" SelectedIndex="5">
                                                                                                <Border BorderStyle="None" />
                                                                                                <Items>
                                                                                                    <dx:ListEditItem Text="N/A" Value="0" />
                                                                                                    <dx:ListEditItem Text="1" Value="1" />
                                                                                                    <dx:ListEditItem Text="2" Value="2" />
                                                                                                    <dx:ListEditItem Text="3" Value="3" />
                                                                                                    <dx:ListEditItem Text="4" Value="4" />
                                                                                                    <dx:ListEditItem Text="5" Value="5" />
                                                                                                </Items>
                                                                                            </dx:ASPxRadioButtonList>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>

                                                                                <dx:LayoutItem Caption="Courtesy" Width="100%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxRadioButtonList Width="50%" runat="server" ID="erbl_courtesy" RepeatDirection="Horizontal" SelectedIndex="5">
                                                                                                <Border BorderStyle="None" />
                                                                                                <Items>
                                                                                                    <dx:ListEditItem Text="N/A" Value="0" />
                                                                                                    <dx:ListEditItem Text="1" Value="1" />
                                                                                                    <dx:ListEditItem Text="2" Value="2" />
                                                                                                    <dx:ListEditItem Text="3" Value="3" />
                                                                                                    <dx:ListEditItem Text="4" Value="4" />
                                                                                                    <dx:ListEditItem Text="5" Value="5" />
                                                                                                </Items>
                                                                                            </dx:ASPxRadioButtonList>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>

                                                                                <dx:LayoutItem Caption="Feedback By:" Width="100%">
                                                                                    <CaptionSettings Location="Top" />
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxTextBox Width="100%" runat="server" ID="etb_feedback_by">
                                                                                                <ClientSideEvents GotFocus="js_gotfocus" LostFocus="js_lostfocus" />
                                                                                            </dx:ASPxTextBox>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>

                                                                                <dx:LayoutItem Caption="Comments/Suggestions/Recommendation" Width="50%">
                                                                                    <CaptionSettings Location="Top" />
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxMemo Width="100%" runat="server" ID="etb_suggestions" Text='<%# BIND("SUGGESTIONS")%>' MaxLength="600" Rows="5">
                                                                                                <ClientSideEvents GotFocus="js_gotfocus" LostFocus="js_lostfocus" />
                                                                                            </dx:ASPxMemo>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>

                                                                                <dx:LayoutItem Caption="" Width="100%" ColSpan="1">
                                                                                    <CaptionSettings Location="Top" />
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <div class="pull-right">
                                                                                                <dx:ASPxButton runat="server" Text="&#xf00c;" Font-Size="20px" AutoPostBack="false" CausesValidation="false">
                                                                                                    <ClientSideEvents Click="js_btn_click2" />
                                                                                                </dx:ASPxButton>
                                                                                            </div>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>
                                                                            </Items>
                                                                        </dx:ASPxFormLayout>
                                                                    </dx:PanelContent>
                                                                </PanelCollection>
                                                            </dx:ASPxRoundPanel>
                                                        </div>
                                                        <div class="row col s12">
                                                            <dx:ASPxRoundPanel runat="server" ID="erp_hlogs" ShowCollapseButton="true" Collapsed="true" HeaderText="Delay Logs" AllowCollapsingByHeaderClick="true">
                                                                <PanelCollection>
                                                                    <dx:PanelContent>
                                                                        <dx:ASPxGridView Width="100%" runat="server" ID="gv_request_hlogs" ClientInstanceName="gv_request_hlogs" DataSourceID="sql_delay_logs" KeyFieldName="REQUEST_ID" AutoGenerateColumns="False" OnBeforePerformDataSelect="gv_request_logs_BeforePerformDataSelect">
                                                                            <SettingsLoadingPanel Mode="Disabled" />
                                                                            <Paddings Padding="19" />

                                                                            <Columns>
                                                                                <dx:GridViewDataTextColumn FieldName="REQUEST_ID" VisibleIndex="1" Caption="REQUEST NO." SortIndex="0" SortOrder="Descending" Visible="false"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="DATETIME_RECEIVED" VisibleIndex="2" Caption="DATETIME RECEIVED"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="DATETIME_DELAYED" VisibleIndex="3" Caption="DATETIME DELAYED"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="UNIT_ABBRE" VisibleIndex="4" Caption="UNIT"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="DELAY_REMARKS" VisibleIndex="5" Caption="DELAY REMARKS"></dx:GridViewDataTextColumn>
                                                                            </Columns>
                                                                        </dx:ASPxGridView>
                                                                    </dx:PanelContent>
                                                                </PanelCollection>
                                                            </dx:ASPxRoundPanel>
                                                        </div>
                                                        <div class="row col s12">
                                                            <dx:ASPxRoundPanel runat="server" ID="erp_clogs" ShowCollapseButton="true" Collapsed="true" HeaderText="Cancel Logs" AllowCollapsingByHeaderClick="true">
                                                                <PanelCollection>
                                                                    <dx:PanelContent>
                                                                        <dx:ASPxGridView Width="100%" runat="server" ID="gv_request_clogs" ClientInstanceName="gv_request_clogs" DataSourceID="sql_request_logs" KeyFieldName="REQUEST_ID" AutoGenerateColumns="False" OnBeforePerformDataSelect="gv_request_logs_BeforePerformDataSelect">
                                                                            <SettingsLoadingPanel Mode="Disabled" />
                                                                            <Paddings Padding="19" />

                                                                            <Columns>
                                                                                <dx:GridViewDataTextColumn FieldName="REQUEST_ID" VisibleIndex="1" Caption="REQUEST NO." SortIndex="0" SortOrder="Descending" Visible="false"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="DATETIME_RECEIVED" VisibleIndex="2" Caption="DATETIME RECEIVED"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="DATETIME_RETURNED" VisibleIndex="3" Caption="DATETIME RETURNED"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="UNIT_ABBRE" VisibleIndex="4" Caption="UNIT"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="RETURN_REMARKS" VisibleIndex="5" Caption="CANCEL REMARKS"></dx:GridViewDataTextColumn>
                                                                            </Columns>
                                                                        </dx:ASPxGridView>
                                                                    </dx:PanelContent>
                                                                </PanelCollection>
                                                            </dx:ASPxRoundPanel>
                                                        </div>
                                                    </EditForm>
                                                </Templates>
                                            </dx:ASPxGridView>
                                        </div>
                                    </div>
                                </div>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                </TabPages>
            </dx:ASPxPageControl>

        </div>
    </div>

    <dx:ASPxPopupControl runat="server" ID="ppc_print" ClientInstanceName="ppc_print" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowOnPageLoad="false" HeaderText="Print Service Request Form" Width="965px" Height="850px">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxCallbackPanel runat="server" ID="cbp_print" ClientInstanceName="cbp_print" Height="100%" OnCallback="cbp_print_Callback">
                    <SettingsLoadingPanel Enabled="false" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxSplitter runat="server" Height="100%">
                                <Panes>
                                    <dx:SplitterPane ContentUrl="print-form.aspx">
                                    </dx:SplitterPane>
                                </Panes>
                            </dx:ASPxSplitter>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <%-- GRIDVIEW DATASOURCE --%>
    <asp:SqlDataSource ID="sql_request_main" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>'
        SelectCommand='SELECT A.REQUEST_ID, A.RECEIVER_ID, A.RECEIVER_NAME, A.DATETIME_RECEIVED, A.REQUESTER_NAME, A.REQUESTER_OFFICE, A.OFFICE_LOCAL_NO, A.REQUEST_METHOD_ID, A.CONCERN_TYPE_ID, A.CONCERN_DETAILS, A.ASSISTANT_UNIT, A.UNIT_NAME, A.EMP_ID, D.EMP_FULLNAME AS FULLNAME, A.DATETIME_ASSIGNED_U, A.DATETIME_ASSIGNED, A.ASSIGNED_BY_ID, A.ASSIGNED_BY_NAME, A.DATETIME_CLOSED, A.TICKET_STATUS_ID, B.CONCERN_TYPE_ID, B.CONCERN_TYPE_NAME, C.CONTACT_TYPE_ID, C.CONTACT_TYPE_NAME, A.WORKMANSHIP, A.CLEANLINESS, A.RESPONSE_TIME, A.COURTESY, A.FEEDBACK_BY, A.SUGGESTIONS FROM REQUEST_MAIN A INNER JOIN CONCERN_TYPE_TABLE B ON A.CONCERN_TYPE_ID = B.CONCERN_TYPE_ID INNER JOIN CONTACT_TYPE_TABLE C ON A.REQUEST_METHOD_ID = C.CONTACT_TYPE_ID LEFT OUTER JOIN UNIT_EMP_LIST D ON A.EMP_ID = D.EMP_ID WHERE (A.TICKET_STATUS_ID = 1 OR A.TICKET_STATUS_ID = 2 OR A.TICKET_STATUS_ID = 3 OR A.TICKET_STATUS_ID = 5 OR A.TICKET_STATUS_ID = 6) AND A.ASSISTANT_UNIT = :POU_PORT'
        UpdateCommand='UPDATE REQUEST_MAIN SET DATETIME_ASSIGNED_U = :DATETIME_ASSIGNED_U, EMP_ID = :EMP_ID, FULLNAME = :FULLNAME, DATETIME_CLOSED = :DATETIME_CLOSED, TICKET_STATUS_ID = :TICKET_STATUS_ID, WORKMANSHIP = :WORKMANSHIP, CLEANLINESS = :CLEANLINESS, RESPONSE_TIME = :RESPONSE_TIME, COURTESY = :COURTESY, FEEDBACK_BY = :FEEDBACK_BY, SUGGESTIONS = :SUGGESTIONS WHERE REQUEST_ID = :REQUEST_ID'>
       <SelectParameters>
             <asp:SessionParameter Name="POU_PORT" Type="String" SessionField="POU_PORT"></asp:SessionParameter>
       </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="DATETIME_ASSIGNED_U" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="EMP_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATETIME_CLOSED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="TICKET_STATUS_ID" Type="String"></asp:Parameter>

            <asp:Parameter Name="WORKMANSHIP" Type="Int32"></asp:Parameter>
            <asp:Parameter Name="CLEANLINESS" Type="Int32"></asp:Parameter>
            <asp:Parameter Name="RESPONSE_TIME" Type="Int32"></asp:Parameter>
            <asp:Parameter Name="COURTESY" Type="Int32"></asp:Parameter>
            <asp:Parameter Name="FEEDBACK_BY" Type="String"></asp:Parameter>
            <asp:Parameter Name="SUGGESTIONS" Type="String"></asp:Parameter>

            <asp:Parameter Name="REQUEST_ID" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="sql_request_logs" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>'
        SelectCommand='SELECT * FROM RETURN_LOGS INNER JOIN UNIT_TABLE ON RETURN_LOGS.ASSISTANT_UNIT = UNIT_TABLE.UNIT_ID WHERE REQUEST_ID = :REQUEST_ID'>
        <SelectParameters>
            <asp:SessionParameter Name="REQUEST_ID" Type="String" SessionField="S_REQUEST_ID"></asp:SessionParameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="sql_delay_logs" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>'
        SelectCommand='SELECT * FROM DELAY_LOGS INNER JOIN UNIT_TABLE ON DELAY_LOGS.ASSISTANT_UNIT = UNIT_TABLE.UNIT_ID WHERE REQUEST_ID = :REQUEST_ID'>
        <SelectParameters>
            <asp:SessionParameter Name="REQUEST_ID" Type="String" SessionField="S_REQUEST_ID"></asp:SessionParameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <%-- DROPDOWN DATASOURCE --%>
    <asp:SqlDataSource ID="sql_concern_table" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "CONCERN_TYPE_TABLE"'></asp:SqlDataSource>
    <asp:SqlDataSource ID="sql_contact_table" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "CONTACT_TYPE_TABLE"'></asp:SqlDataSource>
    <asp:SqlDataSource ID="sql_unit_table" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "UNIT_EMP_LIST" WHERE UNIT_ID = :UNIT_ID'>
         <SelectParameters>
            <asp:Parameter Name="UNIT_ID" Type="String"></asp:Parameter>
        </SelectParameters>
    </asp:SqlDataSource>

</asp:Content>
