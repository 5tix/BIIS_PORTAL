<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="evaluation.aspx.cs" Inherits="BIIS_PORTAL.ecc.evaluation1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    
    <script type="text/javascript">

        function opsSelChanged() {
            selOPSSelectedItems.PerformCallback();
        }
        function endselitems(s, e) {
            selOPSCount1.SetText("Selected count: " + s.GetItemCount());
        }

        function onParticipantsClick(s, e) {
            if (e.buttonID == 'DETAILS') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID;SSRN;REF_NO;NAME', OnParticipantValues);
            }
        }

        function OnParticipantValues(values) {
            var aApplicId = values[0];
            var aSSRN = values[1];
            var aREFNO = values[2];
            var aAppType = values[3];
            $("#hiddenSelectedID").val(aApplicId);
            $("#hiddenSelectedSSRN").val(aSSRN);
            $("#hiddenSelectedREFNO").val(aREFNO);
            $("#hiddenSelectedApplicType").val(aAppType);
            var indexTab = (PendingPageControl.GetActiveTab()).index;
            PendingPageControl.SetActiveTab(PendingPageControl.GetTab(indexTab + 1));
            lblPANEL.PerformCallback(values);
        }

        function onBackClick() {
            var indexTab = (PendingPageControl.GetActiveTab()).index;
            PendingPageControl.SetActiveTab(PendingPageControl.GetTab(indexTab - 1));
            location.reload();
        }

        function lblpanelCallback() {
            checkOnLoadAge();
            //for them not to access unfinished tabs
            actionsTab.GetTab(2).SetEnabled(false);
            actionsTab.GetTab(3).SetEnabled(false);
        }

        function onViewCLick(s, e) {
            if (e.buttonID == 'SELECT') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'TRAVEL_DATE', OnViewValues);
            }
        }

        function OnViewValues(values) {
            var str = values;
            //alert("Latest Travel Selected");
            var dt3 = new Date(str).toLocaleDateString();
            $("#hiddenSelectedTravelDate").val(dt3);
            txtLatestTravelDate.SetDate(new Date(dt3));
        }

        function checkOnLoadAge() {
            var str = $("#hiddenARPSDOB").val();
            //alert(str);

            //var age = getAge("2010-09-23");
            var age = getAge(str);
            //alert(age);

            if (isNaN(age)) {
                //voteable = "Input is not a number";
                alert("error on age");
            }
            else {
                if (age <= 16) {
                    //enable parent tab
                    actionsTab.GetTab(0).SetEnabled(true);
                    actionsTab.GetTab(1).SetEnabled(false);
                }
                else {
                    //disable parent tab
                    actionsTab.GetTab(0).SetEnabled(false);
                }
            }
        }

        function getAge(dateString) {
            var today = new Date();
            var birthDate = new Date(dateString);
            var age = today.getFullYear() - birthDate.getFullYear();
            var m = today.getMonth() - birthDate.getMonth();
            if (m < 0 || (m === 0 && today.getDate() < birthDate.getDate())) {
                age--;
            }
            return age;
        }


        function actionsTabCallback() {
            var indexTab = (actionsTab.GetActiveTab()).index;
            actionsTab.SetActiveTab(actionsTab.GetTab(indexTab + 1));
        }

        function onClearClick() {
            cbpActions.PerformCallback("Cleared");

            var indexTab = (PendingPageControl.GetActiveTab()).index;
            PendingPageControl.SetActiveTab(PendingPageControl.GetTab(indexTab - 1));
        }

        function actionsEndCallback() {

            var result = $("#successcallback").val();
            //alert(result);

            if (result == "success") {
                var indexTab = (actionsTab.GetActiveTab()).index;
                actionsTab.SetActiveTab(actionsTab.GetTab(indexTab + 1));

                var it1 = indexTab + 1;
                //alert(it1);
                var i;
                for (i = 0; i <= 3; i++) {

                    if (it1 != i) {
                        //alert(i);
                        actionsTab.GetTab(i).SetEnabled(false);
                    }
                }
            }

            if (result == "ntsp") {
                btnNtspPrint.SetVisible(true);
                var indexTab = (actionsTab.GetActiveTab()).index;
                actionsTab.SetActiveTab(actionsTab.GetTab(indexTab + 1));

                var it1 = indexTab + 1;
                //alert(it1);
                var i;
                for (i = 0; i <= 3; i++) {

                    if (it1 != i) {
                        //alert(i);
                        actionsTab.GetTab(i).SetEnabled(false);
                    }
                }
            }

            if (result == "compliance") {
                btnSaveDeroAction.SetVisible(false);
                btnNextApplication.SetVisible(true);

                checkOnLoadAge();
                actionsTab.GetTab(2).SetEnabled(false);
                actionsTab.GetTab(3).SetEnabled(false);
            }

            if (result == "finished") {
                btnSubmitOPS.SetVisible(false);
                btnPrint.SetVisible(true);
                btnNextApplication.SetVisible(true);
                //pnlOPSselItems.SetVisible(false);
                pnlSelOPSItems.SetVisible(false);

                checkOnLoadAge();
                actionsTab.GetTab(0).SetEnabled(false);
                actionsTab.GetTab(1).SetEnabled(false);
                actionsTab.GetTab(2).SetEnabled(false);
                actionsTab.GetTab(3).SetEnabled(true);

                var url = document.URL.split('?')[0];
                window.open(url + "?Print=true", "PrintingFrame");
                var frameElement = document.getElementById("FrameToPrint");
                frameElement.addEventListener("load", function (e) {
                    if (frameElement.contentDocument.contentType !== "text/html")
                        frameElement.contentWindow.print();
                });
            }

            if (result == "ShowedPetitioner") {
                actionsTab.GetTab(1).SetEnabled(false);
                actionsTab.GetTab(2).SetEnabled(false);
                actionsTab.GetTab(3).SetEnabled(false);
            }

            if (result == "errorPrinting") {
                btnSubmitOR.SetVisible(false);
                btnPrint.SetVisible(true);
                btnNextApplication.SetVisible(false);
            }
        }

        function saveDeroAction() {
            if (cmbDeroAction.GetText() != "") {
                cbpActions.PerformCallback("saveDeroAction");
            }
            else {
                alert("Please select ACTION field.");
            }
        }

        function saveECCDetails() {
            //if (txtECCValidity.GetText() != "" && txtICardNo.GetText() != "" && txtECCExpiry.GetText() != "" && txtICRNo.GetText() != "" && txtLatestTravelDate.GetText() != "" && txtECCDetailsRemarks.GetText() != "") {
            if (txtECCValidity.GetText() != "" && txtECCExpiry.GetText() != "") {
                cbpActions.PerformCallback("saveECCDetails");
            }
            else {
                alert("Please fill REQUIRED details.");
            }

        }

        function saveOPSDetails() {
            cbpActions.PerformCallback("saveOPSDetails");
        }

        function searchPetitoner() {
            cbpActions.PerformCallback("SelectPetitioner");
        }

        function onSelectedPetitioner(s, e) {
            if (e.buttonID == 'SelectPeitioner') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'Id;SSRN;LastName;FirstName', OnSelectedPetitionerViewValues);
            }
        }

        function OnSelectedPetitionerViewValues(values) {
            var strARPSId = values[0];
            var strSSRN = values[1];
            var strLname = values[2];
            var strFname = values[3];
            var selectedPetitioner = "Fullname: " + strFname + " " + strLname + ", SSRN: " + strSSRN;
            $("#hiddenSelectedPetitionerId").val(strARPSId);
            //lblSelPetitionerDetails.SetText(strShow);  
            tbSelectedPet.SetText(selectedPetitioner);
            btnSavePetitioner.SetVisible(true);
            btnSavePetitioner.SetEnabled(true);
        }

        function savePetitioner() {
            cbpActions.PerformCallback("savePetitioner");
        }

        function printOPSDetails() {
            cbpActions.PerformCallback("printOPSDetails");
        }
    </script>

    <link href="js/ecc.css" rel="stylesheet" />

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <br />
    <div class="container">

        <div class="row">
            <div class="col s12">
                <h5 style="color: black; text-align: left">FOR EVALUATION</h5>
                <iframe id="FrameToPrint" name="PrintingFrame" style="position:absolute; left: -10000px; top: -10000px;"></iframe>
                <dx:ASPxPageControl ID="PendingPageControl" ClientInstanceName="PendingPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false">
                    <TabPages>
                        <dx:TabPage Text="main">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" runat="server" AutoGenerateColumns="false" Width="100%" DataSourceID="sqldtList" KeyFieldName="ID">
                                        <ClientSideEvents CustomButtonClick="onParticipantsClick" />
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

                                        <SettingsPopup>
                                            <HeaderFilter Height="350" Width="250" />
                                        </SettingsPopup>

                                        <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="REF_NO" Caption="REFERENCE NUMBER" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ARPSID" Caption="ARPS ID" Visible="false" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="SSRN" Caption="SSRN" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="NAME" Caption="APPLICATION TYPE" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="STATUS_DESC" Caption="STATUS" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                            <dx:GridViewCommandColumn Caption="ACTION" VisibleIndex="5">
                                                <HeaderStyle HorizontalAlign="Center" />
                                                <CustomButtons>
                                                    <dx:GridViewCommandColumnCustomButton ID="DETAILS" Text="DETAILS" Visibility="AllDataRows">
                                                    </dx:GridViewCommandColumnCustomButton>
                                                </CustomButtons>
                                            </dx:GridViewCommandColumn>
                                        </Columns>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        </Styles>
                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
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

                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>

                                    </dx:ASPxGridView>
                                    <asp:SqlDataSource runat="server" ID="sqldtList" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>'></asp:SqlDataSource>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="main1">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxCallbackPanel runat="server" ID="lblPANEL" ClientInstanceName="lblPANEL" OnCallback="lblPANEL_Callback">
                                        <ClientSideEvents EndCallback="lblpanelCallback" />
                                        <PanelCollection>
                                            <dx:PanelContent>

                                                <asp:HiddenField runat="server" ID="hiddenSelectedID" ClientIDMode="Static" />
                                                <asp:HiddenField runat="server" ID="hiddenSelectedSSRN" ClientIDMode="Static" />
                                                <asp:HiddenField runat="server" ID="hiddenSelectedREFNO" ClientIDMode="Static" />
                                                <asp:HiddenField runat="server" ID="hiddenSelectedApplicType" ClientIDMode="Static" />

                                                <asp:HiddenField runat="server" ID="hiddenARPSDOB" ClientIDMode="Static" />

                                                <asp:HiddenField runat="server" ID="hiddenSelectedTravelDate" ClientIDMode="Static" />

                                                <div class="row">
                                                    <a href="#" onclick="onBackClick()" class="flow-text" style="color: #D0D0D0;"><i class="fa fa-arrow-left"></i>&nbsp;BACK |</a>
                                                    <dx:ASPxLabel ID="lblSelectedApplicID" ClientInstanceName="lblSelectedApplicID" runat="server" CssClass="head1"></dx:ASPxLabel>
                                                    <dx:ASPxLabel ID="lblSelectedApplicType" ClientInstanceName="lblSelectedApplicType" runat="server" CssClass="sm12"></dx:ASPxLabel>

                                                    <dx:ASPxLabel ID="lblSelectedSSRN" ClientInstanceName="lblSelectedSSRN" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                                    <dx:ASPxLabel ID="lblSelectedREFNO" ClientInstanceName="lblSelectedREFNO" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                                </div>

                                                <dx:ASPxFormLayout ID="frmARPSData" ClientInstanceName="frmARPSData" Width="100%" runat="server" ColumnCount="4" DataSourceID="dtARPSDetails">
                                                    <SettingsItemCaptions Location="Top" />
                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                                                    <Items>

                                                        <dx:LayoutGroup Caption="ARPS PHOTO" ColumnCount="3" Width="25%" GroupBoxStyle-Caption-Font-Bold="false" GroupBoxStyle-Caption-Font-Size="medium" GroupBoxDecoration="Default">
                                                            <GroupBoxStyle>
                                                                <Caption Font-Bold="True" Font-Size="medium"></Caption>
                                                            </GroupBoxStyle>
                                                            <Items>

                                                                <dx:LayoutItem Caption="" ColumnSpan="3">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxBinaryImage ID="ProfileImage" runat="server" ShowLoadingImage="true" Width="215px" Height="215px" Border-BorderStyle="Groove" Border-BorderWidth="1px" BorderBottom-BorderColor="Gray"></dx:ASPxBinaryImage>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                            </Items>
                                                        </dx:LayoutGroup>

                                                        <dx:LayoutGroup Caption="ARPS Details" ColumnCount="3" Width="72%" GroupBoxStyle-Caption-Font-Bold="false" GroupBoxStyle-Caption-Font-Size="medium" GroupBoxDecoration="Default">
                                                            <GroupBoxStyle>
                                                                <Caption Font-Bold="True" Font-Size="medium"></Caption>
                                                            </GroupBoxStyle>
                                                            <Items>

                                                                <dx:LayoutItem FieldName="Id" Caption="ID" ColumnSpan="3" Visible="false">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsID" ClientInstanceName="txtArpsID" ClientReadOnly="true"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="SSRN" Caption="SSRN" ColumnSpan="3" Visible="false">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsSSRN" ClientInstanceName="txtArpsSSRN" ClientReadOnly="true"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="FirstName" Caption="Firstname" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsFname" ClientInstanceName="txtArpsFname" ClientReadOnly="true" BackColor="#f2fbff"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="LastName" Caption="Lastname" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsLname" ClientInstanceName="txtArpsLname" ClientReadOnly="true" BackColor="#f2fbff"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="MiddleName" Caption="Middlename" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsMname" ClientInstanceName="txtArpsMname" ClientReadOnly="true"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="Suffix" Caption="Suffix" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsSuffix" ClientInstanceName="txtArpsSuffix" ClientReadOnly="true"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="BirthDate" Caption="Birth Date (dd/mm/yyyy)" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <%--<dx:ASPxTextBox runat="server" ID="txtArpsDOB" ClientInstanceName="txtArpsDOB" ClientReadOnly="true" OnDataBound="txtArpsDOB_DataBound"></dx:ASPxTextBox>--%>
                                                                            <dx:ASPxDateEdit runat="server" ID="txtArpsDOB1" ClientInstanceName="txtArpsDOB1" Width="100%" EditFormatString="dd/MM/yyyy" ClientReadOnly="true" OnDataBound="txtArpsDOB1_DataBound"  DropDownButton-ClientVisible="false"></dx:ASPxDateEdit>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="Sex" Caption="Gender" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsGender" ClientInstanceName="txtArpsGender" ClientReadOnly="true"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="Citizenship" Caption="Country of Citizenship" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsCitz" ClientInstanceName="txtArpsCitz" ClientReadOnly="true"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="CivilStatus" Caption="Civil Status" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsCivilStatus" ClientInstanceName="txtArpsCivilStatus" ClientReadOnly="true"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem Caption="" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="PassportNo" Caption="Passport No" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsPassportNo" ClientInstanceName="txtArpsPassportNo" ClientReadOnly="true"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="IssuedAt" Caption="Passport Issued At (Country)" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsPassportIssuedAt" ClientInstanceName="txtArpsPassportIssuedAt" ClientReadOnly="true"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem FieldName="Expiry" Caption="Passport Expiry Date (dd/mm/yyyy)" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtArpsPassportExpiry" ClientInstanceName="txtArpsPassportExpiry" ClientReadOnly="true" OnDataBound="txtArpsPassportExpiry_DataBound"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                            </Items>
                                                        </dx:LayoutGroup>

                                                    </Items>
                                                </dx:ASPxFormLayout>

                                                <asp:SqlDataSource ID="dtARPSDetails" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>'
                                                    SelectCommand='SELECT p."Id", p.SSRN, p."LastName", p."FirstName", p."MiddleName", p."Suffix", p."BirthDate", p."Sex", p."Citizenship", p."CivilStatus", pp."PassportNo", pp."IssuedAt", pp."Expiry" FROM BI_ARP."Profile" p LEFT JOIN BI_ARP."ProfilePassport" pp ON pp."ProfileId" = p."Id" WHERE p.SSRN = :SRCHDATA'>
                                                    <SelectParameters>
                                                        <asp:Parameter Name="SRCHDATA" Type="String"></asp:Parameter>
                                                    </SelectParameters>
                                                </asp:SqlDataSource>

                                                <br />

                                                <dx:ASPxPageControl ID="recordsTab" ClientInstanceName="recordsTab" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true">

                                                    <TabPages>

                                                        <dx:TabPage Text="DEROGATORY">
                                                            <ContentCollection>
                                                                <dx:ContentControl>

                                                                    <div class="row">
                                                                        <dx:ASPxGridView ID="gridDero" ClientInstanceName="gridDero" runat="server" AutoGenerateColumns="false" Width="100%" OnPageIndexChanged="gridDero_PageIndexChanged" OnHtmlDataCellPrepared="gridDero_HtmlDataCellPrepared">
                                                                            <%--<ClientSideEvents CustomButtonClick="onViewCLick" />--%>
                                                                            <SettingsLoadingPanel ImagePosition="Top" />
                                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                            <Settings ColumnMinWidth="90" />
                                                                            <Settings HorizontalScrollBarMode="Auto" VerticalScrollBarMode="Auto" VerticalScrollableHeight="250" />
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

                                                                            <SettingsPopup>
                                                                                <HeaderFilter Height="350" Width="250" />
                                                                            </SettingsPopup>

                                                                            <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />

                                                                            <Columns>
                                                                                <dx:GridViewDataTextColumn FieldName="SCORE" Caption="Score" VisibleIndex="1" Visible="false"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="CTRL_NO" Caption="Ctrl No" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="DERO_TYPE" Caption="Dero Type" VisibleIndex="1"></dx:GridViewDataTextColumn>

                                                                                <dx:GridViewDataTextColumn FieldName="SURNAME" Caption="Surname" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="FIRSTNAME" Caption="First Name" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="MIDDLENAME" Caption="Middle Name" VisibleIndex="4"></dx:GridViewDataTextColumn>

                                                                                <dx:GridViewDataDateColumn FieldName="BIRTHDATE" Caption="DOB" VisibleIndex="5"></dx:GridViewDataDateColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="SEX" Caption="Sex" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="CITIZENSHIP" Caption="Citz" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="PASSPORT_NO" Caption="Passport No" VisibleIndex="8"></dx:GridViewDataTextColumn>

                                                                                <dx:GridViewDataDateColumn FieldName="DOC_DATE" Caption="Doc Date" VisibleIndex="9"></dx:GridViewDataDateColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="CASE_NO" Caption="Case Number" VisibleIndex="10"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="CASE_DESC" Caption="Case Desc" VisibleIndex="11"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="CASE_AUTH" Caption="Case Auth" VisibleIndex="12"></dx:GridViewDataTextColumn>

                                                                                <dx:GridViewDataTextColumn FieldName="ORD_REF_NO" Caption="Order Reference No" VisibleIndex="13"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataDateColumn FieldName="ORD_DATE" Caption="Order Date" VisibleIndex="14"></dx:GridViewDataDateColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="ORD_BY" Caption="Order By" VisibleIndex="15"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="DERO_STATUS" Caption="Dero Status" VisibleIndex="16" Visible="false"></dx:GridViewDataTextColumn>
                                                                            </Columns>
                                                                            <Styles>
                                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                            </Styles>
                                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                            </SettingsPager>
                                                                        </dx:ASPxGridView>
                                                                    </div>


                                                                </dx:ContentControl>
                                                            </ContentCollection>
                                                        </dx:TabPage>

                                                        <dx:TabPage Text="TRAVEL HISTORY">
                                                            <ContentCollection>
                                                                <dx:ContentControl>

                                                                    <div class="row">
                                                                        <dx:ASPxGridView ID="TravelGrid" ClientInstanceName="TravelGrid" runat="server" AutoGenerateColumns="false" Width="100%" OnPageIndexChanged="TravelGrid_PageIndexChanged">
                                                                            <ClientSideEvents CustomButtonClick="onViewCLick" />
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

                                                                            <SettingsPopup>
                                                                                <HeaderFilter Height="350" Width="250" />
                                                                            </SettingsPopup>

                                                                            <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />

                                                                            <Columns>
                                                                                <dx:GridViewDataDateColumn FieldName="TRAVEL_ID" CellStyle-Font-Bold="true" Caption="Travel ID" VisibleIndex="1" Visible="false"></dx:GridViewDataDateColumn>
                                                                                <dx:GridViewDataDateColumn FieldName="TRAVEL_TYPE" CellStyle-Font-Bold="true" Caption="Travel Type" VisibleIndex="1"></dx:GridViewDataDateColumn>
                                                                                <dx:GridViewDataDateColumn FieldName="TRAVEL_DATE" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" SortOrder="Descending" Caption="Travel Date" VisibleIndex="6">
                                                                                </dx:GridViewDataDateColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="TRAVEL_PORT" Caption="Port" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="FLIGHT_NO" Caption="Flight No" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="ORIGIN" Caption="Origin" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="DESTINATION" Caption="Destination" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="TRAVEL_DOC_NUM" Caption="Travel Doc" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewCommandColumn Caption="SELECT LATEST TRAVEL RECORD" VisibleIndex="8">
                                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                                    <CustomButtons>
                                                                                        <dx:GridViewCommandColumnCustomButton ID="SELECT" Text="SELECT" Visibility="AllDataRows">
                                                                                        </dx:GridViewCommandColumnCustomButton>
                                                                                    </CustomButtons>
                                                                                </dx:GridViewCommandColumn>
                                                                            </Columns>
                                                                            <Styles>
                                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                            </Styles>
                                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                            </SettingsPager>
                                                                        </dx:ASPxGridView>
                                                                    </div>

                                                                </dx:ContentControl>
                                                            </ContentCollection>
                                                        </dx:TabPage>

                                                        <dx:TabPage Text="PROFILE VERIFICATION REMARKS">
                                                            <ContentCollection>
                                                                <dx:ContentControl>

                                                                    <div class="row">

                                                                        <asp:Label ID="Label12" runat="server" Text="REMARKS" CssClass="lab2"></asp:Label>
                                                                        <dx:ASPxMemo runat="server" ID="tbpProfVerRemarks" ClientInstanceName="tbpProfVerRemarks" Rows="6" MaxLength="1000" ToolTip="REMARKS" ClientReadOnly="true"></dx:ASPxMemo>

                                                                    </div>

                                                                </dx:ContentControl>
                                                            </ContentCollection>
                                                        </dx:TabPage>

                                                        <dx:TabPage Text="PAYMENT(S) HISTORY">
                                                            <ContentCollection>
                                                                <dx:ContentControl>

                                                                    <div class="row">

                                                                        <dx:ASPxGridView ID="prevORGrid" ClientInstanceName="prevORGrid" runat="server" AutoGenerateColumns="false" Width="100%" OnPageIndexChanged="prevORGrid_PageIndexChanged">
                                                                            <ClientSideEvents CustomButtonClick="onViewCLick" />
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

                                                                            <SettingsPopup>
                                                                                <HeaderFilter Height="350" Width="250" />
                                                                            </SettingsPopup>

                                                                            <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />

                                                                            <Columns>
                                                                                <dx:GridViewDataDateColumn FieldName="APPLIC_ID" CellStyle-Font-Bold="false" Caption="Applic ID" VisibleIndex="1" Visible="false"></dx:GridViewDataDateColumn>
                                                                                <dx:GridViewDataDateColumn FieldName="TRANS_DESC" CellStyle-Font-Bold="false" Caption="Payment Type" VisibleIndex="1" Visible="true"></dx:GridViewDataDateColumn>
                                                                                <dx:GridViewDataDateColumn FieldName="MORNO" CellStyle-Font-Bold="false" Caption="OR Number" VisibleIndex="2"></dx:GridViewDataDateColumn>
                                                                                <dx:GridViewDataDateColumn FieldName="MORDATE" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" SortOrder="Descending" Caption="OR Date" VisibleIndex="3">
                                                                                </dx:GridViewDataDateColumn>
                                                                            </Columns>
                                                                            <Styles>
                                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                            </Styles>
                                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                            </SettingsPager>
                                                                        </dx:ASPxGridView>


                                                                        <asp:SqlDataSource ID="dtPrevPayment" runat="server" ConnectionString='<%$ ConnectionStrings:BI_OLDVIMS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_OLDVIMS_OracleDataAccessClient.ProviderName %>'
                                                                            SelectCommand="SELECT am.APPLIC_ID, pt.TRANS_DESC, o.MORNO, o.MORDATE FROM APPLIC_MSTR am, PROFILE_MSTR pm, ORMISC o, PAYMENT_TYPE pt WHERE am.PROFILE_ID = pm.PROFILE_ID AND am.APPLIC_ID = o.APPLIC_ID AND o.MORSTAT='RELEASED' AND o.TRANS_ID = pt.TRANS_ID AND pt.TRANS_ID IN ('0355','0356','0327','0328','0333','0334','0335','0336','0337','0338','0339','0341','0365','0366','0376','0381','0382','0310','0311','0801') AND pm.LASTNAME = :LASTNAME AND pm.FIRSTNAME = :FIRSTNAME AND to_char(pm.BDATE, 'dd/mm/yyyy') = :BDATE">
                                                                            <SelectParameters>
                                                                                <asp:Parameter Name="LASTNAME" Type="String"></asp:Parameter>
                                                                                <asp:Parameter Name="FIRSTNAME" Type="String"></asp:Parameter>
                                                                                <asp:Parameter Name="BDATE" Type="String"></asp:Parameter>
                                                                            </SelectParameters>
                                                                        </asp:SqlDataSource>
                                                                        
                                                                    </div>

                                                                </dx:ContentControl>
                                                            </ContentCollection>
                                                        </dx:TabPage>

                                                    </TabPages>

                                                </dx:ASPxPageControl>


                                                <br />

                                                <dx:ASPxCallbackPanel runat="server" ID="cbpActions" ClientInstanceName="cbpActions" OnCallback="cbpActions_Callback">
                                                    <ClientSideEvents EndCallback="actionsEndCallback" />
                                                    <PanelCollection>
                                                        <dx:PanelContent>

                                                            <asp:HiddenField ID="successcallback" ClientIDMode="Static" runat="server" />
                                                            
                                                            <dx:ASPxPageControl ID="actionsTab" ClientInstanceName="actionsTab" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true">
                                                                <TabPages>

                                                                    <dx:TabPage Text="LEGAL GUARDIAN">
                                                                        <ContentCollection>
                                                                            <dx:ContentControl>

                                                                                <div class="col s12">
                                                                                    <div class="row">

                                                                                        <asp:Label ID="Label4" runat="server" Text="SELECT LEGAL GUARDIAN" CssClass="head2"></asp:Label>

                                                                                        <div class="row" style="padding-left:10px;">

                                                                                            <asp:Label ID="Label14" runat="server" Text="INPUT LEGAL GUARDIAN DETAILS" CssClass="lab2"></asp:Label>
                                                                                            <dx:ASPxButtonEdit runat="server" ID="txtSearchBoxPetitioner" ClientInstanceName="txtSearchBoxPetitioner" NullTextDisplayMode="UnfocusedAndFocused" NullText="NAME or SSRN" Width="30%" AutoPostBack="false">
                                                                                                <ValidationSettings ErrorDisplayMode="Text" Display="Dynamic">
                                                                                                    <RequiredField IsRequired="false" ErrorText="Required." />
                                                                                                </ValidationSettings>
                                                                                                <Buttons>
                                                                                                    <dx:EditButton Text="&#xf002;" />
                                                                                                </Buttons>
                                                                                                <ButtonStyle BackColor="#35B86B" Font-Size="X-Large" ForeColor="White"></ButtonStyle>
                                                                                                <ClientSideEvents ButtonClick="function(s, e) { searchPetitoner(); }" />
                                                                                                <ClientSideEvents KeyPress="function(s,e){ if (event.keyCode === 13) { searchPetitoner(); } }" />
                                                                                            </dx:ASPxButtonEdit>

                                                                                        </div>

                                                                                        <dx:ASPxGridView ID="PetitionerGrid" ClientInstanceName="PetitionerGrid" runat="server" AutoGenerateColumns="false" Width="100%" OnPageIndexChanged="PetitionerGrid_PageIndexChanged">
                                                                                            <ClientSideEvents CustomButtonClick="onSelectedPetitioner" />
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

                                                                                            <SettingsPopup>
                                                                                                <HeaderFilter Height="350" Width="250" />
                                                                                            </SettingsPopup>

                                                                                            <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />

                                                                                            <Columns>
                                                                                                <dx:GridViewDataTextColumn FieldName="Id" Caption="Id" VisibleIndex="1" Visible="false"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="SSRN" Caption="SSRN" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="FullName" Caption="FullName" VisibleIndex="3" Visible="false"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="LastName" Caption="Last Name" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="FirstName" Caption="First Name" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="MiddleName" Caption="Middle Name" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="Suffix" Caption="Suffix" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataDateColumn FieldName="BirthDate" Caption="DOB" VisibleIndex="8"></dx:GridViewDataDateColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="Sex" Caption="Gender" VisibleIndex="9"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="Citizenship" Caption="Citizenship" VisibleIndex="10"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="CivilStatus" Caption="Civil Status" VisibleIndex="11"></dx:GridViewDataTextColumn>
                                                                                                <%--<dx:GridViewDataTextColumn FieldName="VisaStatus" Caption="Visa Status" VisibleIndex="12" Visible="false"></dx:GridViewDataTextColumn>--%>
                                                                                                <dx:GridViewDataBinaryImageColumn FieldName="Face" VisibleIndex="12">
                                                                                                    <PropertiesBinaryImage ImageHeight="60" ImageWidth="60" EnableServerResize="true"></PropertiesBinaryImage>
                                                                                                </dx:GridViewDataBinaryImageColumn>
                                                                                                <dx:GridViewCommandColumn Caption="SELECT PETITIONER" VisibleIndex="13">
                                                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                                                    <CustomButtons>
                                                                                                        <dx:GridViewCommandColumnCustomButton ID="SelectPeitioner" Text="SELECT" Visibility="AllDataRows">
                                                                                                        </dx:GridViewCommandColumnCustomButton>
                                                                                                    </CustomButtons>
                                                                                                </dx:GridViewCommandColumn>
                                                                                            </Columns>
                                                                                            <Styles>
                                                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                            </Styles>
                                                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                            </SettingsPager>
                                                                                        </dx:ASPxGridView>

                                                                                        <asp:SqlDataSource ID="dtARPSLists" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>'
                                                                                            SelectCommand='SELECT p."Id", p.SSRN, p."LastName", p."FirstName", p."MiddleName", p."Suffix", p."BirthDate", p."Sex", p."Citizenship", p."CivilStatus", pp."PassportNo", pp."IssuedAt", pp."Expiry", pfr."Face" FROM BI_ARP."Profile" p LEFT JOIN BI_ARP."ProfileFaceRecog" pfr ON pfr."ProfileId" = p."Id" LEFT JOIN BI_ARP."ProfilePassport" pp ON pp."ProfileId" = p."Id" WHERE CATSEARCH(p.CQ_SEARCH, :SRCHDATA, NULL) > 0'>
                                                                                            <SelectParameters>
                                                                                                <asp:Parameter Name="SRCHDATA" Type="String"></asp:Parameter>
                                                                                            </SelectParameters>
                                                                                        </asp:SqlDataSource>

                                                                                        <asp:HiddenField ID="hiddenSelectedPetitionerId" ClientIDMode="Static" runat="server" />

                                                                                        <div class="col s6">

                                                                                            <div class="row" style="padding-left:10px; margin:15px 0px;">
                                                                                                <%--<dx:ASPxLabel ID="lblSelPetitionerDetails" ClientInstanceName="lblSelPetitionerDetails" runat="server" Text="" CssClass="lab3"></dx:ASPxLabel>--%>
                                                                                                <asp:Label ID="Label15" runat="server" Text="SELECTED LEGAL GUARDIAN" CssClass="lab2"></asp:Label>
                                                                                                <dx:ASPxTextBox runat="server" ID="tbSelectedPet" ClientInstanceName="tbSelectedPet" NullText="SELECTED LEGAL GUARDIAN" NullTextDisplayMode="UnfocusedAndFocused" ToolTip="SELECTED LEGAL GUARDIAN" Width="100%" Font-Size="Large" MaxLength="250" ClientReadOnly="true">
                                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                                        <RequiredField IsRequired="true" ErrorText="&#xf06a;" />
                                                                                                    </ValidationSettings>
                                                                                                </dx:ASPxTextBox>

                                                                                                <br />

                                                                                                <asp:Label ID="Label16" runat="server" Text="RELATION" CssClass="lab2"></asp:Label>
                                                                                                <dx:ASPxTextBox runat="server" ID="txtLegalGuardianRelation" ClientInstanceName="txtLegalGuardianRelation" NullText="ENTER RELATION" NullTextDisplayMode="UnfocusedAndFocused" ToolTip="ENTER RELATION" Width="100%" Font-Size="Medium" MaxLength="100">
                                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                                                                                        <RequiredField IsRequired="true" ErrorText="&#xf06a;" />
                                                                                                    </ValidationSettings>
                                                                                                </dx:ASPxTextBox>
                                                                                            </div>
                                                                                        

                                                                                            <dx:ASPxButton runat="server" ID="btnSavePetitioner" ClientInstanceName="btnSavePetitioner" AutoPostBack="false" CssClass="btn pull-right blue" Text="SAVE AS PARENT/PETITIONER" Style="margin-top: 10px;" ClientVisible="false" ClientEnabled="false">
                                                                                                <ClientSideEvents Click="savePetitioner" />
                                                                                            </dx:ASPxButton>
                                                                                        </div>

                                                                                        

                                                                                    </div>
                                                                                </div>

                                                                            </dx:ContentControl>
                                                                        </ContentCollection>
                                                                    </dx:TabPage>

                                                                    <dx:TabPage Text="DERO ACTION TAKEN">
                                                                        <ContentCollection>
                                                                            <dx:ContentControl>

                                                                                <div class="col s6">
                                                                                    <div class="row">

                                                                                        <asp:Label ID="Label1" runat="server" Text="DERO ACTION TAKEN" CssClass="head2"></asp:Label>

                                                                                        <asp:Label ID="Label2" runat="server" Text="ACTION" CssClass="lab2"></asp:Label>
                                                                                        <dx:ASPxComboBox Width="100%" runat="server" ID="cmbDeroAction" ClientInstanceName="cmbDeroAction">
                                                                                            <ValidationSettings ErrorDisplayMode="None">
                                                                                                <RequiredField IsRequired="true" />
                                                                                            </ValidationSettings>
                                                                                            <Items>
                                                                                                <dx:ListEditItem Text="ALLOWED" Value="ALLOWED" />
                                                                                                <dx:ListEditItem Text="NOT THE SAME PERSON (NTSP)" Value="NTSP" />
                                                                                                <dx:ListEditItem Text="PENDING - DEROGATORY CLEARANCE REQUIRED" Value="PENDING - DEROGATORY CLEARANCE REQUIRED" />
                                                                                                <dx:ListEditItem Text="ALLOWED WITH DEROGATORY CLEARANCE CERTIFICATE" Value="ALLOWED WITH DEROGATORY CLEARANCE CERTIFICATE" />
                                                                                            </Items>
                                                                                        </dx:ASPxComboBox>

                                                                                        <asp:Label ID="Label3" runat="server" Text="REMARKS" CssClass="lab2"></asp:Label>
                                                                                        <dx:ASPxMemo runat="server" ID="tbDeroRemakrs" ClientInstanceName="tbDeroRemakrs" Rows="6" MaxLength="1000" ToolTip="REMARKS">
                                                                                            <ValidationSettings ErrorDisplayMode="None">
                                                                                                <RequiredField IsRequired="false" />
                                                                                            </ValidationSettings>
                                                                                        </dx:ASPxMemo>

                                                                                        <dx:ASPxButton runat="server" ID="btnSaveDeroAction" ClientInstanceName="btnSaveDeroAction" AutoPostBack="false" CssClass="btn pull-right blue" Visible="true" Text="SUBMIT / NEXT" Style="margin-top: 10px;">
                                                                                            <ClientSideEvents Click="saveDeroAction" />
                                                                                        </dx:ASPxButton>

                                                                                        
                                                                                    </div>
                                                                                </div>

                                                                            </dx:ContentControl>
                                                                        </ContentCollection>
                                                                    </dx:TabPage>

                                                                    <dx:TabPage Text="ECC DETAILS">
                                                                        <ContentCollection>
                                                                            <dx:ContentControl>

                                                                                <div class="col s8">
                                                                                    <div class="col s12">

                                                                                        <asp:Label ID="Label5" runat="server" Text="FILL-UP ECC DETAILS" CssClass="head2"></asp:Label>

                                                                                        <div class="col s4">
                                                                                            <div class="row">
                                                                                                <asp:Label ID="Label7" runat="server" Text="ECC VALIDITY" CssClass="lab2"></asp:Label>
                                                                                                <dx:ASPxDateEdit ID="txtECCValidity" ClientInstanceName="txtECCValidity" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" Width="100%" EditFormat="Custom">
                                                                                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                    <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                    <ValidationSettings ErrorDisplayMode="None">
                                                                                                        <RequiredField IsRequired="true" />
                                                                                                    </ValidationSettings>
                                                                                                </dx:ASPxDateEdit>

                                                                                                <asp:Label ID="Label8" runat="server" Text="I-CARD NUMBER" CssClass="lab2"></asp:Label>
                                                                                                <dx:ASPxTextBox runat="server" ID="txtICardNo" ClientInstanceName="txtICardNo" Text="" Width="100%">
                                                                                                    <ValidationSettings ErrorDisplayMode="None">
                                                                                                        <RequiredField IsRequired="false" />
                                                                                                    </ValidationSettings>
                                                                                                </dx:ASPxTextBox>
                                                                                            </div>
                                                                                        </div>

                                                                                        <div class="col s4">

                                                                                            <asp:Label ID="Label11" runat="server" Text="EXPIRY OF AUTHORIZED STAY" CssClass="lab2"></asp:Label>
                                                                                            <dx:ASPxDateEdit ID="txtECCExpiry" ClientInstanceName="txtECCExpiry" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" Width="100%" EditFormat="Custom">
                                                                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                <ValidationSettings ErrorDisplayMode="None">
                                                                                                    <RequiredField IsRequired="true" />
                                                                                                </ValidationSettings>
                                                                                            </dx:ASPxDateEdit>

                                                                                            <asp:Label ID="Label10" runat="server" Text="CRTV/CRPE/CRTS/CRTT/ICR" CssClass="lab2"></asp:Label>
                                                                                            <dx:ASPxTextBox runat="server" ID="txtICRNo" ClientInstanceName="txtICRNo" Text="" Width="100%">
                                                                                                <ValidationSettings ErrorDisplayMode="None">
                                                                                                    <RequiredField IsRequired="false" />
                                                                                                </ValidationSettings>
                                                                                            </dx:ASPxTextBox>
                                                                                        </div>

                                                                                        <div class="col s4">
                                                                                            <div class="row">
                                                                                                <asp:Label ID="Label9" runat="server" Text="LATEST TRAVEL" CssClass="lab2"></asp:Label>
                                                                                                <dx:ASPxDateEdit ID="txtLatestTravelDate" ClientInstanceName="txtLatestTravelDate" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" Width="100%" EditFormat="Custom" ClientReadOnly="true" DropDownButton-ClientVisible="false">
                                                                                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                    <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                    <ValidationSettings ErrorDisplayMode="None">
                                                                                                        <RequiredField IsRequired="false" />
                                                                                                    </ValidationSettings>
                                                                                                </dx:ASPxDateEdit>
                                                                                                <%--<dx:ASPxTextBox runat="server" ID="txtLatestTravelDate" ClientInstanceName="txtLatestTravelDate" Text="" Width="100%">
                                                                                                    <ValidationSettings ErrorDisplayMode="None">
                                                                                                        <RequiredField IsRequired="true" />
                                                                                                    </ValidationSettings>
                                                                                                </dx:ASPxTextBox>--%>

                                                                                                <%--<asp:Label ID="Label12" runat="server" Text="CRTV/CRPE NUMBER" CssClass="lab2"></asp:Label>
                                                                                                <dx:ASPxTextBox runat="server" ID="txtCRTVNumber" ClientInstanceName="txtCRTVNumber" Text="" Width="100%">
                                                                                                    <ValidationSettings ErrorDisplayMode="None">
                                                                                                        <RequiredField IsRequired="true" />
                                                                                                    </ValidationSettings>
                                                                                                </dx:ASPxTextBox>--%>
                                                                                            </div>
                                                                                        </div>
                                                                                    </div>

                                                                                    <div class="col s12">

                                                                                        <asp:Label ID="Label13" runat="server" Text="REMARKS" CssClass="lab2"></asp:Label>
                                                                                        <dx:ASPxMemo runat="server" ID="txtECCDetailsRemarks" ClientInstanceName="txtECCDetailsRemarks" Rows="6" MaxLength="1000" ToolTip="REMARKS">
                                                                                            <ValidationSettings ErrorDisplayMode="None">
                                                                                                <RequiredField IsRequired="false" />
                                                                                            </ValidationSettings>
                                                                                        </dx:ASPxMemo>

                                                                                        <dx:ASPxButton runat="server" ID="btnSaveECCdetails" ClientInstanceName="btnSaveECCdetails" AutoPostBack="false" CssClass="btn pull-right blue" Visible="true" Text="SUBMIT / NEXT" Style="margin-top: 10px;">
                                                                                            <ClientSideEvents Click="saveECCDetails" />
                                                                                        </dx:ASPxButton>

                                                                                    </div>

                                                                                </div>

                                                                            </dx:ContentControl>
                                                                        </ContentCollection>
                                                                    </dx:TabPage>

                                                                    <dx:TabPage Text="ORDER OF PAYMENT SLIP (OPS)">
                                                                        <ContentCollection>
                                                                            <dx:ContentControl>

                                                                                <div class="col s8">
                                                                                    <div class="row">

                                                                                        <asp:Label ID="Label6" runat="server" Text="ORDER OF PAYMENT SLIP (OPS)" CssClass="head2"></asp:Label>

                                                                                        <dx:ASPxGridView ID="opsGrid" ClientInstanceName="opsGrid" runat="server" KeyFieldName="ID" AutoGenerateColumns="false" Width="100%" OnBeforePerformDataSelect="opsGrid_BeforePerformDataSelect" OnRowDeleting="opsGrid_RowDeleting" OnRowInserting="opsGrid_RowInserting" OnStartRowEditing="opsGrid_StartRowEditing" OnRowUpdating="opsGrid_RowUpdating" OnCellEditorInitialize="opsGrid_CellEditorInitialize" OnSelectionChanged="opsGrid_SelectionChanged">
                                                                                            <%--<ClientSideEvents CustomButtonClick="onViewCLick" />--%>
                                                                                            <ClientSideEvents SelectionChanged="opsSelChanged" EndCallback="opsSelChanged" />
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
                                                                                                <DeleteButton Text="&#xf00d;" Image-ToolTip="Remove from list">
                                                                                                    <Styles>
                                                                                                        <Style CssClass="red-text" Font-Size="Large"></Style>
                                                                                                    </Styles>
                                                                                                </DeleteButton>
                                                                                                <EditButton Text="&#xf044;" Image-ToolTip="Edit Quantity">
                                                                                                    <Styles>
                                                                                                        <Style CssClass="blue-text" Font-Size="Large"></Style>
                                                                                                    </Styles>
                                                                                                </EditButton>
                                                                                                
                                                                                            </SettingsCommandButton>

                                                                                            <SettingsPopup>
                                                                                                <HeaderFilter Height="350" Width="250" />
                                                                                            </SettingsPopup>

                                                                                            <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                                                                                            <Settings ShowFooter="true" />
                                                                                            <%--<TotalSummary>
                                                                                                <dx:ASPxSummaryItem FieldName="TOTAL" ShowInColumn="TOTAL" SummaryType="Sum" DisplayFormat="TOTAL = #,###" />
                                                                                            </TotalSummary>--%>
                                                                                            <%--<Toolbars>
                                                                                                <dx:GridViewToolbar Visible="true">
                                                                                                    <Items>
                                                                                                        <dx:GridViewToolbarItem Command="New" Text="Retrieve Deleted Item" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                                                    </Items>
                                                                                                </dx:GridViewToolbar>
                                                                                            </Toolbars>--%>
                                                                                            <SettingsEditing Mode="EditForm" EditFormColumnCount="4"></SettingsEditing>
                                                                                            <Columns>
                                                                                                <dx:GridViewCommandColumn SelectAllCheckboxMode="None" ShowSelectCheckbox="true" VisibleIndex="0" Caption="SELECT"></dx:GridViewCommandColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" VisibleIndex="1" Visible="false" EditFormSettings-Visible="False"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="NAME" Caption="DESCRIPTION" VisibleIndex="2"  EditFormSettings-Visible="True" EditFormSettings-CaptionLocation="Top"></dx:GridViewDataTextColumn>
                                                                                                <%--<dx:GridViewDataComboBoxColumn FieldName="NAME"  Caption="DESCRIPTION" VisibleIndex="2" EditFormSettings-CaptionLocation="Top">
                                                                                                <PropertiesComboBox DataSourceID="sqldtDeletedOPS" TextField="NAME" ValueField="ID" Width="100%">
                                                                                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                                    </ValidationSettings>
                                                                                                </PropertiesComboBox>
                                                                                                </dx:GridViewDataComboBoxColumn>--%>
                                                                                                <dx:GridViewDataTextColumn FieldName="PRICE" Caption="ITEM FEE" VisibleIndex="3" Visible="true" EditFormSettings-Visible="False"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="QTY" VisibleIndex="4" Caption="QTY" EditFormSettings-Visible="True" EditFormSettings-CaptionLocation="Top">
                                                                                                    <%--<DataItemTemplate>
                                                                                                        <dx:ASPxSpinEdit ID="TEST1" runat="server" Value='<%# Bind("QTY") %>'></dx:ASPxSpinEdit>
                                                                                                    </DataItemTemplate>--%>
                                                                                                    <PropertiesTextEdit>
                                                                                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip">
                                                                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                                    </ValidationSettings>
                                                                                                    </PropertiesTextEdit>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <%--<dx:GridViewDataTextColumn FieldName="QTY" Caption="QTY" VisibleIndex="3" EditFormSettings-Visible="True" EditFormSettings-CaptionLocation="Top"></dx:GridViewDataTextColumn>--%>
                                                                                                
                                                                                                <dx:GridViewDataTextColumn FieldName="TOTAL" Caption="TOTAL" VisibleIndex="5" EditFormSettings-Visible="False"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewCommandColumn Caption="ACTION" ShowUpdateButton="false" ShowEditButton="true" ShowDeleteButton="false" VisibleIndex="10"></dx:GridViewCommandColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="DISP" Caption="DISP" VisibleIndex="1" Visible="false" EditFormSettings-Visible="False"></dx:GridViewDataTextColumn>
                                                                                            </Columns>
                                                                                            <Styles>
                                                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                            </Styles>
                                                                                            <SettingsPager Position="Bottom" AlwaysShowPager="false" Mode="ShowAllRecords" PageSize="20">
                                                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                            </SettingsPager>
                                                                                        </dx:ASPxGridView>

                                                                                        <%--<asp:SqlDataSource ID="sqldtDeletedOPS" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' 
                                                                                            SelectCommand="SELECT ap.ID, i.NAME, ap.STATUS FROM APP_FEES ap LEFT JOIN ITM_FEES i ON i.ID = ap.ITMFEE_ID WHERE ap.APP_ID = :APP_ID AND  ap.STATUS = 'DELETED'">
                                                                                            <SelectParameters>
                                                                                                <asp:SessionParameter SessionField="APP_ID" Name="APP_ID" />
                                                                                            </SelectParameters>
                                                                                        </asp:SqlDataSource>--%>
    

                                                                                        <dx:ASPxButton runat="server" ID="btnPrint" ClientInstanceName="btnPrint" AutoPostBack="false" CssClass="btn pull-right green" Visible="true" Text="PRINT OPS" Style="margin: 10px 5px;" ClientVisible="false">
                                                                                            <ClientSideEvents Click="printOPSDetails" />
                                                                                        </dx:ASPxButton>

                                                                                    </div>
                                                                                </div>

                                                                                <div class="col s4">

                                                                                    <dx:ASPxPanel ID="pnlSelOPSItems" ClientInstanceName="pnlSelOPSItems" runat="server">
                                                                                        <PanelCollection>
                                                                                            <dx:PanelContent>

                                                                                                <div class="row" >
                                                                                       
                                                                                                    <asp:Label ID="Label17" runat="server" Text="Selected Item(s)" CssClass="lab2" style="margin-top:22px;"></asp:Label>
                                                                                                    <dx:ASPxListBox ID="selOPSSelectedItems" ClientInstanceName="selOPSSelectedItems" runat="server" Width="100%" style="height:auto; min-height:500px; margin:2px;" OnCallback="selOPSSelectedItems_Callback">
                                                                                                        <ClientSideEvents EndCallback="endselitems"/>
                                                                                                    </dx:ASPxListBox>
                                                                                        
                                                                                                    <dx:ASPxLabel ClientInstanceName="selOPSCount1" runat="server" Text="Selected Count: " CssClass="lab2" style="margin:10px;"></dx:ASPxLabel>
                                                                                       

                                                                                                    <dx:ASPxButton runat="server" ID="btnSubmitOPS" ClientInstanceName="btnSubmitOPS" AutoPostBack="false" CssClass="btn pull-right blue" Visible="true" Text="SUBMIT OPS" Style="margin-top: 10px;">
                                                                                                        <ClientSideEvents Click="saveOPSDetails" />
                                                                                                    </dx:ASPxButton>

                                                                                        
                                                                                                </div>

                                                                                            </dx:PanelContent>
                                                                                        </PanelCollection>
                                                                                    </dx:ASPxPanel>


                                                                                </div>

                                                                                            
                                                                              

                                                                            </dx:ContentControl>
                                                                        </ContentCollection>
                                                                    </dx:TabPage>

                                                                </TabPages>
                                                            </dx:ASPxPageControl>

                                                            <div class="col s8" style="padding-left:50px;">
                                                                <dx:ASPxLabel ID="lblMsg" CssClass="lbMsg" runat="server" Text=""></dx:ASPxLabel>

                                                                <div class="row" style="margin-top:10px;">

                                                                    <dx:ASPxButton runat="server" ID="btnNextApplication" ClientInstanceName="btnNextApplication" AutoPostBack="false" CssClass="btn pull-left red" Visible="true" Text="CLEAR" Style="margin: 20px 10px;" ClientVisible="false">
                                                                        <ClientSideEvents Click="onBackClick" />
                                                                    </dx:ASPxButton>

                                                                    <dx:ASPxButton runat="server" ID="btnNtspPrint" ClientInstanceName="btnNtspPrint" AutoPostBack="false" CssClass="btn pull-left red" Visible="true" Text="PRINT NTSP" Style="margin: 20px 10px;" ClientVisible="false">
                                                                        <%--<ClientSideEvents Click="onClearClick" />--%>
                                                                    </dx:ASPxButton>
                                                                </div>
                                                                
                                                            </div>


                                                            <asp:SqlDataSource ID="dtAssessedItems" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>'
                                                                SelectCommand="SELECT af.ID, if.NAME, af.QTY, af.ITEM_FEE AS PRICE, (af.ITEM_FEE*af.QTY) AS TOTAL FROM APP_FEES af LEFT JOIN ITM_FEES if ON if.ID = af.ITMFEE_ID WHERE af.APP_ID = :APP_ID AND af.STATUS IS NULL ORDER BY if.NAME">
                                                                <SelectParameters>
                                                                    <asp:Parameter Name="APP_ID" Type="String"></asp:Parameter>
                                                                </SelectParameters>
                                                            </asp:SqlDataSource>


                                                        </dx:PanelContent>
                                                    </PanelCollection>
                                                </dx:ASPxCallbackPanel>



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

</asp:Content>
