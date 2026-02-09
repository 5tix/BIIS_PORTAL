<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="application-payment.aspx.cs" Inherits="BIIS_PORTAL.bi_bsi.Admin.application_payment" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

    <!--Import Google Icon Font-->
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet" />
    <!--Let browser know website is optimized for mobile-->
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons" />
    <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Roboto|Varela+Round" />
    <link rel="stylesheet" href="../Content/Css/application-evaluation.css" />
    <script type="text/javascript">
        let Print = "OR";
        let ApplicationID = null;
        let ApplicationAction = null;
        function onDetailsClick(s, e) {
            if (e.buttonID == 'DETAILS') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REFERENCE_NO;SERVICE_ID', OnDetailsValues);
            }
        }
        function OnDetailsValues(values) {
            ApplicationID = values[0];
            ApplicationReferenceNo = values[1];
            ServiceID = values[2];
            DocumentPrint.Show();
        }
        function onBackClick() {
            MainGrid.Refresh();
            var indexTab = (ApprovalPageControl.GetActiveTab()).index;
            ApprovalPageControl.SetActiveTab(ApprovalPageControl.GetTab(indexTab - 1));
        }
        function DocumentViewInit() {
            exportName.ClearItems();
            var indexTab = (PaymentPageControl.GetActiveTab()).index;
            if (indexTab > 0)
                PaymentPageControl.SetActiveTab(PaymentPageControl.GetTab(indexTab - 1));
            DocumentPrintCallbackPanel.PerformCallback(ApplicationID);
        }
        function DocumentPrinEndCallBack() {
            LoadingPanel.Hide();

        }
        function DocumentInformationEndCallBack() {
            LoadingPanel.Hide();
            txtsetOPS.SetEnabled(true);
            txtsetPayment.SetEnabled(true);
        }
        function opsUpdateCallback() {
            ApplicationAction = "UpdateOpsNumber";
            MessageControl.Show();
        }
        function onPaymentUpdateClick() {
            var orCount = gridReceipt.GetVisibleRowsOnPage();
            var opsCount = SchedOPSGrid.GetVisibleRowsOnPage();
            if (opsCount == "0") {
                popupMessageClient.GetItemByName('Warning').SetVisible(true);
                txtPayment.SetText("OPS number does not Exist");
                txtinstruction.SetText("Order of payslip number does not Exist.");
                PickSlot.Show();
                return;
            }
            if (orCount == "0") {
                popupMessageClient.GetItemByName('Warning').SetVisible(true);
                txtPayment.SetText("Unpaid application");
                txtinstruction.SetText("Application not paid yet.");

                PickSlot.Show();
                return;
            }
            ApplicationAction = "UpdatePayment";
            MessageControl.Show();
        }
        function onNextPaymentInformation() {
            if (exportName.GetValue() != null) {
                var indexTab = (PaymentPageControl.GetActiveTab()).index;
                PaymentPageControl.SetActiveTab(PaymentPageControl.GetTab(indexTab + 1));
            }
            else {
                alert("Please select Client Details");
            }
        }
        function onPrevInformation() {
            var indexTab = (PaymentPageControl.GetActiveTab()).index;
            PaymentPageControl.SetActiveTab(PaymentPageControl.GetTab(indexTab - 1));
        }
        function onUpdatePaymentEndCallback() {
            txtUpdatedPayment.SetText("Payment updated");
            Updated.Show();
            LoadingPanel.Hide();
            MainGrid.Refresh();
            txtsetOPS.SetVisible(false);
            txtComplete.SetVisible(false);
        }

        function onConfirmAction() {
            switch (ApplicationAction) {
                case "UpdatePayment":
                    UpdatePaymentCallback.PerformCallback(opsTxt.GetValue());
                    break;
                case "UpdateOpsNumber":
                    CashCodeCallback.PerformCallback(opsTxt.GetValue());
                    break;
                default:
                    break;
            }
            MessageControl.Hide();
            ApplicationAction = null;
        }
        function MessageControlpopup() {
            popupMessage.SetText("Press yes to confirm you action.")
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <iframe id="FrameToPrint" name="PrintingFrame" style="position: absolute; display: none"></iframe>
    <dx:ASPxPageControl ID="ApprovalPageControl" ClientInstanceName="ApprovalPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
        <TabPages>
            <dx:TabPage Text="Main">
                <ContentCollection>
                    <dx:ContentControl>
                        <div class="1">
                            <div class="row">
                                <div class="col xl11 offset-xl1 s12 m12">
                                    <div class="col s12 m12 xl11">
                                        <h4 style="color: black; text-align: center">RA 9225 APPLICATION</h4>
                                        <h5 style="color: black; text-align: center">PAYMENT SYSTEM</h5>
                                        <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID">
                                            <ClientSideEvents CustomButtonClick="onDetailsClick" />
                                            <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />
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
                                                <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="DOCKET_NO" Caption="PETITION NUMBER" ReadOnly="True" VisibleIndex="1">
                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" ReadOnly="True" VisibleIndex="2">
                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="REFERENCE ID" VisibleIndex="3">
                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" Caption="APPLICATION TYPE" VisibleIndex="4">
                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="STATUS_DESC" Caption="APPLICATION STATUS" VisibleIndex="5">
                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="REMARKS" VisibleIndex="3" Visible="false">
                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="SERVICE_ID" Caption="SERVICE ID" VisibleIndex="6" Visible="false">
                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                    <CustomButtons>
                                                        <dx:GridViewCommandColumnCustomButton ID="DETAILS" Text="DETAILS" Visibility="AllDataRows">
                                                            <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true"></Styles>
                                                        </dx:GridViewCommandColumnCustomButton>
                                                    </CustomButtons>
                                                </dx:GridViewCommandColumn>
                                            </Columns>
                                            <Styles>
                                                <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" Border-BorderColor="#7986CD" Border-BorderWidth="0" BackColor="#7986CD" ForeColor="White"></Header>
                                                <Cell Border-BorderStyle="Solid" BorderBottom-BorderStyle="Solid"></Cell>
                                                <FocusedRow BackColor="#fafbfc" ForeColor="Black"></FocusedRow>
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
                                                    </Items>
                                                </dx:GridViewToolbar>
                                            </Toolbars>
                                        </dx:ASPxGridView>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Text="sub">
                <ContentCollection>
                    <dx:ContentControl>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
        </TabPages>
    </dx:ASPxPageControl>
    <dx:ASPxLoadingPanel ID="LoadingPanel" runat="server" ClientInstanceName="LoadingPanel" Modal="true" Width="10%" LoadingDivStyle-Opacity="50" ImagePosition="Left" ImageSpacing="10px" />

    <%-- PAYMENT UPDATE --%>
    <dx:ASPxPopupControl ID="DocumentPrint" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="DocumentPrint"
        HeaderText="&#xf110; Payment Update Window" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#0969da" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MinHeight="600px" MaxHeight="100%" MaxWidth="1200px" />
        <ClientSideEvents PopUp="DocumentViewInit" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="DocumentPrintCallbackPanel" ClientInstanceName="DocumentPrintCallbackPanel" runat="server" Width="100%" OnCallback="DocumentPrintCallbackPanel_Callback">
                    <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Gathering Information.....'); LoadingPanel.Show();}" EndCallback="DocumentPrinEndCallBack" />
                    <SettingsLoadingPanel Enabled="false" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout3" Paddings-PaddingLeft="15px">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                <Items>
                                    <dx:LayoutGroup ShowCaption="False" ColCount="3" GroupBoxDecoration="None" UseDefaultPaddings="true">
                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="13" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem Caption="CLIENT DETAILS" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" ColumnSpan="1">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxComboBox runat="server" ID="exportName" ClientInstanceName="exportName" Width="100%" ValueField="ID" TextField="FULLNAME" TextFormatString="{0} [ {1} ]" AllowMouseWheel="false" EnableCallbackMode="true" OnDataBinding="exportName_DataBinding">
                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                            <Columns>
                                                                <dx:ListBoxColumn FieldName="FULLNAME" Caption="NAME"></dx:ListBoxColumn>
                                                                <dx:ListBoxColumn FieldName="PETITION" Caption="PETITION"></dx:ListBoxColumn>
                                                            </Columns>
                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                            <ClientSideEvents SelectedIndexChanged="function(s,e){ DocumentInformationCallback.PerformCallback(exportName.GetValue()); }" />
                                                            <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                                            <SettingsLoadingPanel ImagePosition="Top" />
                                                        </dx:ASPxComboBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                </Items>
                            </dx:ASPxFormLayout>


                            <dx:ASPxCallback ID="CashCodeCallback" ClientInstanceName="CashCodeCallback" runat="server" OnCallback="CashCodeCallback_Callback">
                                <ClientSideEvents BeginCallback="function(s,e){ LoadingPanel.SetText('Saving Information.....'); LoadingPanel.Show(); }" EndCallback="function (s,e){ LoadingPanel.Hide(); SchedOPSGrid.Refresh(); gridReceipt.Refresh(); }" />
                            </dx:ASPxCallback>
                            <dx:ASPxCallback ID="UpdatePaymentCallback" ClientInstanceName="UpdatePaymentCallback" runat="server" OnCallback="UpdatePaymentCallback_Callback">
                                <ClientSideEvents BeginCallback="function(s,e){ LoadingPanel.SetText('Saving Information.....'); LoadingPanel.Show(); }" EndCallback="onUpdatePaymentEndCallback" />
                            </dx:ASPxCallback>




                            <dx:ASPxCallbackPanel ID="DocumentInformationCallback" ClientInstanceName="DocumentInformationCallback" runat="server" Width="100%" OnCallback="DocumentInformationCallback_Callback" ClientVisible="true">
                                <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Gathering Information.....'); LoadingPanel.Show();}" EndCallback="DocumentInformationEndCallBack" />
                                <SettingsLoadingPanel Enabled="false" />
                                <PanelCollection>
                                    <dx:PanelContent>
                                        <%--  --%>

                                        <dx:ASPxPageControl ID="PaymentPageControl" ClientInstanceName="PaymentPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                                            <TabPages>
                                                <dx:TabPage Text="Main">
                                                    <ContentCollection>
                                                        <dx:ContentControl>
                                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout5" CssClass="formLayout" Paddings-PaddingLeft="15px">
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                                <Items>
                                                                    <dx:LayoutGroup GroupBoxDecoration="None" ColumnCount="4" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                                                                        <GroupBoxStyle>
                                                                            <Caption Font-Bold="true" Font-Size="16" />
                                                                        </GroupBoxStyle>
                                                                        <Items>

                                                                            <dx:LayoutItem Caption="ORDER OF PAYSLIP NUMBER" ShowCaption="false" CaptionSettings-Location="Top" ColumnSpan="1">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>

                                                                            <dx:LayoutItem Caption="ORDER OF PAYSLIP NUMBER" CaptionSettings-Location="Top" CaptionSettings-HorizontalAlign="Left" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" ColumnSpan="2">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                                        <dx:ASPxTextBox runat="server" ID="opsTxt" ClientInstanceName="opsTxt" Text="" NullText="ORDER OF PLAYSLIP NUMBER" NullTextStyle-Font-Italic="true">
                                                                                        </dx:ASPxTextBox>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem ShowCaption="False" CaptionSettings-Location="Top" CaptionSettings-HorizontalAlign="Left" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" ColumnSpan="1">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center" Width="100%">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <table>
                                                                                            <tr>
                                                                                                <td style="padding-right: 15px; padding-top: 0px">
                                                                                                    <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="txtsetOPS" runat="server" Text="&#xf14a; SET OPS NUMBER" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientEnabled="false">
                                                                                                        <ClientSideEvents Click="opsUpdateCallback" />
                                                                                                    </dx:ASPxButton>
                                                                                                </td>

                                                                                                <td style="padding-right: 00px; padding-top: 0px">
                                                                                                    <dx:ASPxButton ID="ASPxButton3" ClientInstanceName="txtsetPayment" runat="server" Text="&#xf0a9; PAYMENT INFORMATION" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientEnabled="false">
                                                                                                        <ClientSideEvents Click="onNextPaymentInformation" />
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
                                                        </dx:ContentControl>
                                                    </ContentCollection>
                                                </dx:TabPage>
                                                <dx:TabPage Text="sub">
                                                    <ContentCollection>
                                                        <dx:ContentControl>
                                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout10" CssClass="formLayout" Width="100%">
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                                <Items>
                                                                    <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true">
                                                                        <GroupBoxStyle>
                                                                            <Caption Font-Bold="true" Font-Size="13" />
                                                                        </GroupBoxStyle>
                                                                        <Items>
                                                                            <dx:LayoutItem Caption="Original Receipt" CaptionSettings-Location="Top" CaptionSettings-HorizontalAlign="Left" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" CaptionStyle-Font-Names="Roboto !important">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                                        <dx:ASPxGridView ID="gridReceipt" ClientInstanceName="gridReceipt" runat="server" AutoGenerateColumns="False" KeyFieldName="ORNUMBERS" OnDataBinding="gridReceipt_DataBinding" OnHtmlDataCellPrepared="gridReceipt_HtmlDataCellPrepared">
                                                                                            <EditFormLayoutProperties>
                                                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                                                <SettingsItemCaptions VerticalAlign="Middle" />
                                                                                            </EditFormLayoutProperties>
                                                                                            <SettingsLoadingPanel ShowImage="false" Mode="ShowOnStatusBar" />
                                                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                                                            <SettingsBehavior AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AutoExpandAllGroups="true" />
                                                                                            <SettingsCommandButton>
                                                                                                <CancelButton Text=" Cancel">
                                                                                                    <Styles>
                                                                                                        <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                                                                    </Styles>
                                                                                                </CancelButton>
                                                                                                <DeleteButton Text="&#xf00d;">
                                                                                                    <Styles>
                                                                                                        <Style CssClass="red-text" Font-Size="Large"></Style>
                                                                                                    </Styles>
                                                                                                </DeleteButton>
                                                                                                <EditButton Text="&#xf040;">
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
                                                                                            <SettingsEditing EditFormColumnCount="2"></SettingsEditing>
                                                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="15" Visible="false">
                                                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                            </SettingsPager>
                                                                                            <SettingsPopup>
                                                                                                <HeaderFilter Height="350" Width="250" />
                                                                                            </SettingsPopup>
                                                                                            <SettingsSearchPanel CustomEditorID="txtSearch" Delay="99999" />
                                                                                            <Styles>
                                                                                                <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="Solid" Border-BorderColor="#dfdfdf" Border-BorderWidth="1" BackColor="#f8f9fa" ForeColor="Black"></Header>
                                                                                                <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid">
                                                                                                    <BorderBottom BorderStyle="Solid"></BorderBottom>
                                                                                                </Cell>
                                                                                                <FocusedRow BackColor="#f8f9fa" ForeColor="Black"></FocusedRow>
                                                                                                <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                                                            </Styles>
                                                                                            <Columns>
                                                                                                <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="ID" VisibleIndex="1" Visible="false" EditFormSettings-Visible="False"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="ITEM_DESC" Caption="DESCRIPTION" VisibleIndex="2" EditFormSettings-Visible="True" EditFormSettings-CaptionLocation="Top">
                                                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="ORNUMBERS" Caption="RECEIPT NO." VisibleIndex="3" Visible="true" EditFormSettings-Visible="False">
                                                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataDateColumn FieldName="EORDATE" Caption="RECEIPT DATE" VisibleIndex="3" Visible="true" EditFormSettings-Visible="False">
                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                    <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                                                                                                </dx:GridViewDataDateColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="Price" Caption="FEE" Visible="true" VisibleIndex="5">
                                                                                                </dx:GridViewDataTextColumn>
                                                                                            </Columns>
                                                                                        </dx:ASPxGridView>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>


                                                                            <dx:LayoutItem Caption="Order of PaySlip" CaptionSettings-Location="Top" CaptionSettings-HorizontalAlign="Left" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" CaptionStyle-Font-Names="Roboto !important">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                                        <dx:ASPxGridView ID="SchedOPSGrid" ClientInstanceName="SchedOPSGrid" runat="server" KeyFieldName="ID" AutoGenerateColumns="false" Width="100%" OnDataBinding="SchedOPSGrid_DataBinding" OnHtmlDataCellPrepared="SchedOPSGrid_HtmlDataCellPrepared">
                                                                                            <SettingsLoadingPanel ShowImage="false" Mode="ShowOnStatusBar" />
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
                                                                                            <Styles>
                                                                                                <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="Solid" Border-BorderColor="#dfdfdf" Border-BorderWidth="1" BackColor="#f8f9fa" ForeColor="Black"></Header>
                                                                                                <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid">
                                                                                                    <BorderBottom BorderStyle="Solid"></BorderBottom>
                                                                                                </Cell>
                                                                                                <FocusedRow BackColor="#f8f9fa" ForeColor="Black"></FocusedRow>
                                                                                                <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                                                            </Styles>
                                                                                            <SettingsPager Position="Bottom" AlwaysShowPager="false" Mode="ShowAllRecords" PageSize="20" Visible="false">
                                                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                            </SettingsPager>
                                                                                            <SettingsEditing Mode="EditForm" EditFormColumnCount="4"></SettingsEditing>
                                                                                            <Columns>
                                                                                                <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="ID" VisibleIndex="1" Visible="false" EditFormSettings-Visible="False"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="ITEM_DESC" Caption="DESCRIPTION" VisibleIndex="2" EditFormSettings-Visible="True" EditFormSettings-CaptionLocation="Top">
                                                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="OPSNUMBERS" Caption="OPS NO." VisibleIndex="3" Visible="true" EditFormSettings-Visible="False">
                                                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataDateColumn FieldName="EOPSDATE" Caption="OPS DATE" VisibleIndex="3" Visible="true" EditFormSettings-Visible="False">
                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                    <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                                                                                                </dx:GridViewDataDateColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="Price" Caption="FEE" Visible="true" VisibleIndex="5">
                                                                                                </dx:GridViewDataTextColumn>
                                                                                            </Columns>
                                                                                        </dx:ASPxGridView>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Left" Width="50%">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <table>
                                                                                            <tr>
                                                                                                <td style="padding-right: 00px; padding-top: 0px">
                                                                                                    <dx:ASPxButton ID="ASPxButton5" ClientInstanceName="txtprev" runat="server" Text="&#xf0a8; PREVIOUS INFORMATION" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false">
                                                                                                        <ClientSideEvents Click="onPrevInformation" />
                                                                                                    </dx:ASPxButton>
                                                                                                </td>
                                                                                            </tr>
                                                                                        </table>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="50%">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <table>
                                                                                            <tr>
                                                                                                <td style="padding-right: 00px; padding-top: 0px">
                                                                                                    <dx:ASPxButton ID="ASPxButton2" ClientInstanceName="txtComplete" runat="server" Text="&#xf0d6; UPDATE PAYMENT" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" HorizontalAlign="Right" ClientVisible="true">
                                                                                                        <ClientSideEvents Click="onPaymentUpdateClick" />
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
                                                        </dx:ContentControl>
                                                    </ContentCollection>
                                                </dx:TabPage>
                                            </TabPages>
                                        </dx:ASPxPageControl>
                                        <%--  --%>
                                    </dx:PanelContent>
                                </PanelCollection>
                            </dx:ASPxCallbackPanel>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>






    <%-- POPUP NO SLOT --%>
    <dx:ASPxPopupControl ID="Updated" runat="server" CloseAction="OuterMouseClick" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="Updated" ShowFooter="true"
        ShowCloseButton="true"
        HeaderText="&#xf0c9; Application Action" ShowHeader="false" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#007BFF" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BorderTop-BorderColor="White" Border-BorderColor="White" Border-BorderWidth="2">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="390px" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout1" CssClass="formLayout" Width="100%" Height="100%" Paddings-PaddingLeft="5px">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" Name="Success" Paddings-PaddingLeft="10px" VerticalAlign="Middle" HorizontalAlign="Center">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="center-align">
                                                <i class="fa fa-check-circle" style="color: red; font-size: 42px"></i>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingLeft="5px" VerticalAlign="Middle" HorizontalAlign="Center">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="ASPxLabel1" ClientInstanceName="txtUpdatedPayment" runat="server" Font-Bold="false" Font-Size="X-Large" Font-Names="Roboto !important"></dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingLeft="10px" Paddings-PaddingTop="10px" VerticalAlign="Middle" HorizontalAlign="Center">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="center-align">
                                                <dx:ASPxLabel ID="ASPxLabel2" runat="server" Text="Payment of application successfully updated." Font-Bold="false" Font-Size="Medium" ForeColor="GrayText" Font-Names="Roboto !important" ClientVisible="true"></dx:ASPxLabel>
                                                <dx:ASPxLabel ID="ASPxLabel3" runat="server" Text="Contact MISD if the error persist." Font-Bold="false" Font-Size="Medium" ForeColor="GrayText" Font-Names="Roboto !important"></dx:ASPxLabel>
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
        <FooterContentTemplate>
            <dx:ASPxFormLayout runat="server" ID="footerFormLayout" Width="100%" CssClass="clearPaddings">
                <Styles LayoutItem-CssClass="clearPaddings" LayoutGroup-CssClass="clearPaddings" />
                <Items>
                    <dx:LayoutGroup GroupBoxDecoration="None">
                        <Paddings Padding="0" />
                        <Items>
                            <dx:LayoutItem ShowCaption="False" VerticalAlign="Middle" HorizontalAlign="Center" Paddings-PaddingLeft="10px">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="buttonsContainer">
                                            <table>
                                                <tr>
                                                    <td>
                                                        <dx:ASPxButton ID="popupOK" runat="server" Text="okay" AutoPostBack="false" CssClass="submitButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                            <ClientSideEvents Click="function(s,e){Updated.Hide();}" />
                                                        </dx:ASPxButton>
                                                    </td>
                                                </tr>
                                            </table>
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                </Items>
            </dx:ASPxFormLayout>
        </FooterContentTemplate>
    </dx:ASPxPopupControl>








    <%-- POPUP NO SLOT --%>
    <dx:ASPxPopupControl ID="ASPxPopupControl2" runat="server" CloseAction="OuterMouseClick" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="PickSlot" ShowFooter="true"
        ShowCloseButton="true"
        HeaderText="&#xf0c9; Application Action" ShowHeader="false" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#007BFF" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BorderTop-BorderColor="White" Border-BorderColor="White" Border-BorderWidth="2">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="390px" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout34" ClientInstanceName="popupMessageClient" CssClass="formLayout" Width="100%" Height="100%" Paddings-PaddingLeft="5px">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" Name="Warning" ClientVisible="false" Paddings-PaddingLeft="10px" VerticalAlign="Middle" HorizontalAlign="Center">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="center-align">
                                                <i class="fa fa-exclamation-triangle" style="color: red; font-size: 42px"></i>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" Name="LightWarning" ClientVisible="false" Paddings-PaddingLeft="10px" VerticalAlign="Middle" HorizontalAlign="Center">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="center-align">
                                                <i class="fa fa-exclamation-circle" style="color: orange; font-size: 42px"></i>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingLeft="10px" Paddings-PaddingTop="5px" VerticalAlign="Middle" HorizontalAlign="Center">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="center-align">
                                                <dx:ASPxLabel ID="ASPxLabel19" ClientInstanceName="txtPayment" runat="server" Font-Bold="false" Font-Size="X-Large" Font-Names="Roboto !important"></dx:ASPxLabel>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingLeft="10px" Paddings-PaddingTop="10px" VerticalAlign="Middle" HorizontalAlign="Center">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="center-align">
                                                <dx:ASPxLabel ID="ASPxLabel58" ClientInstanceName="txtinstruction" runat="server" Text="Please input instruction for the evaluator." Font-Bold="false" Font-Size="Medium" ForeColor="GrayText" Font-Names="Roboto !important" ClientVisible="true"></dx:ASPxLabel>
                                                <dx:ASPxLabel ID="ASPxLabel68" runat="server" Text="Contact MISD if the error persist." Font-Bold="false" Font-Size="Medium" ForeColor="GrayText" Font-Names="Roboto !important"></dx:ASPxLabel>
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
        <FooterContentTemplate>
            <dx:ASPxFormLayout runat="server" ID="footerFormLayout" Width="100%" CssClass="clearPaddings">
                <Styles LayoutItem-CssClass="clearPaddings" LayoutGroup-CssClass="clearPaddings" />
                <Items>
                    <dx:LayoutGroup GroupBoxDecoration="None">
                        <Paddings Padding="0" />
                        <Items>
                            <dx:LayoutItem ShowCaption="False" VerticalAlign="Middle" HorizontalAlign="Center" Paddings-PaddingLeft="10px">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="buttonsContainer">
                                            <table>
                                                <tr>
                                                    <td>
                                                        <dx:ASPxButton ID="popupOK" runat="server" Text="okay" AutoPostBack="false" CssClass="submitButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                            <ClientSideEvents Click="function(s,e){PickSlot.Hide();}" />
                                                        </dx:ASPxButton>
                                                    </td>
                                                </tr>
                                            </table>
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                </Items>
            </dx:ASPxFormLayout>
        </FooterContentTemplate>
    </dx:ASPxPopupControl>



    <%-- POPUP MESSAGE --%>
    <dx:ASPxPopupControl ID="MessageControl" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="MessageControl" ShowFooter="true"
        ShowCloseButton="true"
        HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" ShowHeader="false" BorderTop-BorderColor="#007BFF" BorderTop-BorderWidth="5" FooterStyle-BackColor="White">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="450px" />
        <ClientSideEvents PopUp="MessageControlpopup" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout21" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                            <Paddings PaddingTop="10px"></Paddings>

                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" Width="20%" Paddings-PaddingTop="10px">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <i class="fa fa-warning blue-color" style="color: red"></i>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>

                                    <Paddings PaddingTop="10px"></Paddings>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" Width="80%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="ASPxLabel23" Wrap="True" runat="server" Text="Are you sure?" Font-Bold="true" Font-Size="X-Large"></dx:ASPxLabel>
                                            <dx:ASPxLabel ID="ASPxLabel25" ClientInstanceName="popupMessage" Wrap="True" runat="server" Text="------" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>

                    <Paddings PaddingLeft="20px"></Paddings>
                </dx:ASPxFormLayout>
            </dx:PopupControlContentControl>
        </ContentCollection>

        <FooterStyle BackColor="White"></FooterStyle>

        <HeaderStyle Wrap="True" BackColor="#17A2B8" Font-Names="Roboto Regular" ForeColor="White">
            <Paddings PaddingTop="5px" PaddingBottom="5px"></Paddings>
        </HeaderStyle>
        <FooterTemplate>
            <dx:ASPxFormLayout runat="server" ID="footerFormLayout" Width="100%" CssClass="clearPaddings">
                <Styles LayoutItem-CssClass="clearPaddings" LayoutGroup-CssClass="clearPaddings" />
                <Items>
                    <dx:LayoutGroup GroupBoxDecoration="None">
                        <Paddings Padding="0" />
                        <Items>
                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <table>
                                            <tr>
                                                <td style="padding-right: 0px; padding-top: 0px">
                                                    <dx:ASPxButton ID="txtCancel" ClientInstanceName="txtCancel" runat="server" Text="No" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" BackColor="White" ForeColor="#0052CC" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                        <ClientSideEvents Click="function(s,e){MessageControl.Hide();}" />
                                                    </dx:ASPxButton>
                                                </td>
                                                <td style="padding-left: 10px; padding-top: 12px">
                                                    <dx:ASPxButton ID="popupOK" ClientInstanceName="popupOK" runat="server" Text="Yes" AutoPostBack="false" CssClass="submitButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                        <ClientSideEvents Click="onConfirmAction" />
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
        </FooterTemplate>

        <BorderTop BorderColor="#007BFF" BorderWidth="5px"></BorderTop>
    </dx:ASPxPopupControl>

</asp:Content>
