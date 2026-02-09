<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-service.aspx.cs" Inherits="BIIS_PORTAL.msrsv2.manage_service" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function myDetails(s, e) {
            s.GetRowValues(e.visibleIndex, 'REQUEST_ID;REQUESTER_OFFICE;UNIT_NAME;FULLNAME;RECEIVER_NAME;DATETIME_RECEIVED;REQUESTER_NAME;OFFICE_LOCAL_NO;WORKSTATION_DETAILS;DATETIME_ASSIGNED;CONCERN_TYPE_NAME;CONCERN_DETAILS', OnGetRowValues);
        }

        function OnGetRowValues(values) {
            var newval = values[0];
            tbid.SetText(newval);
            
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
            newval = values[10];
            lblconcern.SetText(newval);
            newval = values[11];
            lbldetails.SetText(newval);
            showpopup();
        }

        function showpopup() {
            ppcdetails.Show();
        }

        function submitfinish() {
            if (confirm("Update service status as finished?")) {
                cbfinish.PerformCallback();
            }
        }
        function submitfinishcomplete() {
            alert("Serviced closed.");
            ppcdetails.Hide();
        }

        function submitupdate() {
            cbupdate.PerformCallback();
        }
        function submitupdatecomplete() {
            alert("Service updated.");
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
    <dx:ASPxTimer runat="server" ID="t_refresh" ClientInstanceName="t_refresh" Interval="9000">
        <ClientSideEvents Tick="refreshgrid" />
    </dx:ASPxTimer>

    <%--callbacks--%>
    <dx:ASPxCallback runat="server" ID="cbfinish" ClientInstanceName="cbfinish" OnCallback="cbfinish_Callback">
        <ClientSideEvents CallbackComplete="submitfinishcomplete" />
    </dx:ASPxCallback>
    <dx:ASPxCallback runat="server" ID="cbupdate" ClientInstanceName="cbupdate" OnCallback="cbupdate_Callback">
        <ClientSideEvents CallbackComplete="submitupdatecomplete" />
    </dx:ASPxCallback>

    <div class="container">
        <div class="col s12">
            <div class="row">
                <div class="pull-right" style="padding-right: 40px;">
                    <div class="col">
                        <dx:ASPxLabel runat="server" Text="&#xf0c8;" ForeColor="#00a700"></dx:ASPxLabel>
                        <dx:ASPxLabel runat="server" Text="-New Requests"></dx:ASPxLabel>
                    </div>
                    <div class="col">
                        <dx:ASPxLabel runat="server" Text="&#xf0c8;" ForeColor="#c1c1c1"></dx:ASPxLabel>
                        <dx:ASPxLabel runat="server" Text="-Closed (Pending)"></dx:ASPxLabel>
                    </div>
                </div>
            </div>
        </div>
        <div class="col s12">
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
                    <dx:GridViewDataTextColumn FieldName="REQUESTER_NAME" Caption="REQUESTED BY"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="UNIT_NAME" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="ASSIGNED TO"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="RECEIVER_NAME" Caption="ENCODED BY"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DATETIME_RECEIVED" Caption="DATETIME ENCODED"></dx:GridViewDataTextColumn>

                    <dx:GridViewDataTextColumn FieldName="OFFICE_LOCAL_NO" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="WORKSTATION_DETAILS" Visible="false"></dx:GridViewDataTextColumn>

                    <dx:GridViewDataTextColumn FieldName="DATETIME_ASSIGNED" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="CONCERN_TYPE_NAME" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="CONCERN_DETAILS" Visible="false"></dx:GridViewDataTextColumn>
                </Columns>
            </dx:ASPxGridView>
        </div>
    </div>
    <%--popup--%>
    <dx:ASPxPopupControl runat="server" ID="ppcdetails" ClientInstanceName="ppcdetails" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowOnPageLoad="false" HeaderText="Service Details" Width="1000px" ShowCloseButton="true">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxFormLayout runat="server" ID="fldetails" ClientInstanceName="fldetails" Width="100%">
                    <Items>
                        <dx:LayoutGroup ColumnCount="2" Caption="">
                            <SettingsItemCaptions Location="Top" />
                            <Items>
                                <%-- ENCODER DETAILS --%>
                                <dx:LayoutItem Caption="Encoded by">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="lblencoder" ClientInstanceName="lblencoder" runat="server" Width="100%" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Date/Time Encoded">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="lbldtreq" ClientInstanceName="lbldtreq" runat="server" Width="100%" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:EmptyLayoutItem ColumnSpan="2"></dx:EmptyLayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                        <dx:LayoutGroup ColumnCount="2" Caption="">
                            <SettingsItemCaptions Location="Top" />
                            <Items>
                                <dx:LayoutItem Caption="Person Concerned">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="lblrequester" ClientInstanceName="lblrequester" runat="server" Width="100%" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Contact Details">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="lblcontact" ClientInstanceName="lblcontact" runat="server" Width="100%" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Office">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="lbloffice" ClientInstanceName="lbloffice" runat="server" Width="100%" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                <dx:LayoutItem Caption="Workstation Details">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="lblip" ClientInstanceName="lblip" runat="server" Width="100%" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:EmptyLayoutItem ColumnSpan="2"></dx:EmptyLayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                        <dx:LayoutGroup Caption="">
                            <SettingsItemCaptions Location="Top" />
                            <Items>
                                <dx:LayoutItem Caption="Concern">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="lblconcern" ClientInstanceName="lblconcern" runat="server" Width="100%" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                <dx:LayoutItem Caption="Details">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="lbldetails" ClientInstanceName="lbldetails" runat="server" Width="100%" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                <dx:LayoutItem Caption="Personnel Assigned">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxComboBox Width="100%" runat="server" ID="cmb_personnel" ClientInstanceName="cmb_personnel" DataSourceID="sqlpersonnellist" TextField="EMP_FULLNAME" ValueField="EMP_ID" SelectedIndex="0" AllowNull="false">
                                            </dx:ASPxComboBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                <dx:LayoutItem Caption="">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="pull-right">
                                                <dx:ASPxButton runat="server" Text="&#xf00c; Close" AutoPostBack="false" CausesValidation="false">
                                                    <ClientSideEvents Click="submitfinish" />
                                                </dx:ASPxButton>
                                                <dx:ASPxButton runat="server" Text="&#xf10c; Update" AutoPostBack="false" CausesValidation="false">
                                                    <ClientSideEvents Click="submitupdate" />
                                                </dx:ASPxButton>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <%--dropdown sql--%>
    <asp:SqlDataSource ID="sqlpersonnellist" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT EMP_ID, EMP_FULLNAME FROM UNIT_EMP_LIST WHERE UNIT_ID = :UNIT_ID ORDER BY EMP_FULLNAME ASC'>
        <SelectParameters>
            <asp:SessionParameter SessionField="MSR_UNIT" Name="UNIT_ID" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>
    <%--main sql--%>
    <asp:SqlDataSource ID="sqlrequestlist" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT A.REQUEST_ID, A.RECEIVER_ID, A.RECEIVER_NAME, A.DATETIME_RECEIVED, A.REQUESTER_NAME, A.REQUESTER_OFFICE, A.OFFICE_LOCAL_NO, A.REQUEST_METHOD_ID, A.CONCERN_TYPE_ID, A.CONCERN_DETAILS, A.ASSISTANT_UNIT, A.UNIT_NAME, A.EMP_ID, D.EMP_FULLNAME AS FULLNAME, A.DATETIME_ASSIGNED_U, A.DATETIME_ASSIGNED, A.ASSIGNED_BY_ID, A.ASSIGNED_BY_NAME, A.DATETIME_CLOSED, A.TICKET_STATUS_ID, B.CONCERN_TYPE_ID, B.CONCERN_TYPE_NAME, C.CONTACT_TYPE_ID, C.CONTACT_TYPE_NAME, A.WORKMANSHIP, A.CLEANLINESS, A.RESPONSE_TIME, A.COURTESY, A.FEEDBACK_BY, A.SUGGESTIONS, A.WORKSTATION_DETAILS FROM REQUEST_MAIN A INNER JOIN CONCERN_TYPE_TABLE B ON A.CONCERN_TYPE_ID = B.CONCERN_TYPE_ID INNER JOIN CONTACT_TYPE_TABLE C ON A.REQUEST_METHOD_ID = C.CONTACT_TYPE_ID LEFT OUTER JOIN UNIT_EMP_LIST D ON A.EMP_ID = D.EMP_ID WHERE A.ASSISTANT_UNIT = :UNIT_NAME AND TICKET_STATUS_ID IN ('1', '3', '7')">
        <SelectParameters>
            <asp:SessionParameter SessionField="MSR_UNIT" Name="UNIT_ID" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="sqlrequestdetails" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT * FROM REQUEST_MAIN WHERE REQUEST_ID = '201803190036'"></asp:SqlDataSource>
</asp:Content>
