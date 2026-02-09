<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="employee-records.aspx.cs" Inherits="BIIS_PORTAL.personal_record.personal_main.personal_detail" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

    <script type="text/javascript">
        var HiddenItems = null;
        var checkBoxState = false;
        var checkBoxText = null;
        var checkBoxCheck = null;
        var payslipChecked = false;

        function onEditClick() {
            if (confirm("Press OK to Confirm"))
                personalinformation.PerformCallback();
        }

        function OnClickBox() {


        }
        function onSubmitClick() {
            if (confirm("Press OK to Confirm"))
                if ($("#HiddenField").val() == "") {
                    alert("Required");
                    checkBoxList.Focus();
                } else
                    HealthDeclarationCallback.PerformCallback();
        }
        function onHealthCancel() {

        }
        function onMenuChange(s, e) {
            //alert(s.GetSelectedIndex());
            if (s.GetSelectedIndex() == "1")
                txtanswer.SetEnabled(false)
            else
                txtanswer.SetEnabled(true);
            $("#Question1").val(s.GetSelectedIndex());

        }
        function onq1change(s, e) {
            $("#Question2").val(s.GetSelectedIndex());
        }
        function OncheckBoxChange(s, e) {
            var values = checkBoxList.GetSelectedValues();
            var items = checkBoxList.GetSelectedItems();
            var texts = [];
            for (var i = 0; i < items.length; i++) {
                texts.push(items[i].text);
            }
            //alert('LEAD|' + values + '|' + texts);  

            $("#HiddenField").val(texts);

            //alert($("#HiddenField").val());
        }
        function SubmitHealthEnd(s, e) {
            LoadingPanel.Hide();
            DeclarationForm.SetVisible(false);
            AfterSubmit.SetVisible(true);
            checkBoxList.UnselectAll();
            txtanswer.SetText("");
        }

        function onEditResponseClick(s, e) {
            if (confirm("Press OK to Confirm")) {
                DeclarationForm.SetVisible(true);
                AfterSubmit.SetVisible(false);
            }
        }

        function OnButtonClickPrint(s, e) {
            if (e.item.name == "CustomInformation") {
                window.open('/user/report/MedicalGenerate.aspx');
            }
        }

        function onComplianceClick(s, e) {
            switch (e.item.name) {

                case "PROCESSING":
                    var indexTab = (ApprovalGridPage.GetActiveTab()).index;
                    ApprovalGridPage.SetActiveTab(ApprovalGridPage.GetTab(indexTab - 1));
                    break;
                case "RELEASED":
                    var indexTab = (ApprovalGridPage.GetActiveTab()).index;
                    ApprovalGridPage.SetActiveTab(ApprovalGridPage.GetTab(indexTab + 1));
                    break;
                case "REQUEST_DOCUMENT":
                    RequestDocsPopUp.Show();
                    break;
                default:
                    break;

            }
        }

        function OncheckBoxChangePayroll(s, e) {
            var items = s.GetSelectedValues();
            var texts = [];
            console.log(items)
            if (!items.length) {
                payslipDate.SetVisible(false);
                return;
            }
            for (var i = 0; i < items.length; i++) {

                if (items[i] == "PAYSLIP") {
                    payslipChecked = true;
                    payslipDate.SetVisible(true);
                }
                else {
                    payslipChecked = false;
                    payslipDate.SetVisible(false);
                }
                texts.push(items[i]);
            }

            $("#payrollHidden").val(texts);
            checkBoxCheck = items.length;

        }
        function gridviewReleased_CustomButtonClick(s, e) {
            var i = e.visibleIndex;
            var btnId = e.buttonID;
            if (btnId == 'downloadPayrollDocs') {
                s.GetRowValues(i, 'ID', OnGetRowValues);
            }
        }

        function gridviewProcessing_CustomButtonClick(s, e) {
            var i = e.visibleIndex;
            var btnId = e.buttonID;
            if (btnId == 'cancelPayrollDoc') {
                s.GetRowValues(i, 'ID', OnGetRowValuesCancel);
            }
        }

        function OnGetRowValuesCancel(val) {
            alert(val);
            if (confirm("Click Ok to cancel the request")) {
                cbpanelCancel.PerformCallback(val);
            }

        }

        function OnGetRowValues(val) {
            window.open('/user/Report/ReleasedPayrollDocs.aspx?id=' + val, '_blank');
        }

        function onEnd() {
            alert("You have successfully submitted your request");
            RequestDocsPopUp.Hide();
            grdvwProcessing.Refresh()
        }

        function datesValid() {
            if (dateFrom.GetValue() == null || dateTo.GetValue() == null) {
                return false;

            }
            else {
                return true;
            }
        }


        function onSubmitClickPayroll() {
            if (checkBoxCheck == "0" || checkBoxCheck == null) {
                alert("Please select an option");
            }
            else {
                if (payslipChecked) {
                    if (!datesValid()) {
                        alert("Please select dates");
                    }
                    else
                        if (confirm("Click okay to submit"))
                            cbpanelProcessing.PerformCallback();
                }
                else {
                    if (confirm("Click okay to submit"))
                        cbpanelProcessing.PerformCallback();
                }

            }


        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <asp:HiddenField ID="DeclarationDone" ClientIDMode="Static" runat="server" />
    <style>
        .rating-row > div {
            float: right;
        }

        .rating-row > span {
            font-size: 18pt;
        }

        .text-row {
            padding: 5px 5px 0 0;
        }
        .style123{
            font-weight:bolder !important; 
            font-size:20px !important;
        }
    </style>

    <div class="container">
        <div class="row">
            <div class="col s12">

                <dx:ASPxPageControl ID="ASPxPageControl1" ClientInstanceName="PendingPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false">
                    <TabPages>
                        <dx:TabPage Text="Personal Information">
                            <ContentCollection>
                                <dx:ContentControl>

                                    <div class="row">
                                        <div class="col s12">
                                            <dx:ASPxRoundPanel ID="personalinfo" ClientInstanceName="personalinfo" runat="server" Width="100%" Height="50px" AllowCollapsingByHeaderClick="true" Font-Size="13" Font-Bold="true" ShowCollapseButton="true" ShowHeader="true" BackColor="Transparent" HeaderText="PERSONAL INFORMATION">
                                                <PanelCollection>
                                                    <dx:PanelContent>
                                                        <dx:ASPxCallbackPanel ID="personalinformation" ClientInstanceName="personalinformation" runat="server" OnCallback="personalinformation_Callback">
                                                            <SettingsLoadingPanel Enabled="false" />
                                                            <ClientSideEvents BeginCallback="function(s,e){ LoadingPanel.SetText('Saving Information.....');LoadingPanel.Show(); }" EndCallback="function(s,e){LoadingPanel.Hide();}" />
                                                            <PanelCollection>
                                                                <dx:PanelContent>
                                                                    <dx:ASPxFormLayout runat="server" ID="PersonalInformationGrid">
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                                        <Items>
                                                                            <dx:LayoutGroup Caption="Person Information" ColCount="3" GroupBoxDecoration="HeadingLine">
                                                                                <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                                                    <Breakpoints>
                                                                                        <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="1" Name="S" />
                                                                                        <dx:LayoutBreakpoint MaxWidth="600" ColumnCount="2" Name="M" />
                                                                                        <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="3" Name="L" />
                                                                                    </Breakpoints>
                                                                                </GridSettings>
                                                                                <GroupBoxStyle>
                                                                                    <Caption Font-Bold="true" Font-Size="13" />
                                                                                </GroupBoxStyle>
                                                                                <Items>
                                                                                    <dx:LayoutItem FieldName="LASTNAME" Caption="LASTNAME" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxTextBox runat="server" ID="txtlastname" ClientInstanceName="txtlastname" Text="" NullText="N/A" NullTextStyle-Font-Italic="false" ReadOnlyStyle-ForeColor="Black" Font-Size="Large" ReadOnly="true" Font-Bold="true" NullTextStyle-ForeColor="#cccccc" NullTextStyle-Font-Bold="false">
                                                                                                </dx:ASPxTextBox>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="FIRSTNAME" Caption="FIRSTNAME" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxTextBox runat="server" ID="txtfirstname" ClientInstanceName="txtlastname" Text="" NullText="N/A" NullTextStyle-Font-Italic="false" ReadOnlyStyle-ForeColor="Black" Font-Size="Large" ReadOnly="true" Font-Bold="true" NullTextStyle-ForeColor="#cccccc" NullTextStyle-Font-Bold="false">
                                                                                                </dx:ASPxTextBox>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="MIDDLENAME" Caption="MIDDLENAME" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxTextBox runat="server" ID="txtmiddlename" ClientInstanceName="txtlastname" Text="" NullText="N/A" NullTextStyle-Font-Italic="false" ReadOnlyStyle-ForeColor="Black" Font-Size="Large" ReadOnly="true" Font-Bold="true" NullTextStyle-ForeColor="#cccccc" NullTextStyle-Font-Bold="false">
                                                                                                </dx:ASPxTextBox>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="BIRTHDATE" Caption="BIRTHDATE" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxDateEdit ID="txtbirthdate" ClientInstanceName="txtbirthdate" runat="server" ClientEnabled="false" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="N/A" NullTextStyle-Font-Italic="false" ReadOnlyStyle-ForeColor="Black" Font-Size="Large" ReadOnly="true" Font-Bold="true" NullTextStyle-ForeColor="#cccccc" NullTextStyle-Font-Bold="false">
                                                                                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                    <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                </dx:ASPxDateEdit>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="SEX" Caption="SEX" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxComboBox runat="server" Width="100%" ID="txtsex" ReadOnlyStyle-ForeColor="Black" ClientEnabled="false" Font-Size="Large" ReadOnly="true" Font-Bold="true" NullTextStyle-ForeColor="#cccccc" NullTextStyle-Font-Bold="false">
                                                                                                    <Items>
                                                                                                        <dx:ListEditItem Text="MALE" Value="MALE" />
                                                                                                        <dx:ListEditItem Text="FEMALE" Value="FEMALE" />
                                                                                                    </Items>
                                                                                                </dx:ASPxComboBox>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="EMAIL" Caption="EMAIL" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxTextBox runat="server" ID="txtemail" Text="" NullText="N/A" NullTextStyle-Font-Italic="false" ReadOnlyStyle-ForeColor="Black" Font-Size="Large" ReadOnly="true" Font-Bold="true" NullTextStyle-ForeColor="#cccccc" NullTextStyle-Font-Bold="false">
                                                                                                </dx:ASPxTextBox>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="MOBILE_NO" Caption="MOBILE NUMBER" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxTextBox runat="server" ID="txtmobile" Text="" NullText="N/A" NullTextStyle-Font-Italic="false" ReadOnlyStyle-ForeColor="Black" Font-Size="Large" ReadOnly="true" Font-Bold="true" NullTextStyle-ForeColor="#cccccc" NullTextStyle-Font-Bold="false">
                                                                                                </dx:ASPxTextBox>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="PERMA_ADDRESS" Caption="ADDRESS" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxTextBox runat="server" ID="txtaddress" Text="" NullText="N/A" NullTextStyle-Font-Italic="false" ReadOnlyStyle-ForeColor="Black" Font-Size="Large" ReadOnly="true" Font-Bold="true" NullTextStyle-ForeColor="#cccccc" NullTextStyle-Font-Bold="false">
                                                                                                </dx:ASPxTextBox>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="TIN" Caption="TIN NUMBER" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxTextBox runat="server" ID="txtTinNumber" Text="" NullText="N/A" NullTextStyle-Font-Italic="false" ReadOnlyStyle-ForeColor="Black" Font-Size="Large" ReadOnly="true" Font-Bold="true" NullTextStyle-ForeColor="#cccccc" NullTextStyle-Font-Bold="false">
                                                                                                </dx:ASPxTextBox>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="GSIS_NO" Caption="GSIS NUMBER" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxTextBox runat="server" ID="txtGSISNumber" Text="" NullText="N/A" NullTextStyle-Font-Italic="false" ReadOnlyStyle-ForeColor="Black" Font-Size="Large" ReadOnly="true" Font-Bold="true" NullTextStyle-ForeColor="#cccccc" NullTextStyle-Font-Bold="false">
                                                                                                </dx:ASPxTextBox>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="SSS_NO" Caption="SSS NUMBER" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxTextBox runat="server" ID="txtSSSNumber" Text="" NullText="N/A" NullTextStyle-Font-Italic="false" ReadOnlyStyle-ForeColor="Black" Font-Size="Large" ReadOnly="true" Font-Bold="true" NullTextStyle-ForeColor="#cccccc" NullTextStyle-Font-Bold="false">
                                                                                                </dx:ASPxTextBox>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="PAGIBIG_NO" Caption="PAGIBIG NUMBER" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxTextBox runat="server" ID="txtPagibigNumber" Text="" NullText="N/A" NullTextStyle-Font-Italic="false" ReadOnlyStyle-ForeColor="Black" Font-Size="Large" ReadOnly="true" Font-Bold="true" NullTextStyle-ForeColor="#cccccc" NullTextStyle-Font-Bold="false">
                                                                                                </dx:ASPxTextBox>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="PHILHEALTH_NO" Caption="PHILHEALTH NUMBER" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxTextBox runat="server" ID="txtPhilhealthNumber" Text="" NullText="N/A" NullTextStyle-Font-Italic="false" ReadOnlyStyle-ForeColor="Black" Font-Size="Large" ReadOnly="true" Font-Bold="true" NullTextStyle-ForeColor="#cccccc" NullTextStyle-Font-Bold="false">
                                                                                                </dx:ASPxTextBox>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <table>
                                                                                                    <tr>
                                                                                                        <td style="padding-right: 0px; padding-top: 0px">
                                                                                                            <dx:ASPxButton ID="txtComplete" ClientInstanceName="txtComplete" runat="server" Text="UPDATE INFORMATION" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="false">
                                                                                                                <ClientSideEvents Click="onEditClick" />
                                                                                                            </dx:ASPxButton>
                                                                                                        </td>
                                                                                                    </tr>
                                                                                                </table>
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
                                                    </dx:PanelContent>
                                                </PanelCollection>
                                            </dx:ASPxRoundPanel>
                                        </div>
                                    </div>
                                    <div class="row" style="display:none;">
                                        <div class="col s12">
                                            <dx:ASPxRoundPanel ID="healthinfo" ClientInstanceName="healthinfo" runat="server" Width="100%" Height="50px" AllowCollapsingByHeaderClick="true" Font-Size="13" Font-Bold="true" ShowCollapseButton="true" ShowHeader="true" BackColor="Transparent" HeaderText="HEALTH DECLARATION">
                                                <PanelCollection>
                                                    <dx:PanelContent>
                                                        <dx:ASPxCallbackPanel ID="HealthDeclarationCallback" ClientInstanceName="HealthDeclarationCallback" runat="server" OnCallback="HealthDeclarationCallback_Callback" Width="100%">
                                                            <SettingsLoadingPanel Enabled="false" />
                                                            <ClientSideEvents BeginCallback="function(s,e){ LoadingPanel.SetText('Saving Information.....');LoadingPanel.Show(); }" EndCallback="SubmitHealthEnd" />
                                                            <PanelCollection>
                                                                <dx:PanelContent>
                                                                    <asp:HiddenField ID="HiddenField" ClientIDMode="Static" runat="server" />
                                                                    <asp:HiddenField ID="Question1" ClientIDMode="Static" runat="server" />
                                                                    <asp:HiddenField ID="Question2" ClientIDMode="Static" runat="server" />
                                                                    <asp:HiddenField ID="Question3" ClientIDMode="Static" runat="server" />
                                                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout2" ClientInstanceName="DeclarationForm" Height="100%" Width="100%">
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                                        <Items>
                                                                            <dx:LayoutGroup Caption="Questionares" ColCount="1" GroupBoxDecoration="HeadingLine">
                                                                                <GroupBoxStyle>
                                                                                    <Caption Font-Bold="true" Font-Size="13" />
                                                                                </GroupBoxStyle>
                                                                                <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                                                </GridSettings>
                                                                                <Items>
                                                                                    <dx:LayoutItem ShowCaption="False" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" Width="100%">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <h6 style="color: black; text-align: left; font-size: 17px">Please select all that apply that you have experienced in the last 14 days. *</h6>
                                                                                                <dx:ASPxCheckBoxList ID="checkBoxList" ClientInstanceName="checkBoxList" runat="server" RepeatColumns="1" RepeatLayout="Flow" RepeatDirection="Vertical" ForeColor="Black" Width="100%">
                                                                                                    <ClientSideEvents SelectedIndexChanged="OncheckBoxChange" />
                                                                                                    <Items>
                                                                                                        <dx:ListEditItem Text="Fever" />
                                                                                                        <dx:ListEditItem Text="Cought/Colds" />
                                                                                                        <dx:ListEditItem Text="Sore Throat" />
                                                                                                        <dx:ListEditItem Text="Muscle Pain" />
                                                                                                        <dx:ListEditItem Text="Body Pains/Weakness" />
                                                                                                        <dx:ListEditItem Text="Difficulty of Breathing" />
                                                                                                        <dx:ListEditItem Text="Loss of Smell/Taste" />
                                                                                                        <dx:ListEditItem Text="None of the above" />
                                                                                                    </Items>
                                                                                                </dx:ASPxCheckBoxList>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="Q1" ShowCaption="False" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" Width="100%">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <%-- <h6 style="color: black; text-align: left ; font-size: 17px"">Have you ever come in close contact to a person with fever, cough, colds and sore throat or provide direct care to COVID-19 patient in the last 14 days? *</h6>--%>
                                                                                                <dx:ASPxRadioButtonList ID="q1" ClientInstanceName="q1" runat="server" Width="10%">
                                                                                                    <ClientSideEvents SelectedIndexChanged="onq1change" />
                                                                                                    <Items>
                                                                                                        <dx:ListEditItem Text="Yes" />
                                                                                                        <dx:ListEditItem Text="No" />
                                                                                                    </Items>
                                                                                                </dx:ASPxRadioButtonList>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="Q2" ShowCaption="False" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" Width="100%">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <%--<h6 style="color: black; text-align: left ; font-size: 17px"">Do you have any history of illness (ex. Diabetes, hypertension, heart and lung problems, etc.)? *</h6>--%>
                                                                                                <dx:ASPxRadioButtonList ID="ASPxRadioButtonList1" ClientInstanceName="q2" runat="server" Width="10%">
                                                                                                    <ClientSideEvents SelectedIndexChanged="onMenuChange" />
                                                                                                    <Items>
                                                                                                        <dx:ListEditItem Text="Yes" />
                                                                                                        <dx:ListEditItem Text="No" />
                                                                                                    </Items>
                                                                                                </dx:ASPxRadioButtonList>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="Answer" ShowCaption="False" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" Width="100%">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <%-- <h6 style="color: black; text-align: left ; font-size: 17px"">If yes, please specify:*</h6>--%>
                                                                                                <dx:ASPxTextBox runat="server" ID="ASPxTextBox1" ClientInstanceName="txtanswer" Text="" NullText="Answer" NullTextStyle-Font-Italic="true">
                                                                                                </dx:ASPxTextBox>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <table>
                                                                                                    <tr>
                                                                                                        <td style="padding-right: 0px; padding-top: 0px">
                                                                                                            <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="txtsubmit" runat="server" Text="SUBMIT INFORMATION" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                                                                                <ClientSideEvents Click="onSubmitClick" />
                                                                                                            </dx:ASPxButton>
                                                                                                        </td>
                                                                                                    </tr>
                                                                                                </table>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                </Items>
                                                                            </dx:LayoutGroup>
                                                                        </Items>
                                                                    </dx:ASPxFormLayout>


                                                                    <dx:ASPxFormLayout runat="server" ID="AfterSubmit" ClientInstanceName="AfterSubmit" Height="100%" Width="100%">
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                                        <Items>
                                                                            <dx:LayoutGroup Caption="" ColCount="1" GroupBoxDecoration="None">
                                                                                <GroupBoxStyle>
                                                                                    <Caption Font-Bold="true" Font-Size="13" />
                                                                                </GroupBoxStyle>
                                                                                <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                                                </GridSettings>
                                                                                <Items>
                                                                                    <dx:LayoutItem ShowCaption="False" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <h4 style="color: black; text-align: center">BI Health Assessment and Declaration Form</h4>
                                                                                                <h5 style="color: black; text-align: center">Your response has been recorded.</h5>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem ShowCaption="False" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <table>
                                                                                                    <tr>
                                                                                                        <td style="padding-right: 0px; padding-top: 0px">
                                                                                                            <dx:ASPxButton ID="ASPxButton2" ClientInstanceName="txtsubmit" runat="server" Text="CLICK HERE TO EDIT RESPONSE" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                                                                                <ClientSideEvents Click="onEditResponseClick" />
                                                                                                            </dx:ASPxButton>
                                                                                                        </td>
                                                                                                    </tr>
                                                                                                </table>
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
                                                    </dx:PanelContent>
                                                </PanelCollection>
                                            </dx:ASPxRoundPanel>

                                        </div>
                                    </div>




                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="Medical Information" ClientVisible="false">
                            <ContentCollection>
                                <dx:ContentControl>




                                    <div class="row">
                                        <div class="col s12">
                                            <dx:ASPxGridView ID="mycourselist" ClientInstanceName="mycourselist" runat="server" AutoGenerateColumns="False" Width="100%">
                                                <ClientSideEvents ToolbarItemClick="OnButtonClickPrint" />
                                                <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                <Settings ColumnMinWidth="90" />
                                                <SettingsPopup>
                                                    <HeaderFilter Height="350" Width="250" />
                                                </SettingsPopup>

                                                <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                                                <Styles>
                                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                    <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                </Styles>
                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                </SettingsPager>
                                                <Toolbars>
                                                    <dx:GridViewToolbar Visible="true">
                                                        <Items>
                                                            <dx:GridViewToolbarItem>
                                                                <Template>
                                                                    <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                    </dx:ASPxButtonEdit>
                                                                </Template>
                                                            </dx:GridViewToolbarItem>
                                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                            <dx:GridViewToolbarItem BeginGroup="true" Name="CustomInformation" Text="PRINT DETAILS" DisplayMode="ImageWithText">
                                                                <Image IconID="actions_print_16x16devav"></Image>
                                                            </dx:GridViewToolbarItem>
                                                        </Items>
                                                    </dx:GridViewToolbar>
                                                </Toolbars>
                                                <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />
                                                <Columns>
                                                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false">
                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="DOSE_COUNT" Caption="DOSE COUNT" VisibleIndex="0">
                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataDateColumn FieldName="GIVEN_DATE" Caption="DATE GIVEN" VisibleIndex="1">
                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                                                    </dx:GridViewDataDateColumn>
                                                    <dx:GridViewDataTextColumn FieldName="GIVEN_BY" Caption="GIVEN BY" VisibleIndex="2">
                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="LOT_NO" Caption="LOT #" VisibleIndex="3">
                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataDateColumn FieldName="EXPIRY_DATE" Caption="EXPIRY DATE" VisibleIndex="4">
                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                                                    </dx:GridViewDataDateColumn>
                                                    <dx:GridViewDataTextColumn FieldName="BRAND" Caption="BRAND" VisibleIndex="4">
                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                    </dx:GridViewDataTextColumn>
                                                </Columns>
                                            </dx:ASPxGridView>
                                        </div>
                                    </div>



                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>

                        <dx:TabPage Text="Payroll Documents" ClientVisible="false">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxCallbackPanel runat="server" ID="cbpanelProcessing" ClientInstanceName="cbpanelProcessing" OnCallback="cbpanelProcessing_Callback">
                                        <ClientSideEvents EndCallback="onEnd" />
                                        <PanelCollection>
                                            <dx:PanelContent>
                                                <dx:ASPxPageControl ID="ProcessingPayroll" ClientInstanceName="ApprovalGridPage" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                                                    <TabPages>
                                                        <dx:TabPage Text="PROCESSING">
                                                            <ContentCollection>
                                                                <dx:ContentControl>
                                                                    <div class="row">
                                                                        <div class="col s12">
                                                                            <dx:ASPxCallbackPanel runat="server" ID="cbpanelCancel" ClientInstanceName="cbpanelCancel" OnCallback="cbpanelCancel_Callback">
                                                                                <ClientSideEvents EndCallback="function (s,e) { grdvwProcessing.Refresh(); }" />
                                                                                <PanelCollection>
                                                                                    <dx:PanelContent>
                                                                                        <dx:ASPxGridView ID="grdvwProcessing" ClientInstanceName="grdvwProcessing" runat="server" AutoGenerateColumns="False" Width="100%" OnDataBinding="grdvwProcessing_DataBinding">
                                                                                            <ClientSideEvents ToolbarItemClick="onComplianceClick" CustomButtonClick="gridviewProcessing_CustomButtonClick" />
                                                                                            <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                            <Settings ColumnMinWidth="90" />
                                                                                            <SettingsPopup>
                                                                                                <HeaderFilter Height="350" Width="250" />
                                                                                            </SettingsPopup>

                                                                                            <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                                                                                            <Styles>
                                                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                                <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                                                <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                                                            </Styles>
                                                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                            </SettingsPager>
                                                                                            <Toolbars>
                                                                                                <dx:GridViewToolbar Visible="true">
                                                                                                    <Items>
                                                                                                        <dx:GridViewToolbarItem>
                                                                                                            <Template>
                                                                                                                <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                                </dx:ASPxButtonEdit>
                                                                                                            </Template>
                                                                                                        </dx:GridViewToolbarItem>
                                                                                                        <dx:GridViewToolbarItem BeginGroup="true" Name="REQUEST_DOCUMENT" Text="REQUEST DOCUMENT" DisplayMode="ImageWithText">
                                                                                                            <Image IconID="richedit_documentproperties_svg_16x16"></Image>
                                                                                                        </dx:GridViewToolbarItem>
                                                                                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />

                                                                                                        <dx:GridViewToolbarItem BeginGroup="true" Name="RELEASED" Text="RELEASED" DisplayMode="ImageWithText">
                                                                                                            <Image IconID="richedit_documentproperties_svg_16x16"></Image>
                                                                                                        </dx:GridViewToolbarItem>
                                                                                                    </Items>
                                                                                                </dx:GridViewToolbar>
                                                                                            </Toolbars>
                                                                                            <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="False" />
                                                                                            <Columns>
                                                                                                <dx:GridViewDataTextColumn FieldName="ID" Visible="true" Caption="REQUEST ID" VisibleIndex="0">
                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="REQUESTED DATE" VisibleIndex="1">
                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                    <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                                                                                                </dx:GridViewDataDateColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="DOCUMENT_TYPE" Caption="REQUESTED DOCUMENT" VisibleIndex="4">
                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="DOCUMENT_PERIOD" Caption="DOCUMENT PERIOD" VisibleIndex="4">
                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataComboBoxColumn FieldName="STATUS" Caption="STATUS" VisibleIndex="2">
                                                                                                    <PropertiesComboBox>
                                                                                                        <Items>
                                                                                                            <dx:ListEditItem Value="0" Text="PROCESSING" />
                                                                                                        </Items>
                                                                                                    </PropertiesComboBox>
                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                </dx:GridViewDataComboBoxColumn>
                                                                                                <dx:GridViewCommandColumn Caption="" VisibleIndex="6">
                                                                                                    <CustomButtons>
                                                                                                        <dx:GridViewCommandColumnCustomButton ID="cancelPayrollDoc" Text="Cancel">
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
                                                                </dx:ContentControl>
                                                            </ContentCollection>
                                                        </dx:TabPage>
                                                        <dx:TabPage Text="RELEASED">
                                                            <ContentCollection>
                                                                <dx:ContentControl>
                                                                    <div class="row">
                                                                        <div class="col s12">
                                                                            <dx:ASPxGridView ID="grdvwReleased" ClientInstanceName="mycourselist" runat="server" AutoGenerateColumns="False" Width="100%">
                                                                                <ClientSideEvents ToolbarItemClick="onComplianceClick" CustomButtonClick="gridviewReleased_CustomButtonClick" />
                                                                                <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                <Settings ColumnMinWidth="90" />
                                                                                <SettingsPopup>
                                                                                    <HeaderFilter Height="350" Width="250" />
                                                                                </SettingsPopup>

                                                                                <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                                                                                <Styles>
                                                                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                                    <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                                                </Styles>
                                                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                </SettingsPager>
                                                                                <Toolbars>
                                                                                    <dx:GridViewToolbar Visible="true">
                                                                                        <Items>
                                                                                            <dx:GridViewToolbarItem>
                                                                                                <Template>
                                                                                                    <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                    </dx:ASPxButtonEdit>
                                                                                                </Template>
                                                                                            </dx:GridViewToolbarItem>
                                                                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                            <dx:GridViewToolbarItem BeginGroup="true" Name="PROCESSING" Text="PROCESSING" DisplayMode="ImageWithText">
                                                                                                <Image IconID="richedit_documentproperties_svg_16x16"></Image>
                                                                                            </dx:GridViewToolbarItem>
                                                                                        </Items>
                                                                                    </dx:GridViewToolbar>
                                                                                </Toolbars>
                                                                                <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="false" />
                                                                                <Columns>
                                                                                    <dx:GridViewDataTextColumn FieldName="ID" Caption="REQUEST ID" Visible="false" VisibleIndex="0">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="REQUESTED DATE" VisibleIndex="1">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                        <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                                                                                    </dx:GridViewDataDateColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="DOCUMENT_TYPE" Caption="REQUESTED DOCUMENT" VisibleIndex="2">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataComboBoxColumn FieldName="STATUS" Caption="STATUS" VisibleIndex="2">
                                                                                        <PropertiesComboBox>
                                                                                            <Items>
                                                                                                <dx:ListEditItem Value="1" Text="RELEASED" />
                                                                                            </Items>
                                                                                        </PropertiesComboBox>
                                                                                    </dx:GridViewDataComboBoxColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="DOCUMENT_PERIOD" Caption="DOCUMENT PERIOD" VisibleIndex="3">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="RELEASED BY" VisibleIndex="4">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataDateColumn FieldName="UP_DATE" Caption="DATE RELEASED" VisibleIndex="5">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                        <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                                                                                    </dx:GridViewDataDateColumn>
                                                                                    <dx:GridViewCommandColumn Caption="FILE" VisibleIndex="6">
                                                                                        <CustomButtons>
                                                                                            <dx:GridViewCommandColumnCustomButton ID="downloadPayrollDocs" Text=" ">
                                                                                                <Image IconID="actions_export_16x16devav"></Image>
                                                                                            </dx:GridViewCommandColumnCustomButton>
                                                                                        </CustomButtons>
                                                                                    </dx:GridViewCommandColumn>
                                                                                </Columns>
                                                                            </dx:ASPxGridView>
                                                                        </div>
                                                                    </div>



                                                                </dx:ContentControl>
                                                            </ContentCollection>
                                                        </dx:TabPage>
                                                    </TabPages>
                                                </dx:ASPxPageControl>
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
    </div>
    <dx:ASPxPopupControl ID="RequestDocsPopUp" runat="server" CloseAction="OuterMouseClick" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="Center" PopupVerticalAlign="Above" ClientInstanceName="RequestDocsPopUp"
        HeaderText="&#xf06e; REQUEST DOCUMENTS" HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True" HeaderStyle-ForeColor="Black" HeaderStyle-Font-Names="Roboto Regular" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="900px" />
        <HeaderStyle Wrap="True" Font-Names="Roboto Regular" ForeColor="Black">
            <Paddings PaddingTop="5px" PaddingBottom="5px"></Paddings>
        </HeaderStyle>
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout14" CssClass="formLayout" UseDefaultPaddings="false" Paddings-PaddingLeft="20px" Paddings-PaddingBottom="20px">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup ColCount="2" GroupBoxDecoration="None" UseDefaultPaddings="false" Paddings-PaddingTop="10">
                            <Paddings PaddingTop="10px"></Paddings>

                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>

                                <dx:LayoutItem ShowCaption="False" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <h6 style="color: black; text-align: left; font-size: 17px">Please select the document type you want to request. *</h6>
                                            <dx:ASPxCheckBoxList ID="ASPxCheckBoxList1" ClientInstanceName="checkBoxList" runat="server" RepeatColumns="1" RepeatLayout="Flow" RepeatDirection="Vertical" ForeColor="Black" Width="100%" ClientEnabled="true">
                                                <ClientSideEvents SelectedIndexChanged="OncheckBoxChangePayroll" />
                                                <Items>
                                                    <dx:ListEditItem Text="Income Tax Return (ITR)" Value="ITR" />
                                                    <dx:ListEditItem Text="PhilHealth Certificate" Value="PHILHEALTH" />
                                                    <dx:ListEditItem Text="Payslip" Value="PAYSLIP" />
                                                </Items>
                                            </dx:ASPxCheckBoxList>

                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>

                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                    <Paddings PaddingLeft="20px"></Paddings>
                </dx:ASPxFormLayout>
                <dx:ASPxFormLayout runat="server" ID="payslipDate" CssClass="formLayout" UseDefaultPaddings="false" Paddings-PaddingLeft="20px" ClientVisible="false" ClientInstanceName="payslipDate">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup ColCount="2" GroupBoxDecoration="None" UseDefaultPaddings="false" Paddings-PaddingTop="10">
                            <Paddings PaddingTop="10px"></Paddings>

                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <h6 style="color: black; text-align: left; font-size: 17px">Please select the month/year. *</h6>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" Width="50%" ColumnSpan="1">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxDateEdit runat="server" ID="dateFrom" PickerType="Months" Caption="From" CaptionStyle-Font-Size="Larger" ClientInstanceName="dateFrom"></dx:ASPxDateEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" Width="50%" ColumnSpan="1">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxDateEdit runat="server" ID="dateTo" PickerType="Months" Caption="To" CaptionStyle-Font-Size="Larger" ClientInstanceName="dateTo"></dx:ASPxDateEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout1" CssClass="formLayout" UseDefaultPaddings="false" Paddings-PaddingLeft="20px" Paddings-PaddingBottom="20px" ClientInstanceName="ASPxFormLayout1">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup ColCount="2" GroupBoxDecoration="None" UseDefaultPaddings="false" Paddings-PaddingTop="10">
                            <Paddings PaddingTop="10px"></Paddings>

                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <table>
                                                <tr>
                                                    <td style="padding-right: 0px; padding-top: 0px">
                                                        <dx:ASPxButton ID="ASPxButton4" ClientInstanceName="txtsubmit" runat="server" Text="SUBMIT INFORMATION" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                            <ClientSideEvents Click="onSubmitClickPayroll" />
                                                        </dx:ASPxButton>
                                                    </td>
                                                </tr>
                                            </table>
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
    <asp:HiddenField ID="payrollHidden" runat="server" ClientIDMode="Static" />

    <dx:ASPxLoadingPanel ID="LoadingPanel" runat="server" ClientInstanceName="LoadingPanel" Modal="true" Width="10%" LoadingDivStyle-Opacity="50" ImagePosition="Top" Image-Url="/assets/images/rolling.svg" />


</asp:Content>
