<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="index-main.aspx.cs" Inherits="BIIS_PORTAL.Index_Digitization.Admin.index_main" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        var DocumentID = null;
        var isFile = null;
        var isUpdate = false;
        var CertID = null;
        var FileID = null;
        function onDetailsClick(s, e) {
            if (e.buttonID == 'DETAILS') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnDetailsValues);
            }
        }
        function OnDetailsValues(values) {
            DocumentID = values;
            var indexTab = (ReviewingPageControl.GetActiveTab()).index;
            ReviewingPageControl.SetActiveTab(ReviewingPageControl.GetTab(indexTab + 1));
            PersonInformation.PerformCallback(values);

        }
        function onBackClick() {
            MainGrid.Refresh();
            var indexTab = (ReviewingPageControl.GetActiveTab()).index;
            ReviewingPageControl.SetActiveTab(ReviewingPageControl.GetTab(indexTab - 1));

            var indexTab = (EditPersonalInformation.GetActiveTab()).index;
            if (indexTab != 0)
                EditPersonalInformation.SetActiveTab(EditPersonalInformation.GetTab(indexTab - 1));
        }
        function onAddRecords(s, e) {
            if (e.item.name == "DocumentAdd") {
                addrecords.Show();
            }
        }
        function OnFileUploadComplete(s, e) {
            //alert("FILE UPLOADER");
            CertLblUpload.SetText('File Uploaded');
            CertLblUpload.SetVisible(true);



        }
        function onPopupView() {
            DocumentDetails.GetItemByName('ACR_FIELDNAME').SetVisible(false);
            DocumentDetails.GetItemByName('ICR_FIELDNAME').SetVisible(false);
            DocumentDetails.GetItemByName('IC_FIELDNAME').SetVisible(false);
            DocumentDetails.GetItemByName('NATURE_FIELDNAME').SetVisible(false);
        }
        function OnNextClick() {
            var indexTab = (PopupPersonalInformation.GetActiveTab()).index;
            var tabName = (PopupPersonalInformation.GetActiveTab()).name;
            if (ASPxClientEdit.ValidateGroup(tabName))
                PopupPersonalInformation.SetActiveTab(PopupPersonalInformation.GetTab(indexTab + 1));
        }
        function OnSubmitClick() {
            var tabName = (PopupPersonalInformation.GetActiveTab()).name;
            if (ASPxClientEdit.ValidateGroup(tabName))
                if ((txtfname.GetValue() == "") || (txtlname.GetValue() == ""))
                    alert("Information Required.....")
                else
                    if (confirm("Press OK to Confirm"))
                        ProfileInformation.PerformCallback();
        }
        function OnSubmitEnd() {
            LoadingPanel.Hide();
            MainGrid.Refresh();
            addrecords.Hide();
            alert("Records Added");
            var indexTab = (PopupPersonalInformation.GetActiveTab()).index;
            if (indexTab != 0)
                PopupPersonalInformation.SetActiveTab(PopupPersonalInformation.GetTab(indexTab - 1));
        }
        function OnBackClick() {
            var indexTab = (PopupPersonalInformation.GetActiveTab()).index;
            PopupPersonalInformation.SetActiveTab(PopupPersonalInformation.GetTab(indexTab - 1));
        }
        function OnDropDownSelect() {
            if ((NationalityAddRecord.GetValue() == 'PHL') || NationalityAddRecord.GetValue() == 'Filipino') {
                DocumentDetails.GetItemByName('IC_FIELDNAME').SetVisible(true);
                DocumentDetails.GetItemByName('NATURE_FIELDNAME').SetVisible(true);
                DocumentDetails.GetItemByName('ACR_FIELDNAME').SetVisible(false);
                DocumentDetails.GetItemByName('ICR_FIELDNAME').SetVisible(false);
            }
            else {
                DocumentDetails.GetItemByName('ACR_FIELDNAME').SetVisible(true);
                DocumentDetails.GetItemByName('ICR_FIELDNAME').SetVisible(true);
                DocumentDetails.GetItemByName('IC_FIELDNAME').SetVisible(false);
                DocumentDetails.GetItemByName('NATURE_FIELDNAME').SetVisible(false);
            }
        }
        function OnNationalityDropDown() {
            if ((Nationality.GetValue() == 'PHL') || Nationality.GetValue() == 'Filipino') {
                Document_Information_Page.GetItemByName('IC_FIELDNAME').SetVisible(true);
                Document_Information_Page.GetItemByName('NATURE_FIELDNAME').SetVisible(true);
                Document_Information_Page.GetItemByName('ACR_FIELDNAME').SetVisible(false);
                Document_Information_Page.GetItemByName('ICR_FIELDNAME').SetVisible(false);
            }
            else {
                Document_Information_Page.GetItemByName('ACR_FIELDNAME').SetVisible(true);
                Document_Information_Page.GetItemByName('ICR_FIELDNAME').SetVisible(true);
                Document_Information_Page.GetItemByName('IC_FIELDNAME').SetVisible(false);
                Document_Information_Page.GetItemByName('NATURE_FIELDNAME').SetVisible(false);
            }
        }
        function OneditCallBack() {
            LoadingPanel.SetText("Loading Information.....");
            LoadingPanel.Show();
        }
        function OnEditEndCallback() {
            if ((Nationality.GetValue() == 'PHL') || Nationality.GetValue() == 'Filipino') {
                Document_Information_Page.GetItemByName('IC_FIELDNAME').SetVisible(true);
                Document_Information_Page.GetItemByName('NATURE_FIELDNAME').SetVisible(true);
                Document_Information_Page.GetItemByName('ACR_FIELDNAME').SetVisible(false);
                Document_Information_Page.GetItemByName('ICR_FIELDNAME').SetVisible(false);
            }
            else {
                Document_Information_Page.GetItemByName('ACR_FIELDNAME').SetVisible(true);
                Document_Information_Page.GetItemByName('ICR_FIELDNAME').SetVisible(true);
                Document_Information_Page.GetItemByName('IC_FIELDNAME').SetVisible(false);
                Document_Information_Page.GetItemByName('NATURE_FIELDNAME').SetVisible(false);
            }
            LoadingPanel.Hide();
        }
        function OnNextEditClick() {
            var indexTab = (EditPersonalInformation.GetActiveTab()).index;
            var tabName = (EditPersonalInformation.GetActiveTab()).name;
            if (ASPxClientEdit.ValidateGroup(tabName))
                EditPersonalInformation.SetActiveTab(EditPersonalInformation.GetTab(indexTab + 1));
        }
        function OnBackEditClick() {
            var indexTab = (EditPersonalInformation.GetActiveTab()).index;
            EditPersonalInformation.SetActiveTab(EditPersonalInformation.GetTab(indexTab - 1));
        }
        function OnsubmitEditClick() {
            if (confirm("Press OK to Confirm"))
                UpdateInformation.PerformCallback(DocumentID);
        }
        function OnDownloadClick(s, e) {
            switch (e.buttonID) {
                case 'FileDownload':
                    var rowVisibleIndex = e.visibleIndex;
                    var rowKeyValue = s.GetRowKey(rowVisibleIndex);
                    window.open('download-attachment.aspx?ID=' + rowKeyValue + '&Action=Download', '_parent');
                    break;
                case 'UpdateFile':
                    var rowVisibleIndex = e.visibleIndex;
                    var rowKeyValue = s.GetRowKey(rowVisibleIndex);
                    FileID = rowKeyValue;
                    DocuFilePopup.Show();
                    break;
                default:
                    break;
            }
        }
        function FileUpdateEndCallback() {
        }
        function OnAddFileClick(s, e) {

            if (e.item.name == "AddDocument") {
                DocuFilePopup.Show();
            }
            if (e.item.name == "CertDocument") {
                var indexTab = (SubDocumentPageControl.GetActiveTab()).index;
                SubDocumentPageControl.SetActiveTab(SubDocumentPageControl.GetTab(indexTab + 1));
            }
            if (e.item.name == "InformationLogs") {
                var indexTab = (SubDocumentPageControl.GetActiveTab()).index;
                SubDocumentPageControl.SetActiveTab(SubDocumentPageControl.GetTab(indexTab + 2));
            }
        }

        function onDocumentBack(s, e) {
            if (e.item.name == "BackDocument") {
                var indexTab = (SubDocumentPageControl.GetActiveTab()).index;
                SubDocumentPageControl.SetActiveTab(SubDocumentPageControl.GetTab(indexTab - 2));
            }
            if (e.item.name == "ProfileDocument") {
                var indexTab = (SubDocumentPageControl.GetActiveTab()).index;
                SubDocumentPageControl.SetActiveTab(SubDocumentPageControl.GetTab(indexTab - 1));
            }
        }
        function OnFileUploadClick() {
            if (confirm("Press OK to Confirm")) {
                FIleuploadUpdate.PerformCallback(DocumentID);
                FileDocumentGrid.Refresh();
            }
        }
        function OnCertFileDownload(s, e) {
            switch (e.buttonID) {
                case 'CertFileDownload':
                    var rowVisibleIndex = e.visibleIndex;
                    var rowKeyValue = s.GetRowKey(rowVisibleIndex);
                    window.open('download-attachment.aspx?ID=' + rowKeyValue + '&Action=Download', '_self');
                    break;
                case 'CertUpdateFile':
                    var rowVisibleIndex = e.visibleIndex;
                    var rowKeyValue = s.GetRowKey(rowVisibleIndex);
                    CertID = rowKeyValue;
                    isUpdate = true;
                    CertificateInfo.Show();
                    break;
                default:
                    break;
            }
        }
        function OnaddCertDocumentFile(s, e) {
            if (e.item.name == "AddDocument") {
                var rowsCount = CertificateGrid.GetVisibleRowsOnPage();
                if (rowsCount > 0)
                    alert("Record Already Uploaded");
                else
                    CertificateInfo.Show();
            }
            if (e.item.name == "ProfileDocument") {
                var indexTab = (SubDocumentPageControl.GetActiveTab()).index;
                SubDocumentPageControl.SetActiveTab(SubDocumentPageControl.GetTab(indexTab - 1));
            }
            if (e.item.name == "InformationLogs") {
                var indexTab = (SubDocumentPageControl.GetActiveTab()).index;
                SubDocumentPageControl.SetActiveTab(SubDocumentPageControl.GetTab(indexTab + 1));
            }
        }
        function OnFileCertUpload() {
            if (isUpdate) {
                if (confirm("Press OK to Confirm")) {
                    CertDocumentUpdate.PerformCallback(CertID);
                    isUpdate = false;
                }
                return;
            }
            if (confirm("Press OK to Confirm")) {
                if (ASPxClientEdit.ValidateGroup('CertValidate'))
                    CertFIleActionCallback.PerformCallback(DocumentID);
            }
        }
        function onCertUpdateEndCallback() {
            CertificateInfo.Hide();
            CertificateGrid.Refresh();
            LoadingPanel.Hide();
        }
        function UpdataProfileInformationCallback() {
            if ((Nationality.GetValue() == 'PHL') || Nationality.GetValue() == 'Filipino') {
                Document_Information_Page.GetItemByName('IC_FIELDNAME').SetVisible(true);
                Document_Information_Page.GetItemByName('NATURE_FIELDNAME').SetVisible(true);
                Document_Information_Page.GetItemByName('ACR_FIELDNAME').SetVisible(false);
                Document_Information_Page.GetItemByName('ICR_FIELDNAME').SetVisible(false);
            }
            else {
                Document_Information_Page.GetItemByName('ACR_FIELDNAME').SetVisible(true);
                Document_Information_Page.GetItemByName('ICR_FIELDNAME').SetVisible(true);
                Document_Information_Page.GetItemByName('IC_FIELDNAME').SetVisible(false);
                Document_Information_Page.GetItemByName('NATURE_FIELDNAME').SetVisible(false);
            }
            LoadingPanel.Hide();
        }
        function onPopupCert() {
            var rowsCount = CertificateGrid.GetVisibleRowsOnPage();
            if (rowsCount > 0)
                popupCertificateUpdate.PerformCallback();
        }


        function OnnewFileUpload() {
            if (confirm("Press OK to Confirm")) {
                NewUploadFileCallback.PerformCallback(FileID);
                FileID = null;
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <style type="text/css">
        .formLayout {
            max-width: 1300px;
            margin: auto;
        }

        .fc-day-grid-event:hover {
            background-color: #636363;
        }

        .fc-today-button, .fc-today-button:disabled, .fc-prev-button, .fc-next-button {
            background-color: #007BF7;
            border-color: #007BF7;
        }

        .toast {
            /*position : fixed !important;*/
            z-index: 7000;
            overflow: auto;
        }

        .card-header {
            padding: 3px 3px 3px 3px;
            background: #7986CD;
            color: white;
        }

        .card-reveal {
            padding: 3px 3px 3px 3px;
            background: #17a2b8;
            color: white;
        }

        .card-title {
            padding-left: 10px;
        }

        .card-left-title {
            border-left: 10px solid;
            border-color: #17a2b8;
        }

        .dxpcLite_MaterialCompact .dxpc-mainDiv, .dxpcLite_MaterialCompact.dxpc-mainDiv, .dxdpLite_MaterialCompact .dxpc-mainDiv, .dxdpLite_MaterialCompact.dxpc-mainDiv {
            border: 0px solid #DFDFDF;
        }

        .dxeEditAreaSys {
            height: 2.5rem !important;
        }

        .buttonsContainer {
            max-width: 300px;
            margin: 0 0 0 auto;
            text-align: right;
            padding-top: 12px;
        }

        .submitButton,
        .cancelButton {
            margin-bottom: 12px;
        }

        .cancelButton {
            margin-left: 8px;
        }

        .groupCaption {
            margin-bottom: 4px;
        }

        .clearPaddings {
            padding-top: 0;
            padding-bottom: 0;
        }

        .dxtcLite_MaterialCompact.dxtc-top > .dxtc-stripContainer .dxtc-tab, .dxtcLite_MaterialCompact.dxtc-top > .dxtc-stripContainer .dxtc-spacer, .dxtcLite_MaterialCompact.dxtc-top > .dxtc-stripContainer .dxtc-sbWrapper, .dxtcLite_MaterialCompact.dxtc-top > .dxtc-stripContainer .dxtc-sbIndent, .dxtcLite_MaterialCompact.dxtc-top > .dxtc-stripContainer .dxtc-sbSpacer {
            border-bottom: 3px solid #FFFFFF;
        }
    </style>
    <dx:ASPxPageControl ID="ReviewingPageControl" ClientInstanceName="ReviewingPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
        <TabPages>
            <dx:TabPage Text="Main">
                <ContentCollection>
                    <dx:ContentControl>
                        <div class="container">
                            <div class="row">
                                <div class="col s12">
                                    <h4 style="color: black; text-align: center">INDEX - DIGITIZATION</h4>
                                    <h5 style="color: black; text-align: center">ENCODING SYSTEM</h5>
                                    <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID">
                                        <ClientSideEvents CustomButtonClick="onDetailsClick" ToolbarItemClick="onAddRecords" />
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
                                            <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false" VisibleIndex="0">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="1">
                                                <CellStyle HorizontalAlign="Left"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="NATIONALITY" Caption="NATIONALITY" VisibleIndex="3">
                                                <CellStyle HorizontalAlign="Left"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="PASSPORT_NO" Caption="PASSPORT NUMBER" VisibleIndex="3">
                                                <CellStyle HorizontalAlign="Left"></CellStyle>
                                            </dx:GridViewDataTextColumn>

                                            <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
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
                                                    <dx:GridViewToolbarItem BeginGroup="true" Name="DocumentAdd" Text="&#xf2bb; Add Record" DisplayMode="ImageWithText">
                                                        <Image IconID="people_mr_16x16devav" Width="0"></Image>
                                                    </dx:GridViewToolbarItem>
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                    </dx:ASPxGridView>
                                    <asp:SqlDataSource runat="server" ID="IndexMain"></asp:SqlDataSource>
                                </div>
                            </div>
                        </div>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Text="Profile_Information">
                <ContentCollection>
                    <dx:ContentControl>
                        <div class="container">
                            <div class="row">
                                <div class="col s12">
                                    <a href="#" onclick="onBackClick()" class="flow-text"><i class="fa fa-long-arrow-left"></i>&nbsp;Back to Main</a>
                                    <dx:ASPxCallbackPanel ID="PersonInformation" ClientInstanceName="PersonInformation" runat="server" OnCallback="PersonInformation_Callback" Paddings-PaddingTop="20px">
                                        <SettingsLoadingPanel Enabled="false" />
                                        <ClientSideEvents BeginCallback="OneditCallBack" EndCallback="OnEditEndCallback" />
                                        <PanelCollection>
                                            <dx:PanelContent>
                                                <dx:ASPxCallbackPanel ID="UpdateInformation" ClientInstanceName="UpdateInformation" runat="server" OnCallback="UpdateInformation_Callback">
                                                    <SettingsLoadingPanel Enabled="false" />
                                                    <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Saving Information.....'); LoadingPanel.Show();}" EndCallback="UpdataProfileInformationCallback" />
                                                    <PanelCollection>
                                                        <dx:PanelContent>
                                                            <div class="col s12 m12 l12 xl12">
                                                                <div class="card" style="border-radius: 5px">
                                                                    <div class="card-header">
                                                                        <span class="card-title">PROFILE INFORMATION</span>
                                                                    </div>

                                                                    <div class="card-content">
                                                                        <dx:ASPxPageControl ID="ASPxPageControl1" ClientInstanceName="EditPersonalInformation" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                                                                            <TabPages>
                                                                                <dx:TabPage Text="PopupProfileInformation" Name="iValidProfile">
                                                                                    <ContentCollection>
                                                                                        <dx:ContentControl>

                                                                                            <dx:ASPxFormLayout runat="server" ID="Personal_Information_Page" ClientInstanceName="Personal_Information_Page" Width="100%">
                                                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                                                                <Items>
                                                                                                    <dx:LayoutGroup Caption="Person Information" ColCount="3" GroupBoxDecoration="None">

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
                                                                                                            <dx:LayoutItem FieldName="FIRSTNAME" Caption="First Name" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox10" ClientInstanceName="txtfname" Text="" NullText="First Name" NullTextStyle-Font-Italic="true">
                                                                                                                            <ValidationSettings SetFocusOnError="true" ValidationGroup="iValidProfile" Display="None">
                                                                                                                                <RequiredField IsRequired="true" ErrorText="First Name Required" />
                                                                                                                            </ValidationSettings>
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="MIDDLENAME" Caption="Middle Name" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox11" Text="" NullText="Middle Name" NullTextStyle-Font-Italic="true">
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="LASTNAME" Caption="Last Name" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox14" Text="" ClientInstanceName="txtlname" NullText="Last Name" NullTextStyle-Font-Italic="true">
                                                                                                                            <ValidationSettings SetFocusOnError="true" ValidationGroup="iValidProfile" Display="None">
                                                                                                                                <RequiredField IsRequired="true" ErrorText="Last Name Required" />
                                                                                                                            </ValidationSettings>
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="GENDER" Caption="Gender" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxComboBox runat="server" ID="ASPxComboBox2" ClientInstanceName="btngender" Width="100%" DataSourceID="SqlDataSource4" ValueField="ID" TextField="GENDER" EnableCallbackMode="true" AllowMouseWheel="false" NullText="Gender" NullTextStyle-Font-Italic="true">
                                                                                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                            <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                                                                                                            <SettingsLoadingPanel ImagePosition="Top" />
                                                                                                                        </dx:ASPxComboBox>
                                                                                                                        <asp:SqlDataSource runat="server" ID="SqlDataSource4" ConnectionString='<%$ ConnectionStrings:BI_INDEX %>' ProviderName='<%$ ConnectionStrings:BI_INDEX.ProviderName %>' SelectCommand='SELECT "ID", "GENDER" FROM "GENDER"'></asp:SqlDataSource>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="NATIONALITY" Caption="Nationality" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxComboBox runat="server" ID="ASPxComboBox5" ClientInstanceName="Nationality" Width="100%" DataSourceID="SqlDataSource5" ValueField="Alpha3Code" TextField="Nationality" EnableCallbackMode="true" AllowMouseWheel="false" NullText="Nationality" NullTextStyle-Font-Italic="true">
                                                                                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                            <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                                                                                                            <ClientSideEvents SelectedIndexChanged="OnNationalityDropDown" />
                                                                                                                            <SettingsLoadingPanel ImagePosition="Top" />
                                                                                                                            <ValidationSettings SetFocusOnError="true" ValidationGroup="iValidProfile" Display="None">
                                                                                                                                <RequiredField IsRequired="true" ErrorText="Nationality Required" />
                                                                                                                            </ValidationSettings>
                                                                                                                        </dx:ASPxComboBox>
                                                                                                                        <asp:SqlDataSource runat="server" ID="SqlDataSource5" ConnectionString='<%$ ConnectionStrings:BI_INDEX %>' ProviderName='<%$ ConnectionStrings:BI_INDEX.ProviderName %>' SelectCommand='SELECT "Alpha3Code", "Nationality" FROM "LkCountries"'></asp:SqlDataSource>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="CIVIL_STATUS" Caption="Civil Status" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxComboBox runat="server" ID="ASPxComboBox6" ClientInstanceName="CivilStatus" Width="100%" DataSourceID="SqlDataSource6" ValueField="ID" TextField="CIVIL_STATUS" EnableCallbackMode="true" AllowMouseWheel="false" NullText="Nationality" NullTextStyle-Font-Italic="true">
                                                                                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                            <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                                                                                                            <SettingsLoadingPanel ImagePosition="Top" />
                                                                                                                        </dx:ASPxComboBox>
                                                                                                                        <asp:SqlDataSource runat="server" ID="SqlDataSource6" ConnectionString='<%$ ConnectionStrings:BI_INDEX %>' ProviderName='<%$ ConnectionStrings:BI_INDEX.ProviderName %>' SelectCommand='SELECT "ID", "CIVIL_STATUS" FROM "CIVIL_STATUS"'></asp:SqlDataSource>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="BIRTH_DATE" Caption="Birth Date" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" RequiredMarkDisplayMode="Auto">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxDateEdit ID="ASPxDateEdit4" ClientInstanceName="dateIssued" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="Birth Place" NullTextStyle-Font-Italic="true" ValidationSettings-RequiredField-IsRequired="true">
                                                                                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                                            <ValidationSettings SetFocusOnError="true" ValidationGroup="iValidProfile" Display="None">
                                                                                                                                <RequiredField IsRequired="true" ErrorText="Birth Bate Required" />
                                                                                                                            </ValidationSettings>
                                                                                                                        </dx:ASPxDateEdit>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="PLACE_OF_BIRTH" Caption="Birth Place" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" ColumnSpan="2">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox15" Text="" NullText="Birthd Place" NullTextStyle-Font-Italic="true">
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="ADDRESS" Caption="Address" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" ColumnSpan="3">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox16" Text="" NullText="Address" NullTextStyle-Font-Italic="true">
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <table>
                                                                                                                            <tr>
                                                                                                                                <td style="padding-right: 0px; padding-top: 10px">
                                                                                                                                    <dx:ASPxButton ID="ASPxButton2" ClientInstanceName="txtComplete" runat="server" Text="&#xf0a9; NEXT INFORMATION" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                                                                                                        <ClientSideEvents Click="OnNextEditClick" />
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
                                                                                <dx:TabPage Text="PopupDocumentInformation">
                                                                                    <ContentCollection>
                                                                                        <dx:ContentControl>
                                                                                            <dx:ASPxFormLayout runat="server" ID="Document_Information_Page" ClientInstanceName="Document_Information_Page" Width="100%">
                                                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                                                                <Items>
                                                                                                    <dx:LayoutGroup Caption="Document Information" ColCount="3" GroupBoxDecoration="None">
                                                                                                        <GridSettings StretchLastItem="false" ChangeCaptionLocationAtWidth="660">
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
                                                                                                            <dx:LayoutItem FieldName="SSRN" Caption="SSRN" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox9" Text="" NullText="SSRN" NullTextStyle-Font-Italic="true">
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="ACR_NO" Name="ACR_FIELDNAME" Caption="ACR NO." CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox17" Text="" NullText="SSRN" NullTextStyle-Font-Italic="true">
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="ICR_NO" Name="ICR_FIELDNAME" Caption="ICR NO." CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox18" ClientInstanceName="tblicrnumber1" Text="" NullText="ICR Number" NullTextStyle-Font-Italic="true">
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="IDENTIFICATION_CERTIFICATE" Name="IC_FIELDNAME" Caption="Identification Certificate NO." CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox19" ClientInstanceName="tblidentification" Text="" NullText="Identification Certificate NO." NullTextStyle-Font-Italic="true">
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="CITIZENSHIP" Caption="Nature of Citizenship" Name="NATURE_FIELDNAME" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" ColumnSpan="1" RowSpan="1">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxComboBox runat="server" ID="ASPxComboBox10" ClientInstanceName="tblNature" Width="100%" ValueField="ID" TextField="CITIZENSHIP" EnableCallbackMode="true" AllowMouseWheel="false" NullText="Nature of Citizenship" NullTextStyle-Font-Italic="true" DataSourceID="SqlDataSource10">
                                                                                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                            <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                                                                                                            <SettingsLoadingPanel ImagePosition="Top" />
                                                                                                                        </dx:ASPxComboBox>
                                                                                                                        <asp:SqlDataSource runat="server" ID="SqlDataSource10" ConnectionString='<%$ ConnectionStrings:BI_INDEX %>' ProviderName='<%$ ConnectionStrings:BI_INDEX.ProviderName %>' SelectCommand='SELECT "ID", "CITIZENSHIP" FROM "CITIZENSHIP"'></asp:SqlDataSource>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                        </Items>
                                                                                                    </dx:LayoutGroup>
                                                                                                    <dx:LayoutGroup Caption="" ColCount="3" GroupBoxDecoration="None">
                                                                                                        <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                                                                            <Breakpoints>
                                                                                                                <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="1" Name="S" />
                                                                                                                <dx:LayoutBreakpoint MaxWidth="600" ColumnCount="2" Name="M" />
                                                                                                                <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="3" Name="L" />
                                                                                                            </Breakpoints>
                                                                                                        </GridSettings>
                                                                                                        <GroupBoxStyle>
                                                                                                            <Caption Font-Bold="true" Font-Size="13" CssClass="groupCaption" />
                                                                                                        </GroupBoxStyle>
                                                                                                        <Items>
                                                                                                            <dx:LayoutItem FieldName="EXPIRY_VISA" Caption="Expiry Of Visa" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxDateEdit ID="ASPxDateEdit6" ClientInstanceName="dateIssued" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="Expiry Of Visa" NullTextStyle-Font-Italic="true" ValidationSettings-RequiredField-IsRequired="true">
                                                                                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                                        </dx:ASPxDateEdit>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="VISA_TYPE" Caption="Visa Type" Name="RemarksBox" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxComboBox runat="server" ID="ASPxComboBox7" ClientInstanceName="Docu_type" DataSourceID="SqlDataSource7" Width="100%" ValueField="ID" TextField="DOCUMENT_TYPE" EnableCallbackMode="true" AllowMouseWheel="false" NullText="Visa Type" NullTextStyle-Font-Italic="true">
                                                                                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                            <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                                                                                                            <SettingsLoadingPanel ImagePosition="Top" />
                                                                                                                        </dx:ASPxComboBox>
                                                                                                                        <asp:SqlDataSource runat="server" ID="SqlDataSource7" ConnectionString='<%$ ConnectionStrings:BI_INDEX %>' ProviderName='<%$ ConnectionStrings:BI_INDEX.ProviderName %>' SelectCommand='SELECT "ID", "DOCUMENT_TYPE" FROM "VISA_TYPE"'></asp:SqlDataSource>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="PASSPORT_NO" Caption="Passport No." CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox20" Text="" NullText="Passport Number" NullTextStyle-Font-Italic="true">
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="PASSPORT_ISSUANCE" Caption="Passport Place Issuance" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxComboBox runat="server" ID="ASPxComboBox9" Width="100%" DataSourceID="SqlDataSource9" ValueField="Alpha3Code" TextField="Country" EnableCallbackMode="true" AllowMouseWheel="false" NullText="Nationality" NullTextStyle-Font-Italic="true">
                                                                                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                            <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                                                                                                            <SettingsLoadingPanel ImagePosition="Top" />
                                                                                                                        </dx:ASPxComboBox>
                                                                                                                        <asp:SqlDataSource runat="server" ID="SqlDataSource9" ConnectionString='<%$ ConnectionStrings:BI_INDEX %>' ProviderName='<%$ ConnectionStrings:BI_INDEX.ProviderName %>' SelectCommand='SELECT "Alpha3Code", "Country" FROM "LkCountries"'></asp:SqlDataSource>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="PASSPORT_EXPIRY" Caption="Passport Date Expiry" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxDateEdit ID="ASPxDateEdit8" ClientInstanceName="dateIssued" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="Passport Date of Expiry" NullTextStyle-Font-Italic="true">
                                                                                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                                        </dx:ASPxDateEdit>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="NAME_SPOUSE" Caption="Name Of Spouse" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox21" Text="" NullText="Name Of Spouse" NullTextStyle-Font-Italic="true">
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <table>
                                                                                                                            <tr>
                                                                                                                                <td style="padding-right: 20px; padding-top: 10px">
                                                                                                                                    <dx:ASPxButton ID="ASPxButton3" ClientInstanceName="txtbacks" runat="server" Text="&#xf0a8; PREVIOUS INFORMATION" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false">
                                                                                                                                        <ClientSideEvents Click="OnBackEditClick" />
                                                                                                                                    </dx:ASPxButton>
                                                                                                                                </td>
                                                                                                                                <td style="padding-right: 0px; padding-top: 10px">
                                                                                                                                    <dx:ASPxButton ID="ASPxButton4" ClientInstanceName="txtsubmit" runat="server" Text="&#xf0c7; Save Records" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false">
                                                                                                                                        <ClientSideEvents Click="OnsubmitEditClick" />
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
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="col s12 m12 l12 xl12">
                                                                <div class="card" style="border-radius: 5px">
                                                                    <div class="card-header">
                                                                        <span class="card-title">DOCUMENT INFORMATION</span>
                                                                    </div>

                                                                    <div class="card-content">
                                                                        <dx:ASPxPageControl ID="SubDocumentPageControl" ClientInstanceName="SubDocumentPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                                                                            <TabPages>
                                                                                <dx:TabPage Text="Main">
                                                                                    <ContentCollection>
                                                                                        <dx:ContentControl>
                                                                                            <dx:ASPxCallbackPanel ID="DocumentFileUpdate" ClientInstanceName="DocumentFileUpdate" runat="server" OnCallback="DocumentFileUpdate_Callback">
                                                                                                <SettingsLoadingPanel Enabled="false" />
                                                                                                <ClientSideEvents EndCallback="FileUpdateEndCallback" />
                                                                                                <PanelCollection>
                                                                                                    <dx:PanelContent>
                                                                                                        <dx:ASPxFormLayout runat="server" ID="DocumentFile" ClientInstanceName="DocumentFile" Width="100%">
                                                                                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                                                                            <Items>
                                                                                                                <dx:LayoutItem ShowCaption="False" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                                            <h5 style="color: black; text-align: center">DOCUMENT IMAGE</h5>
                                                                                                                            <dx:ASPxGridView ID="FileDocumentGrid" ClientInstanceName="FileDocumentGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnDataBinding="FileDocumentGrid_DataBinding">
                                                                                                                                <ClientSideEvents CustomButtonClick="OnDownloadClick" ToolbarItemClick="OnAddFileClick" />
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

                                                                                                                                <SettingsSearchPanel CustomEditorID="txtSearch2" Delay="1000" />
                                                                                                                                <Columns>
                                                                                                                                    <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false" VisibleIndex="0">
                                                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                                                    <dx:GridViewDataBinaryImageColumn FieldName="FILE_BINARY" Caption="IMAGE PREVIEW" VisibleIndex="1">
                                                                                                                                        <PropertiesBinaryImage ImageHeight="60" ImageWidth="60" EnableServerResize="true"></PropertiesBinaryImage>
                                                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                                    </dx:GridViewDataBinaryImageColumn>
                                                                                                                                    <dx:GridViewDataDateColumn FieldName="BY_DATE" Caption="DATE" VisibleIndex="1">
                                                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                                        <PropertiesDateEdit DisplayFormatString="dddd, dd MMMM yyyy HH:mm:ss"></PropertiesDateEdit>
                                                                                                                                    </dx:GridViewDataDateColumn>
                                                                                                                                    <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                                                                                                                                        <HeaderStyle HorizontalAlign="Center" />
                                                                                                                                        <CustomButtons>
                                                                                                                                            <dx:GridViewCommandColumnCustomButton ID="FileDownload" Text="Download" Visibility="AllDataRows">
                                                                                                                                            </dx:GridViewCommandColumnCustomButton>
                                                                                                                                            <dx:GridViewCommandColumnCustomButton ID="UpdateFile" Text="Update" Visibility="AllDataRows">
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
                                                                                                                                <Toolbars>
                                                                                                                                    <dx:GridViewToolbar Visible="true">
                                                                                                                                        <Items>
                                                                                                                                            <dx:GridViewToolbarItem>
                                                                                                                                                <Template>
                                                                                                                                                    <dx:ASPxButtonEdit ID="txtSearch2" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                                                                    </dx:ASPxButtonEdit>
                                                                                                                                                </Template>
                                                                                                                                            </dx:GridViewToolbarItem>
                                                                                                                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                                                                            <dx:GridViewToolbarItem BeginGroup="true" Name="AddDocument" Text="Add Document" DisplayMode="ImageWithText">
                                                                                                                                                <Image IconID="people_mr_16x16devav"></Image>
                                                                                                                                            </dx:GridViewToolbarItem>
                                                                                                                                            <dx:GridViewToolbarItem BeginGroup="true" Name="CertDocument" Text="Certificate Image" DisplayMode="ImageWithText">
                                                                                                                                                <Image IconID="people_mr_16x16devav"></Image>
                                                                                                                                            </dx:GridViewToolbarItem>
                                                                                                                                            <dx:GridViewToolbarItem BeginGroup="true" Name="InformationLogs" Text="Document Logs" DisplayMode="ImageWithText">
                                                                                                                                                <Image IconID="chart_verticalaxislogscale_16x16"></Image>
                                                                                                                                            </dx:GridViewToolbarItem>
                                                                                                                                        </Items>
                                                                                                                                    </dx:GridViewToolbar>
                                                                                                                                </Toolbars>
                                                                                                                            </dx:ASPxGridView>
                                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                                </dx:LayoutItem>
                                                                                                            </Items>
                                                                                                        </dx:ASPxFormLayout>
                                                                                                    </dx:PanelContent>
                                                                                                </PanelCollection>
                                                                                            </dx:ASPxCallbackPanel>


                                                                                        </dx:ContentControl>
                                                                                    </ContentCollection>
                                                                                </dx:TabPage>
                                                                                <dx:TabPage Text="Cert">
                                                                                    <ContentCollection>
                                                                                        <dx:ContentControl>
                                                                                            <dx:ASPxCallbackPanel ID="CertificateFileUpdate" ClientInstanceName="CertificateFileUpdate" runat="server" OnCallback="CertificateFileUpdate_Callback">
                                                                                                <SettingsLoadingPanel Enabled="false" />
                                                                                                <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Saving File.....'); LoadingPanel.Show();}" EndCallback="function(s,e){LoadingPanel.Hide();CertificateInfo.Hide();}" />
                                                                                                <PanelCollection>
                                                                                                    <dx:PanelContent>
                                                                                                        <dx:ASPxCallbackPanel ID="CertDocumentUpdate" ClientInstanceName="CertDocumentUpdate" runat="server" OnCallback="CertDocumentUpdate_Callback">
                                                                                                            <SettingsLoadingPanel Enabled="false" />
                                                                                                            <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Saving Changes.....'); LoadingPanel.Show();}" EndCallback="onCertUpdateEndCallback" />
                                                                                                            <PanelCollection>
                                                                                                                <dx:PanelContent>
                                                                                                                    <dx:ASPxFormLayout runat="server" ID="CertificateFile" ClientInstanceName="CertificateFile" Width="100%">
                                                                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                                                                                        <Items>
                                                                                                                            <dx:LayoutItem ShowCaption="False" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                                        <h5 style="color: black; text-align: center">CERTIFICATE IMAGE</h5>
                                                                                                                                        <dx:ASPxGridView ID="CertificateGrid" ClientInstanceName="CertificateGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnDataBinding="CertificateGrid_DataBinding">
                                                                                                                                            <ClientSideEvents CustomButtonClick="OnCertFileDownload" ToolbarItemClick="OnaddCertDocumentFile" />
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

                                                                                                                                            <SettingsSearchPanel CustomEditorID="txtSearch3" Delay="1000" />
                                                                                                                                            <Columns>
                                                                                                                                                <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false" VisibleIndex="0">
                                                                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                                                </dx:GridViewDataTextColumn>
                                                                                                                                                <dx:GridViewDataBinaryImageColumn FieldName="FILE_BLOB1" Caption="FRONT IMAGE" VisibleIndex="1">
                                                                                                                                                    <PropertiesBinaryImage ImageHeight="60" ImageWidth="60" EnableServerResize="true"></PropertiesBinaryImage>
                                                                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                                                </dx:GridViewDataBinaryImageColumn>
                                                                                                                                                <dx:GridViewDataBinaryImageColumn FieldName="FILE_BLOB2" Caption="BACK IMAGE" VisibleIndex="2">
                                                                                                                                                    <PropertiesBinaryImage ImageHeight="60" ImageWidth="60" EnableServerResize="true"></PropertiesBinaryImage>
                                                                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                                                </dx:GridViewDataBinaryImageColumn>
                                                                                                                                                <dx:GridViewDataDateColumn FieldName="BY_DATE" Caption="DATE" VisibleIndex="3">
                                                                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                                                    <PropertiesDateEdit DisplayFormatString="dddd, dd MMMM yyyy HH:mm:ss"></PropertiesDateEdit>
                                                                                                                                                </dx:GridViewDataDateColumn>
                                                                                                                                                <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="4">
                                                                                                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                                                                                                    <CustomButtons>

                                                                                                                                                        <dx:GridViewCommandColumnCustomButton ID="CertUpdateFile" Text="Update" Visibility="AllDataRows">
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
                                                                                                                                            <Toolbars>
                                                                                                                                                <dx:GridViewToolbar Visible="true">
                                                                                                                                                    <Items>
                                                                                                                                                        <dx:GridViewToolbarItem>
                                                                                                                                                            <Template>
                                                                                                                                                                <dx:ASPxButtonEdit ID="txtSearch3" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                                                                                </dx:ASPxButtonEdit>
                                                                                                                                                            </Template>
                                                                                                                                                        </dx:GridViewToolbarItem>
                                                                                                                                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                                                                                        <dx:GridViewToolbarItem BeginGroup="true" Name="AddDocument" Text="Add File" DisplayMode="ImageWithText">
                                                                                                                                                            <Image IconID="people_mr_16x16devav"></Image>
                                                                                                                                                        </dx:GridViewToolbarItem>
                                                                                                                                                        <dx:GridViewToolbarItem BeginGroup="true" Name="ProfileDocument" Text="Profile Document" DisplayMode="ImageWithText">
                                                                                                                                                            <Image IconID="people_mr_16x16devav"></Image>
                                                                                                                                                        </dx:GridViewToolbarItem>
                                                                                                                                                        <dx:GridViewToolbarItem BeginGroup="true" Name="InformationLogs" Text="Document Logs" DisplayMode="ImageWithText">
                                                                                                                                                            <Image IconID="chart_verticalaxislogscale_16x16"></Image>
                                                                                                                                                        </dx:GridViewToolbarItem>
                                                                                                                                                    </Items>
                                                                                                                                                </dx:GridViewToolbar>
                                                                                                                                            </Toolbars>
                                                                                                                                        </dx:ASPxGridView>
                                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                                            </dx:LayoutItem>
                                                                                                                        </Items>
                                                                                                                    </dx:ASPxFormLayout>
                                                                                                                </dx:PanelContent>
                                                                                                            </PanelCollection>
                                                                                                        </dx:ASPxCallbackPanel>
                                                                                                    </dx:PanelContent>
                                                                                                </PanelCollection>
                                                                                            </dx:ASPxCallbackPanel>

                                                                                        </dx:ContentControl>
                                                                                    </ContentCollection>
                                                                                </dx:TabPage>
                                                                                <dx:TabPage Text="Sub">
                                                                                    <ContentCollection>
                                                                                        <dx:ContentControl>
                                                                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout3" ClientInstanceName="DocumentFile" Width="100%">
                                                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                                                                <Items>
                                                                                                    <dx:LayoutItem ShowCaption="False" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="Medium" CaptionStyle-Font-Bold="true">
                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                <dx:ASPxLabel ID="ASPxLabel10" Text="LOGS INFORMATION" runat="server" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                    </dx:LayoutItem>
                                                                                                    <dx:LayoutItem ShowCaption="False" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                <dx:ASPxGridView ID="InformationLogs" ClientInstanceName="InformationLogs" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" Paddings-PaddingTo="20px" OnDataBinding="InformationLogs_DataBinding">
                                                                                                                    <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Logs....." />
                                                                                                                    <ClientSideEvents ToolbarItemClick="onDocumentBack" />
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

                                                                                                                    <SettingsSearchPanel CustomEditorID="txtSearch4" Delay="1000" />
                                                                                                                    <Columns>
                                                                                                                        <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false" VisibleIndex="0">
                                                                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                        </dx:GridViewDataTextColumn>
                                                                                                                        <dx:GridViewDataTextColumn FieldName="BY_FULLNAME" Caption="FULLNAME" VisibleIndex="1">
                                                                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                        </dx:GridViewDataTextColumn>
                                                                                                                        <dx:GridViewDataDateColumn FieldName="BY_DATE" Caption="DATE" VisibleIndex="1">
                                                                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                            <PropertiesDateEdit DisplayFormatString="dddd, dd MMMM yyyy HH:mm:ss"></PropertiesDateEdit>
                                                                                                                        </dx:GridViewDataDateColumn>
                                                                                                                    </Columns>
                                                                                                                    <Styles>
                                                                                                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                                                    </Styles>
                                                                                                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                                                    </SettingsPager>
                                                                                                                    <Toolbars>
                                                                                                                        <dx:GridViewToolbar Visible="true">
                                                                                                                            <Items>
                                                                                                                                <dx:GridViewToolbarItem>
                                                                                                                                    <Template>
                                                                                                                                        <dx:ASPxButtonEdit ID="txtSearch4" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                                                        </dx:ASPxButtonEdit>
                                                                                                                                    </Template>
                                                                                                                                </dx:GridViewToolbarItem>
                                                                                                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                                                                <dx:GridViewToolbarItem BeginGroup="true" Name="BackDocument" Text="Document File" DisplayMode="ImageWithText">
                                                                                                                                    <Image IconID="people_mr_16x16devav"></Image>
                                                                                                                                </dx:GridViewToolbarItem>
                                                                                                                                <dx:GridViewToolbarItem BeginGroup="true" Name="ProfileDocument" Text="Profile Document" DisplayMode="ImageWithText">
                                                                                                                                    <Image IconID="people_mr_16x16devav"></Image>
                                                                                                                                </dx:GridViewToolbarItem>

                                                                                                                            </Items>
                                                                                                                        </dx:GridViewToolbar>
                                                                                                                    </Toolbars>
                                                                                                                </dx:ASPxGridView>
                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                    </dx:LayoutItem>
                                                                                                </Items>
                                                                                            </dx:ASPxFormLayout>
                                                                                        </dx:ContentControl>
                                                                                    </ContentCollection>
                                                                                </dx:TabPage>



                                                                            </TabPages>
                                                                        </dx:ASPxPageControl>
                                                                    </div>
                                                                </div>

                                                            </div>
                                                        </dx:PanelContent>
                                                    </PanelCollection>
                                                </dx:ASPxCallbackPanel>
                                            </dx:PanelContent>
                                        </PanelCollection>
                                    </dx:ASPxCallbackPanel>
                                </div>
                            </div>
                        </div>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
        </TabPages>
    </dx:ASPxPageControl>
    <%-- ADD RECORDS POPUP --%>
    <dx:ASPxPopupControl ID="addrecords" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="false" ShowFooter="false"
        PopupHorizontalAlign="Center" PopupVerticalAlign="Above" ClientInstanceName="addrecords"
        HeaderText="&#xf129; Document Information" HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="1000px" />
        <ClientSideEvents PopUp="onPopupView" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="ProfileInformation" ClientInstanceName="ProfileInformation" runat="server" OnCallback="ProfileInformation_Callback">
                    <ClientSideEvents EndCallback="OnSubmitEnd" BeginCallback="function(s,e){ LoadingPanel.SetText('Saving Information.....'); LoadingPanel.Show();}" />
                    <SettingsLoadingPanel Enabled="false" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxPageControl ID="PopupPersonalInformation" ClientInstanceName="PopupPersonalInformation" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                                <TabPages>
                                    <dx:TabPage Text="PopupProfileInformation" Name="iValidProfile">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <dx:ASPxFormLayout runat="server" ID="ApplicationDetails" ClientInstanceName="ApplicationDetails" Width="100%">
                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                    <Items>
                                                        <dx:LayoutGroup Caption="Person Information" ColCount="3" GroupBoxDecoration="HeadingLine">
                                                            <Items>
                                                                <dx:LayoutItem Caption="SSRN" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxTextBox runat="server" ID="tblssrn" Text="" NullText="SSRN" NullTextStyle-Font-Italic="true">
                                                                            </dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true"></dx:LayoutItem>
                                                                <dx:LayoutItem Caption="" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true"></dx:LayoutItem>
                                                            </Items>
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
                                                                <dx:LayoutItem Caption="First Name" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxTextBox runat="server" ID="ASPxTextBox1" Text="" NullText="First Name" NullTextStyle-Font-Italic="true" EncodeHtml="false" EnableClientSideAPI="True">
                                                                                <ValidationSettings SetFocusOnError="True" Display="Dynamic" ErrorTextPosition="Bottom" ValidationGroup="iValidProfile">
                                                                                    <RequiredField IsRequired="True" ErrorText="First Name Required" />
                                                                                </ValidationSettings>
                                                                            </dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Middle Name" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxTextBox runat="server" ID="ASPxTextBox2" Text="" NullText="Middle Name" NullTextStyle-Font-Italic="true">
                                                                            </dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Last Name" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxTextBox runat="server" ID="ASPxTextBox3" Text="" NullText="Last Name" NullTextStyle-Font-Italic="true">
                                                                                <ValidationSettings SetFocusOnError="true" ValidationGroup="iValidProfile" Display="Dynamic" ErrorTextPosition="Bottom">
                                                                                    <RequiredField IsRequired="true" ErrorText="Last Name Required" />
                                                                                </ValidationSettings>
                                                                            </dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Gender" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxComboBox runat="server" ID="btngender" ClientInstanceName="btngender" Width="100%" DataSourceID="gendersql" ValueField="ID" TextField="GENDER" EnableCallbackMode="true" AllowMouseWheel="false" NullText="Gender" NullTextStyle-Font-Italic="true">
                                                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                                                                <SettingsLoadingPanel ImagePosition="Top" />
                                                                            </dx:ASPxComboBox>
                                                                            <asp:SqlDataSource runat="server" ID="gendersql" ConnectionString='<%$ ConnectionStrings:BI_INDEX %>' ProviderName='<%$ ConnectionStrings:BI_INDEX.ProviderName %>' SelectCommand='SELECT "ID", "GENDER" FROM "GENDER"'></asp:SqlDataSource>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Nationality" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxComboBox runat="server" ID="ASPxComboBox1" ClientInstanceName="NationalityAddRecord" Width="100%" DataSourceID="SqlDataSource1" ValueField="Alpha3Code" TextField="Nationality" EnableCallbackMode="true" AllowMouseWheel="false" NullText="Nationality" NullTextStyle-Font-Italic="true">
                                                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                <ClientSideEvents SelectedIndexChanged="OnDropDownSelect" />
                                                                                <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                                                                <SettingsLoadingPanel ImagePosition="Top" />
                                                                                <ValidationSettings SetFocusOnError="true" ValidationGroup="iValidProfile" Display="Dynamic" ErrorTextPosition="Bottom">
                                                                                    <RequiredField IsRequired="true" ErrorText="Nationality Required" />
                                                                                </ValidationSettings>
                                                                            </dx:ASPxComboBox>
                                                                            <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:BI_INDEX %>' ProviderName='<%$ ConnectionStrings:BI_INDEX.ProviderName %>' SelectCommand='SELECT "Alpha3Code", "Nationality" FROM "LkCountries"'></asp:SqlDataSource>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Civil Status" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxComboBox runat="server" ID="ASPxComboBox4" ClientInstanceName="CivilStatus" Width="100%" DataSourceID="SqlDataSource2" ValueField="ID" TextField="CIVIL_STATUS" EnableCallbackMode="true" AllowMouseWheel="false" NullText="Civil Status" NullTextStyle-Font-Italic="true">
                                                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                                                                <SettingsLoadingPanel ImagePosition="Top" />
                                                                            </dx:ASPxComboBox>
                                                                            <asp:SqlDataSource runat="server" ID="SqlDataSource2" ConnectionString='<%$ ConnectionStrings:BI_INDEX %>' ProviderName='<%$ ConnectionStrings:BI_INDEX.ProviderName %>' SelectCommand='SELECT "ID", "CIVIL_STATUS" FROM "CIVIL_STATUS"'></asp:SqlDataSource>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Birth Date" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxDateEdit ID="ASPxDateEdit1" ClientInstanceName="dateIssued" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="Birth Place" NullTextStyle-Font-Italic="true">
                                                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                <ValidationSettings SetFocusOnError="true" ValidationGroup="iValidProfile" Display="Dynamic" ErrorTextPosition="Bottom">
                                                                                    <RequiredField IsRequired="true" ErrorText="Birth Date Required" />
                                                                                </ValidationSettings>
                                                                            </dx:ASPxDateEdit>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Birth Place" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" ColumnSpan="2">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxTextBox runat="server" ID="ASPxTextBox6" Text="" NullText="Birthd Place" NullTextStyle-Font-Italic="true">
                                                                            </dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem Caption="Address" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" ColumnSpan="3">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxTextBox runat="server" ID="ASPxTextBox4" Text="" NullText="Address" NullTextStyle-Font-Italic="true">
                                                                            </dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxLabel ID="warninglbl" runat="server" Text="*Fill Out The Necessary Fields." Enabled="false" Font-Bold="true" Font-Size="Medium">
                                                                                <DisabledStyle ForeColor="Red"></DisabledStyle>
                                                                            </dx:ASPxLabel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <table>
                                                                                <tr>
                                                                                    <td style="padding-right: 0px; padding-top: 10px">
                                                                                        <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="txtComplete" runat="server" Text="&#xf0a9; NEXT INFORMATION" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" ValidationGroup="iValidProfile">
                                                                                            <ClientSideEvents Click="OnNextClick" />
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
                                    <dx:TabPage Text="PopupDocumentInformation" Name="iValidProfile">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout1" ClientInstanceName="DocumentDetails" Width="100%">
                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                    <Items>
                                                        <dx:LayoutGroup Caption="Document Information" ColCount="3" GroupBoxDecoration="HeadingLine">
                                                            <GridSettings StretchLastItem="false" ChangeCaptionLocationAtWidth="660">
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
                                                                <dx:LayoutItem Caption="ACR NO." Name="ACR_FIELDNAME" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxTextBox runat="server" ID="ASPxTextBox12" ClientInstanceName="tblacrnumber" Text="" NullText="ACR Number" NullTextStyle-Font-Italic="true">
                                                                            </dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="ICR NO." Name="ICR_FIELDNAME" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxTextBox runat="server" ID="ASPxTextBox13" ClientInstanceName="tblicrnumber" Text="" NullText="ICR Number" NullTextStyle-Font-Italic="true">
                                                                            </dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Identification Certificate NO." Name="IC_FIELDNAME" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxTextBox runat="server" ID="ASPxTextBox5" ClientInstanceName="tblcertificate" Text="" NullText="Identification Certificate NO." NullTextStyle-Font-Italic="true">
                                                                            </dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Nature of Citizenship" Name="NATURE_FIELDNAME" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" ColumnSpan="1" RowSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxComboBox runat="server" ID="tblNature" ClientInstanceName="tblNature" Width="100%" ValueField="ID" TextField="CITIZENSHIP" EnableCallbackMode="true" AllowMouseWheel="false" NullText="Nature of Citizenship" NullTextStyle-Font-Italic="true" DataSourceID="NatureOfCitizenship">
                                                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                                                                <SettingsLoadingPanel ImagePosition="Top" />
                                                                            </dx:ASPxComboBox>
                                                                            <asp:SqlDataSource runat="server" ID="NatureOfCitizenship" ConnectionString='<%$ ConnectionStrings:BI_INDEX %>' ProviderName='<%$ ConnectionStrings:BI_INDEX.ProviderName %>' SelectCommand='SELECT "ID", "CITIZENSHIP" FROM "CITIZENSHIP"'></asp:SqlDataSource>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>

                                                        <dx:LayoutGroup Caption="" ColCount="3" GroupBoxDecoration="HeadingLine">
                                                            <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                                <Breakpoints>
                                                                    <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="1" Name="S" />
                                                                    <dx:LayoutBreakpoint MaxWidth="600" ColumnCount="2" Name="M" />
                                                                    <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="3" Name="L" />
                                                                </Breakpoints>
                                                            </GridSettings>
                                                            <GroupBoxStyle>
                                                                <Caption Font-Bold="true" Font-Size="13" CssClass="groupCaption" />
                                                            </GroupBoxStyle>
                                                            <Items>
                                                                <dx:LayoutItem Caption="Expiry Of Visa" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxDateEdit ID="ASPxDateEdit3" ClientInstanceName="dateIssued" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="Expiry Of Visa" NullTextStyle-Font-Italic="true">
                                                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                <ValidationSettings SetFocusOnError="true" ValidationGroup="iValidProfile" Display="Dynamic" ErrorTextPosition="Bottom">
                                                                                    <RequiredField IsRequired="true" ErrorText="Expiry Of Visa Required" />
                                                                                </ValidationSettings>
                                                                            </dx:ASPxDateEdit>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Visa Type" Name="RemarksBox" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxComboBox runat="server" ID="ASPxComboBox3" ClientInstanceName="Docu_type" DataSourceID="SqlDataSource3" Width="100%" ValueField="ID" TextField="DOCUMENT_TYPE" EnableCallbackMode="true" AllowMouseWheel="false" NullText="Visa Type" NullTextStyle-Font-Italic="true">
                                                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                                                                <SettingsLoadingPanel ImagePosition="Top" />
                                                                            </dx:ASPxComboBox>
                                                                            <asp:SqlDataSource runat="server" ID="SqlDataSource3" ConnectionString='<%$ ConnectionStrings:BI_INDEX %>' ProviderName='<%$ ConnectionStrings:BI_INDEX.ProviderName %>' SelectCommand='SELECT "ID", "DOCUMENT_TYPE" FROM "VISA_TYPE"'></asp:SqlDataSource>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Passport No." CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxTextBox runat="server" ID="ASPxTextBox7" Text="" NullText="Passport Number" NullTextStyle-Font-Italic="true">
                                                                            </dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Passport Place Issuance" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxComboBox runat="server" ID="ASPxComboBox8" Width="100%" DataSourceID="SqlDataSource8" ValueField="Alpha3Code" TextField="Country" EnableCallbackMode="true" AllowMouseWheel="false" NullText="Nationality" NullTextStyle-Font-Italic="true">
                                                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                                                                <SettingsLoadingPanel ImagePosition="Top" />
                                                                            </dx:ASPxComboBox>
                                                                            <asp:SqlDataSource runat="server" ID="SqlDataSource8" ConnectionString='<%$ ConnectionStrings:BI_INDEX %>' ProviderName='<%$ ConnectionStrings:BI_INDEX.ProviderName %>' SelectCommand='SELECT "Alpha3Code", "Country" FROM "LkCountries"'></asp:SqlDataSource>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Passport Date Expiry" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxDateEdit ID="ASPxDateEdit5" ClientInstanceName="dateIssued" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="Passport Date of Expiry" NullTextStyle-Font-Italic="true">
                                                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                <ValidationSettings SetFocusOnError="true" ValidationGroup="iValidProfile" Display="Dynamic" ErrorTextPosition="Bottom">
                                                                                    <RequiredField IsRequired="true" ErrorText="Passport Expiry Required" />
                                                                                </ValidationSettings>
                                                                            </dx:ASPxDateEdit>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Name Of Spouse" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxTextBox runat="server" ID="ASPxTextBox8" Text="" NullText="Name Of Spouse" NullTextStyle-Font-Italic="true">
                                                                            </dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="File Upload" Name="RemarksBox" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" ColumnSpan="3">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxUploadControl ID="ASPxUploadControl1" runat="server" AutoStartUpload="true" UploadMode="Auto" OnFileUploadComplete="FileUploader_FileUploadComplete" AdvancedModeSettings-EnableMultiSelect="true">
                                                                                <ClientSideEvents FileUploadComplete="function(s,e){ lblrecordname.SetText('Files Uploaded'); }" />
                                                                                <AdvancedModeSettings EnableMultiSelect="True" EnableFileList="True" EnableDragAndDrop="True" />
                                                                            </dx:ASPxUploadControl>
                                                                            <dx:ASPxLabel ID="ASPxLabel2" runat="server" ClientInstanceName="lblrecordname" ForeColor="Red"></dx:ASPxLabel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxLabel ID="ASPxLabel3" runat="server" Text="*Fill Out The Necessary Fields." Enabled="false" Font-Bold="true" Font-Size="Medium">
                                                                                <DisabledStyle ForeColor="Red"></DisabledStyle>
                                                                            </dx:ASPxLabel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem ShowCaption="False" Width="100%" HorizontalAlign="Right">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <table>
                                                                                <tr>
                                                                                    <td style="padding-right: 10px; padding-top: 10px">
                                                                                        <dx:ASPxButton ID="txtComplete" ClientInstanceName="txtbacks" runat="server" Text="&#xf0a8; PREVIOUS INFORMATION" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false">
                                                                                            <ClientSideEvents Click="OnBackClick" />
                                                                                        </dx:ASPxButton>
                                                                                    </td>
                                                                                    <td style="padding-right: 0px; padding-top: 10px">
                                                                                        <dx:ASPxButton ID="txtDecline" ClientInstanceName="txtsubmit" runat="server" Text="&#xf0fe; Add Record" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false">
                                                                                            <ClientSideEvents Click="OnSubmitClick" />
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
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <%-- DOCU FILE UPLOAD --%>
    <dx:ASPxPopupControl ID="DocuFilePopup" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="DocuFilePopup" ShowFooter="true"
        ShowCloseButton="true"
        HeaderText="DOCUMENT UPLOAD" HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="450px" />
        <ClientSideEvents PopUp="function(s,e){lblfileUpload.SetText('');}" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="NewUploadFileCallback" ClientInstanceName="NewUploadFileCallback" runat="server" OnCallback="NewUploadFileCallback_Callback">
                    <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Uploading Files.....'); LoadingPanel.Show();}" EndCallback="function(s,e){LoadingPanel.Hide(); FileDocumentGrid.Refresh(); DocuFilePopup.Hide(); }" />
                    <SettingsLoadingPanel Enabled="false" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout10" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                <Items>
                                    <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="16" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center" Width="100%">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxLabel ID="ASPxLabel6" runat="server" ClientVisible="true" Text="*Select Multiple Files To Be Uploaded*" ForeColor="Red" Font-Bold="true" Visible="true">
                                                        </dx:ASPxLabel>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center" Width="100%">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxLabel ID="ASPxLabel7" runat="server" ClientVisible="true" Text="*Click Browse to Select File *" ForeColor="Red" Font-Bold="true" Visible="true">
                                                        </dx:ASPxLabel>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem ShowCaption="False">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxUploadControl ID="ASPxUploadControl2" runat="server" AutoStartUpload="true" UploadMode="Auto" OnFileUploadComplete="FileUploader_FileUploadComplete" AdvancedModeSettings-EnableMultiSelect="true" Paddings-PaddingBottom="5px">
                                                            <ClientSideEvents FileUploadComplete="function(s,e){lblfileUpload.SetText('File Uploaded');}" />
                                                            <AdvancedModeSettings EnableMultiSelect="false" EnableFileList="True" EnableDragAndDrop="True" />
                                                        </dx:ASPxUploadControl>
                                                        <dx:ASPxLabel ID="ASPxLabel1" runat="server" ClientInstanceName="lblfileUpload" ForeColor="Red"></dx:ASPxLabel>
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
            </dx:PopupControlContentControl>
        </ContentCollection>
        <FooterTemplate>
            <dx:ASPxFormLayout runat="server" ID="footerFormLayout" Width="100%" CssClass="clearPaddings" Paddings-PaddingTop="10px">
                <Styles LayoutItem-CssClass="clearPaddings" LayoutGroup-CssClass="clearPaddings" />
                <Items>
                    <dx:LayoutGroup GroupBoxDecoration="None">
                        <Paddings Padding="0" />
                        <Items>
                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxButton ID="TimeLockSubmit" ClientInstanceName="TimeLockSubmit" runat="server" Text="&#xf093; UPLOAD FILE" AutoPostBack="false" CssClass="submitButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Right">
                                            <ClientSideEvents Click="OnnewFileUpload" />
                                        </dx:ASPxButton>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                </Items>
            </dx:ASPxFormLayout>
        </FooterTemplate>
    </dx:ASPxPopupControl>










    <%-- CERT FILE INFORMATION --%>
    <dx:ASPxPopupControl ID="CertificateInfo" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="false" ShowFooter="true"
        PopupHorizontalAlign="Center" PopupVerticalAlign="Above" ClientInstanceName="CertificateInfo"
        HeaderText="Certification Information" HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="800px" />
        <ClientSideEvents PopUp="onPopupCert" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallback ID="CertFIleActionCallback" ClientInstanceName="CertFIleActionCallback" runat="server" OnCallback="CertFIleActionCallback_Callback">
                    <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Performing Action.....'); LoadingPanel.Show();}" EndCallback="function(s,e){LoadingPanel.Hide();CertificateInfo.Hide(); CertificateGrid.Refresh();}" />
                </dx:ASPxCallback>
                <dx:ASPxCallbackPanel ID="popupCertificateUpdate" ClientInstanceName="popupCertificateUpdate" runat="server" OnCallback="popupCertificateUpdate_Callback">
                    <SettingsLoadingPanel Enabled="false" />
                    <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Loading Information.....'); LoadingPanel.Show(); }" EndCallback="function(s,e){LoadingPanel.Hide();}" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout5" Width="100%" ColumnCount="2" Paddings-PaddingLeft="10px">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                <Items>
                                    <dx:LayoutItem FieldName="ORMNO" Caption="OR NUMBER MISC" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox runat="server" ID="txtmisc" Text="" NullText="OR NUMBER MISC" NullTextStyle-Font-Italic="true" EncodeHtml="false" EnableClientSideAPI="True">
                                                    <ValidationSettings SetFocusOnError="True" Display="Dynamic" ErrorTextPosition="Bottom" ValidationGroup="CertValidate">
                                                        <RequiredField IsRequired="True" ErrorText="OR Number Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem FieldName="ORMDATE" Caption="OR DATE" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxDateEdit ID="ordatemisc" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="OR Misc Date" NullTextStyle-Font-Italic="true">
                                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                    <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                    <ValidationSettings SetFocusOnError="True" Display="Dynamic" ErrorTextPosition="Bottom" ValidationGroup="CertValidate">
                                                        <RequiredField IsRequired="True" ErrorText="OR Date Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxDateEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem FieldName="ORENO" Caption="OR NUMBER EXPR" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox runat="server" ID="txtexpr" Text="" NullText="OR NUMBER EXPR" NullTextStyle-Font-Italic="true">
                                                    <ValidationSettings SetFocusOnError="True" Display="Dynamic" ErrorTextPosition="Bottom" ValidationGroup="CertValidate">
                                                        <RequiredField IsRequired="True" ErrorText="OR Number Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem FieldName="OREDATE" Caption="OR DATE" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxDateEdit ID="ordateexpr" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="OR Expr Date" NullTextStyle-Font-Italic="true">
                                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                    <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                    <ValidationSettings SetFocusOnError="True" Display="Dynamic" ErrorTextPosition="Bottom" ValidationGroup="CertValidate">
                                                        <RequiredField IsRequired="True" ErrorText="OR Date Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxDateEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="FILE FRONT/BACK IMAGE" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxUploadControl ID="CertificateUploadControl" runat="server" AutoStartUpload="true" UploadMode="Auto" OnFileUploadComplete="CertificateUploadControl_FileUploadComplete" AdvancedModeSettings-EnableMultiSelect="true" Paddings-PaddingBottom="5px">
                                                    <ClientSideEvents FileUploadComplete="function(s,e){CertLblUpload.SetText('File Uploaded');CertLblUpload.SetVisible(true);}" />
                                                    <AdvancedModeSettings EnableMultiSelect="false" EnableFileList="True" EnableDragAndDrop="True" />
                                                </dx:ASPxUploadControl>
                                                <dx:ASPxLabel ID="ASPxLabel4" runat="server" ClientInstanceName="CertLblUpload" ForeColor="Red" ClientVisible="false"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>
                            </dx:ASPxFormLayout>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
        <FooterTemplate>
            <dx:ASPxFormLayout runat="server" ID="footerFormLayout" Width="100%" CssClass="clearPaddings">
                <Styles LayoutItem-CssClass="clearPaddings" LayoutGroup-CssClass="clearPaddings" />
                <Items>
                    <dx:LayoutGroup GroupBoxDecoration="None">
                        <Paddings Padding="0" />
                        <Items>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="buttonsContainer">
                                            <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="txtDecline" CssClass="submitButton" runat="server" Text="&#xf14a; SUBMIT INFORMATION" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" ValidationGroup="CertValidate">
                                                <ClientSideEvents Click="OnFileCertUpload" />
                                            </dx:ASPxButton>
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                </Items>
            </dx:ASPxFormLayout>
        </FooterTemplate>
    </dx:ASPxPopupControl>
    <dx:ASPxLoadingPanel ID="LoadingPanel" runat="server" ClientInstanceName="LoadingPanel" Modal="true" Width="10%" LoadingDivStyle-Opacity="50" ImagePosition="Left" ImageSpacing="10px" />

</asp:Content>
