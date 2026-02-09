<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="application-appointment.aspx.cs" Inherits="BIIS_PORTAL.bi_bsi.Admin.application_appointment" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link rel="stylesheet" href="<%= ResolveUrl("~/assets/fullcalendar/fullcalendar.min.css") %>" />
    <script type="text/javascript" src="<%= ResolveUrl("~/assets/fullcalendar/lib/moment.min.js") %>"></script>
    <script type="text/javascript" src="<%= ResolveUrl("~/assets/fullcalendar/fullcalendar.min.js") %>"></script>
    <script type="text/javascript" src="<%= ResolveUrl("~/assets/fullcalendar/gcal.min.js") %>"></script>
    <!--Import Google Icon Font-->
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet" />
    <!--Let browser know website is optimized for mobile-->
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <script type="text/javascript">
        var DocumentID = null;
        let ApplicationReferenceNo = null;
        let ApplndaicationStatus = null;
        let ApplicationID = null;
        let ServiceID = null;
        let caler = $('#calendar');
        let AppointmentSched = null;
        let ApplicationModel = null;
        let url = "application-appointment.aspx/GetReleasingAppointments";
        function onDetailsClick(s, e) {
            if (e.buttonID == 'DETAILS')
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REFERENCE_NO;SERVICE_ID;APPOINTMENT_DATE', OnDetailsValues);
            if (e.buttonID == 'RELEASING')
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REFERENCE_NO;SERVICE_ID;APPOINTMENT_DATE', OnReleasingValues);
        }
        function OnDetailsValues(values) {
            ApplicationModel = null;
            ApplicationID = values[0];
            ApplicationReferenceNo = values[1];
            ServiceID = values[2];
            SchedDate.SetText(moment(values[3]).format("dddd, MMMM D YYYY hh:mm:ss A"));
            schedPopup.Show();
        }
        function OnReleasingValues(values) {
            ApplicationModel = null;
            ApplicationID = values[0];
            ApplicationReferenceNo = values[1];
            ServiceID = values[2];
            releasingOldSched.SetText(moment(values[3]).format("dddd, MMMM D YYYY hh:mm:ss A"));
            releasingPopup.Show();
        }

        function onToolBarClick(s, e) {
            switch (e.item.name) {
                case "APPOINTMENT":
                    addAppointmet.Show();
                    break;
                default:
                    break;
            }
        }
        function CalendarInit() {
            $('#calendar').fullCalendar('refetchEvents');
        }
        function CalendarRefresh() {
        }
        function onSubmitClick() {
            if (confirm("Press OK to Confirm"))
                addAppointmentCallback.PerformCallback();
        }
        function onAppointmentAddEndCallBack() {
            LoadingPanel.Hide();
            ASPxClientEdit.ClearGroup("vgAddAppointment");
        }
        function onSchedCalendarEndCallback() {
            LoadingPanel.Hide();
            MainGrid.Refresh();
            $('#calendar').fullCalendar('refetchEvents');
            PreSchedDate.SetText("");
            SchedTime.SetText("");
            SchedDate.SetText(AppointmentSched);
        }
        function onUpdateClick() {
            if (confirm("Press OK to Confirm"))
                if (PreSchedDate.GetText() != "" && PreSchedDate.GetText() != null)
                    schedCalendarCallback.PerformCallback(ApplicationID);
                else
                    alert("PLEASE SELECT A VALID DATE");
        }
        function CalendarRelease() {
            //$('#releasingCalendar').updateSize();
            $('#releasingCalendar').fullCalendar('refetchEvents');
        }
        function CalendarReleaseRefresh() {

        }
        function onReleasingUpdate() {
            if (confirm("Press OK to Confirm"))
                if (releasingPreSched.GetText() != "" && releasingPreSched.GetText() != null)
                    releasingCallback.PerformCallback(ApplicationID);
                else
                    alert("PLEASE SELECT A VALID DATE");
        }
        function onReleasingEndCallback() {
            LoadingPanel.Hide();
            ReleasingAppoinment.Refresh();
            $('#releasingCalendar').fullCalendar('refetchEvents');
            releasingPreSched.SetText("");
            releasingTime.SetText("");
            releasingOldSched.SetText(AppointmentSched);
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
    <div class="container">
        <div class="row">
            <div class="col s12">
                <h4 style="color: black; text-align: center">RA 9225 APPLICATION</h4>
                <h5 style="color: black; text-align: center">APPOINTMENT SYSTEM</h5>

                <dx:ASPxPageControl ID="ApprovalPageControl" ClientInstanceName="ApprovalPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true" EnableTabScrolling="false">
                    <TabPages>
                        <dx:TabPage Text="EVALUATION">
                            <ContentCollection>
                                <dx:ContentControl>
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
                                            <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="REFERENCE ID" VisibleIndex="1">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" Caption="APPLICATION TYPE" VisibleIndex="1">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="STATUS_DESC" Caption="APPLICATION STATUS" VisibleIndex="2">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="APPOINTMENT_DATE" Caption="APPOINTMENT DATE" VisibleIndex="3">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                <PropertiesDateEdit DisplayFormatString="dddd, dd MMMM yyyy hh:mm tt"></PropertiesDateEdit>
                                            </dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="SERVICE_ID" Caption="SERVICE ID" VisibleIndex="4" Visible="false">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                                                <HeaderStyle HorizontalAlign="Center" />
                                                <CustomButtons>
                                                    <dx:GridViewCommandColumnCustomButton ID="DETAILS" Text="EDIT" Visibility="AllDataRows">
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
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="RELEASING">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView ID="ReleasingAppoinment" ClientInstanceName="ReleasingAppoinment" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID">
                                        <ClientSideEvents ToolbarItemClick="onToolBarClick" CustomButtonClick="onDetailsClick" />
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
                                            <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="REFERENCE ID" VisibleIndex="1">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" Caption="APPLICATION TYPE" VisibleIndex="1">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="STATUS_DESC" Caption="APPLICATION STATUS" VisibleIndex="2">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="APPOINTMENT_DATE" Caption="APPOINTMENT DATE" VisibleIndex="3">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                <PropertiesDateEdit DisplayFormatString="dddd, dd MMMM yyyy hh:mm tt"></PropertiesDateEdit>
                                            </dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="SERVICE_ID" Caption="SERVICE ID" VisibleIndex="4" Visible="false">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                                                <HeaderStyle HorizontalAlign="Center" />
                                                <CustomButtons>
                                                    <dx:GridViewCommandColumnCustomButton ID="RELEASING" Text="EDIT" Visibility="AllDataRows">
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
                                                    <dx:GridViewToolbarItem BeginGroup="true" Name="APPOINTMENT" Text="ADD LOCAL APPOINTMENT" DisplayMode="ImageWithText">
                                                        <Image IconID="richedit_documentproperties_svg_16x16"></Image>
                                                    </dx:GridViewToolbarItem>
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                    </dx:ASPxGridView>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                    </TabPages>
                </dx:ASPxPageControl>
            </div>
        </div>
    </div>





    <%-- ADD APPOINTMENT --%>
    <dx:ASPxPopupControl ID="addAppointmet" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="addAppointmet"
        HeaderText="APPOINTMENT DETAILS" HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MinHeight="340px" MaxHeight="100%" MaxWidth="1000px" />
        <ClientSideEvents PopUp="function(s,e) {lblError.SetText(''); lblError.SetVisible(false);}" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="addAppointmentCallback" ClientInstanceName="addAppointmentCallback" runat="server" Width="100%" Height="100%" OnCallback="addAppointmentCallback_Callback">
                    <SettingsLoadingPanel Enabled="false" />
                    <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Performing Action....');LoadingPanel.Show();}" EndCallback="onAppointmentAddEndCallBack" />
                    <PanelCollection>
                        <dx:PanelContent>

                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout2" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                <Items>
                                    <dx:LayoutGroup ColCount="3" GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                                        <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                            <Breakpoints>
                                                <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="1" Name="S" />
                                                <dx:LayoutBreakpoint MaxWidth="768" ColumnCount="1" Name="M" />
                                                <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="3" Name="L" />
                                            </Breakpoints>
                                        </GridSettings>
                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="16" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem Caption="OFFICE" CaptionSettings-Location="Top" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxComboBox runat="server" Width="100%" DropDownStyle="DropDownList" ID="cmbAddAppointmentOffice" ClientInstanceName="cmbAddAppointmentOffice" ValueField="OFFICE_ID" TextField="OFFICE_NAME" ValueType="System.String">
                                                            <Items>
                                                                <dx:ListEditItem Text="Main Office" Value="0" />
                                                            </Items>
                                                            <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddAppointment" Display="Dynamic">
                                                                <RequiredField IsRequired="true" ErrorText="Required" />
                                                            </ValidationSettings>
                                                        </dx:ASPxComboBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="SERVICE" CaptionSettings-Location="Top" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxComboBox runat="server" Width="100%" DropDownStyle="DropDownList" ID="cmbAddAppointmentService" ClientInstanceName="cmbAddAppointmentService" ValueField="SERVICE_ID" TextField="SERVICE_NAME" ValueType="System.String">
                                                            <Items>
                                                                <dx:ListEditItem Text="PETITION FOR REACQUISITION/RETENTION OF PHILIPPINE CITIZENSHIP " Value="0" />
                                                            </Items>
                                                            <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddAppointment" Display="None">
                                                                <RequiredField IsRequired="true" ErrorText="Required" />
                                                            </ValidationSettings>
                                                        </dx:ASPxComboBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>

                                    <dx:LayoutGroup Caption="Appointment Date" ColCount="3" GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                                        <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                            <Breakpoints>
                                                <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="1" Name="S" />
                                                <dx:LayoutBreakpoint MaxWidth="768" ColumnCount="2" Name="M" />
                                                <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="3" Name="L" />
                                            </Breakpoints>
                                        </GridSettings>
                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="16" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem Caption="DATE FROM:" CaptionSettings-Location="Top" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxDateEdit runat="server" ID="deAddAppointmentFrom" ClientInstanceName="deAddAppointmentFrom" Width="100%" DisplayFormatString="dddd, MMMM dd, yyyy">
                                                            <CalendarProperties>
                                                                <FastNavProperties DisplayMode="Inline" />
                                                            </CalendarProperties>
                                                            <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddAppointment" Display="Dynamic">
                                                                <RequiredField IsRequired="true" ErrorText="Required" />
                                                            </ValidationSettings>
                                                        </dx:ASPxDateEdit>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="DATE TO:" CaptionSettings-Location="Top" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxDateEdit runat="server" ID="deAddAppointmentTo" ClientInstanceName="deAddAppointmentTo" Width="100%" DisplayFormatString="dddd, MMMM dd, yyyy">
                                                            <CalendarProperties>
                                                                <FastNavProperties DisplayMode="Inline" />
                                                            </CalendarProperties>
                                                            <DateRangeSettings StartDateEditID="deAddAppointmentFrom"></DateRangeSettings>
                                                            <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddAppointment" Display="Dynamic">
                                                                <RequiredField IsRequired="true" ErrorText="Required" />
                                                            </ValidationSettings>
                                                        </dx:ASPxDateEdit>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="TIME" CaptionSettings-Location="Top" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxTimeEdit runat="server" ID="teAddAppointmentTime" ClientInstanceName="teAddAppointmentTime" Width="100%">
                                                            <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddAppointment" Display="Dynamic">
                                                                <RequiredField IsRequired="true" ErrorText="Required" />
                                                            </ValidationSettings>
                                                        </dx:ASPxTimeEdit>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="SLOTS" CaptionSettings-Location="Top" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxSpinEdit runat="server" ID="seAddAppointmentSlots" ClientInstanceName="seAddAppointmentSlots" Width="100%" MinValue="1" MaxValue="1000" Increment="1" NumberType="Integer" >
                                                            <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddAppointment" Display="Dynamic">
                                                                <RequiredField IsRequired="true" ErrorText="Required" />
                                                            </ValidationSettings>
                                                        </dx:ASPxSpinEdit>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%" Paddings-PaddingTop="15px">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <table>
                                                            <tr>
                                                                <td style="padding-right: 20px; padding-top: 0px">
                                                                    <dx:ASPxButton ID="txtDecline" ClientInstanceName="txtDecline" runat="server" Text="Cancel" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false">
                                                                        <ClientSideEvents Click="function(s,e){addAppointmet.Hide();}" />
                                                                        <Image IconID="outlookinspired_cancel_svg_white_16x16"></Image>
                                                                    </dx:ASPxButton>
                                                                </td>
                                                                <td style="padding-right: 00px; padding-top: 0px">
                                                                    <dx:ASPxButton ID="txtComplete" ClientInstanceName="txtComplete" runat="server" Text="SUBMIT" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false">
                                                                        <ClientSideEvents Click="onSubmitClick" />
                                                                        <Image IconID="diagramicons_check_svg_white_16x16"></Image>
                                                                    </dx:ASPxButton>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="left" Width="100%" Paddings-PaddingTop="15px">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxLabel ID="lblError" ClientInstanceName="lblError" runat="server" ClientVisible="true" Text="" ForeColor="Red" Font-Bold="true" Visible="false">
                                                        </dx:ASPxLabel>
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
    </dx:ASPxPopupControl>

    <dx:ASPxPopupControl ID="schedPopup" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="schedPopup"
        HeaderText="APPROVAL DETAILS" HeaderStyle-Paddings-PaddingBottom="5px" 
        HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#17a2b8" 
        HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular" AllowDragging="True" 
        PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MinHeight="600px" MaxWidth="1200px" />
        <ClientSideEvents PopUp="CalendarInit" CloseUp="CalendarRefresh" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="schedCalendarCallback" ClientInstanceName="schedCalendarCallback" runat="server" Width="100%" Height="100%" OnCallback="schedCalendarCallback_Callback">
                    <SettingsLoadingPanel Enabled="false" />
                    <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Saving Information....');LoadingPanel.Show();}" EndCallback="onSchedCalendarEndCallback" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <asp:HiddenField ID="HAppointmentDate" ClientIDMode="Static" runat="server" />
                            <asp:HiddenField ID="AppointmentID" ClientIDMode="Static" runat="server" />
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
                <dx:ASPxPageControl ID="ASPxPageControl1" ClientInstanceName="SchedulingPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                    <TabPages>
                        <dx:TabPage Text="Main">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout1" CssClass="formLayout" Width="100%" Height="100%">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                        <Items>
                                            <dx:LayoutGroup ColCount="3" GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                                                <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                    <Breakpoints>
                                                        <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="1" Name="S" />
                                                        <dx:LayoutBreakpoint MaxWidth="768" ColumnCount="1" Name="M" />
                                                        <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="3" Name="L" />
                                                    </Breakpoints>
                                                </GridSettings>
                                                <GroupBoxStyle>
                                                    <Caption Font-Bold="true" Font-Size="16" />
                                                </GroupBoxStyle>
                                                <Items>
                                                    <dx:LayoutItem ShowCaption="False" ColumnSpan="2">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <div id="calendar">
                                                                </div>
                                                                <dx:ASPxLabel ID="ASPxLabel22" Text="*Select the DATE with available slots" runat="server" Font-Size="Large" Font-Bold="true" ForeColor="Red"></dx:ASPxLabel>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False" ColumnSpan="1">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <div class="card">
                                                                    <div class="card-header">
                                                                        <span class="card-title">SCHEDULE INFORMATION</span>
                                                                    </div>
                                                                    <div class="card-content">
                                                                        <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout3" ClientInstanceName="ScheduleInformation" CssClass="formLayout" UseDefaultPaddings="false" ClientVisible="true" Width="100%" Height="100%">
                                                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                                            <Items>
                                                                                <dx:LayoutGroup Caption="SCHEDULE Information" ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="true">
                                                                                    <SettingsItemCaptions Location="Top" />
                                                                                    <GroupBoxStyle>
                                                                                        <Caption Font-Bold="true" Font-Size="16" />
                                                                                    </GroupBoxStyle>
                                                                                    <Items>
                                                                                        <dx:LayoutItem Caption="Office " CaptionSettings-Location="NotSet" CaptionStyle-ForeColor="Black" CaptionStyle-Font-Size="Large">
                                                                                            <LayoutItemNestedControlCollection>
                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                    <dx:ASPxLabel ID="ASPxLabel12" ClientInstanceName="SchedOffice" runat="server" Font-Size="Large" Font-Bold="true" ForeColor="Black"></dx:ASPxLabel>
                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                            </LayoutItemNestedControlCollection>
                                                                                        </dx:LayoutItem>
                                                                                        <dx:LayoutItem Caption="Preferred Appointment Date " CaptionSettings-Location="NoSet" CaptionStyle-ForeColor="Black" CaptionStyle-Font-Size="Large">
                                                                                            <LayoutItemNestedControlCollection>
                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                    <dx:ASPxLabel ID="ASPxLabel14" ClientInstanceName="PreSchedDate" runat="server" Font-Size="Large" Font-Bold="true" ForeColor="Black"></dx:ASPxLabel>
                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                            </LayoutItemNestedControlCollection>
                                                                                        </dx:LayoutItem>
                                                                                        <dx:LayoutItem Caption="Old Appointment Date " CaptionSettings-Location="NoSet" CaptionStyle-ForeColor="Black" CaptionStyle-Font-Size="Large">
                                                                                            <LayoutItemNestedControlCollection>
                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                    <dx:ASPxLabel ID="ASPxLabel13" ClientInstanceName="SchedDate" runat="server" Font-Size="Large" Font-Bold="true" ForeColor="Black"></dx:ASPxLabel>
                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                            </LayoutItemNestedControlCollection>
                                                                                        </dx:LayoutItem>
                                                                                        <dx:LayoutItem Caption="Appointment Time " CaptionSettings-Location="NoSet" CaptionStyle-ForeColor="Black" CaptionStyle-Font-Size="Large">
                                                                                            <LayoutItemNestedControlCollection>
                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                    <dx:ASPxLabel ID="ASPxLabel16" ClientInstanceName="SchedTime" runat="server" Font-Size="Large" Font-Bold="true" ForeColor="Black"></dx:ASPxLabel>
                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                            </LayoutItemNestedControlCollection>
                                                                                        </dx:LayoutItem>
                                                                                    </Items>
                                                                                </dx:LayoutGroup>
                                                                            </Items>
                                                                        </dx:ASPxFormLayout>
                                                                    </div>
                                                                </div>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                </Items>
                                            </dx:LayoutGroup>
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
                                                                        <td style="padding-right: 10px">
                                                                            <dx:ASPxButton ID="ASPxButton6" ClientInstanceName="btnSchedCancel" runat="server" Text="Cancel" Width="100" AutoPostBack="false">
                                                                                <ClientSideEvents Click="function(s,e) {schedPopup.Hide();}" />
                                                                                <Image IconID="outlookinspired_cancel_svg_white_16x16"></Image>
                                                                            </dx:ASPxButton>
                                                                        </td>
                                                                        <td>
                                                                            <dx:ASPxButton ID="ASPxButton5" ClientInstanceName="btnSchedNext" runat="server" Text="UPDATE" Width="100" AutoPostBack="false">
                                                                                <ClientSideEvents Click="onUpdateClick" />
                                                                                <Image IconID="arrows_doublenext_svg_white_16x16"></Image>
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

            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <dx:ASPxPopupControl ID="releasingPopup" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="releasingPopup"
        HeaderText="APPROVAL DETAILS" HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular" AllowDragging="True" PopupAnimationType="Auto" EnableViewState="False" AutoUpdatePosition="true">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MinHeight="600px" MaxWidth="1200px" />
        <ClientSideEvents PopUp="CalendarRelease" CloseUp="CalendarReleaseRefresh" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="releasingCallback" ClientInstanceName="releasingCallback" runat="server" Width="100%" Height="100%" OnCallback="releasingCallback_Callback">
                    <SettingsLoadingPanel Enabled="false" />
                    <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Saving Information....');LoadingPanel.Show();}" EndCallback="onReleasingEndCallback" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <asp:HiddenField ID="releasingID" ClientIDMode="Static" runat="server" />
                            <asp:HiddenField ID="releasingAppointmentDate" ClientIDMode="Static" runat="server" />
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
                <dx:ASPxPageControl ID="ASPxPageControl2" ClientInstanceName="SchedulingPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                    <TabPages>
                        <dx:TabPage Text="Main">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout4" CssClass="formLayout" Width="100%">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                        <Items>
                                            <dx:LayoutGroup ColCount="3" GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                                                <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                    <Breakpoints>
                                                        <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="1" Name="S" />
                                                        <dx:LayoutBreakpoint MaxWidth="768" ColumnCount="1" Name="M" />
                                                        <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="3" Name="L" />
                                                    </Breakpoints>
                                                </GridSettings>
                                                <GroupBoxStyle>
                                                    <Caption Font-Bold="true" Font-Size="16" />
                                                </GroupBoxStyle>
                                                <Items>
                                                    <dx:LayoutItem ShowCaption="False" ColumnSpan="2">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <div id="releasingCalendar">
                                                                </div>
                                                                <dx:ASPxLabel ID="ASPxLabel1" Text="*Select the DATE with available slots" runat="server" Font-Size="Large" Font-Bold="true" ForeColor="Red"></dx:ASPxLabel>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False" ColumnSpan="1">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <div class="card">
                                                                    <div class="card-header">
                                                                        <span class="card-title">SCHEDULE INFORMATION</span>
                                                                    </div>
                                                                    <div class="card-content">
                                                                        <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout5" ClientInstanceName="ScheduleInformation" CssClass="formLayout" UseDefaultPaddings="false" ClientVisible="true" Width="100%" Height="100%">
                                                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                                            <Items>
                                                                                <dx:LayoutGroup Caption="SCHEDULE Information" ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="true">
                                                                                    <SettingsItemCaptions Location="Top" />
                                                                                    <GroupBoxStyle>
                                                                                        <Caption Font-Bold="true" Font-Size="16" />
                                                                                    </GroupBoxStyle>
                                                                                    <Items>
                                                                                        <dx:LayoutItem Caption="Office " CaptionSettings-Location="NotSet" CaptionStyle-ForeColor="Black" CaptionStyle-Font-Size="Large">
                                                                                            <LayoutItemNestedControlCollection>
                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                    <dx:ASPxLabel ID="ASPxLabel2" ClientInstanceName="releasingOffice" runat="server" Font-Size="Large" Font-Bold="true" ForeColor="Black"></dx:ASPxLabel>
                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                            </LayoutItemNestedControlCollection>
                                                                                        </dx:LayoutItem>
                                                                                        <dx:LayoutItem Caption="Preferred Appointment Date " CaptionSettings-Location="NoSet" CaptionStyle-ForeColor="Black" CaptionStyle-Font-Size="Large">
                                                                                            <LayoutItemNestedControlCollection>
                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                    <dx:ASPxLabel ID="ASPxLabel3" ClientInstanceName="releasingPreSched" runat="server" Font-Size="Large" Font-Bold="true" ForeColor="Black"></dx:ASPxLabel>
                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                            </LayoutItemNestedControlCollection>
                                                                                        </dx:LayoutItem>
                                                                                        <dx:LayoutItem Caption="Old Appointment Date " CaptionSettings-Location="NoSet" CaptionStyle-ForeColor="Black" CaptionStyle-Font-Size="Large">
                                                                                            <LayoutItemNestedControlCollection>
                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                    <dx:ASPxLabel ID="ASPxLabel4" ClientInstanceName="releasingOldSched" runat="server" Font-Size="Large" Font-Bold="true" ForeColor="Black"></dx:ASPxLabel>
                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                            </LayoutItemNestedControlCollection>
                                                                                        </dx:LayoutItem>
                                                                                        <dx:LayoutItem Caption="Appointment Time " CaptionSettings-Location="NoSet" CaptionStyle-ForeColor="Black" CaptionStyle-Font-Size="Large">
                                                                                            <LayoutItemNestedControlCollection>
                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                    <dx:ASPxLabel ID="ASPxLabel5" ClientInstanceName="releasingTime" runat="server" Font-Size="Large" Font-Bold="true" ForeColor="Black"></dx:ASPxLabel>
                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                            </LayoutItemNestedControlCollection>
                                                                                        </dx:LayoutItem>
                                                                                    </Items>
                                                                                </dx:LayoutGroup>
                                                                            </Items>
                                                                        </dx:ASPxFormLayout>
                                                                    </div>
                                                                </div>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                </Items>
                                            </dx:LayoutGroup>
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
                                                                        <td style="padding-right: 10px">
                                                                            <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="btnSchedCancel" runat="server" Text="Cancel" Width="100" AutoPostBack="false">
                                                                                <ClientSideEvents Click="function(s,e) {releasingPopup.Hide();}" />
                                                                                <Image IconID="outlookinspired_cancel_svg_white_16x16"></Image>
                                                                            </dx:ASPxButton>
                                                                        </td>
                                                                        <td>
                                                                            <dx:ASPxButton ID="ASPxButton2" ClientInstanceName="btnSchedNext" runat="server" Text="UPDATE" Width="100" AutoPostBack="false">
                                                                                <ClientSideEvents Click="onReleasingUpdate" />
                                                                                <Image IconID="arrows_doublenext_svg_white_16x16"></Image>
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

            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>




    <dx:ASPxLoadingPanel ID="LoadingPanel" runat="server" ClientInstanceName="LoadingPanel" Modal="true" Width="10%" LoadingDivStyle-Opacity="50" ImagePosition="Left" ImageSpacing="10px" />
    <script type="text/javascript">
        //ESERVICES CALENDAR
        $('#calendar').fullCalendar({
            themeSystem: 'bootstrap4',
            header: {
                left: '',
                center: 'title',
                right: 'today prev,next'
            },
            aspectRatio: 2,
            selectable: true,
            editable: false,
            now: new Date(),
            eventSources: [
                {
                    events: function (start, end, timezone, callback) {
                        var events = [];
                        $.ajax({
                            type: "POST",
                            url: "application-appointment.aspx/GetAppointments",
                            async: true,
                            dataType: "json",
                            contentType: "application/json; charset=utf-8",
                            data: "{ ServiceID: '" + ServiceID + "'}",
                            success: function (response) {
                                $.each(JSON.parse(response.d),
                                    function (i, data) {
                                        if (data.SLOTS >= 1) {
                                            events.push({
                                                id: data.APPOINTMENT_ID,
                                                title: `${data.SLOTS} ${(data.SLOTS > 1) ? "Slots" : "Slot"}`,
                                                start: new Date(data.APPOINTMENT_DATE_STR),
                                                clickable: true
                                            });
                                        } else {
                                            events.push({
                                                id: data.APPOINTMENT_ID,
                                                title: "No slots available!",
                                                start: new Date(data.APPOINTMENT_DATE_STR),
                                                color: "red",
                                                clickable: false
                                            });
                                        }
                                    });
                                callback(events);
                            },
                            error: function (jqXHR, status, err) {
                                callback(events);
                            }
                        });
                    }
                }
            ],
            timeFormat: 'h(:mm) A',
            eventRender: function (eventObj, $el) {
                if (eventObj.url) {
                    $el.removeAttr('href');
                }
                $el.css('margin-top', '0.2em');
                $el.css('margin-bottom', '0.2em');
                $el.css('box-shadow', '3px 3px #636363');
                $el.css('text-align', 'center');
                $el.css('cursor', 'pointer');
                $el.css('height', '3em');
                $el.find('.fc-time').append('<br/>');
            },
            eventClick: function (calEvent, jsEvent, view) {
                if (!calEvent.clickable)
                    return;
                var appointmentDate = new Date(calEvent.start);
                var appointmentID = calEvent.id;
                $("#HAppointmentDate").val(moment(appointmentDate).format("DD/MM/YYYY hh:mm:ss A"));
                $("#AppointmentID").val(appointmentID);
                SchedOffice.SetText("Main Office");
                PreSchedDate.SetText(moment(appointmentDate).format("dddd, MMMM D YYYY"));
                SchedTime.SetText(moment(appointmentDate).format("h:mm A"));
                AppointmentSched = moment(appointmentDate).format("dddd, MMMM D YYYY hh:mm:ss A");
                var TravelDate = new Date(appointmentDate).toLocaleDateString();
            }
        })
    </script>


    <script type="text/javascript">
        //LOCAL CALENDAR
        $('#releasingCalendar').fullCalendar({
            themeSystem: 'bootstrap4',
            header: {
                left: '',
                center: 'title',
                right: 'today prev,next'
            },
            aspectRatio: 2,
            selectable: true,
            editable: false,
            now: new Date(),
            eventSources: [
                {
                    events: function (start, end, timezone, callback) {
                        var events = [];
                        $.ajax({
                            type: "POST",
                            url: url,
                            async: true,
                            dataType: "json",
                            contentType: "application/json; charset=utf-8",
                            success: function (response) {
                                $.each(JSON.parse(response.d),
                                    function (i, data) {
                                        if (data.SLOTS >= 1) {
                                            events.push({
                                                id: data.ID,
                                                title: `${data.SLOTS} ${(data.SLOTS > 1) ? "Slots" : "Slot"}`,
                                                start: new Date(data.APPOINTMENT_DATE_STR),
                                                clickable: true
                                            });
                                        } else {
                                            events.push({
                                                id: data.ID,
                                                title: "No slots available!",
                                                start: new Date(data.APPOINTMENT_DATE_STR),
                                                color: "red",
                                                clickable: false
                                            });
                                        }
                                    });
                                callback(events);
                            },
                            error: function (jqXHR, status, err) {
                                callback(events);
                            }
                        });
                    }
                }
            ],
            timeFormat: 'h(:mm) A',
            eventRender: function (eventObj, $el) {
                if (eventObj.url) {
                    $el.removeAttr('href');
                }
                $el.css('margin-top', '0.2em');
                $el.css('margin-bottom', '0.2em');
                $el.css('box-shadow', '3px 3px #636363');
                $el.css('text-align', 'center');
                $el.css('cursor', 'pointer');
                $el.css('height', '3em');
                $el.find('.fc-time').append('<br/>');
            },
            eventClick: function (calEvent, jsEvent, view) {
                if (!calEvent.clickable)
                    return;
                var appointmentDate = new Date(calEvent.start);
                var appointmentID = calEvent.id;
                $("#releasingID").val(appointmentID);
                releasingOffice.SetText("Main Office");
                releasingPreSched.SetText(moment(appointmentDate).format("dddd, MMMM D YYYY"));
                releasingTime.SetText(moment(appointmentDate).format("h:mm A"));
                AppointmentSched = moment(appointmentDate).format("dddd, MMMM D YYYY hh:mm:ss A");
                var TravelDate = new Date(appointmentDate).toLocaleDateString();
            }
        })
    </script>
</asp:Content>
