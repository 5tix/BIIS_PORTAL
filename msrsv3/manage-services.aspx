<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-services.aspx.cs" Inherits="BIIS_PORTAL.msrsv3.manage_services" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        //new request scripts
        var issaving = 0;
        function issuechanged(s, e) {
            cbpconcern.PerformCallback();
            if (s.GetValue() == 'C6B8B1C664EB4AE9AC3DDA96092DF502') {
                tbip.SetEnabled(true);
                tbip.SetText("");

                cmbsystems.SetEnabled(true);
                cmbsystems.SetText("");
            } else {
                tbip.SetEnabled(false);
                tbip.SetText("");

                cmbsystems.SetEnabled(false);
                cmbsystems.SetText("");
            }
        }

        function submitnew() {
            if (issaving == 0) {
                issaving = 1;
                var name = tbconcerned.GetText().toLowerCase();
                var cansave = 1;
                if (ASPxClientEdit.ValidateGroup('one')) {
                    if (name.indexOf('employ') > -1) {
                        alert("Please enter a proper name.");
                        cansave = 0;
                        issaving = 0;
                    }
                    if (cmbissue.GetValue() == 'C6B8B1C664EB4AE9AC3DDA96092DF502' && tbip.GetText() == "0.0.0.0") {
                        alert("Please enter a proper IP address.");
                        cansave = 0;
                        issaving = 0;
                    }
                    if (cansave == 1) {  //successful save
                        cbnewreq.PerformCallback();
                    }
                } else {
                    alert('Please fill up required field.');
                    cansave = 0;
                    issaving = 0;
                }
            }
        }

        //button click scripts
        function gvcustombtnclick(s, e) {
            if (e.buttonID == 'opendetails') {
                s.GetRowValues(e.visibleIndex, 'ID;REQ_BY_NAME;CLUSTER_NAME;REQ_THRU;REQ_BY_NO;ISSUE;CONCERN;SYSTEM;WORKSTATION;DETAILS;UNIT_ID', eongetdetails);
            } else if (e.buttonID == 'printdetails' || e.buttonID == 'printdetails2') {
                s.GetRowValues(e.visibleIndex, 'ID;REQ_THRU;DATETIME_ENCODED;CLUSTER_NAME;REQ_BY_NAME;ENCODED_BY;ISSUE;CONCERN;PERSONNEL_ASSIGNED;DETAILS;DATETIME_SERVICED', pongetdetails);
            } else if (e.buttonID == 'closedetails') {
                s.GetRowValues(e.visibleIndex, 'ID;STATUS;UNIT_ID', congetdetails);
            } else if (e.buttonID == 'canceldetails' || e.buttonID == 'canceldetails2') {
                s.GetRowValues(e.visibleIndex, 'ID', c2ongetdetails);
            } else if (e.buttonID == 'closeservice' || e.buttonID == 'closeservice2') {
                s.GetRowValues(e.visibleIndex, 'ID;STATUS', c3ongetdetails);
            }
        }

        //edit request scripts
        function eongetdetails(values) {
            hfselectedid.Set("id", values[0]);
            ppcviewform.SetHeaderText("Update Request No: " + values[0]);
            etbconcerned.SetText(values[1]);
            etboffice.SetText(values[2]);
            etbcontact.SetText(values[3]);
            etbcontactno.SetText(values[4]);
            etbissue.SetText(values[5]);
            etbconcern.SetText(values[6]);
            etbsystem.SetText(values[7]);
            etbip.SetText(values[8]);
            emmdetails.SetText(values[9]);

            if (hfselectedid.Get("unit") == values[10]) {
                btnedit.SetEnabled(true);
                ecmbpersonnel.SetEnabled(true);
            } else {
                btnedit.SetEnabled(false);
                ecmbpersonnel.SetEnabled(false);
            }
            ppcviewform.Show();
        }

        function submitedit() {
            if (confirm("Confirm Update?")) {
                cbeditreq.PerformCallback();
            }
        }

        //print request scripts
        function pongetdetails(values) {
            var val0 = "../msrsv2/print-form.aspx?";
            var val1 = "val1=" + values[0]; //request id
            var val2 = "&val2=" + values[1]; //requested through
            var val3 = "&val3=" + values[2]; //datetime requested
            var val4 = "&val4=" + values[3]; //requester office
            var val5 = "&val5=" + values[4]; //requester name
            var val6 = "&val6=" + values[5]; //encoder name
            var val7 = "&val7=" + values[6] + " - " + values[7]; //problem type
            var val8 = "&val8=" + values[8]; //personnel assigned
            var val9 = "&val9=" + values[9]; //problem details
            var val10 = "&val10=" + values[10]; //datetime assigned
            smain.GetPaneByName('spmain').SetContentUrl(val0.concat(val1, val2, val3, val4, val5, val6, val7, val8, val9, val10));
            ppcprintform.Show();
        }

        //close request scripts
        function congetdetails(values) {
            var resolution = cflmain.GetItemByName('encoder_resolution');
            hfselectedid.Set("id", values[0]);
            ppccloseform.SetHeaderText("Close Request No: " + values[0]);

            if (hfselectedid.Get("unit") == values[2] && values[1] == '1') { //same unit and status is 1
                hfselectedid.Set("has_reso", "no");
                resolution.SetVisible(true);
                ppccloseform.Show();
            } else if (values[1] == '2') {
                hfselectedid.Set("has_reso", "yes");
                resolution.SetVisible(false);
                ppccloseform.Show();
            } else {
                alert("Please wait for the respective unit to provide a resolution to the problem.");
            }
        }

        function submitclose() {
            if (hfselectedid.Get("has_reso") == "yes") {
                if (confirm("Confirm Update?")) {
                    cbclosereq.PerformCallback();
                }
            } else {
                if (mmresolution.GetText() == "") {
                    alert("Please fill up required fields.");
                } else {
                    if (confirm("Confirm Update?")) {
                        cbclosereq.PerformCallback();
                    }
                }
            }
        }

        //cancel request scripts
        function c2ongetdetails(values) {
            hfselectedid.Set("id", values);
            ppccancelform.SetHeaderText("Cancel Request No: " + values);
            ppccancelform.Show();
        }

        function submitcancel() {
            if (confirm("Confirm Update?")) {
                cbcancelreq.PerformCallback();
            }
        }

        //close request scripts
        function c3ongetdetails(values) {
            if (values[1] == '1') {
                hfselectedid.Set("id", values[0]);
                ppcclosereqform.SetHeaderText("Close Request No: " + values[0]);
                ppcclosereqform.Show();

            } else {
                alert("Please assign a personnel first.");
            }
        }

        function submitclosereq() {
            if (mmresolution2.GetText() == "") {
                alert("Please fill up required fields.");
            } else {
                if (confirm("Confirm Update?")) {
                    cbcloseservicereq.PerformCallback();
                }
            }
        }

        //finished callback scripts
        function submitnewend() {
            issaving = 0;
            gvmain.Refresh();
            ppcnewform.Hide();
            alert("Service Request Saved.");
        }
        function submiteditend() {
            gvmain.Refresh();
            ppcviewform.Hide();
            alert("Service Request Updated.");
        }
        function submitcloseend() {
            gvmain.Refresh();
            ppccloseform.Hide();
            alert("Service Request Closed.");
        }
        function submitcancelend() {
            gvmain.Refresh();
            ppccancelform.Hide();
            alert("Service Request Cancelled.");
        }
        function submitclose2end() {
            gvmain.Refresh();
            ppcclosereqform.Hide();
            alert("Service Request Closed.");
        }

        //timer
         function refreshgrid() {
            gvmain.Refresh();
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <%--timer--%>
    <dx:ASPxTimer runat="server" ID="t_refresh" ClientInstanceName="t_refresh" Interval="9000">
        <ClientSideEvents Tick="refreshgrid" />
    </dx:ASPxTimer>

    <%--hidden fields--%>
    <dx:ASPxHiddenField runat="server" ID="hfselectedid" ClientInstanceName="hfselectedid"></dx:ASPxHiddenField>

    <%--callbacks--%>
    <dx:ASPxCallback runat="server" ID="cbnewreq" ClientInstanceName="cbnewreq" OnCallback="cbnewreq_Callback">
        <ClientSideEvents CallbackComplete="submitnewend" />
    </dx:ASPxCallback>

    <dx:ASPxCallback runat="server" ID="cbeditreq" ClientInstanceName="cbeditreq" OnCallback="cbeditreq_Callback">
        <ClientSideEvents CallbackComplete="submiteditend" />
    </dx:ASPxCallback>

    <dx:ASPxCallback runat="server" ID="cbclosereq" ClientInstanceName="cbclosereq" OnCallback="cbclosereq_Callback">
        <ClientSideEvents CallbackComplete="submitcloseend" />
    </dx:ASPxCallback>

    <dx:ASPxCallback runat="server" ID="cbcancelreq" ClientInstanceName="cbcancelreq" OnCallback="cbcancelreq_Callback">
        <ClientSideEvents CallbackComplete="submitcancelend" />
    </dx:ASPxCallback>

    <dx:ASPxCallback runat="server" ID="cbcloseservicereq" ClientInstanceName="cbcloseservicereq" OnCallback="cbcloseservicereq_Callback">
        <ClientSideEvents CallbackComplete="submitclose2end" />
    </dx:ASPxCallback>

    <%--controls--%>
    <div class="row container">
        <div class="pull-right">
            <dx:ASPxButton runat="server" ID="btnencoder" Text="&#xf24a; New Service Request" AutoPostBack="false">
                <ClientSideEvents Click="function(){ ppcnewform.Show(); }" />
            </dx:ASPxButton>
        </div>
    </div>
    <%--main--%>
    <div class="row container">
        <%--legend--%>
        <div class="pull-right" style="padding-right: 40px; padding-top: 30px;">
            <div class="col">
                <dx:ASPxLabel runat="server" Text="&#xf0c8;" ForeColor="#00a700"></dx:ASPxLabel>
                <dx:ASPxLabel runat="server" Text="-For Printing/ In Progress"></dx:ASPxLabel>
            </div>
            <div class="col">
                <dx:ASPxLabel runat="server" Text="&#xf0c8;" ForeColor="#c37e00"></dx:ASPxLabel>
                <dx:ASPxLabel runat="server" Text="-For Closing"></dx:ASPxLabel>
            </div>
        </div>
        <%--gridview--%>
        <dx:ASPxGridView ID="gvmain" ClientInstanceName="gvmain" runat="server" Width="100%" KeyFieldName="ID" DataSourceID="sqlgvmain" OnHtmlRowPrepared="gvmain_HtmlRowPrepared">
            <ClientSideEvents CustomButtonClick="gvcustombtnclick" />
            <Images>
                <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
            </Images>
            <EditFormLayoutProperties>
                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="300" />
                <SettingsItemCaptions VerticalAlign="Middle" />
            </EditFormLayoutProperties>
            <SettingsLoadingPanel ImagePosition="Top" />
            <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AllowEllipsisInText="true" />
            <SettingsCommandButton>
                <CancelButton Text=" Cancel">
                    <Styles>
                        <Style CssClass="fa fa-times orange-text pull-right"></Style>
                    </Styles>
                </CancelButton>
                <DeleteButton Text="&#xf056;">
                    <Styles>
                        <Style CssClass="red-text" Font-Size="Large"></Style>
                    </Styles>
                </DeleteButton>
                <EditButton Text="&#xf044;">
                    <Styles>
                        <Style Font-Size="Large"></Style>
                    </Styles>
                </EditButton>
                <NewButton Text=" ">
                    <Styles>
                        <Style CssClass="fa fa-2x fa-plus-square"></Style>
                    </Styles>
                </NewButton>
                <UpdateButton Text=" Save">
                    <Styles>
                        <Style CssClass="fa fa-save pull-right"></Style>
                    </Styles>
                </UpdateButton>
            </SettingsCommandButton>
            <SettingsEditing EditFormColumnCount="1" Mode="EditFormAndDisplayRow"></SettingsEditing>
            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
            </SettingsPager>
            <SettingsPopup>
                <HeaderFilter Height="350" Width="250" />
            </SettingsPopup>
            <SettingsSearchPanel CustomEditorID="bemain" />
            <SettingsText SearchPanelEditorNullText="&#xf002; Search Name" />
            <Styles>
                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
            </Styles>
            <Toolbars>
                <dx:GridViewToolbar Visible="true" Name="userGroups">
                    <Items>
                        <dx:GridViewToolbarItem BeginGroup="true">
                            <Template>
                                <dx:ASPxButtonEdit ID="bemain" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                            </Template>
                        </dx:GridViewToolbarItem>
                        <dx:GridViewToolbarItem Command="Refresh" Text="Refresh" DisplayMode="ImageWithText" />
                        <%--<dx:GridViewToolbarItem Command="Delete" Text="Delete" DisplayMode="ImageWithText" ToolTip="Remove" />--%>
                    </Items>
                </dx:GridViewToolbar>
            </Toolbars>
            <Columns>
                <dx:GridViewCommandColumn Width="5%" Caption="" HeaderStyle-ForeColor="Transparent">
                    <CustomButtons>
                        <dx:GridViewCommandColumnCustomButton ID="opendetails" Text="&#xf115;">
                            <Styles>
                                <Style ForeColor="Black" Font-Size="20px" Font-Names="FontAwesome"></Style>
                            </Styles>
                        </dx:GridViewCommandColumnCustomButton>
                    </CustomButtons>
                </dx:GridViewCommandColumn>
                <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" SortOrder="Descending"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="CLUSTER_NAME" Caption="OFFICE"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="REQ_BY_NAME" Caption="REQ. BY"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="NAME" Caption="SENT TO">
                    <Settings AllowHeaderFilter="True" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="PERSONNEL_ASSIGNED" Caption="PERSONNEL ASSIGNED"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="ENCODED_BY" Caption="ENCODED BY"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="DATETIME_ENCODED" Caption="DATE TIME ENCODED"></dx:GridViewDataTextColumn>
                <dx:GridViewCommandColumn Name="encodercol" Width="10%" Caption="" HeaderStyle-ForeColor="Transparent">
                    <CustomButtons>
                        <dx:GridViewCommandColumnCustomButton ID="printdetails" Text="&#xf02f;">
                            <Styles>
                                <Style ForeColor="Black" Font-Size="20px" Font-Names="FontAwesome"></Style>
                            </Styles>
                        </dx:GridViewCommandColumnCustomButton>
                        <dx:GridViewCommandColumnCustomButton ID="closedetails" Text="&#xf05d;">
                            <Styles>
                                <Style ForeColor="#54a540" Font-Size="20px" Font-Names="FontAwesome"></Style>
                            </Styles>
                        </dx:GridViewCommandColumnCustomButton>
                        <dx:GridViewCommandColumnCustomButton Styles-Style-Cursor="default"></dx:GridViewCommandColumnCustomButton>
                        <dx:GridViewCommandColumnCustomButton Styles-Style-Cursor="default"></dx:GridViewCommandColumnCustomButton>
                        <dx:GridViewCommandColumnCustomButton ID="canceldetails" Text="&#xf05c;">
                            <Styles>
                                <Style ForeColor="#b74848" Font-Size="20px" Font-Names="FontAwesome"></Style>
                            </Styles>
                        </dx:GridViewCommandColumnCustomButton>
                    </CustomButtons>
                </dx:GridViewCommandColumn>

                <dx:GridViewCommandColumn Name="encodercol2" Width="10%" Caption="" HeaderStyle-ForeColor="Transparent">
                    <CustomButtons>
                        <dx:GridViewCommandColumnCustomButton ID="printdetails2" Text="&#xf02f;">
                            <Styles>
                                <Style ForeColor="Black" Font-Size="20px" Font-Names="FontAwesome"></Style>
                            </Styles>
                        </dx:GridViewCommandColumnCustomButton>
                        <dx:GridViewCommandColumnCustomButton ID="closeservice" Text="&#xf05d;">
                            <Styles>
                                <Style ForeColor="#54a540" Font-Size="20px" Font-Names="FontAwesome"></Style>
                            </Styles>
                        </dx:GridViewCommandColumnCustomButton>
                        <dx:GridViewCommandColumnCustomButton Styles-Style-Cursor="default"></dx:GridViewCommandColumnCustomButton>
                        <dx:GridViewCommandColumnCustomButton Styles-Style-Cursor="default"></dx:GridViewCommandColumnCustomButton>
                        <dx:GridViewCommandColumnCustomButton ID="canceldetails2" Text="&#xf05c;">
                            <Styles>
                                <Style ForeColor="#b74848" Font-Size="20px" Font-Names="FontAwesome"></Style>
                            </Styles>
                        </dx:GridViewCommandColumnCustomButton>
                    </CustomButtons>
                </dx:GridViewCommandColumn>

                <dx:GridViewCommandColumn Name="usercol" Width="10%" Caption="" HeaderStyle-ForeColor="Transparent">
                    <CustomButtons>
                        <dx:GridViewCommandColumnCustomButton ID="closeservice2" Text="&#xf05d;">
                            <Styles>
                                <Style ForeColor="#54a540" Font-Size="20px" Font-Names="FontAwesome"></Style>
                            </Styles>
                        </dx:GridViewCommandColumnCustomButton>
                    </CustomButtons>
                </dx:GridViewCommandColumn>

                <dx:GridViewDataTextColumn FieldName="REQ_THRU" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="REQ_BY_NO" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="ISSUE" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="CONCERN" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="SYSTEM" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="WORKSTATION" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="DETAILS" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="STATUS" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="UNIT_ID" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="DATETIME_SERVICED" Visible="false"></dx:GridViewDataTextColumn>
            </Columns>
        </dx:ASPxGridView>
    </div>

    <%--popupforms--%>
    <%--new--%>
    <dx:ASPxPopupControl runat="server" ID="ppcnewform" ClientInstanceName="ppcnewform" HeaderText="&#xf24a; New Service Request" ShowOnPageLoad="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" Modal="true" HeaderStyle-BackColor="#ededed" Border-BorderWidth="0">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxFormLayout runat="server" ID="flmain" ClientInstanceName="flmain" ColumnCount="2" Width="1000px">
                    <Paddings PaddingLeft="15px" PaddingBottom="20px" />
                    <SettingsItemCaptions Location="Top" />
                    <Items>
                        <dx:LayoutGroup Caption="Request Details" ColCount="2" Width="50%" Height="100%" GroupBoxDecoration="None">

                            <SettingsItemCaptions Location="Top" />
                            <Items>
                                <%--requestee details--%>
                                <dx:LayoutItem Caption="Person Concerned:" ColSpan="2" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxTextBox Width="100%" runat="server" ID="tbconcerned" ClientInstanceName="tbconcerned" MaxLength="150">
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
                                            <dx:ASPxComboBox runat="server" ID="cmboffice" ClientInstanceName="cmboffice" DataSourceID="sqlcmboffice" TextField="CLUSTER_NAME" ValueField="ID" Width="100%" AllowNull="false" SelectedIndex="0">
                                                <ValidationSettings ErrorDisplayMode="None" ValidationGroup="one">
                                                    <RequiredField IsRequired="true" />
                                                </ValidationSettings>
                                            </dx:ASPxComboBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Requested Through" Width="50%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxComboBox runat="server" ID="cmbcontact" ClientInstanceName="cmbcontact" DataSourceID="sqlcmbcontact" TextField="NAME" ValueField="ID" Width="100%" AllowNull="false" SelectedIndex="0">
                                                <ValidationSettings ErrorDisplayMode="None" ValidationGroup="one">
                                                    <RequiredField IsRequired="true" />
                                                </ValidationSettings>
                                            </dx:ASPxComboBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Contact Details:" Width="50%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxTextBox Width="100%" runat="server" ID="tbcontactno" ClientInstanceName="tbcontactno" MaxLength="150"></dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                        <dx:LayoutGroup Caption="" ColCount="2" Width="50%" Height="100%" GroupBoxDecoration="None">
                            <SettingsItemCaptions Location="Top" />
                            <Items>
                                <%--concern details--%>
                                <dx:LayoutItem Caption="Issue" ColumnSpan="1" Width="50%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxComboBox runat="server" ID="cmbissue" ClientInstanceName="cmbissue" DataSourceID="sqlcmbissue" TextField="NAME" ValueField="ID" Width="100%" AllowNull="false">
                                                <ClientSideEvents ValueChanged="issuechanged" />
                                                <ValidationSettings ErrorDisplayMode="None" ValidationGroup="one">
                                                    <RequiredField IsRequired="true" />
                                                </ValidationSettings>
                                            </dx:ASPxComboBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Concern" Width="50%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxCallbackPanel runat="server" ID="cbpconcern" ClientInstanceName="cbpconcern" OnCallback="cbpconcern_Callback">
                                                <ClientSideEvents EndCallback="function() {cmbconcern.SetValue(null); }" />
                                                <PanelCollection>
                                                    <dx:PanelContent>
                                                        <dx:ASPxComboBox runat="server" ID="cmbconcern" ClientInstanceName="cmbconcern" DataSourceID="sqlcmbconcern" TextField="NAME" ValueField="ID" Width="100%" AllowNull="false">
                                                            <ValidationSettings ErrorDisplayMode="None" ValidationGroup="one">
                                                                <RequiredField IsRequired="true" />
                                                            </ValidationSettings>
                                                        </dx:ASPxComboBox>
                                                        <asp:SqlDataSource ID="sqlcmbconcern" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM N_LKP_CONCERN_SUB WHERE MAIN_ID = :MAIN_ID AND IS_USED = 1 ORDER BY NAME ASC'>
                                                            <SelectParameters>
                                                                <asp:Parameter Name="MAIN_ID" Type="String" />
                                                            </SelectParameters>
                                                        </asp:SqlDataSource>
                                                    </dx:PanelContent>
                                                </PanelCollection>
                                            </dx:ASPxCallbackPanel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="System" ColumnSpan="2" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxComboBox runat="server" ID="cmbsystems" ClientInstanceName="cmbsystems" DataSourceID="sqlcmbsystems" TextField="NAME" ValueField="ID" Width="100%" AllowNull="false" ClientEnabled="false" SelectedIndex="0"></dx:ASPxComboBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Workstation Details" ColumnSpan="2" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxTextBox Width="50%" runat="server" ID="tbip" ClientInstanceName="tbip" MaxLength="30" ClientEnabled="false" Text="N/A">
                                                <MaskSettings Mask="<0..255>.<0..255>.<0..255>.<0..255>" />
                                            </dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Details" ColumnSpan="2" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxMemo runat="server" ID="mmdetails" ClientInstanceName="mmdetails" Rows="5" MaxLength="600">
                                                <ValidationSettings ErrorDisplayMode="None" ValidationGroup="one">
                                                    <RequiredField IsRequired="true" />
                                                </ValidationSettings>
                                            </dx:ASPxMemo>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                        <dx:LayoutGroup Caption="Assign To" ColumnCount="2" ColumnSpan="2" GroupBoxDecoration="None">
                            <Items>
                                <dx:LayoutItem Caption="" ColumnSpan="1" Width="95%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxComboBox runat="server" ID="cmbunits" ClientInstanceName="cmbunits" DataSourceID="sqlcmbunits" TextField="NAME" ValueField="ID" Width="100%" AllowNull="false" SelectedIndex="0"></dx:ASPxComboBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="" ColumnSpan="1" Width="5%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxButton runat="server" Text="&#xf1d8; Submit" Width="100%" Height="60px" AutoPostBack="false">
                                                <ClientSideEvents Click="submitnew" />
                                            </dx:ASPxButton>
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
    <%--edit--%>
    <dx:ASPxPopupControl runat="server" ID="ppcviewform" ClientInstanceName="ppcviewform" HeaderText="&#xf24a; Request Details" ShowOnPageLoad="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" Modal="true" HeaderStyle-BackColor="#ededed" Border-BorderWidth="0">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxFormLayout runat="server" ID="eflmain" ClientInstanceName="eflmain" ColumnCount="2" Width="1000px">
                    <Paddings PaddingLeft="15px" PaddingBottom="20px" />
                    <SettingsItemCaptions Location="Top" />
                    <Items>
                        <dx:LayoutGroup Caption="Request Details" ColCount="2" Width="50%" Height="100%" GroupBoxDecoration="None">

                            <SettingsItemCaptions Location="Top" />
                            <Items>
                                <%--requestee details--%>
                                <dx:LayoutItem Caption="Person Concerned:" ColSpan="2" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxTextBox runat="server" ReadOnly="true" ClientInstanceName="etbconcerned" Width="100%" ReadOnlyStyle-ForeColor="Black"></dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Office:" ColSpan="2" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxTextBox runat="server" ReadOnly="true" ClientInstanceName="etboffice" Width="100%" ReadOnlyStyle-ForeColor="Black"></dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Requested Through" Width="50%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxTextBox runat="server" ReadOnly="true" ClientInstanceName="etbcontact" Width="100%" ReadOnlyStyle-ForeColor="Black"></dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Contact Details:" Width="50%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxTextBox runat="server" ReadOnly="true" ClientInstanceName="etbcontactno" Width="100%" ReadOnlyStyle-ForeColor="Black"></dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                        <dx:LayoutGroup Caption="" ColCount="2" Width="50%" Height="100%" GroupBoxDecoration="None">
                            <SettingsItemCaptions Location="Top" />
                            <Items>
                                <%--concern details--%>
                                <dx:LayoutItem Caption="Issue" ColumnSpan="1" Width="50%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxTextBox runat="server" ReadOnly="true" ClientInstanceName="etbissue" Width="100%" ReadOnlyStyle-ForeColor="Black"></dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Concern" Width="50%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxTextBox runat="server" ReadOnly="true" ClientInstanceName="etbconcern" Width="100%" ReadOnlyStyle-ForeColor="Black"></dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="System" ColumnSpan="2" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxTextBox runat="server" ReadOnly="true" ClientInstanceName="etbsystem" Width="100%" ReadOnlyStyle-ForeColor="Black"></dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Workstation Details" ColumnSpan="2" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxTextBox runat="server" ReadOnly="true" ClientInstanceName="etbip" Width="100%" ReadOnlyStyle-ForeColor="Black"></dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Details" ColumnSpan="2" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxMemo runat="server" ReadOnly="true" ClientInstanceName="emmdetails" Rows="5" Width="100%" ReadOnlyStyle-ForeColor="Black"></dx:ASPxMemo>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                        <dx:LayoutGroup Caption="Assign To" ColumnCount="2" ColumnSpan="2" GroupBoxDecoration="None">
                            <Items>
                                <dx:LayoutItem Caption="" ColumnSpan="1" Width="95%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxComboBox runat="server" ID="ecmbpersonnel" ClientInstanceName="ecmbpersonnel" DataSourceID="sqlcmbpersonnel" TextField="FULLNAME" ValueField="EMP_ID" Width="100%" AllowNull="false" SelectedIndex="0"></dx:ASPxComboBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="" ColumnSpan="1" Width="5%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxButton runat="server" ClientInstanceName="btnedit" Text="&#xf1d8; Submit" Width="100%" Height="60px" AutoPostBack="false">
                                                <ClientSideEvents Click="submitedit" />
                                            </dx:ASPxButton>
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
    <%--print--%>
    <dx:ASPxPopupControl runat="server" ID="ppcprintform" ClientInstanceName="ppcprintform" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowOnPageLoad="false" HeaderText="Print Service Request Form" Width="965px" Height="850px">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxSplitter ID="smain" ClientInstanceName="smain" runat="server" Height="100%">
                    <Panes>
                        <dx:SplitterPane Name="spmain" ContentUrl="../msrsv2/print-form.aspx?">
                        </dx:SplitterPane>
                    </Panes>
                </dx:ASPxSplitter>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
    <%--close--%>
    <dx:ASPxPopupControl runat="server" ID="ppccloseform" ClientInstanceName="ppccloseform" HeaderText="&#xf24a; Close Details" ShowOnPageLoad="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" Modal="true" HeaderStyle-BackColor="#ededed" Border-BorderWidth="0">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxFormLayout runat="server" ID="cflmain" ClientInstanceName="cflmain" Width="1000px">
                    <Paddings PaddingLeft="15px" PaddingBottom="20px" />
                    <SettingsItemCaptions Location="Top" />
                    <Items>
                        <dx:LayoutGroup Caption="Request Details" ColCount="2" Width="50%" Height="100%" GroupBoxDecoration="None">
                            <SettingsItemCaptions Location="Top" />
                            <Items>
                                <%--scoring details--%>
                                <dx:LayoutItem Caption="Workmanship" Width="50%">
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
                                <dx:LayoutItem Caption="Cleanliness:" Width="50%">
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
                                <dx:LayoutItem Caption="Response Time" Width="50%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxRadioButtonList runat="server" ID="rblresponse" ClientInstanceName="rblresponse" RepeatDirection="Horizontal" SelectedIndex="5">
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
                                <dx:LayoutItem Caption="Courtesy:" Width="50%">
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
                                <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                        <dx:LayoutGroup Caption="" ColCount="2" Width="50%" Height="100%" GroupBoxDecoration="None">
                            <SettingsItemCaptions Location="Top" />
                            <Items>
                                <%--suggestions--%>
                                <dx:LayoutItem Caption="Feedback By" Width="50%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxTextBox runat="server" ID="etbfeedback" ClientInstanceName="etbfeedback" Width="100%" ReadOnlyStyle-ForeColor="Black"></dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:EmptyLayoutItem Width="50%"></dx:EmptyLayoutItem>
                                <dx:LayoutItem Caption="Comments/Suggestions/Recommendation:" ColumnSpan="2" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxMemo runat="server" ID="mmfeedback" ClientInstanceName="mmfeedback" Rows="5" MaxLength="600"></dx:ASPxMemo>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Name="encoder_resolution" Caption="Problem Resolution" ColumnSpan="2" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxMemo runat="server" ID="mmresolution" ClientInstanceName="mmresolution" Rows="5" MaxLength="600">
                                                <ValidationSettings ErrorDisplayMode="None" ValidationGroup="one">
                                                    <RequiredField IsRequired="true" />
                                                </ValidationSettings>
                                            </dx:ASPxMemo>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                        <dx:LayoutGroup Caption="" ColumnCount="2" GroupBoxDecoration="None">
                            <Items>
                                <dx:EmptyLayoutItem ColumnSpan="1" Width="95%"></dx:EmptyLayoutItem>
                                <dx:LayoutItem Caption="" ColumnSpan="1" Width="5%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxButton runat="server" Text="&#xf1d8; Submit" Width="100%" Height="60px" AutoPostBack="false">
                                                <ClientSideEvents Click="submitclose" />
                                            </dx:ASPxButton>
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
    <%--close req--%>
    <dx:ASPxPopupControl runat="server" ID="ppcclosereqform" ClientInstanceName="ppcclosereqform" HeaderText="&#xf24a; Close Details" ShowOnPageLoad="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" Modal="true" HeaderStyle-BackColor="#ededed" Border-BorderWidth="0">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxFormLayout runat="server" ID="cflmain2" ClientInstanceName="cflmain2" Width="1000px">
                    <Paddings PaddingLeft="15px" PaddingBottom="20px" />
                    <SettingsItemCaptions Location="Top" />
                    <Items>
                        <dx:LayoutGroup Caption="" ColCount="2" Width="50%" Height="100%" GroupBoxDecoration="None">
                            <SettingsItemCaptions Location="Top" />
                            <Items>
                                <%--suggestions--%>
                                <dx:LayoutItem Caption="Problem Resolution" ColumnSpan="2" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxMemo runat="server" ID="mmresolution2" ClientInstanceName="mmresolution2" Rows="5" MaxLength="600">
                                                <ValidationSettings ErrorDisplayMode="None" ValidationGroup="one">
                                                    <RequiredField IsRequired="true" />
                                                </ValidationSettings>
                                            </dx:ASPxMemo>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                        <dx:LayoutGroup Caption="" ColumnCount="2" GroupBoxDecoration="None">
                            <Items>
                                <dx:EmptyLayoutItem ColumnSpan="1" Width="95%"></dx:EmptyLayoutItem>
                                <dx:LayoutItem Caption="" ColumnSpan="1" Width="5%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxButton runat="server" Text="&#xf1d8; Submit" Width="100%" Height="60px" AutoPostBack="false">
                                                <ClientSideEvents Click="submitclosereq" />
                                            </dx:ASPxButton>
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
    <%--cancel--%>
    <dx:ASPxPopupControl runat="server" ID="ppccancelform" ClientInstanceName="ppccancelform" HeaderText="&#xf24a; Cancel Details" ShowOnPageLoad="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" Modal="true" HeaderStyle-BackColor="#ededed" Border-BorderWidth="0">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxFormLayout runat="server" ID="c2flmain" ClientInstanceName="c2flmain" Width="1000px">
                    <Paddings PaddingLeft="15px" PaddingBottom="20px" />
                    <SettingsItemCaptions Location="Top" />
                    <Items>
                        <dx:LayoutGroup Caption="" ColCount="2" Width="50%" Height="100%" GroupBoxDecoration="None">
                            <SettingsItemCaptions Location="Top" />
                            <Items>
                                <%--suggestions--%>
                                <dx:LayoutItem Caption="Reason for Cancelling:" ColumnSpan="2" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxMemo runat="server" ID="mmcancel" ClientInstanceName="mmcancel" Rows="5" MaxLength="600"></dx:ASPxMemo>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                        <dx:LayoutGroup Caption="" ColumnCount="2" GroupBoxDecoration="None">
                            <Items>
                                <dx:EmptyLayoutItem ColumnSpan="1" Width="95%"></dx:EmptyLayoutItem>
                                <dx:LayoutItem Caption="" ColumnSpan="1" Width="5%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxButton runat="server" Text="&#xf1d8; Submit" Width="100%" Height="60px" AutoPostBack="false">
                                                <ClientSideEvents Click="submitcancel" />
                                            </dx:ASPxButton>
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

    <%--main datasource--%>
    <asp:SqlDataSource ID="sqlgvmain" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>'></asp:SqlDataSource>

    <%--dropdown datasource--%>
    <asp:SqlDataSource ID="sqlcmboffice" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT ID, CLUSTER_NAME FROM DIVISION_CLUSTER ORDER BY CLUSTER_NAME ASC'></asp:SqlDataSource>
    <asp:SqlDataSource ID="sqlcmbcontact" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM N_LKP_CONTACT_METHOD WHERE IS_USED = 1 ORDER BY NAME ASC'></asp:SqlDataSource>
    <asp:SqlDataSource ID="sqlcmbissue" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM N_LKP_CONCERN_MAIN WHERE IS_USED = 1 ORDER BY NAME ASC'></asp:SqlDataSource>
    <asp:SqlDataSource ID="sqlcmbsystems" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT ID, NAME ||(CASE WHEN ABBRE IS NOT NULL THEN ' (' || ABBRE || ')' END) AS NAME FROM N_LKP_SYSTEMS WHERE IS_USED = 1 ORDER BY NAME ASC"></asp:SqlDataSource>
    <asp:SqlDataSource ID="sqlcmbunits" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>'></asp:SqlDataSource>
    <asp:SqlDataSource ID="sqlcmbpersonnel" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT A.EMP_ID, B.FULLNAME FROM N_LKP_EMP_LIST A INNER JOIN BI_ASIS.EMP_INFO B ON A.EMP_ID = B.USER_ID WHERE A.IS_USED = '1' AND A.UNIT_ID = :UNIT_ID">
        <SelectParameters>
            <asp:Parameter Name="UNIT_ID" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
