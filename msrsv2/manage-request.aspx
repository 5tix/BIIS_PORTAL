<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-request.aspx.cs" Inherits="BIIS_PORTAL.msrsv2.manage_request" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function myDetails(s, e) {
            s.GetRowValues(e.visibleIndex, 'REQUEST_ID;REQUESTER_OFFICE;UNIT_NAME;FULLNAME;RECEIVER_NAME;DATETIME_RECEIVED;REQUESTER_NAME;OFFICE_LOCAL_NO;WORKSTATION_DETAILS;DATETIME_ASSIGNED;CONCERN_TYPE_NAME;CONCERN_DETAILS;ASSISTANT_UNIT;CONTACT_TYPE_NAME;TICKET_STATUS_ID;DATETIME_ASSIGNED', OnGetRowValues);
        }

        function OnGetRowValues(values) {
            var newval = values[0];
            tbid.SetText(newval);
            newval = values[13];
            tbthrough.SetText(newval);
            newval = values[4];
            lblencoder.SetText(newval);
            newval = values[5];
            lbldtreq.SetText(newval);
            newval = values[6];
            lblrequester.SetText(newval);
            newval = values[7];
            lblcontact.SetText(newval);
            newval = values[1];
            lbloffice.SetText(newval);
            newval = values[8];
            lblip.SetText(newval);
            newval = values[2];
            lblunit.SetText(newval);
            //newval = values[12];
            //lblunit.SetSelectedIndex(newval - 1);
            newval = values[3];
            lblpersonnel.SetText(newval);
            newval = values[9];
            lbldtservice.SetText(newval);
            newval = values[10];
            lblconcern.SetText(newval);
            newval = values[11];
            lbldetails.SetText(newval);
            newval = values[14];
            tbstatus.SetText(newval);

            newval = values[15];
            tbdate2.SetText(newval);
            showpopup();
        }

        function showpopup() {
            rblworkmanship.SetSelectedIndex(4);
            rblcleanliness.SetSelectedIndex(4);
            rblresponsetime.SetSelectedIndex(4);
            rblcourtesy.SetSelectedIndex(4);
            etb_feedback_by.SetText("");
            etb_suggestions.SetText("");
            pcdetails.SetActiveTabIndex(0);
            ppcdetails.Show();
        }

        function enableworkstation(s, e) {
            if (s.GetValue() == 4) {
                tb_ip_address.SetEnabled(true);
                tb_ip_address.SetText("");
            } else {
                tb_ip_address.SetEnabled(false);
                tb_ip_address.SetText("N/A");
            }
        }

        function submitnew() {
            var name = tb_concerned_name.GetText().toLowerCase();
            if (ASPxClientEdit.ValidateGroup('one')) {
                if (name.indexOf('employ') > -1) {
                    alert("Please enter a proper name.");
                } else {
                    if (cmb_concern_type.GetSelectedIndex() == 3 && tb_ip_address.GetText() == "0.0.0.0") {
                        alert("Please enter a proper IP address.");
                    } else {
                        cbnew.PerformCallback();
                    }
                }
            } else {
                alert('Please fill up required field.');
            }
        }
        function submitnewcomplete() {
            alert("Request added.");
            gv_request_list.Refresh();

            tb_concerned_name.SetText("");
            cmb_office.SetSelectedIndex(0);
            tb_local_no.SetText("");
            tb_ip_address.SetText("");
            cmb_contact_type.SetSelectedIndex(0);
            cmb_concern_type.SetSelectedIndex(0);
            mm_concern_details.SetText("");
            cmb_unit.SetSelectedIndex(0);
        }
        
        function submitprint() {
            //cbpprint.PerformCallback();
            var val0 = "print-form.aspx?";
            var val1 = "val1=" + tbid.GetText();
            var val2 = "&val2=" + tbthrough.GetText();
            var val3 = "&val3=" + lbldtreq.GetText();
            var val4 = "&val4=" + lbloffice.GetText();
            var val5 = "&val5=" + lblrequester.GetText();
            var val6 = "&val6=" + lblencoder.GetText();
            var val7 = "&val7=" + lblconcern.GetText();
            var val8 = "&val8=" + lblpersonnel.GetText();
            var val9 = "&val9=" + lbldetails.GetText();
            var val10 = "&val10=" + tbdate2.GetText();
            smain.GetPaneByName('spmain').SetContentUrl(val0.concat(val1, val2, val3, val4, val5, val6, val7, val8, val9, val10));
            ppcprint.Show();
        }
        function submitprintcomplete() {
            //ppcprint.Show();
        }
        function submitclose() {
            cbclose.PerformCallback();
        }
        function submitclosecomplete() {
            alert("Request closed.");
            gv_request_list.Refresh();
            ppcdetails.Hide();
        }
        function submitcancel() {
            if (confirm("Cancel request?")) {
                cbcancel.PerformCallback();
            }
        }
        function submitcancelcomplete() {
            alert("Request cancelled.");
            gv_request_list.Refresh();
            ppcdetails.Hide();
        }
        function refreshgrid() {
            gv_request_list.Refresh();
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <%--extras--%>
    <dx:ASPxTextBox runat="server" ID="tbid" ClientInstanceName="tbid" ClientVisible="false"></dx:ASPxTextBox>
    <dx:ASPxTextBox runat="server" ID="tbthrough" ClientInstanceName="tbthrough" ClientVisible="false"></dx:ASPxTextBox>
    <dx:ASPxTextBox runat="server" ID="tbstatus" ClientInstanceName="tbstatus" ClientVisible="false"></dx:ASPxTextBox>
    <dx:ASPxTextBox runat="server" ID="tbdate2" ClientInstanceName="tbdate2" ClientVisible="false"></dx:ASPxTextBox>
    <dx:ASPxTimer runat="server" ID="t_refresh" ClientInstanceName="t_refresh" Interval="9000">
        <ClientSideEvents Tick="refreshgrid" />
    </dx:ASPxTimer>

    <%--callbacks--%>
    <dx:ASPxCallback runat="server" ID="cbnew" ClientInstanceName="cbnew" OnCallback="cbnew_Callback">
        <ClientSideEvents CallbackComplete="submitnewcomplete" />
    </dx:ASPxCallback>
    <dx:ASPxCallback runat="server" ID="cbclose" ClientInstanceName="cbclose" OnCallback="cbclose_Callback">
        <ClientSideEvents CallbackComplete="submitclosecomplete" />
    </dx:ASPxCallback>
    <dx:ASPxCallback runat="server" ID="cbcancel" ClientInstanceName="cbcancel" OnCallback="cbcancel_Callback">
        <ClientSideEvents CallbackComplete="submitcancelcomplete" />
    </dx:ASPxCallback>

    <div class="row">
        <div class="col s4" id="div_editor">
            <dx:ASPxFormLayout runat="server" Width="100%">
                <SettingsItemCaptions Location="Top" />
                <Items>
                    <dx:LayoutGroup Caption="New Request" ColCount="2" Width="100%" Height="100%">
                        <SettingsItemCaptions Location="Top" />
                        <Items>
                            <dx:LayoutItem Caption="Person Concerned:" ColSpan="2" Width="100%">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxTextBox Width="100%" runat="server" ID="tb_concerned_name" ClientInstanceName="tb_concerned_name" MaxLength="150">
                                            <ValidationSettings ErrorDisplayMode="None" ValidationGroup="one">
                                                <RequiredField IsRequired="true" />
                                            </ValidationSettings>
                                        </dx:ASPxTextBox>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                            <dx:LayoutItem Caption="Office:" ColSpan="2" Width="100%">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxComboBox Width="100%" runat="server" ID="cmb_office" ClientInstanceName="cmb_office" DataSourceID="sqlofficelist" TextField="CLUSTER_NAME" ValueField="ID" SelectedIndex="0" AllowNull="false">
                                        </dx:ASPxComboBox>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                            <dx:LayoutItem Caption="Contact Details:" Width="50%">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxTextBox Width="100%" runat="server" ID="tb_local_no" ClientInstanceName="tb_local_no" MaxLength="30">
                                        </dx:ASPxTextBox>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                            <dx:LayoutItem Caption="Workstation Details:" Width="50%">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxTextBox Width="100%" runat="server" ID="tb_ip_address" ClientInstanceName="tb_ip_address" MaxLength="30" ClientEnabled="false" Text="N/A">
                                            <MaskSettings Mask="<0..255>.<0..255>.<0..255>.<0..255>" />
                                        </dx:ASPxTextBox>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                            <dx:LayoutItem Caption="Requested Through:" Width="50%">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxComboBox Width="100%" runat="server" ID="cmb_contact_type" ClientInstanceName="cmb_contact_type" DataSourceID="sqlcontactlist" TextField="CONTACT_TYPE_NAME" ValueField="CONTACT_TYPE_ID" SelectedIndex="0" AllowNull="false">
                                        </dx:ASPxComboBox>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                            <dx:LayoutItem Caption="Issue/Concern Type:" Width="50%">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxComboBox Width="100%" runat="server" ID="cmb_concern_type" ClientInstanceName="cmb_concern_type" DataSourceID="sqltypelist" TextField="CONCERN_TYPE_NAME" ValueField="CONCERN_TYPE_ID" SelectedIndex="0" AllowNull="false">
                                            <ClientSideEvents ValueChanged="enableworkstation" />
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

                            <dx:LayoutItem Caption="Send To:" ColSpan="2" Width="100%">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxComboBox Width="100%" runat="server" ID="cmb_unit" ClientInstanceName="cmb_unit" DataSourceID="sqlunitlist" TextField="UNIT_NAME" ValueField="UNIT_ID" SelectedIndex="0" AllowNull="false">
                                        </dx:ASPxComboBox>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                            <dx:LayoutItem Caption="" ColSpan="2" Width="100%">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxButton runat="server" Text="Submit" CssClass="pull-right" AutoPostBack="false">
                                            <ClientSideEvents Click="submitnew" />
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
            <div class="pull-right" style="padding-right: 40px; padding-top:30px;">
                <div class="col">
                    <dx:ASPxLabel runat="server" Text="&#xf0c8;" ForeColor="#00a700"></dx:ASPxLabel>
                    <dx:ASPxLabel runat="server" Text="-In Progress"></dx:ASPxLabel>
                </div>
                <div class="col">
                    <dx:ASPxLabel runat="server" Text="&#xf0c8;" ForeColor="#c1c1c1"></dx:ASPxLabel>
                    <dx:ASPxLabel runat="server" Text="-Closed (Pending)"></dx:ASPxLabel>
                </div>
            </div>
            <dx:ASPxGridView Width="100%" runat="server" ID="gv_request_list" ClientInstanceName="gv_request_list" DataSourceID="sqlrequestlist" KeyFieldName="REQUEST_ID" AutoGenerateColumns="False" OnHtmlRowPrepared="gv_request_list_HtmlRowPrepared">
                <ClientSideEvents CustomButtonClick="myDetails" />
                <SettingsLoadingPanel Mode="Disabled" />
                <Paddings Padding="19" />
                <SettingsEditing Mode="EditForm">
                </SettingsEditing>
                <Columns>
                    <dx:GridViewCommandColumn VisibleIndex="0" Width="5%" Caption="DETAILS">
                        <CustomButtons>
                            <dx:GridViewCommandColumnCustomButton ID="opendetails" Text="&#xf115;">
                                <Styles>
                                    <Style ForeColor="Black" Font-Size="20px" Font-Names="FontAwesome"></Style>
                                </Styles>
                            </dx:GridViewCommandColumnCustomButton>
                        </CustomButtons>
                    </dx:GridViewCommandColumn>
                    <dx:GridViewDataTextColumn FieldName="REQUEST_ID" Caption="REQUEST NO." SortIndex="0" SortOrder="Descending"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="REQUESTER_OFFICE" Caption="OFFICE"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="UNIT_NAME" Caption="SENT TO"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="ASSIGNED TO"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="RECEIVER_NAME" Caption="ENCODED BY"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DATETIME_RECEIVED" Caption="DATETIME ENCODED"></dx:GridViewDataTextColumn>

                    <dx:GridViewDataTextColumn FieldName="REQUESTER_NAME" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="OFFICE_LOCAL_NO" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="WORKSTATION_DETAILS" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="ASSISTANT_UNIT" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DATETIME_ASSIGNED" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="CONCERN_TYPE_NAME" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="CONCERN_DETAILS" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="CONTACT_TYPE_NAME" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="TICKET_STATUS_ID" Visible="false"></dx:GridViewDataTextColumn>
                </Columns>
            </dx:ASPxGridView>
        </div>
    </div>
    <%--popup--%>
    <dx:ASPxPopupControl runat="server" ID="ppcdetails" ClientInstanceName="ppcdetails" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowOnPageLoad="false" HeaderText="Service Details" Width="1000px" ShowCloseButton="true">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxPageControl runat="server" ID="pcdetails" ClientInstanceName="pcdetails" Width="100%">
                    <TabPages>
                        <dx:TabPage Text="View Details & Print">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="fldetails" ClientInstanceName="fldetails" Width="100%">
                                        <Items>
                                            <dx:LayoutGroup ColumnCount="2" Caption="">
                                                <SettingsItemCaptions Location="Top" />
                                                <Items>
                                                    <%-- ENCODER DETAILS --%>
                                                    <dx:LayoutItem Caption="Encoded by">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxTextBox Border-BorderWidth="0" ClientReadOnly="true" ReadOnlyStyle-ForeColor="Black" ID="lblencoder" ClientInstanceName="lblencoder" runat="server" Width="100%" />
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem Caption="Date/Time Encoded">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxTextBox Border-BorderWidth="0" ClientReadOnly="true" ReadOnlyStyle-ForeColor="Black" ID="lbldtreq" ClientInstanceName="lbldtreq" runat="server" Width="100%" />
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                </Items>
                                            </dx:LayoutGroup>
                                            <dx:LayoutGroup ColumnCount="2" Caption="">
                                                <SettingsItemCaptions Location="Top" />
                                                <Items>
                                                    <dx:LayoutItem Caption="Person Concerned">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxTextBox Border-BorderWidth="0" ClientReadOnly="true" ReadOnlyStyle-ForeColor="Black" ID="lblrequester" ClientInstanceName="lblrequester" runat="server" Width="100%" />
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem Caption="Contact Details">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxTextBox Border-BorderWidth="0" ClientReadOnly="true" ReadOnlyStyle-ForeColor="Black" ID="lblcontact" ClientInstanceName="lblcontact" runat="server" Width="100%" />
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem Caption="Office">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxTextBox Border-BorderWidth="0" ClientReadOnly="true" ReadOnlyStyle-ForeColor="Black" ID="lbloffice" ClientInstanceName="lbloffice" runat="server" Width="100%" />
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                                    <dx:LayoutItem Caption="Workstation Details">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxTextBox Border-BorderWidth="0" ClientReadOnly="true" ReadOnlyStyle-ForeColor="Black" ID="lblip" ClientInstanceName="lblip" runat="server" Width="100%" />
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                </Items>
                                            </dx:LayoutGroup>
                                            <dx:LayoutGroup ColumnCount="3" Caption="">
                                                <SettingsItemCaptions Location="Top" />
                                                <Items>
                                                    <dx:LayoutItem Caption="Unit Assigned">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                               <dx:ASPxTextBox Border-BorderWidth="0" ClientReadOnly="true" ReadOnlyStyle-ForeColor="Black"  ID="lblunit" ClientInstanceName="lblunit" runat="server" Width="100%" />
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem Caption="Personnel Assigned">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxTextBox Border-BorderWidth="0" ClientReadOnly="true" ReadOnlyStyle-ForeColor="Black" ID="lblpersonnel" ClientInstanceName="lblpersonnel" runat="server" Width="100%" />
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem Caption="Date/Time of Service">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxTextBox Border-BorderWidth="0" ClientReadOnly="true" ReadOnlyStyle-ForeColor="Black" ID="lbldtservice" ClientInstanceName="lbldtservice" runat="server" Width="100%" />
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem Caption="Concern">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxTextBox Border-BorderWidth="0" ClientReadOnly="true" ReadOnlyStyle-ForeColor="Black" ID="lblconcern" ClientInstanceName="lblconcern" runat="server" Width="100%" />
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem Caption="Details">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxTextBox Border-BorderWidth="0" ClientReadOnly="true" ReadOnlyStyle-ForeColor="Black" ID="lbldetails" ClientInstanceName="lbldetails" runat="server" Width="100%" />
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem Caption="" ColumnSpan="3">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <div class="pull-right">
                                                                    <dx:ASPxButton runat="server" Text="&#xf02f; Print" AutoPostBack="false" CausesValidation="false">
                                                                        <ClientSideEvents Click="submitprint" />
                                                                    </dx:ASPxButton>
                                                                </div>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                </Items>
                                            </dx:LayoutGroup>
                                        </Items>
                                    </dx:ASPxFormLayout>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="Add Feedback & Close">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="fldfeedback" ClientInstanceName="fldfeedback" Width="100%">
                                        <Items>
                                            <dx:LayoutGroup ColumnCount="2" Caption="">
                                                <SettingsItemCaptions Location="Top" />
                                                <Items>
                                                    <%-- ENCODER DETAILS --%>
                                                    <dx:LayoutItem Caption="Workmanship">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxRadioButtonList runat="server" ID="rblworkmanship" ClientInstanceName="rblworkmanship" RepeatDirection="Horizontal" SelectedIndex="5">
                                                                    <Border BorderStyle="None" />
                                                                    <Items>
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

                                                    <dx:LayoutItem Caption="Cleanliness">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxRadioButtonList runat="server" ID="rblcleanliness" ClientInstanceName="rblcleanliness" RepeatDirection="Horizontal" SelectedIndex="5">
                                                                    <Border BorderStyle="None" />
                                                                    <Items>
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
                                                    <dx:LayoutItem Caption="Response Time">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxRadioButtonList runat="server" ID="rblresponsetime" ClientInstanceName="rblresponsetime" RepeatDirection="Horizontal" SelectedIndex="5">
                                                                    <Border BorderStyle="None" />
                                                                    <Items>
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
                                                    <dx:LayoutItem Caption="Courtesy">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxRadioButtonList runat="server" ID="rblcourtesy" ClientInstanceName="rblcourtesy" RepeatDirection="Horizontal" SelectedIndex="5">
                                                                    <Border BorderStyle="None" />
                                                                    <Items>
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
                                                    <dx:LayoutItem Caption="Feedback By:">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxTextBox Width="100%" runat="server" ID="etb_feedback_by" ClientInstanceName="etb_feedback_by"></dx:ASPxTextBox>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                                    <dx:LayoutItem Caption="Comments/Suggestions/Recommendation" ColumnSpan="2">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxMemo Width="100%" runat="server" ID="etb_suggestions" ClientInstanceName="etb_suggestions" MaxLength="600" Rows="5"></dx:ASPxMemo>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem Caption="Resolution" ColumnSpan="2">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxMemo Width="100%" runat="server" ID="etb_resolution" ClientInstanceName="etb_resolution" MaxLength="600" Rows="5"></dx:ASPxMemo>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:EmptyLayoutItem ColumnSpan="2"></dx:EmptyLayoutItem>
                                                    <dx:LayoutItem Caption="" ColumnSpan="2">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <div class="pull-right">
                                                                    <dx:ASPxButton runat="server" Text="&#xf00c; Save feedback and close service" AutoPostBack="false" CausesValidation="false">
                                                                        <ClientSideEvents Click="submitclose" />
                                                                    </dx:ASPxButton>
                                                                </div>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:EmptyLayoutItem ColumnSpan="2"></dx:EmptyLayoutItem>
                                                </Items>
                                            </dx:LayoutGroup>
                                        </Items>
                                    </dx:ASPxFormLayout>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="Cancel Request">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout1" ClientInstanceName="fldfeedback" Width="100%">
                                        <Items>
                                            <dx:LayoutGroup Caption="">
                                                <SettingsItemCaptions Location="Top" />
                                                <Items>
                                                    <dx:LayoutItem Caption="Reason for cancelling">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxTextBox CaptionSettings-Position="Top" Width="100%" runat="server"  ID="tbcancel" ClientInstanceName="tbcancel"></dx:ASPxTextBox>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                                    <dx:LayoutItem Caption="">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <div class="pull-right">
                                                                    <dx:ASPxButton runat="server" Text="&#xf00d; Cancel Request" AutoPostBack="false" CausesValidation="false">
                                                                        <ClientSideEvents Click="submitcancel" />
                                                                    </dx:ASPxButton>
                                                                </div>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                                </Items>
                                            </dx:LayoutGroup>
                                        </Items>
                                    </dx:ASPxFormLayout>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                    </TabPages>
                </dx:ASPxPageControl>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <dx:ASPxPopupControl runat="server" ID="ppcprint" ClientInstanceName="ppcprint" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowOnPageLoad="false" HeaderText="Print Service Request Form" Width="965px" Height="850px">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxCallbackPanel runat="server" ID="cbpprint" ClientInstanceName="cbpprint" Height="100%" OnCallback="cbp_print_Callback">
                    <ClientSideEvents EndCallback="submitprintcomplete" />
                    <SettingsLoadingPanel Enabled="false" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxSplitter ID="smain" ClientInstanceName="smain" runat="server" Height="100%">
                                <Panes>
                                    <dx:SplitterPane Name="spmain" ContentUrl="print-form.aspx">
                                    </dx:SplitterPane>
                                </Panes>
                            </dx:ASPxSplitter>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <%--dropdown sql--%>
    <asp:SqlDataSource ID="sqlofficelist" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT ID, CLUSTER_NAME FROM DIVISION_CLUSTER ORDER BY CLUSTER_NAME ASC'></asp:SqlDataSource>
    <asp:SqlDataSource ID="sqlcontactlist" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT CONTACT_TYPE_ID, CONTACT_TYPE_NAME FROM CONTACT_TYPE_TABLE ORDER BY CONTACT_TYPE_ID ASC'></asp:SqlDataSource>
    <asp:SqlDataSource ID="sqltypelist" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT CONCERN_TYPE_ID, CONCERN_TYPE_NAME FROM CONCERN_TYPE_TABLE ORDER BY CONCERN_TYPE_ID ASC'></asp:SqlDataSource>
    <asp:SqlDataSource ID="sqlunitlist" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT UNIT_ID, UNIT_NAME FROM UNIT_TABLE WHERE UNIT_ID < 5 ORDER BY UNIT_ID ASC'></asp:SqlDataSource>
    <%--main sql--%>
    <asp:SqlDataSource ID="sqlrequestlist" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT A.TICKET_STATUS_ID, A.REQUEST_ID, A.RECEIVER_ID, A.RECEIVER_NAME, A.DATETIME_RECEIVED, A.REQUESTER_NAME, A.REQUESTER_OFFICE, A.OFFICE_LOCAL_NO, A.REQUEST_METHOD_ID, A.CONCERN_TYPE_ID, A.CONCERN_DETAILS, A.ASSISTANT_UNIT, A.UNIT_NAME, A.EMP_ID, D.EMP_FULLNAME AS FULLNAME, A.DATETIME_ASSIGNED_U, A.DATETIME_ASSIGNED, A.ASSIGNED_BY_ID, A.ASSIGNED_BY_NAME, A.DATETIME_CLOSED, A.TICKET_STATUS_ID, B.CONCERN_TYPE_ID, B.CONCERN_TYPE_NAME, C.CONTACT_TYPE_ID, C.CONTACT_TYPE_NAME, A.WORKMANSHIP, A.CLEANLINESS, A.RESPONSE_TIME, A.COURTESY, A.FEEDBACK_BY, A.SUGGESTIONS, A.WORKSTATION_DETAILS, E.CONTACT_TYPE_NAME FROM REQUEST_MAIN A INNER JOIN CONCERN_TYPE_TABLE B ON A.CONCERN_TYPE_ID = B.CONCERN_TYPE_ID INNER JOIN CONTACT_TYPE_TABLE C ON A.REQUEST_METHOD_ID = C.CONTACT_TYPE_ID LEFT OUTER JOIN UNIT_EMP_LIST D ON A.EMP_ID = D.EMP_ID INNER JOIN CONTACT_TYPE_TABLE E ON A.REQUEST_METHOD_ID = E.CONTACT_TYPE_ID WHERE (A.ASSISTANT_UNIT < 5 OR A.ASSISTANT_UNIT IS NULL) AND TICKET_STATUS_ID IN ('1', '2', '3', '7')"></asp:SqlDataSource>
    <asp:SqlDataSource ID="sqlrequestdetails" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT * FROM REQUEST_MAIN WHERE REQUEST_ID = '201803190036'"></asp:SqlDataSource>
</asp:Content>
