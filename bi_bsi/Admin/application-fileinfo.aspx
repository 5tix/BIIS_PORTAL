<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="application-fileinfo.aspx.cs" Inherits="BIIS_PORTAL.bi_bsi.Admin.application_fileinfo" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        var DocumentID = null;
        let ApplicationReferenceNo = null;
        let ApplndaicationStatus = null;
        let ApplicationID = null;
        let ServiceID = null;
        let caler = $('#calendar');
        let AppointmentSched = null;
        let ApplicationModel = null;
        function onDetailsClick(s, e) {
            if (e.buttonID == 'DETAILS')
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REFERENCE_NO;SERVICE_ID', OnDetailsValues);
        }
        function OnDetailsValues(values) {
            ApplicationModel = null;
            ApplicationID = values[0];
            ApplicationReferenceNo = values[1];
            ServiceID = values[2];
            var indexTab = (ApprovalPageControl.GetActiveTab()).index;
            ApprovalPageControl.SetActiveTab(ApprovalPageControl.GetTab(indexTab + 1));
            LoadingPanel.SetText('Loading Information.....');
            ApplicationInformationCallback.PerformCallback(values[0]);
        }

        function onBackClick() {
            var indexTab = (ApprovalPageControl.GetActiveTab()).index;
            ApprovalPageControl.SetActiveTab(ApprovalPageControl.GetTab(indexTab - 1));
            var indexTab = (PrincipalInformationControl.GetActiveTab()).index;
            if (indexTab != 0)
                PrincipalInformationControl.SetActiveTab(PrincipalInformationControl.GetTab(indexTab - 1));
        }

        function onComplianceClick() {

        }
        function OnDetailRowExpanding() {

        }
        function OnDetailRowCollapsing() {

        }
        function ApplicationInformationEndCallback() {
            iCardInformation.Refresh();
            LoadingPanel.Hide();
        }
        function onDoubleClickRow() {

        }
        function onNextInformationClick() {
            var indexTab = (PrincipalInformationControl.GetActiveTab()).index;
            if (txtnextInformation.GetText() == " NEXT INFORMATION") {
                PrincipalInformationControl.SetActiveTab(PrincipalInformationControl.GetTab(indexTab + 1));
                txtnextInformation.SetText('&#xf0a8; PREVIOUS INFORMATION');
                txteditInformation.SetVisible(true);
            } else {
                PrincipalInformationControl.SetActiveTab(PrincipalInformationControl.GetTab(indexTab - 1));
                txtnextInformation.SetText(' NEXT INFORMATION');
                txteditInformation.SetVisible(false);
            }
        }
        function onActionButtonClick(s, e) {
            if (e.buttonID == 'Preview')
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnDocumentPreview);
            if (e.buttonID == 'Download')
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentDownload);
            if (e.buttonID == 'CompliedPreview')
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnDocumentPreview);
            if (e.buttonID == 'CompliedDownload')
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentDownload);
        }
        function OnDocumentPreview(values) {
            DocumentPreview.SetContentUrl("../IHandler/DocumentPreview.aspx?Id=" + values + "&DocuType=" + 'Principal');
            DocumentPreview.Show();
        }
        function onDocumentDownload(values) {
            window.open('../IHandler/DocumentDownload.aspx?Id=' + values + "&DocuType=" + 'Principal' + '', '_self');
        }
        function OnDependentActionClick(s, e) {
            if (e.buttonID == 'Preview')
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentPreviewDependent);
            if (e.buttonID == 'Download')
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentDownloadDependent);
        }
        function onDocumentPreviewDependent(values) {
            DocumentPreview.SetContentUrl("../IHandler/DocumentPreview.aspx?Id=" + values + "&DocuType=" + 'Dependent')
            DocumentPreview.Show();
        }
        function onDocumentDownloadDependent(values) {
            window.open('../IHandler/DocumentDownload.aspx?Id=' + values + "&DocuType=" + 'Dependent' + '', '_self');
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
            background: #17a2b8;
            color: white;
        }

        .card-left-title {
            border-left: 10px solid;
            border-color: #17a2b8;
        }

        .card-title {
            padding-left: 10px;
        }

        .dxpcLite_MaterialCompact .dxpc-mainDiv, .dxpcLite_MaterialCompact.dxpc-mainDiv, .dxdpLite_MaterialCompact .dxpc-mainDiv, .dxdpLite_MaterialCompact.dxpc-mainDiv {
            border: 0px solid #DFDFDF;
        }

        .dxeEditAreaSys {
            height: 2.5rem !important;
        }
    </style>
    <dx:ASPxPageControl ID="ApprovalPageControl" ClientInstanceName="ApprovalPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
        <TabPages>
            <dx:TabPage Text="Main">
                <ContentCollection>
                    <dx:ContentControl>
                        <div class="container">
                            <div class="row">
                                <div class="col s12">
                                    <h4 style="color: black; text-align: center">RA 9225 APPLICATION</h4>
                                    <h5 style="color: black; text-align: center">FILE TRACKING SYSTEM</h5>
                                    <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID">
                                        <ClientSideEvents CustomButtonClick="onDetailsClick" ToolbarItemClick="onComplianceClick" />
                                        <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="527"></SettingsAdaptivity>
                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" AllowEllipsisInText="false" />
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
                                            <dx:GridViewDataTextColumn FieldName="DOCKET_NO" Caption="DOCKET NUMBER" VisibleIndex="1">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="REFERENCE ID" VisibleIndex="1" Visible="false">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="2">
                                                <CellStyle HorizontalAlign="Left"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" Caption="APPLICATION TYPE" VisibleIndex="3">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="STATUS_DESC" Caption="APPLICATION STATUS" VisibleIndex="4">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="SERVICE_ID" Caption="SERVICE ID" VisibleIndex="5" Visible="false">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="APPLICATION FILED" VisibleIndex="6">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy"></PropertiesDateEdit>
                                            </dx:GridViewDataDateColumn>
                                            <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="7">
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
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                    </dx:ASPxGridView>
                                </div>
                            </div>
                        </div>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Text="Sub">
                <ContentCollection>
                    <dx:ContentControl>
                        <div class="1">
                            <div class="row">
                                <div class="col s11 offset-s1">
                                    <a href="#" onclick="onBackClick()" class="flow-text"><i class="fa fa-long-arrow-left"></i>&nbsp;Back to Main</a>
                                    <dx:ASPxCallbackPanel ID="ApplicationInformationCallback" ClientInstanceName="ApplicationInformationCallback" runat="server" OnCallback="ApplicationInformationCallback_Callback" Paddings-PaddingTop="20px">
                                        <SettingsLoadingPanel Enabled="false" />
                                        <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.Show();}" EndCallback="ApplicationInformationEndCallback" />
                                        <PanelCollection>
                                            <dx:PanelContent>
                                                <asp:HiddenField ID="successcallback" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="dependentCallback" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="HAppointmentDate" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="AppointmentID" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="PreferedDate" ClientIDMode="Static" runat="server" />
                                                <div class="col s11 m11 xl11">
                                                    <dx:ASPxRoundPanel ID="TopLayout" ClientInstanceName="TopLayout" runat="server" Width="100%" Height="50px" AllowCollapsingByHeaderClick="true" Font-Size="13" Font-Bold="true" ShowCollapseButton="true" ShowHeader="false" BackColor="Transparent">
                                                        <PanelCollection>
                                                            <dx:PanelContent>
                                                                <dx:ASPxFormLayout runat="server" ID="ApplicationTopDetails" ClientInstanceName="ApplicationTopDetails" CssClass="formLayout" ClientVisible="true" Height="50%">
                                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="650" />
                                                                    <Items>
                                                                        <dx:LayoutGroup ShowCaption="False" ColCount="3" GroupBoxDecoration="None" UseDefaultPaddings="false">
                                                                            <SettingsItemCaptions Location="Bottom" HorizontalAlign="Center" />
                                                                            <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                                                <Breakpoints>
                                                                                    <dx:LayoutBreakpoint MaxWidth="300" ColumnCount="1" Name="S" />
                                                                                    <dx:LayoutBreakpoint MaxWidth="800" ColumnCount="2" Name="M" />
                                                                                    <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="3" Name="L" />
                                                                                </Breakpoints>
                                                                            </GridSettings>
                                                                            <GroupBoxStyle>
                                                                                <Caption Font-Bold="true" Font-Size="13" />
                                                                            </GroupBoxStyle>
                                                                            <Items>
                                                                                <dx:LayoutItem FieldName="ID" Caption="APPLICATION ID" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Center" Height="50%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxLabel ID="ASPxLabel5" ClientInstanceName="tbApplicationID" runat="server" Font-Size="Large" Font-Bold="true">
                                                                                            </dx:ASPxLabel>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>
                                                                                <dx:LayoutItem FieldName="REFERENCE_NO" Caption="REFERENCE ID" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Center" Height="50%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxLabel ID="ASPxLabel6" ClientInstanceName="tbRefNo" runat="server" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>
                                                                                <dx:LayoutItem FieldName="EVALUATED_BY" Caption="EVALUATED BY:" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Center" Height="50%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxLabel ID="ASPxLabel8" ClientInstanceName="tbApprove" runat="server" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>
                                                                            </Items>
                                                                        </dx:LayoutGroup>
                                                                    </Items>
                                                                </dx:ASPxFormLayout>
                                                            </dx:PanelContent>
                                                        </PanelCollection>
                                                    </dx:ASPxRoundPanel>
                                                </div>

                                                <%-- RIGHT --%>

                                                <div class="col s11 m11 l3 xl3">
                                                    <div class="card">
                                                        <div class="card-header">
                                                            <span class="card-title">APPLICATION INFORMATION</span>
                                                        </div>

                                                        <div class="card-content">
                                                            <dx:ASPxFormLayout runat="server" ID="PersonalLayout" ClientInstanceName="PersonalLayout">
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="590" />
                                                                <Items>
                                                                    <dx:LayoutGroup ShowCaption="False" ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="true">
                                                                        <SettingsItemCaptions Location="Top" />
                                                                        <GroupBoxStyle>
                                                                            <Caption Font-Bold="true" Font-Size="13" />
                                                                        </GroupBoxStyle>
                                                                        <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                                            <Breakpoints>
                                                                                <dx:LayoutBreakpoint MaxWidth="300" ColumnCount="1" Name="S" />
                                                                                <dx:LayoutBreakpoint MaxWidth="590" ColumnCount="1" Name="M" />
                                                                            </Breakpoints>
                                                                        </GridSettings>
                                                                        <Items>
                                                                            <dx:LayoutItem Caption="LAST UPDATED" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Left">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel15" ClientInstanceName="lbllastUpdated" runat="server" Text="-----" Font-Size="Medium" Font-Bold="true"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="SERVICE_NAME" Caption="APPLICATION TYPE" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Left">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="lblLastName" runat="server" Font-Size="Medium" Font-Bold="true"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="REMARKS" Caption="REMARKS" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Left">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel3" runat="server" Font-Size="Medium" Font-Bold="true"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="DOCKET_NO" Caption="FILE DOCKET NUMBER" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Left">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel11" runat="server" Text="-----" Font-Size="Medium" Font-Bold="true"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="APPOINTMENT_DATE" Caption="APPOINTMENT DATE" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Left">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel24" ClientInstanceName="lblAppointmentFormat" runat="server" Text="-----" Font-Size="Medium" Font-Bold="true"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="STATUS_DESC" Caption="Status" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Left">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel4" ClientInstanceName="txtStatus" runat="server" Font-Size="Large" Font-Bold="true" ForeColor="Red"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                        </Items>
                                                                    </dx:LayoutGroup>
                                                                </Items>
                                                            </dx:ASPxFormLayout>
                                                        </div>

                                                        <div class="card-content" id="reminder1" style="padding: 0px,0px,0px,0px; display: none;">
                                                            <i class="fa fa-question-circle-o fa-lg" style="padding-right: 3px"></i>
                                                            <p class="activator" style="cursor: help; display: inline-block; color: orangered; font-size: 17px">Application Reminder....</p>
                                                        </div>
                                                        <div class="card-reveal">
                                                            <span class="card-title grey-text text-darken-4" id="reminder" style="padding: 0px,0px,0px,0px; display: none;">Application Reminder<i class="material-icons right">Close</i></span>
                                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout8">
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="590" />
                                                                <Items>
                                                                    <dx:LayoutGroup ShowCaption="False" ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="true">
                                                                        <SettingsItemCaptions Location="Top" />
                                                                        <GroupBoxStyle>
                                                                            <Caption Font-Bold="true" Font-Size="13" />
                                                                        </GroupBoxStyle>
                                                                        <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                                            <Breakpoints>
                                                                                <dx:LayoutBreakpoint MaxWidth="300" ColumnCount="1" Name="S" />
                                                                                <dx:LayoutBreakpoint MaxWidth="590" ColumnCount="1" Name="M" />
                                                                            </Breakpoints>
                                                                        </GridSettings>
                                                                        <Items>
                                                                            <dx:LayoutItem FieldName="APP_NOTE" ShowCaption="False" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Left">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel1" runat="server" Font-Size="Large" Font-Bold="true" ForeColor="OrangeRed"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                        </Items>
                                                                    </dx:LayoutGroup>
                                                                </Items>
                                                            </dx:ASPxFormLayout>
                                                        </div>
                                                    </div>
                                                </div>


                                                <div class="col s11 m11 l8 xl8">
                                                    <div class="card">
                                                        <div class="card-header">
                                                            <span class="card-title">PRINCIPAL INFORMATION</span>
                                                        </div>
                                                        <div class="card-content">
                                                            <dx:ASPxPageControl ID="PrincipalInformationControl" ClientInstanceName="PrincipalInformationControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                                                                <TabPages>
                                                                    <dx:TabPage Text="Main">
                                                                        <ContentCollection>
                                                                            <dx:ContentControl>
                                                                                <dx:ASPxFormLayout runat="server" ID="PersonalInformationGrid">
                                                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                                                    <Items>
                                                                                        <dx:LayoutGroup ShowCaption="False" ColCount="3" GroupBoxDecoration="None" UseDefaultPaddings="true">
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
                                                                                                <dx:LayoutItem FieldName="ID" Caption="ID" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" ClientVisible="false">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="principalTxt" ClientInstanceName="printpalTxt" Text="" NullText="LastName" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="LAST_NAME" Caption="LASTNAME" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtlastname" ClientInstanceName="txtlastname" Text="" NullText="LastName" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="FIRST_NAME" Caption="FIRSTNAME" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtfirstname" ClientInstanceName="txtfirstname" Text="" NullText="Firstname" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="MIDDLE_NAME" Caption="MIDDLENAME" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtmiddlename" ClientInstanceName="txtmiddlename" Text="" NullText="Middlename" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="ALIAS" Caption="ALIAS" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtalias" ClientInstanceName="txtalias" Text="" NullText="Alias" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="DOB" Caption="BIRTHDATE" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxDateEdit ID="txtbirthdate" ClientInstanceName="txtbirthdate" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="BirthDate" NullTextStyle-Font-Italic="true" ClientEnabled="false" DisabledStyle-ForeColor="Black">
                                                                                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                            </dx:ASPxDateEdit>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="GENDER" Caption="SEX" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtGender" Text="" ClientInstanceName="txtGender" NullText="Email" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="EMAIL_ADDRESS" Caption="EMAIL" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtemail" Text="" ClientInstanceName="txtEmail" NullText="Email" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="MOBILE_NO" Caption="MOBILE NUMBER" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtmobile" Text="" ClientInstanceName="txtmobile" NullText="Mobile Number" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="ADDRESS" Caption="ADDRESS" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtaddress" ClientInstanceName="txtaddress" Text="" NullText="Address" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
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
                                                                    <dx:TabPage Text="Sub">
                                                                        <ContentCollection>
                                                                            <dx:ContentControl>
                                                                                <dx:ASPxFormLayout runat="server" ID="PersonalInformationGridshit">
                                                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                                                    <Items>
                                                                                        <dx:LayoutGroup ShowCaption="False" ColCount="3" GroupBoxDecoration="None" UseDefaultPaddings="true">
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
                                                                                                <dx:LayoutItem FieldName="BIRTH_PLACE" Caption="BIRTH PLACE" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtBirthplace" ClientInstanceName="txtBirthplace" Text="" NullText="Birth Place" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="FATHER_NAME" Caption="FATHER'S NAME" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtFathersName" ClientInstanceName="txtFathersName" Text="" NullText="Father's Name" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="MOTHER_NAME" Caption="MOTHER'S NAME" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtMothersName" ClientInstanceName="txtMothersName" Text="" NullText="Mother's Name" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="PASSPORT_NO" Caption="PASSPORT NUMBER" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtPassportNo" ClientInstanceName="txtPassportNo" Text="" NullText="Passport Number" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="PASSPORT_ISSUANCE_DATE" Caption="ISSUANCE DATE" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxDateEdit ID="txtIssunceDate" ClientInstanceName="txtIssunceDate" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="Issuance Date" NullTextStyle-Font-Italic="true" ClientReadOnly="true" DisabledStyle-ForeColor="Black">
                                                                                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                            </dx:ASPxDateEdit>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="COUNTRY_NAME" Caption="ISSUANCE PLACE" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtIssuanceplace" ClientInstanceName="txtIssuanceplace" Text="" NullText="Issuance Place" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="DOCKET_NO" Caption="PETITION NUMBER" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtPetitionNo" ClientInstanceName="txtPetitionNo" Text="" NullText="Petition Number" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="CRR_NO" Caption="CRR NUMBER" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtcrrno" ClientInstanceName="txtcrrno" Text="" NullText="CRR Number" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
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

                                                            <%-- GRID --%>
                                                            <dx:ASPxFormLayout runat="server" ID="GridInformation">
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                                <Items>
                                                                    <dx:LayoutGroup ShowCaption="False" ColCount="3" GroupBoxDecoration="None" UseDefaultPaddings="false">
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

                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%" Paddings-PaddingTop="20px">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxPageControl ID="PrincipalPageControl" ClientInstanceName="PrincipalPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true" EnableTabScrolling="false">
                                                                                            <TabPages>
                                                                                                <dx:TabPage Text="I-Card Profile" TabStyle-Border-BorderWidth="1" TabStyle-Border-BorderColor="#e2e2e2">
                                                                                                    <ContentCollection>
                                                                                                        <dx:ContentControl>
                                                                                                            <dx:ASPxGridView ID="iCardInformation" ClientInstanceName="iCardInformation" runat="server" AutoGenerateColumns="False" OnDataBinding="iCardInformation_DataBinding">
                                                                                                                <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                                                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                                                <Settings ColumnMinWidth="90" />
                                                                                                                <SettingsPopup>
                                                                                                                    <HeaderFilter Height="350" Width="250" />
                                                                                                                </SettingsPopup>
                                                                                                                <SettingsSearchPanel CustomEditorID="txtSearch2" Delay="1000" />
                                                                                                                <Styles>
                                                                                                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                                                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                                                                    <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                                                                                </Styles>
                                                                                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                                                </SettingsPager>
                                                                                                                <Toolbars>
                                                                                                                    <dx:GridViewToolbar Visible="false">
                                                                                                                        <Items>
                                                                                                                            <dx:GridViewToolbarItem>
                                                                                                                                <Template>
                                                                                                                                    <dx:ASPxButtonEdit ID="txtSearch2" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                                                    </dx:ASPxButtonEdit>
                                                                                                                                </Template>
                                                                                                                            </dx:GridViewToolbarItem>
                                                                                                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                                                        </Items>
                                                                                                                    </dx:GridViewToolbar>
                                                                                                                </Toolbars>
                                                                                                                <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />
                                                                                                                <Columns>
                                                                                                                    <dx:GridViewDataTextColumn FieldName="FIRSTNAME" Caption="FIRST NAME" VisibleIndex="0">
                                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                                    <dx:GridViewDataTextColumn FieldName="MIDDLENAME" Caption="MIDDLE NAME" VisibleIndex="1">
                                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                                    <dx:GridViewDataTextColumn FieldName="LASTNAME" Caption="LAST NAME" VisibleIndex="2">
                                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                                    <dx:GridViewDataDateColumn FieldName="BIRTHDATE" Caption="BIRTHDATE" VisibleIndex="3">
                                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                        <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy"></PropertiesDateEdit>
                                                                                                                    </dx:GridViewDataDateColumn>
                                                                                                                    <dx:GridViewDataTextColumn FieldName="ACRNUMBER" Caption="I-CARD NUMBER" VisibleIndex="3">
                                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                                </Columns>
                                                                                                            </dx:ASPxGridView>
                                                                                                        </dx:ContentControl>
                                                                                                    </ContentCollection>
                                                                                                </dx:TabPage>
                                                                                                <dx:TabPage Text="Principal Documents" TabStyle-Border-BorderWidth="1" TabStyle-Border-BorderColor="#e2e2e2">
                                                                                                    <ContentCollection>
                                                                                                        <dx:ContentControl>
                                                                                                            <dx:ASPxGridView ID="PrincipalDocuments" ClientInstanceName="PrincipalDocuments" runat="server" AutoGenerateColumns="False" OnDataBinding="PrincipalDocuments_DataBinding">
                                                                                                                <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                                                                                <ClientSideEvents CustomButtonClick="onActionButtonClick" />
                                                                                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                                                <Settings ColumnMinWidth="90" />
                                                                                                                <SettingsPopup>
                                                                                                                    <HeaderFilter Height="350" Width="250" />
                                                                                                                </SettingsPopup>
                                                                                                                <SettingsSearchPanel CustomEditorID="txtfileSearch" Delay="1000" />
                                                                                                                <Styles>
                                                                                                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                                                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                                                                    <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                                                                                </Styles>
                                                                                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                                                </SettingsPager>
                                                                                                                <Toolbars>
                                                                                                                    <dx:GridViewToolbar Visible="false">
                                                                                                                        <Items>
                                                                                                                            <dx:GridViewToolbarItem>
                                                                                                                                <Template>
                                                                                                                                    <dx:ASPxButtonEdit ID="txtfileSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                                                    </dx:ASPxButtonEdit>
                                                                                                                                </Template>
                                                                                                                            </dx:GridViewToolbarItem>
                                                                                                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                                                        </Items>
                                                                                                                    </dx:GridViewToolbar>
                                                                                                                </Toolbars>
                                                                                                                <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />
                                                                                                                <Columns>
                                                                                                                    <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false" VisibleIndex="0">
                                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                                    <dx:GridViewDataTextColumn FieldName="REQUIREMENT_NAME" Caption="REQUIREMENT TYPE" VisibleIndex="1">
                                                                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                                    <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="2" Width="30%">
                                                                                                                        <HeaderStyle HorizontalAlign="Center" />
                                                                                                                        <CustomButtons>
                                                                                                                            <dx:GridViewCommandColumnCustomButton ID="Preview" Text="Preview" Visibility="AllDataRows">
                                                                                                                            </dx:GridViewCommandColumnCustomButton>
                                                                                                                            <dx:GridViewCommandColumnCustomButton ID="Download" Text="Download" Visibility="AllDataRows">
                                                                                                                            </dx:GridViewCommandColumnCustomButton>
                                                                                                                        </CustomButtons>
                                                                                                                    </dx:GridViewCommandColumn>
                                                                                                                </Columns>
                                                                                                            </dx:ASPxGridView>

                                                                                                        </dx:ContentControl>
                                                                                                    </ContentCollection>
                                                                                                </dx:TabPage>
                                                                                                <dx:TabPage Text="Complied Documents" Name="CompliedDocuments" ClientVisible="true" TabStyle-Border-BorderWidth="1" TabStyle-Border-BorderColor="#e2e2e2">
                                                                                                    <ContentCollection>
                                                                                                        <dx:ContentControl>
                                                                                                            <dx:ASPxGridView ID="CompliedGrid" ClientInstanceName="CompliedGrid" runat="server" AutoGenerateColumns="False" OnDataBinding="CompliedGrid_DataBinding">
                                                                                                                <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                                                                                <ClientSideEvents CustomButtonClick="onActionButtonClick" />
                                                                                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                                                <Settings ColumnMinWidth="90" />
                                                                                                                <SettingsPopup>
                                                                                                                    <HeaderFilter Height="350" Width="250" />
                                                                                                                </SettingsPopup>
                                                                                                                <SettingsSearchPanel CustomEditorID="txtfileSearch" Delay="1000" />
                                                                                                                <Styles>
                                                                                                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                                                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                                                                    <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                                                                                </Styles>
                                                                                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                                                </SettingsPager>
                                                                                                                <Toolbars>
                                                                                                                    <dx:GridViewToolbar Visible="false">
                                                                                                                        <Items>
                                                                                                                            <dx:GridViewToolbarItem>
                                                                                                                                <Template>
                                                                                                                                    <dx:ASPxButtonEdit ID="txtfileSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                                                    </dx:ASPxButtonEdit>
                                                                                                                                </Template>
                                                                                                                            </dx:GridViewToolbarItem>
                                                                                                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                                                        </Items>
                                                                                                                    </dx:GridViewToolbar>
                                                                                                                </Toolbars>
                                                                                                                <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />
                                                                                                                <Columns>
                                                                                                                    <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false" VisibleIndex="0">
                                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                                    <dx:GridViewDataTextColumn FieldName="REQUIREMENT_NAME" Caption="REQUIREMENT TYPE" VisibleIndex="1">
                                                                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="DATE COMPLIED" VisibleIndex="2">
                                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                        <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy"></PropertiesDateEdit>
                                                                                                                    </dx:GridViewDataDateColumn>
                                                                                                                    <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="2" Width="30%">
                                                                                                                        <HeaderStyle HorizontalAlign="Center" />
                                                                                                                        <CustomButtons>
                                                                                                                            <dx:GridViewCommandColumnCustomButton ID="CompliedPreview" Text="Preview" Visibility="AllDataRows">
                                                                                                                            </dx:GridViewCommandColumnCustomButton>
                                                                                                                            <dx:GridViewCommandColumnCustomButton ID="CompliedDownload" Text="Download" Visibility="AllDataRows">
                                                                                                                            </dx:GridViewCommandColumnCustomButton>
                                                                                                                        </CustomButtons>
                                                                                                                    </dx:GridViewCommandColumn>
                                                                                                                </Columns>
                                                                                                            </dx:ASPxGridView>

                                                                                                        </dx:ContentControl>
                                                                                                    </ContentCollection>
                                                                                                </dx:TabPage>
                                                                                            </TabPages>
                                                                                        </dx:ASPxPageControl>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="false">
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
                                                                                                            <dx:ASPxButton ID="ASPxButton7" ClientInstanceName="txtnextInformation" runat="server" Text="&#xf0a9; NEXT INFORMATION" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false">
                                                                                                                <ClientSideEvents Click="onNextInformationClick" />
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
                                                                    </dx:LayoutGroup>
                                                                </Items>
                                                            </dx:ASPxFormLayout>
                                                        </div>
                                                    </div>

                                                    <%-- DEPENDENT --%>
                                                    <div id="dependentDiv" class="card" style="padding: 0px,0px,0px,0px; display: block;">
                                                        <div class="card-header">
                                                            <span class="card-title">DEPENDENT INFORMATION</span>
                                                        </div>
                                                        <div class="card-content">
                                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout1" Width="100%">
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                                <Items>
                                                                    <dx:LayoutGroup Caption="" ColCount="3" GroupBoxDecoration="None">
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

                                                                            <dx:LayoutItem ShowCaption="False" Width="100%">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxGridView ID="DependentProfile" ClientInstanceName="DependentProfile" runat="server" AutoGenerateColumns="False" Width="100%" KeyFieldName="ID" OnDataBinding="DependentProfile_DataBinding">
                                                                                            <ClientSideEvents RowDblClick="onDoubleClickRow" DetailRowExpanding="OnDetailRowExpanding" DetailRowCollapsing="OnDetailRowCollapsing" />
                                                                                            <SettingsDetail ShowDetailRow="True"></SettingsDetail>
                                                                                            <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                            <Settings ColumnMinWidth="90" />
                                                                                            <SettingsPopup>
                                                                                                <HeaderFilter Height="350" Width="250" />
                                                                                            </SettingsPopup>
                                                                                            <SettingsSearchPanel CustomEditorID="txtSearch3" Delay="1000" />
                                                                                            <Styles>
                                                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                                <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                                                <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                                                            </Styles>
                                                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                            </SettingsPager>
                                                                                            <Toolbars>
                                                                                                <dx:GridViewToolbar Visible="false">
                                                                                                    <Items>
                                                                                                        <dx:GridViewToolbarItem>
                                                                                                            <Template>
                                                                                                                <dx:ASPxButtonEdit ID="txtSearch3" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                                </dx:ASPxButtonEdit>
                                                                                                            </Template>
                                                                                                        </dx:GridViewToolbarItem>
                                                                                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                                    </Items>
                                                                                                </dx:GridViewToolbar>
                                                                                            </Toolbars>
                                                                                            <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />
                                                                                            <Columns>
                                                                                                <dx:GridViewDataTextColumn FieldName="ID" Visible="false">
                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="PRINCIPAL_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="DEPENDENT FULLNAME" VisibleIndex="0">
                                                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="FIRST_NAME" Caption="DEPENDENT FULLNAME" VisibleIndex="0" Visible="false">
                                                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="MIDDLE_NAME" Caption="DEPENDENT FULLNAME" VisibleIndex="0" Visible="false">
                                                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="LAST_NAME" Caption="DEPENDENT FULLNAME" VisibleIndex="0" Visible="false">
                                                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataDateColumn FieldName="DOB" Caption="DEPENDENT FULLNAME" VisibleIndex="0" Visible="false">
                                                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                </dx:GridViewDataDateColumn>
                                                                                                <dx:GridViewDataDateColumn FieldName="GENDER" Caption="DEPENDENT FULLNAME" VisibleIndex="0" Visible="false">
                                                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                </dx:GridViewDataDateColumn>
                                                                                            </Columns>
                                                                                            <Templates>
                                                                                                <DetailRow>
                                                                                                    <dx:ASPxFormLayout runat="server" ID="DependentInformationGrid">
                                                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                                                                        <Items>
                                                                                                            <dx:LayoutGroup Caption="" ColCount="3" GroupBoxDecoration="None">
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
                                                                                                                    <dx:LayoutItem FieldName="ID" Caption="ID" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" ClientVisible="false">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="dependenttxt" ClientInstanceName="dependenttxt" Text='<%# Eval("ID") %>' NullText="LastName" NullTextStyle-Font-Italic="true">
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>

                                                                                                                    <dx:LayoutItem FieldName="LAST_NAME" Caption="LASTNAME" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="txtlastname" ClientInstanceName="txtlastname" Text='<%# Eval("LAST_NAME") %>' NullText="LastName" NullTextStyle-Font-Italic="true">
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem FieldName="FIRST_NAME" Caption="FIRSTNAME" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="txtfirstname" ClientInstanceName="txtlastname" Text='<%# Eval("FIRST_NAME") %>' NullText="Firstname" NullTextStyle-Font-Italic="true">
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem FieldName="MIDDLE_NAME" Caption="MIDDLENAME" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="txtmiddlename" ClientInstanceName="txtlastname" Text='<%# Eval("MIDDLE_NAME") %>' NullText="Middlename" NullTextStyle-Font-Italic="true">
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem FieldName="DOB" Caption="BIRTHDATE" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="txtDetailDob" Width="100%" Text='<%# Convert.ToDateTime(Eval("DOB")).ToString("dddd, dd MMMM yyyy") %>' ClientReadOnly="True"></dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem FieldName="GENDER" Caption="SEX" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="ASPxTextBox2" Width="100%" Text='<%#Eval("GENDER") %>' ClientReadOnly="True"></dx:ASPxTextBox>

                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxPageControl ID="PrincipalPageControl" ClientInstanceName="PrincipalPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true" EnableTabScrolling="false">
                                                                                                                                    <TabPages>
                                                                                                                                        <dx:TabPage Text="I-Card Profile">
                                                                                                                                            <ContentCollection>
                                                                                                                                                <dx:ContentControl>

                                                                                                                                                    <dx:ASPxGridView ID="iCardInformationDependent" ClientInstanceName="iCardInformationDependent" runat="server" AutoGenerateColumns="False">
                                                                                                                                                        <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                                                                                                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                                                                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                                                                                        <Settings ColumnMinWidth="90" />
                                                                                                                                                        <SettingsPopup>
                                                                                                                                                            <HeaderFilter Height="350" Width="250" />
                                                                                                                                                        </SettingsPopup>
                                                                                                                                                        <SettingsSearchPanel CustomEditorID="txticardSearch" Delay="1000" />
                                                                                                                                                        <Styles>
                                                                                                                                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                                                                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                                                                                                            <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                                                                                                                        </Styles>
                                                                                                                                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                                                                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                                                                                        </SettingsPager>
                                                                                                                                                        <Toolbars>
                                                                                                                                                            <dx:GridViewToolbar Visible="false">
                                                                                                                                                                <Items>
                                                                                                                                                                    <dx:GridViewToolbarItem>
                                                                                                                                                                        <Template>
                                                                                                                                                                            <dx:ASPxButtonEdit ID="txticardSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                                                                                            </dx:ASPxButtonEdit>
                                                                                                                                                                        </Template>
                                                                                                                                                                    </dx:GridViewToolbarItem>
                                                                                                                                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                                                                                                </Items>
                                                                                                                                                            </dx:GridViewToolbar>
                                                                                                                                                        </Toolbars>
                                                                                                                                                        <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />
                                                                                                                                                        <Columns>
                                                                                                                                                            <dx:GridViewDataTextColumn FieldName="ID" Visible="false">
                                                                                                                                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                                                            </dx:GridViewDataTextColumn>
                                                                                                                                                            <dx:GridViewDataTextColumn FieldName="FIRST_NAME" Caption="FIRST NAME" VisibleIndex="0">
                                                                                                                                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                                                            </dx:GridViewDataTextColumn>
                                                                                                                                                            <dx:GridViewDataTextColumn FieldName="MIDDLE_NAME" Caption="MIDDLE NAME" VisibleIndex="1">
                                                                                                                                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                                                            </dx:GridViewDataTextColumn>
                                                                                                                                                            <dx:GridViewDataTextColumn FieldName="LAST_NAME" Caption="LAST NAME" VisibleIndex="2">
                                                                                                                                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                                                            </dx:GridViewDataTextColumn>
                                                                                                                                                            <dx:GridViewDataTextColumn FieldName="DOB" Caption="BIRTHDATE" VisibleIndex="3">
                                                                                                                                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                                                            </dx:GridViewDataTextColumn>
                                                                                                                                                        </Columns>
                                                                                                                                                    </dx:ASPxGridView>

                                                                                                                                                </dx:ContentControl>
                                                                                                                                            </ContentCollection>
                                                                                                                                        </dx:TabPage>
                                                                                                                                        <dx:TabPage Text="DEPENDENT Documents">
                                                                                                                                            <ContentCollection>
                                                                                                                                                <dx:ContentControl>
                                                                                                                                                    <dx:ASPxGridView ID="DependentDocument" ClientInstanceName="DependentDocument" runat="server" AutoGenerateColumns="false" OnBeforePerformDataSelect="DependentDocument_BeforePerformDataSelect">
                                                                                                                                                        <ClientSideEvents CustomButtonClick="OnDependentActionClick" />
                                                                                                                                                        <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                                                                                                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                                                                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                                                                                        <Settings ColumnMinWidth="90" />
                                                                                                                                                        <SettingsPopup>
                                                                                                                                                            <HeaderFilter Height="350" Width="250" />
                                                                                                                                                        </SettingsPopup>
                                                                                                                                                        <SettingsSearchPanel CustomEditorID="txtfileSearchDependent" Delay="1000" />
                                                                                                                                                        <Styles>
                                                                                                                                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                                                                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                                                                                                            <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                                                                                                                        </Styles>
                                                                                                                                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                                                                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                                                                                        </SettingsPager>
                                                                                                                                                        <Toolbars>
                                                                                                                                                            <dx:GridViewToolbar Visible="false">
                                                                                                                                                                <Items>
                                                                                                                                                                    <dx:GridViewToolbarItem>
                                                                                                                                                                        <Template>
                                                                                                                                                                            <dx:ASPxButtonEdit ID="txtfileSearchDependent" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                                                                                            </dx:ASPxButtonEdit>
                                                                                                                                                                        </Template>
                                                                                                                                                                    </dx:GridViewToolbarItem>
                                                                                                                                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                                                                                                </Items>
                                                                                                                                                            </dx:GridViewToolbar>
                                                                                                                                                        </Toolbars>
                                                                                                                                                        <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />
                                                                                                                                                        <Columns>
                                                                                                                                                            <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false" VisibleIndex="0">
                                                                                                                                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                                                            </dx:GridViewDataTextColumn>
                                                                                                                                                            <dx:GridViewDataTextColumn FieldName="REQUIREMENT_NAME" Caption="REQUIREMENT TYPE" VisibleIndex="1">
                                                                                                                                                                <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                                                                            </dx:GridViewDataTextColumn>
                                                                                                                                                            <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="2" Width="30%">
                                                                                                                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                                                                                                                <CustomButtons>
                                                                                                                                                                    <dx:GridViewCommandColumnCustomButton ID="Preview" Text="Preview" Visibility="AllDataRows">
                                                                                                                                                                    </dx:GridViewCommandColumnCustomButton>
                                                                                                                                                                    <dx:GridViewCommandColumnCustomButton ID="Download" Text="Download" Visibility="AllDataRows">
                                                                                                                                                                    </dx:GridViewCommandColumnCustomButton>
                                                                                                                                                                </CustomButtons>
                                                                                                                                                            </dx:GridViewCommandColumn>
                                                                                                                                                        </Columns>
                                                                                                                                                    </dx:ASPxGridView>


                                                                                                                                                </dx:ContentControl>
                                                                                                                                            </ContentCollection>
                                                                                                                                        </dx:TabPage>
                                                                                                                                    </TabPages>
                                                                                                                                </dx:ASPxPageControl>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                </Items>
                                                                                                            </dx:LayoutGroup>
                                                                                                        </Items>
                                                                                                    </dx:ASPxFormLayout>

                                                                                                </DetailRow>
                                                                                            </Templates>
                                                                                        </dx:ASPxGridView>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                        </Items>
                                                                    </dx:LayoutGroup>
                                                                </Items>
                                                            </dx:ASPxFormLayout>
                                                        </div>
                                                    </div>
                                                </div>

                                                <%-- BUTTON --%>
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

    <%-- FILE POPUP --%>
    <dx:ASPxPopupControl runat="server" ID="DocumentPreview" ClientInstanceName="DocumentPreview" PopupHorizontalAlign="WindowCenter"
        PopupVerticalAlign="WindowCenter" ScrollBars="None" CloseAnimationType="Fade" Modal="true" AutoUpdatePosition="True"
        HeaderText="Document Preview" HeaderStyle-HorizontalAlign="Center" EnableViewState="false" PopupAnimationType="None" AllowDragging="true" Height="700px" Width="750px">
    </dx:ASPxPopupControl>

    <dx:ASPxLoadingPanel ID="LoadingPanel" runat="server" ClientInstanceName="LoadingPanel" Modal="true" Width="10%" Height="5%" LoadingDivStyle-Opacity="50" ImagePosition="Left" ImageSpacing="10px" />
</asp:Content>
