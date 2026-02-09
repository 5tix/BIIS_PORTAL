<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="reprint-service-form.aspx.cs" Inherits="BIIS_PORTAL.msrsv2.reprint_service_form" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function openprint(s, e) {
            cbpshowprint.PerformCallback();
            gvmainlist.Refresh();
        }
        function myDetails(s, e) {
            s.GetRowValues(e.visibleIndex, 'DATETIME_RECEIVED;REQUEST_ID;REQUESTER_OFFICE;CONTACT_TYPE_NAME;REQUESTER_NAME;RECEIVER_NAME;CONCERN_TYPE_NAME;FULLNAME;CONCERN_DETAILS', OnGetRowValues);
        }

        function OnGetRowValues(values) {
            var val0 = "print-form-test.aspx?";
            var val1 = "val1=" + values[1];
            var val2 = "&val2=" + values[3];
            var val3 = "&val3=" + values[0];
            var val4 = "&val4=" + values[2];
            var val5 = "&val5=" + values[4];
            var val6 = "&val6=" + values[5];
            var val7 = "&val7=" + values[6];
            var val8 = "&val8=" + values[7];
            var val9 = "&val9=" + values[8];

            smain.GetPaneByName('spmain').SetContentUrl(val0.concat(val1, val2, val3, val4, val5, val6, val7, val8, val9));
            ppcprint.Show();
            //let urlParams = val0.concat(val1, val2, val3, val4, val5, val6, val7, val8, val9);
            //document.getElementById("FrameToPrint").src = urlParams;
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <%--callbacks--%>
    <dx:ASPxCallback runat="server" ID="cbpshowprint" ClientInstanceName="cbpshowprint"></dx:ASPxCallback>

    <%--main code--%>
    <div class="container">
        <div class="row col s12">
            <div class="col s5">
                <dx:ASPxComboBox Caption="UNIT NAME" Width="100%" runat="server" ID="cmboffloc" ClientInstanceName="cmboffloc" AllowNull="false" DataSourceID="sqlunitlist" TextField="UNIT_NAME" ValueField="UNIT_ID">
                    <CaptionStyle Font-Size="Medium" Font-Bold="true"></CaptionStyle>
                    <CaptionSettings Position="Top" />
                </dx:ASPxComboBox>
            </div>
            <div class="col s3">
                <dx:ASPxDateEdit Caption="START DATE" Width="100%" runat="server" ID="destart" ClientInstanceName="deend" AllowNull="false">
                    <CaptionStyle Font-Size="Medium" Font-Bold="true"></CaptionStyle>
                    <CaptionSettings Position="Top" />
                </dx:ASPxDateEdit>
            </div>
            <div class="col s3">
                <dx:ASPxDateEdit Caption="END DATE" Width="100%" runat="server" ID="deend" ClientInstanceName="deend" AllowNull="false">
                    <CaptionStyle Font-Size="Medium" Font-Bold="true"></CaptionStyle>
                    <CaptionSettings Position="Top" />
                    <DateRangeSettings StartDateEditID="destart" />
                </dx:ASPxDateEdit>
            </div>
            <div class="col s1" style="padding-top: 39px">
                <dx:ASPxButton runat="server" AutoPostBack="false" Text="&#xf00c;" Width="100%" Font-Size="Large" Height="58px">
                    <ClientSideEvents Click="openprint" />
                </dx:ASPxButton>
            </div>
        </div>

    </div>
    <div class="row col s12">
        <dx:ASPxGridView Width="100%" runat="server" ID="gvmainlist" ClientInstanceName="gvmainlist" DataSourceID="sqlrequestlist" KeyFieldName="REQUEST_ID" AutoGenerateColumns="False">
            <ClientSideEvents CustomButtonClick="myDetails" />
            <SettingsLoadingPanel Mode="Disabled" />
            <Paddings Padding="19" />
            <SettingsEditing Mode="EditForm">
            </SettingsEditing>
            <Columns>
                <dx:GridViewCommandColumn VisibleIndex="0" Width="5%" Caption="PRINT">
                    <CustomButtons>
                        <dx:GridViewCommandColumnCustomButton ID="opendetails" Text="&#xf02f;">
                            <Styles>
                                <Style ForeColor="Black" Font-Size="20px" Font-Names="FontAwesome"></Style>
                            </Styles>
                        </dx:GridViewCommandColumnCustomButton>
                    </CustomButtons>
                </dx:GridViewCommandColumn>
                <dx:GridViewDataTextColumn FieldName="DATETIME_RECEIVED" Caption="DATETIME ENCODED"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="REQUEST_ID" Caption="REQUEST NO."></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="REQUESTER_OFFICE" Caption="OFFICE"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="CONTACT_TYPE_NAME" Caption="REQEUSTED THROUGH"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="REQUESTER_NAME" Caption="REQUESTED BY"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="RECEIVER_NAME" Caption="ENCODED BY"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="CONCERN_TYPE_NAME" Caption="ISSUE/CONCERN"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="PERSONNEL ASSIGNED"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="CONCERN_DETAILS" Caption="DETAILS"></dx:GridViewDataTextColumn>
                
            </Columns>
        </dx:ASPxGridView>
    </div>

    <%--<dx:ASPxPopupControl runat="server" ShowOnPageLoad="false">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <iframe id="FrameToPrint" name="PrintingFrame" style="position: center; display: block; height: 0px; width: 0px"></iframe>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>--%>

    <dx:ASPxPopupControl runat="server" ID="ppcprint" ClientInstanceName="ppcprint" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowOnPageLoad="false" HeaderText="Print Service Request Form" Width="965px" Height="850px">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxCallbackPanel runat="server" ID="cbpprint" ClientInstanceName="cbpprint" Height="100%">
                    <SettingsLoadingPanel Enabled="false" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxSplitter ID="smain" ClientInstanceName="smain" runat="server" Height="100%">
                                <Panes>
                                    <dx:SplitterPane Name="spmain" ContentUrl="print-form-test.aspx">
                                    </dx:SplitterPane>
                                </Panes>
                            </dx:ASPxSplitter>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <%--data sources--%>
    <asp:SqlDataSource ID="sqlrequestlist" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT A.TICKET_STATUS_ID, A.REQUEST_ID, A.RECEIVER_ID, A.RECEIVER_NAME, A.DATETIME_RECEIVED, A.REQUESTER_NAME, A.REQUESTER_OFFICE, A.OFFICE_LOCAL_NO, A.REQUEST_METHOD_ID, A.CONCERN_TYPE_ID, A.CONCERN_DETAILS, A.ASSISTANT_UNIT, A.UNIT_NAME, A.EMP_ID, D.EMP_FULLNAME AS FULLNAME, A.DATETIME_ASSIGNED_U, A.DATETIME_ASSIGNED, A.ASSIGNED_BY_ID, A.ASSIGNED_BY_NAME, A.DATETIME_CLOSED, A.TICKET_STATUS_ID, B.CONCERN_TYPE_ID, B.CONCERN_TYPE_NAME, C.CONTACT_TYPE_ID, C.CONTACT_TYPE_NAME, A.WORKMANSHIP, A.CLEANLINESS, A.RESPONSE_TIME, A.COURTESY, A.FEEDBACK_BY, A.SUGGESTIONS, A.WORKSTATION_DETAILS, E.CONTACT_TYPE_NAME FROM REQUEST_MAIN A INNER JOIN CONCERN_TYPE_TABLE B ON A.CONCERN_TYPE_ID = B.CONCERN_TYPE_ID INNER JOIN CONTACT_TYPE_TABLE C ON A.REQUEST_METHOD_ID = C.CONTACT_TYPE_ID LEFT OUTER JOIN UNIT_EMP_LIST D ON A.EMP_ID = D.EMP_ID INNER JOIN CONTACT_TYPE_TABLE E ON A.REQUEST_METHOD_ID = E.CONTACT_TYPE_ID WHERE A.ASSISTANT_UNIT = :ASSISTANT_UNIT AND TRUNC(A.DATETIME_RECEIVED) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) AND A.TICKET_STATUS_ID = '4'">
        <SelectParameters>
            <asp:Parameter Name="ASSISTANT_UNIT" Type="String" />
            <asp:Parameter Name="DATE1" Type="DateTime" />
            <asp:Parameter Name="DATE2" Type="DateTime" />
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="sqlunitlist" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT UNIT_ID, UNIT_NAME FROM UNIT_TABLE ORDER BY UNIT_ID ASC'></asp:SqlDataSource>
</asp:Content>
