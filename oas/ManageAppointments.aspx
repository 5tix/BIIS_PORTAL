<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ManageAppointments.aspx.cs" Inherits="BIIS_PORTAL.oas.ManageAppointments" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link rel="stylesheet" href="<%= ResolveUrl("~/assets/css/fullcalendar.min.css") %>" />
    <style type="text/css">
        .dxflRequired_MaterialCompact {
            color: red !important;
        }

        .fc-day-grid-event:hover {
            background-color: #636363;
        }
    </style>
    <script type="text/javascript">
        function cmbAccountTypeOnValueChanged(s, e) {
            if (ASPxClientEdit.ValidateGroup("vgFilter")) {
                calendar.fullCalendar('refetchEvents');
            }
        }

        function cmbOfficeOnValueChanged(s, e) {
            cmbService.SetValue(null);
            cmbAccountType.SetValue(null);
        }

        function cmbServiceOnValueChanged(s, e) {
            cmbAccountType.SetValue(null);
        }

        function btnAddAppointmentOnClick(s, e) {
            pcAddAppointment.Show();
        }

        function btnAddAppointmentSubmitOnClick(s, e) {
            if (confirm("Are you sure you want to proceed?")) {
                if (ASPxClientEdit.ValidateGroup("vgAddAppointment")) {
                    cpAddAppointment.PerformCallback();
                }
            }
        }

        function cpAddAppointmentOnEndCallback(s, e) {
            setTimeout(function () {
                lblAddAppointmentMessage.SetText(null);
                lblAddAppointmentMessage.SetVisible(false);
            }, 3000);
        }

        function pcAddAppointmentOnClosing(s, e) {
            ASPxClientEdit.ClearGroup("vgAddAppointment");
            calendar.fullCalendar('refetchEvents');
        }

        function btnAddSlotsOnClick(s, e) {
            pcAddSlots.Show();
        }

        function cpAddSlotsOnEndCallback(s, e) {
            setTimeout(function () {
                lblAddSlotsMessage.SetText(null);
                lblAddSlotsMessage.SetVisible(false);
            }, 3000);
        }

        function pcAddSlotsOnClosing(s, e) {
            ASPxClientEdit.ClearGroup("vgAddSlots");
            calendar.fullCalendar('refetchEvents');
        }

        function btnAddSlotsSubmitOnClick(s, e) {
            if (confirm("Are you sure you want to proceed?")) {
                if (ASPxClientEdit.ValidateGroup("vgAddSlots")) {
                    cpAddSlots.PerformCallback();
                }
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <div class="center-align">
                <h3>ONLINE APPOINTMENT SYSTEM</h3>
                <h4>MANAGE APPOINTMENTS</h4>
                <hr />
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col s12">
            <div class="card-panel center-align">
                <dx:ASPxFormLayout runat="server" ID="flFilter" ClientInstanceName="flFilter" Width="100%">
                    <SettingsItemCaptions Location="Top" />
                    <SettingsAdaptivity GridSettings-StretchLastItem="True" />
                    <Items>
                        <dx:LayoutItem Caption="Office">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <dx:ASPxComboBox runat="server" Width="100%" DropDownStyle="DropDownList" ID="cmbOffice" ClientInstanceName="cmbOffice" DataSourceID="dsOffice" ValueField="OFFICE_ID" TextField="OFFICE_NAME" ValueType="System.String">
                                        <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgFilter" Display="Dynamic">
                                            <RequiredField IsRequired="true" ErrorText="Required" />
                                        </ValidationSettings>
                                        <ClientSideEvents ValueChanged="cmbOfficeOnValueChanged" />
                                    </dx:ASPxComboBox>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem Caption="Service">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <dx:ASPxComboBox runat="server" Width="100%" DropDownStyle="DropDownList" ID="cmbService" ClientInstanceName="cmbService" DataSourceID="dsService" ValueField="SERVICE_ID" TextField="SERVICE_NAME" ValueType="System.String">
                                        <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgFilter" Display="Dynamic">
                                            <RequiredField IsRequired="true" ErrorText="Required" />
                                        </ValidationSettings>
                                        <ClientSideEvents ValueChanged="cmbServiceOnValueChanged" />
                                    </dx:ASPxComboBox>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem Caption="Account Type">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <dx:ASPxComboBox runat="server" Width="100%" DropDownStyle="DropDownList" ID="cmbAccountType" ClientInstanceName="cmbAccountType" DataSourceID="dsAccountType" ValueField="ACCOUNT_TYPE_ID" TextField="ACCOUNT_TYPE_NAME" ValueType="System.String">
                                        <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgFilter" Display="Dynamic">
                                            <RequiredField IsRequired="true" ErrorText="Required" />
                                        </ValidationSettings>
                                        <ClientSideEvents ValueChanged="cmbAccountTypeOnValueChanged" />
                                    </dx:ASPxComboBox>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem ShowCaption="False">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <dx:ASPxButton runat="server" ID="btnAddAppointment" ClientInstanceName="btnAddAppointment" Width="150px" Height="50px" Text="&#xf055; Add Slots" AutoPostBack="False" UseSubmitBehavior="False">
                                        <ClientSideEvents Click="btnAddAppointmentOnClick" />
                                    </dx:ASPxButton>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem ShowCaption="False">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <dx:ASPxButton runat="server" ID="btnAddSlots" ClientInstanceName="btnAddSlots" Width="150px" Height="50px" Text="&#xf055; Increase Slots" AutoPostBack="False" UseSubmitBehavior="False" BackColor="#26a69a">
                                        <ClientSideEvents Click="btnAddSlotsOnClick" />
                                    </dx:ASPxButton>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                    </Items>
                </dx:ASPxFormLayout>
                <hr />
                <div id="calendar"></div>
            </div>
        </div>
    </div>
    <dx:ASPxPopupControl runat="server" ID="pcAddAppointment" ClientInstanceName="pcAddAppointment" Modal="true" CloseOnEscape="true" PopupVerticalAlign="WindowCenter" PopupHorizontalAlign="WindowCenter" CloseAction="CloseButton" Width="700" Height="700" AutoUpdatePosition="true" ScrollBars="Auto" HeaderText="Add Slots" ShowFooter="False" PopupAnimationType="Fade">
        <ClientSideEvents Closing="pcAddAppointmentOnClosing" />
        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle"></HeaderStyle>
        <SettingsAdaptivity Mode="Always" HorizontalAlign="WindowCenter" VerticalAlign="WindowCenter" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel runat="server" ID="cpAddAppointment" ClientInstanceName="cpAddAppointment" Width="100%" OnCallback="cpAddAppointment_Callback">
                    <ClientSideEvents EndCallback="cpAddAppointmentOnEndCallback" />
                    <PanelCollection>
                        <dx:PanelContent runat="server">
                            <dx:ASPxFormLayout runat="server" ID="flAddAppointment" ClientInstanceName="flAddAppointment" Width="100%">
                                <SettingsItemCaptions Location="Top" />
                                <SettingsAdaptivity GridSettings-StretchLastItem="True" />
                                <Items>
                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ID="lblAddAppointmentMessage" ClientInstanceName="lblAddAppointmentMessage" Font-Bold="true" Font-Size="Medium" ClientVisible="False" Width="100%" />
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Office">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxTokenBox runat="server" ID="tbAddAppointmentOffice" ClientInstanceName="tbAddAppointmentOffice" Width="100%" DataSourceID="dsOffice" ItemValueType="System.String" ValueField="OFFICE_ID" TextField="OFFICE_NAME" AllowCustomTokens="False" IncrementalFilteringMode="StartsWith" TextSeparator=",">
                                                    <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddAppointment" Display="Dynamic">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxTokenBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Service">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxComboBox runat="server" Width="100%" ID="cmbAddAppointmentService" ClientInstanceName="cmbAddAppointmentService" ValueField="SERVICE_ID" TextField="SERVICE_NAME" ValueType="System.String" DataSourceID="dsService" HelpText="Leave blank if slots is based on office." AllowNull="True">
                                                    <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddAppointment" Display="Dynamic">
                                                    </ValidationSettings>
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Account Type">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxComboBox runat="server" Width="100%" ID="cmbAddAppointmentAccountType" ClientInstanceName="cmbAddAppointmentAccountType" ValueField="ACCOUNT_TYPE_ID" TextField="ACCOUNT_TYPE_NAME" ValueType="System.String" DataSourceID="dsAccountType" AllowNull="True">
                                                    <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddAppointment" Display="Dynamic">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Included Day">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxComboBox runat="server" ID="cmbAddAppointmentIncludedDay" ValueType="System.String" ClientInstanceName="cmbAddAppointmentIncludedDay" Width="100%" AllowNull="True">
                                                    <Items>
                                                        <dx:ListEditItem Value="MONDAY - FRIDAY" />
                                                        <dx:ListEditItem Value="MONDAY - SATURDAY" />
                                                        <dx:ListEditItem Value="MONDAY - SUNDAY" />
                                                        <dx:ListEditItem Value="SATURDAY" />
                                                        <dx:ListEditItem Value="SUNDAY" />
                                                    </Items>
                                                    <ValidationSettings Display="Dynamic" ValidationGroup="vgAddAppointment" ErrorDisplayMode="Text" ErrorTextPosition="Bottom">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="From">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxDateEdit runat="server" ID="deAddAppointmentFrom" ClientInstanceName="deAddAppointmentFrom" Width="100%" DisplayFormatString="dddd, MMMM dd, yyyy" EditFormatString="MM/dd/yyyy" EditFormat="Custom" HelpText="Format (mm/dd/yyyy)">
                                                    <HelpTextSettings DisplayMode="Popup" Position="Top"></HelpTextSettings>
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
                                    <dx:LayoutItem Caption="To">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxDateEdit runat="server" ID="deAddAppointmentTo" ClientInstanceName="deAddAppointmentTo" Width="100%" DisplayFormatString="dddd, MMMM dd, yyyy" EditFormatString="MM/dd/yyyy" EditFormat="Custom" HelpText="Format (mm/dd/yyyy)">
                                                    <HelpTextSettings DisplayMode="Popup" Position="Top"></HelpTextSettings>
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
                                    <dx:LayoutItem Caption="Business Hours (From)">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxTimeEdit runat="server" ID="teAddAppointmentBusinessHourFrom" ClientInstanceName="teAddAppointmentBusinessHourFrom" Width="100%" EditFormat="Custom" EditFormatString="h:mm tt" DisplayFormatString="h:mm tt" AllowNull="True" AllowMouseWheel="False">
                                                    <ClearButton DisplayMode="OnHover" />
                                                    <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddAppointment" Display="Dynamic">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxTimeEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Business Hours (To)">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxTimeEdit runat="server" ID="teAddAppointmentBusinessHourTo" ClientInstanceName="teAddAppointmentBusinessHourTo" Width="100%" EditFormat="Custom" EditFormatString="h:mm tt" DisplayFormatString="h:mm tt" AllowNull="True" AllowMouseWheel="False">
                                                    <ClearButton DisplayMode="OnHover" />
                                                    <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddAppointment" Display="Dynamic">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxTimeEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Time Period">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxTimeEdit runat="server" ID="teAddAppointmentTimePeriod" ClientInstanceName="teAddAppointmentTimePeriod" Width="100%" EditFormat="Custom" EditFormatString="H:mm" DisplayFormatString="H:mm" AllowNull="True" AllowMouseWheel="False">
                                                    <ClearButton DisplayMode="OnHover" />
                                                    <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddAppointment" Display="Dynamic">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxTimeEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Slots">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxSpinEdit runat="server" ID="seAddAppointmentSlots" ClientInstanceName="seAddAppointmentSlots" Width="100%" MinValue="1" MaxValue="1000" Increment="1" NumberType="Integer" AllowMouseWheel="False">
                                                    <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddAppointment" Display="Dynamic">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxSpinEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:EmptyLayoutItem />
                                    <dx:LayoutItem ShowCaption="False">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxButton runat="server" ID="btnAddAppointmentSubmit" ClientInstanceName="btnAddAppointmentSubmit" Width="100%" Height="50px" Text="Submit &#xf1d9;" AutoPostBack="False" UseSubmitBehavior="True">
                                                    <ClientSideEvents Click="btnAddAppointmentSubmitOnClick" />
                                                </dx:ASPxButton>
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
    </dx:ASPxPopupControl>
    <dx:ASPxPopupControl runat="server" ID="pcAddSlots" ClientInstanceName="pcAddSlots" Modal="true" CloseOnEscape="true" PopupVerticalAlign="WindowCenter" PopupHorizontalAlign="WindowCenter" CloseAction="CloseButton" Width="700" Height="700" AutoUpdatePosition="true" ScrollBars="Auto" HeaderText="Increase Slots" ShowFooter="False" PopupAnimationType="Fade">
        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle"></HeaderStyle>
        <SettingsAdaptivity Mode="Always" HorizontalAlign="WindowCenter" VerticalAlign="WindowCenter" />
        <ClientSideEvents Closing="pcAddSlotsOnClosing" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel runat="server" ID="cpAddSlots" ClientInstanceName="cpAddSlots" Width="100%" OnCallback="cpAddSlots_Callback">
                    <ClientSideEvents EndCallback="cpAddSlotsOnEndCallback" />
                    <PanelCollection>
                        <dx:PanelContent runat="server">
                            <dx:ASPxFormLayout runat="server" ID="flAddSlots" ClientInstanceName="flAddSlots" Width="100%">
                                <SettingsItemCaptions Location="Top" />
                                <SettingsAdaptivity GridSettings-StretchLastItem="True" />
                                <Items>
                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ID="lblAddSlotsMessage" ClientInstanceName="lblAddSlotsMessage" Font-Bold="true" Font-Size="Medium" ClientVisible="False" Width="100%" />
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Office">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxTokenBox runat="server" ID="tbAddSlotsOffice" ClientInstanceName="tbAddSlotsOffice" Width="100%" DataSourceID="dsOffice" ItemValueType="System.String" ValueField="OFFICE_ID" TextField="OFFICE_NAME" AllowCustomTokens="False" IncrementalFilteringMode="StartsWith" TextSeparator=",">
                                                    <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddSlots" Display="Dynamic">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxTokenBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Service">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxComboBox runat="server" Width="100%" ID="cmbAddSlotsService" ClientInstanceName="cmbAddSlotsService" ValueField="SERVICE_ID" TextField="SERVICE_NAME" ValueType="System.String" DataSourceID="dsService" HelpText="Leave blank if slots is based on office." AllowNull="True">
                                                    <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddSlots" Display="Dynamic">
                                                    </ValidationSettings>
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Account Type">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxComboBox runat="server" Width="100%" ID="cmbAddSlotsAccountType" ClientInstanceName="cmbAddSlotsAccountType" ValueField="ACCOUNT_TYPE_ID" TextField="ACCOUNT_TYPE_NAME" ValueType="System.String" DataSourceID="dsAccountType" AllowNull="True">
                                                    <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddSlots" Display="Dynamic">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="From">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxDateEdit runat="server" ID="deAddSlotsAppointmentFrom" ClientInstanceName="deAddSlotsAppointmentFrom" Width="100%" DisplayFormatString="dddd, MMMM dd, yyyy" EditFormatString="MM/dd/yyyy" EditFormat="Custom" HelpText="Format (mm/dd/yyyy)">
                                                    <HelpTextSettings DisplayMode="Popup" Position="Top"></HelpTextSettings>
                                                    <CalendarProperties>
                                                        <FastNavProperties DisplayMode="Inline" />
                                                    </CalendarProperties>
                                                    <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddSlots" Display="Dynamic">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxDateEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="To">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxDateEdit runat="server" ID="deAddSlotsAppointmentTo" ClientInstanceName="deAddSlotsAppointmentTo" Width="100%" DisplayFormatString="dddd, MMMM dd, yyyy" EditFormatString="MM/dd/yyyy" EditFormat="Custom" HelpText="Format (mm/dd/yyyy)">
                                                    <HelpTextSettings DisplayMode="Popup" Position="Top"></HelpTextSettings>
                                                    <CalendarProperties>
                                                        <FastNavProperties DisplayMode="Inline" />
                                                    </CalendarProperties>
                                                    <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddSlots" Display="Dynamic">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxDateEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Business Hours (From)">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxTimeEdit runat="server" ID="teAddSlotsBusinessHourFrom" ClientInstanceName="teAddSlotsBusinessHourFrom" Width="100%" EditFormat="Custom" EditFormatString="h:mm tt" DisplayFormatString="h:mm tt" AllowNull="True" AllowMouseWheel="False">
                                                    <ClearButton DisplayMode="OnHover" />
                                                    <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddSlots" Display="Dynamic">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxTimeEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Business Hours (To)">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxTimeEdit runat="server" ID="teAddSlotsBusinessHourTo" ClientInstanceName="teAddSlotsBusinessHourTo" Width="100%" EditFormat="Custom" EditFormatString="h:mm tt" DisplayFormatString="h:mm tt" AllowNull="True" AllowMouseWheel="False">
                                                    <ClearButton DisplayMode="OnHover" />
                                                    <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddSlots" Display="Dynamic">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxTimeEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Slots to increased">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxSpinEdit runat="server" ID="seAddSlotsNoOfSlots" ClientInstanceName="seAddSlotsNoOfSlots" Width="100%" MinValue="1" MaxValue="1000" Increment="1" NumberType="Integer" AllowMouseWheel="False">
                                                    <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddSlots" Display="Dynamic">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxSpinEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:EmptyLayoutItem />
                                    <dx:LayoutItem ShowCaption="False">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxButton runat="server" ID="btnAddSlotsSubmit" ClientInstanceName="btnAddSlotsSubmit" Width="100%" Height="50px" Text="Submit &#xf1d9;" AutoPostBack="False" UseSubmitBehavior="True">
                                                    <ClientSideEvents Click="btnAddSlotsSubmitOnClick" />
                                                </dx:ASPxButton>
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
    </dx:ASPxPopupControl>
    <asp:SqlDataSource runat="server" ID="dsOffice" ConnectionString="<%$ ConnectionStrings:BI_OAS %>" ProviderName="<%$ ConnectionStrings:BI_OAS.ProviderName %>" SelectCommand="SELECT * FROM OFFICES ORDER BY OFFICE_NAME" />
    <asp:SqlDataSource runat="server" ID="dsService" ConnectionString="<%$ ConnectionStrings:BI_OAS %>" ProviderName="<%$ ConnectionStrings:BI_OAS.ProviderName %>" SelectCommand="SELECT * FROM SERVICES ORDER BY SERVICE_NAME" />
    <asp:SqlDataSource runat="server" ID="dsAccountType" ConnectionString="<%$ ConnectionStrings:BI_OAS %>" ProviderName="<%$ ConnectionStrings:BI_OAS.ProviderName %>" SelectCommand="SELECT * FROM ACCOUNT_TYPE ORDER BY ACCOUNT_TYPE_NAME" />
    <script type="text/javascript" src="<%= ResolveUrl("~/assets/js/moment.min.js") %>"></script>
    <script type="text/javascript" src="<%= ResolveUrl("~/assets/js/fullcalendar.min.js") %>"></script>
    <script type="text/javascript" src="<%= ResolveUrl("~/assets/js/gcal.min.js") %>"></script>
    <script type="text/javascript">
        const calendar = $('#calendar');
        calendar.fullCalendar({
            themeSystem: 'bootstrap4',
            header: {
                left: '',
                center: 'title',
                right: 'today prev,next'
            },
            timeFormat: 'h(:mm) A',
            selectable: false,
            editable: false,
            now: new Date(),
            googleCalendarApiKey: 'AIzaSyDxPSGdr7JoXSV3KOHTKFubl0xzirK-ysY',
            eventSources: [
                {
                    googleCalendarId: 'en.philippines#holiday@group.v.calendar.google.com',
                    color: 'red'
                },
                {
                    events: function (start, end, timezone, callback) {
                        let events = [];
                        $.ajax({
                            type: 'GET',
                            url: '/api/Holiday/GetAllByOfficeId',
                            data: { officeId: cmbOffice.GetValue() },
                            dataType: 'json',
                            contentType: 'application/json',
                            success: function (result, status, jqXHR) {
                                $.each(result,
                                    function (i, data) {
                                        events.push({
                                            title: data.HOLIDAY_NAME,
                                            start: new Date(data.HOLIDAY_DATE_STR),
                                            color: 'red',
                                            allDay: true
                                        });
                                    });
                                callback(events);
                            },
                            error: function (jqXHR, status, err) {
                                callback(events);
                            }
                        });
                    }
                },
                {
                    events: function (start, end, timezone, callback) {
                        let events = [];
                        $.ajax({
                            type: 'GET',
                            url: '/api/appointment/GetAllAppointmentsByOfficeIdServiceIdAndAccountTypeId',
                            data: { officeId: cmbOffice.GetValue(), serviceId: cmbService.GetValue(), accountTypeId: cmbAccountType.GetValue() },
                            dataType: 'json',
                            contentType: 'application/json',
                            success: function (response) {
                                $.each(response,
                                    function (i, data) {
                                        events.push({
                                            id: data.APPOINTMENT_ID,
                                            title: `${data.SLOTS} slot/s`,
                                            start: new Date(data.APPOINTMENT_DATE_STR),
                                            color: (data.SLOTS <= 0) ? 'red' : ''
                                        });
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
            }
        });
    </script>
</asp:Content>
