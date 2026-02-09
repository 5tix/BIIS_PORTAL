<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="index-report-generate.aspx.cs" Inherits="BIIS_PORTAL.Index_Digitization.Admin.index_report_generate" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        var DocumentID = null;
        function onDetailsClick(s, e) {
            if (e.buttonID == 'DETAILS') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnDetailsValues);
            }
        }
        function OnDetailsValues(values) {
            //alert(values);
            DocumentID = values;
            PersonalInformation.PerformCallback(values);
            var indexTab = (ReviewingPageControl.GetActiveTab()).index;
            ReviewingPageControl.SetActiveTab(ReviewingPageControl.GetTab(indexTab + 1));
        }
        function OnNextEditClick(s, e) {
            var indexTab = (EditPersonalInformation.GetActiveTab()).index;
            EditPersonalInformation.SetActiveTab(EditPersonalInformation.GetTab(indexTab + 1));
        }
        function OnBackEditClick(s, e) {
            var indexTab = (EditPersonalInformation.GetActiveTab()).index;
            EditPersonalInformation.SetActiveTab(EditPersonalInformation.GetTab(indexTab - 1));
        }
        function onBackClick() {
            var indexTab = (ReviewingPageControl.GetActiveTab()).index;
            ReviewingPageControl.SetActiveTab(ReviewingPageControl.GetTab(indexTab - 1));
        }
        function OnDownloadClick(s, e) {
            switch (e.buttonID) {
                case 'FileDownload':
                    var rowVisibleIndex = e.visibleIndex;
                    var rowKeyValue = s.GetRowKey(rowVisibleIndex);
                    window.open('../Admin/download-attachment.aspx?ID=' + rowKeyValue + '&Action=Download', '_parent');
                    break;
                default:
                    break;
            }
        }
        function onGenerateClick(s, e) {
            if (e.item.name == "GenerateDocument") {
                if (confirm("Press OK to Confirm"))
                    window.open('/index-digitization/admin/index-report.aspx?ReportID=' + DocumentID + '&Page=Report' + '&Generate=0', '_blank', "toolbar=yes,scrollbars=yes,resizable=yes,top=500,left=500,width=1000,height=800");
            }
            if (e.item.name == "GenerateWithCertDocument") {
                if (confirm("Press OK to Confirm"))
                    window.open('/index-digitization/admin/index-report.aspx?ReportID=' + DocumentID + '&Page=Report' + '&Generate=1', '_blank', "toolbar=yes,scrollbars=yes,resizable=yes,top=500,left=500,width=1000,height=800");
            }
        }
        function PersonalInformationEndcallback() {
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


            LoadingPanel.Hide();
        }
    </script>
    <style type="text/css">
        .dxmLite_MaterialCompact .dxctToolbar_MaterialCompact.dxm-main.dxmtb {
            background - color: #fcfcfc !important;
        }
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
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="1">
        <div class="row">
            <div class="col s12">
                <dx:ASPxPageControl ID="ReviewingPageControl" ClientInstanceName="ReviewingPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                    <TabPages>
                        <dx:TabPage Text="Main">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <h4 style="color: black; text-align: center">INDEX - DIGITIZATION</h4>
                                    <h5 style="color: black; text-align: center">REPORT GENERATE SYSTEM</h5>
                                    <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID">
                                        <ClientSideEvents CustomButtonClick="onDetailsClick" />
                                        <Settings ShowFilterRow="false" />
                                        <SettingsText EmptyDataRow="--- No records found! ---" />
                                        <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" AllowEllipsisInText="true" />
                                        <Settings ColumnMinWidth="90" ShowHeaderFilterButton="true" />
                                        <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" FileName="APPLICATION" Landscape="true" PaperKind="Folio" MaxColumnWidth="135" BottomMargin="0" TopMargin="0" RightMargin="0" LeftMargin="0" />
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
                                                <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="1">
                                                <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                                <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataComboBoxColumn FieldName="CIVIL_STATUS" Caption="CIVIL STATUS" Visible="true" VisibleIndex="2">
                                                         <Settings AllowAutoFilter="true" />
                                                 <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                                <PropertiesComboBox DataSourceID="CivilStatusData" ValueField="CIVIL_STATUS" TextField="CIVIL_STATUS" ValueType="System.String"></PropertiesComboBox>
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                            </dx:GridViewDataComboBoxColumn>
                                            <dx:GridViewDataComboBoxColumn FieldName="NATIONALITY" Caption="NATIONALITY" Visible="true" VisibleIndex="3">
                                                <Settings AllowAutoFilter="true" />
                                                 <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                                <PropertiesComboBox DataSourceID="NationalityData" ValueType="System.String" TextField="Nationality"></PropertiesComboBox>
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                            </dx:GridViewDataComboBoxColumn>
                                            <dx:GridViewDataComboBoxColumn FieldName="VISA_TYPE" Caption="VISA TYPE" Visible="true" VisibleIndex="5">
                                                          <Settings AllowAutoFilter="true" />
                                                 <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                                <PropertiesComboBox DataSourceID="VisatypeData" TextField="DOCUMENT_TYPE" ValueType="System.String"></PropertiesComboBox>
                                                <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                                <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                            </dx:GridViewDataComboBoxColumn>
                                            <dx:GridViewDataComboBoxColumn FieldName="CITIZENSHIP" Caption="CITIZENSHIP" Visible="true" VisibleIndex="6">
                                                          <Settings AllowAutoFilter="true" />
                                                 <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                                <PropertiesComboBox DataSourceID="NatureOfCitizenship" ValueField="CITIZENSHIP" TextField="CITIZENSHIP" ValueType="System.String"></PropertiesComboBox>
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                            </dx:GridViewDataComboBoxColumn>
                                            <dx:GridViewDataTextColumn FieldName="SSRN" Caption="SSRN" VisibleIndex="7">
                                                <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                                <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ACR_NO" Caption="ACR NUMBER" VisibleIndex="8">
                                                <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                                <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ICR_NO" Caption="ICR_NUMBER" VisibleIndex="8">
                                                <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                                <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="IDENTIFICATION_CERTIFICATE" Caption="IDENTIFICATION CERTIFICATE" VisibleIndex="10">
                                                <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                                <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataComboBoxColumn FieldName="PASSPORT_ISSUANCE" Caption="PASSPORT ISSUANCE" VisibleIndex="11">
                                                <PropertiesComboBox DataSourceID="CountryData" ValueType="System.String" TextField="Country"></PropertiesComboBox>
                                                <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                                <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                            </dx:GridViewDataComboBoxColumn>
                                            <dx:GridViewDataDateColumn FieldName="PASSPORT_EXPIRY" Caption="PASSPORT EXPIRY" VisibleIndex="12">
                                                <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                                <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                                <PropertiesDateEdit DisplayFormatString="dddd, dd MMMM yyyy"></PropertiesDateEdit>
                                            </dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="PASSPORT_NO" Caption="PASSPORT NUMBER" VisibleIndex="13">
                                                <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                                <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="14">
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
                                                            <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..." Height="50px">
                                                            </dx:ASPxButtonEdit>
                                                        </Template>
                                                    </dx:GridViewToolbarItem>
                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" ItemStyle-Height="50px" />
                                                    <dx:GridViewToolbarItem Name="ExportToXLS" BeginGroup="true" Command="ExportToXls" />
                                                    <dx:GridViewToolbarItem Name="ExportToXLSX" Command="ExportToXlsx" />
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                    </dx:ASPxGridView>

                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="sub">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <div class="container">
                                        <div class="row">
                                            <div class="col s12">
                                                <a href="#" onclick="onBackClick()" class="flow-text"><i class="fa fa-long-arrow-left"></i>&nbsp;Back to Main</a>
                                                <dx:ASPxCallbackPanel ID="PersonalInformation" ClientInstanceName="PersonalInformation" runat="server" OnCallback="PersonalInformation_Callback" Paddings-PaddingTop="20px">
                                                    <SettingsLoadingPanel Enabled="false" />
                                                    <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Loading Information.....'); LoadingPanel.Show();}" EndCallback="PersonalInformationEndcallback" />
                                                    <PanelCollection>
                                                        <dx:PanelContent>
                                                            <dx:ASPxRoundPanel ID="trainingdesc" ClientInstanceName="trainingdesc" HeaderText="Personal Information" runat="server" Width="100%" AllowCollapsingByHeaderClick="true" Font-Size="13" Font-Bold="true" ShowCollapseButton="true" Collapsed="false">
                                                                <PanelCollection>
                                                                    <dx:PanelContent>
                                                                        <dx:ASPxPageControl ID="ASPxPageControl1" ClientInstanceName="EditPersonalInformation" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                                                                            <TabPages>
                                                                                <dx:TabPage Text="PopupProfileInformation">
                                                                                    <ContentCollection>
                                                                                        <dx:ContentControl>
                                                                                            <dx:ASPxFormLayout runat="server" ID="Personal_Information_Page" ClientInstanceName="Personal_Information_Page" Width="100%">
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
                                                                                                            <dx:LayoutItem FieldName="FIRSTNAME" Caption="First Name" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox10" Text="" NullText="First Name" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="MIDDLENAME" Caption="Middle Name" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox11" Text="" NullText="Middle Name" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="LASTNAME" Caption="Last Name" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox14" Text="" NullText="Last Name" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="GENDER" Caption="Gender" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                       <dx:ASPxTextBox runat="server" ID="ASPxTextBox4" Text="" NullText="Gender" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="NATIONALITY" Caption="Nationality" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxComboBox runat="server" ID="ASPxComboBox5" ClientInstanceName="Nationality" Width="100%" ValueField="Alpha3Code" TextField="Nationality" EnableCallbackMode="true" AllowMouseWheel="false" NullText="Nationality" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                            <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                                                                                                            <SettingsLoadingPanel ImagePosition="Top" />
                                                                                                                        </dx:ASPxComboBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="CIVIL_STATUS" Caption="Civil Status" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox3" Text="" NullText="Birthd Place" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="BIRTH_DATE" Caption="Birth Date" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" RequiredMarkDisplayMode="Auto">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxDateEdit ID="ASPxDateEdit4" ClientInstanceName="dateIssued" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="Birth Place" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                                        </dx:ASPxDateEdit>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="PLACE_OF_BIRTH" Caption="Birth Place" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" ColumnSpan="2">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox15" Text="" NullText="Birthd Place" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="ADDRESS" Caption="Address" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" ColumnSpan="3">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox16" Text="" NullText="Address" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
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
                                                                                                                                    <dx:ASPxButton ID="ASPxButton2" ClientInstanceName="txtComplete" runat="server" Text="Next" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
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
                                                                                                    <dx:LayoutGroup Caption="Document Information" ColCount="3" GroupBoxDecoration="HeadingLine">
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
                                                                                                            <dx:LayoutItem FieldName="SSRN" Caption="SSRN" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox1" Text="" NullText="SSRN" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="ACR_NO" Name="ACR_FIELDNAME" Caption="ACR NO." CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox17" ClientInstanceName="tblacrnumber1" Text="" NullText="ACR Number" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="ICR_NO" Name="ICR_FIELDNAME" Caption="ICR NO." CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox18" ClientInstanceName="tblicrnumber1" Text="" NullText="ICR Number" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="IDENTIFICATION_CERTIFICATE" Name="IC_FIELDNAME" Caption="Identification Certificate NO." CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox19" ClientInstanceName="tblidentification" Text="" NullText="Identification Certificate NO." NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="CITIZENSHIP" Caption="Nature of Citizenship" Name="NATURE_FIELDNAME" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" ColumnSpan="1" RowSpan="1">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox2" ClientInstanceName="tblidentification" Text="" NullText="Identification Certificate NO." NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                        </dx:ASPxTextBox>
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
                                                                                                            <dx:LayoutItem FieldName="EXPIRY_VISA" Caption="Expiry Of Visa" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxDateEdit ID="ASPxDateEdit6" ClientInstanceName="dateIssued" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="Expiry Of Visa" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                                        </dx:ASPxDateEdit>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="VISA_TYPE" Caption="Visa Type" Name="RemarksBox" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox5" Text="" NullText="Visa Type" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="PASSPORT_NO" Caption="Passport No." CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox20" Text="" NullText="Passport Number" NullTextStyle-Font-Italic="true"  ClientReadOnly="true">
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="PASSPORT_ISSUANCE" Caption="Passport Place Issuance" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                         <dx:ASPxTextBox runat="server" ID="ASPxTextBox6" Text="" NullText="Passport Place Issuance" NullTextStyle-Font-Italic="true"  ClientReadOnly="true">
                                                                                                                        </dx:ASPxTextBox>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="PASSPORT_EXPIRY" Caption="Passport Date Expiry" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxDateEdit ID="ASPxDateEdit8" ClientInstanceName="dateIssued" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="Passport Date of Expiry" NullTextStyle-Font-Italic="true"  ClientReadOnly="true">
                                                                                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                                        </dx:ASPxDateEdit>
                                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                                </LayoutItemNestedControlCollection>
                                                                                                            </dx:LayoutItem>
                                                                                                            <dx:LayoutItem FieldName="NAME_SPOUSE" Caption="Name Of Spouse" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                <LayoutItemNestedControlCollection>
                                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox21" Text="" NullText="Name Of Spouse" NullTextStyle-Font-Italic="true"  ClientReadOnly="true">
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
                                                                                                                                    <dx:ASPxButton ID="ASPxButton3" ClientInstanceName="txtbacks" runat="server" Text="Back" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false">
                                                                                                                                        <ClientSideEvents Click="OnBackEditClick" />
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
                                                            </dx:ASPxRoundPanel>
                                                            <div class="col s12">
                                                                <dx:ASPxFormLayout runat="server" ID="DocumentFile" ClientInstanceName="DocumentFile" Width="100%">
                                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                                    <Items>
                                                                        <dx:LayoutItem ShowCaption="False" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                            <LayoutItemNestedControlCollection>
                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                    <dx:ASPxGridView ID="FileDocumentGrid" ClientInstanceName="FileDocumentGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnDataBinding="FileDocumentGrid_DataBinding">
                                                                                        <ClientSideEvents CustomButtonClick="OnDownloadClick" ToolbarItemClick="onGenerateClick" />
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

                                                                                        <SettingsSearchPanel CustomEditorID="txtSearch1" Delay="1000" />
                                                                                        <Columns>
                                                                                            <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false" VisibleIndex="0">
                                                                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                            </dx:GridViewDataTextColumn>
                                                                                            <dx:GridViewDataBinaryImageColumn FieldName="FILE_BINARY" Caption="IMAGE PREVIEW" VisibleIndex="1">
                                                                                                <PropertiesBinaryImage ImageHeight="60" ImageWidth="60" EnableServerResize="true"></PropertiesBinaryImage>
                                                                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                            </dx:GridViewDataBinaryImageColumn>

                                                                                            <dx:GridViewDataDateColumn FieldName="BY_DATE" Caption="DATE" VisibleIndex="1">
                                                                                                <PropertiesDateEdit DisplayFormatString="dddd, dd MMMM yyyy HH:mm:ss"></PropertiesDateEdit>
                                                                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                            </dx:GridViewDataDateColumn>

                                                                                            <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                                                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                                                <CustomButtons>
                                                                                                    <dx:GridViewCommandColumnCustomButton ID="FileDownload" Text="Download" Visibility="AllDataRows">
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
                                                                                                            <dx:ASPxButtonEdit ID="txtSearch1" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                            </dx:ASPxButtonEdit>
                                                                                                        </Template>
                                                                                                    </dx:GridViewToolbarItem>
                                                                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                                    <dx:GridViewToolbarItem BeginGroup="true" Name="GenerateDocument" Text="Generate Document" DisplayMode="ImageWithText">
                                                                                                        <Image IconID="pdfviewer_documentpdf_svg_16x16"></Image>
                                                                                                    </dx:GridViewToolbarItem>
                                                                                                    <dx:GridViewToolbarItem BeginGroup="true" Name="GenerateWithCertDocument" Text="Generate Certificate Document" DisplayMode="ImageWithText">
                                                                                                        <Image IconID="pdfviewer_documentpdf_svg_16x16"></Image>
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
                                                            </div>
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
            </div>
        </div>
    </div>

    <dx:ASPxLoadingPanel ID="LoadingPanel" runat="server" ClientInstanceName="LoadingPanel" Modal="true" Width="10%" LoadingDivStyle-Opacity="50" ImagePosition="Top" Image-Url="/assets/images/rolling.svg" />
    <asp:SqlDataSource runat="server" ID="VisatypeData" ConnectionString='<%$ ConnectionStrings:BI_INDEX %>' ProviderName='<%$ ConnectionStrings:BI_INDEX.ProviderName %>' SelectCommand='SELECT "ID", "DOCUMENT_TYPE" FROM "VISA_TYPE"'></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="NatureOfCitizenship" ConnectionString='<%$ ConnectionStrings:BI_INDEX %>' ProviderName='<%$ ConnectionStrings:BI_INDEX.ProviderName %>' SelectCommand='SELECT "ID", "CITIZENSHIP" FROM "CITIZENSHIP"'></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="CivilStatusData" ConnectionString='<%$ ConnectionStrings:BI_INDEX %>' ProviderName='<%$ ConnectionStrings:BI_INDEX.ProviderName %>' SelectCommand='SELECT "ID", "CIVIL_STATUS" FROM "CIVIL_STATUS"'></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="NationalityData" ConnectionString='<%$ ConnectionStrings:BI_INDEX %>' ProviderName='<%$ ConnectionStrings:BI_INDEX.ProviderName %>' SelectCommand='SELECT DISTINCT "Nationality" FROM "LkCountries" ORDER BY "Nationality"'></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="CountryData" ConnectionString='<%$ ConnectionStrings:BI_INDEX %>' ProviderName='<%$ ConnectionStrings:BI_INDEX.ProviderName %>' SelectCommand='SELECT DISTINCT "Country" FROM "LkCountries" ORDER BY "Country"'></asp:SqlDataSource>
</asp:Content>
