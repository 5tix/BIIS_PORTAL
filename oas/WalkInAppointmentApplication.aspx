<%@ Page Title="Walk-in Application" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="WalkInAppointmentApplication.aspx.cs" Inherits="BIIS_PORTAL.oas.WalkInAppointmentApplication" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
   <script type="text/javascript">
       const Office = {
           MainOffice: '<%= Oas.Domain.GlobalFields.Office.MainOffice %>'
       };

       function cmbOfficeOnInit(s, e) {
           s.SetValue(Office.MainOffice);
       }
       function btnSubmitOnClick(s, e) {
           if (ASPxClientEdit.ValidateGroup('vgApplication')) {
               cpAppointmentApplication.PerformCallback();
           }
       }


       function cpAppointmentApplicationOnEndCallback(s, e) {
           if (lblMessage.GetText()) {
               setTimeout(function () {
                   lblMessage.SetVisible(false);
               }, 3000);
           }
           ASPxClientEdit.ClearGroup('vgApplication');
           cmbOffice.SetValue(Office.MainOffice);
       }
   </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <h4 class="center-align"><%= Page.Title %></h4>
        </div>
    </div>
    <div class="row">
        <div class="col s12">
            <dx:ASPxCallbackPanel runat="server" ID="cpAppointmentApplication" ClientInstanceName="cpAppointmentApplication" Width="100%" OnCallback="cpAppointmentApplication_Callback">
                <ClientSideEvents EndCallback="cpAppointmentApplicationOnEndCallback" />
                <PanelCollection>
                    <dx:PanelContent runat="server">
                        <dx:ASPxFormLayout runat="server" ID="flAppointmentApplication" ClientInstanceName="flAppointmentApplication" Width="100%" ColumnCount="12">
                            <SettingsItemCaptions Location="Top" />
                            <SettingsAdaptivity GridSettings-StretchLastItem="True" AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                            <Items>
                                <dx:LayoutItem ColumnSpan="12" ShowCaption="False">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <div class="card-panel teal">
                                                <h5 class="white-text">* fields are required.</h5>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center" ColumnSpan="12">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel runat="server" ID="lblMessage" ClientInstanceName="lblMessage" Font-Bold="true" Font-Size="Medium" ClientVisible="false" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Office" ColumnSpan="4">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxComboBox runat="server" ID="cmbOffice" ClientInstanceName="cmbOffice" ValueType="System.String" TextField="OFFICE_NAME" ValueField="OFFICE_ID" DataSourceID="dsOffice">
                                                <ValidationSettings Display="Dynamic" ValidationGroup="vgApplication" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                                    <RequiredField IsRequired="true" ErrorText="Required" />
                                                </ValidationSettings>
                                                <ClientSideEvents Init="cmbOfficeOnInit" />
                                            </dx:ASPxComboBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Transaction Type" ColumnSpan="4">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxComboBox runat="server" ID="cmbService" ClientInstanceName="cmbService" ValueType="System.String" TextField="SERVICE_NAME" ValueField="SERVICE_ID" DataSourceID="dsService">
                                                <ValidationSettings Display="Dynamic" ValidationGroup="vgApplication" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                                    <RequiredField IsRequired="true" ErrorText="Required" />
                                                </ValidationSettings>
                                            </dx:ASPxComboBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Date & Time of Transaction" ColumnSpan="4">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxTimeEdit runat="server" ID="teTime" ClientInstanceName="teTime" Width="100%" EditFormat="Custom" EditFormatString="h:mm tt">
                                                <ValidationSettings Display="Dynamic" ValidationGroup="vgApplication" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                                    <RequiredField IsRequired="true" ErrorText="Required" />
                                                </ValidationSettings>
                                            </dx:ASPxTimeEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Name" ColumnSpan="4">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxTextBox runat="server" ID="txtName" ClientInstanceName="txtName" HelpText="e.g JUAN DELA A. CRUZ">
                                                <ValidationSettings ValidationGroup="vgApplication" Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                                    <RequiredField IsRequired="true" ErrorText="Required" />
                                                </ValidationSettings>
                                                <HelpTextSettings DisplayMode="Popup" Position="Bottom" EnablePopupAnimation="True" />
                                            </dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Gender" ColumnSpan="4">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxComboBox runat="server" ID="cmbGender" ValueType="System.String" ClientInstanceName="cmbGender">
                                                <Items>
                                                    <dx:ListEditItem Value="MALE" />
                                                    <dx:ListEditItem Value="FEMALE" />
                                                </Items>
                                                <ValidationSettings Display="Dynamic" ValidationGroup="vgApplication" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                                    <RequiredField IsRequired="true" ErrorText="Required" />
                                                </ValidationSettings>
                                            </dx:ASPxComboBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Philippine Mobile No" ColumnSpan="4">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxTextBox runat="server" ID="txtMobileNo" ClientInstanceName="txtMobileNo">
                                                <MaskSettings Mask="639000000000" IncludeLiterals="All" ErrorText="Invalid number" />
                                                <ValidationSettings ValidationGroup="vgApplication" Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                                    <RequiredField IsRequired="true" ErrorText="Required" />
                                                </ValidationSettings>
                                            </dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Residential Address" ColumnSpan="8">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxTextBox runat="server" ID="txtResidentialAddress" ClientInstanceName="txtResidentialAddress" Width="100%">
                                                <ValidationSettings ValidationGroup="vgApplication" Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                                    <RequiredField IsRequired="true" ErrorText="Required" />
                                                </ValidationSettings>
                                            </dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Email Address" ColumnSpan="4">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxTextBox runat="server" ID="txtEmailAddress" ClientInstanceName="txtEmailAddress">

                                                <ValidationSettings ValidationGroup="vgApplication" Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                                    <RegularExpression ErrorText="Invalid e-mail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" />
                                                </ValidationSettings>
                                            </dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:EmptyLayoutItem ColumnSpan="12" />
                                <dx:LayoutItem ColumnSpan="12" HorizontalAlign="Center" ShowCaption="False">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxButton runat="server" ID="btnSubmit" ClientInstanceName="btnSubmit" Width="150px" Height="50" Text="&#xf1d8; Submit" AutoPostBack="False">
                                                <ClientSideEvents Click="btnSubmitOnClick" />
                                            </dx:ASPxButton>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:ASPxFormLayout>
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>
        </div>
    </div>
    <asp:SqlDataSource runat="server" ID="dsOffice" ConnectionString="<%$ ConnectionStrings:BI_OAS %>" ProviderName="<%$ ConnectionStrings:BI_OAS.ProviderName %>" SelectCommand="SELECT * FROM OFFICES WHERE IS_DELETED = 0 ORDER BY OFFICE_NAME" />
    <asp:SqlDataSource runat="server" ID="dsService" ConnectionString="<%$ ConnectionStrings:BI_OAS %>" ProviderName="<%$ ConnectionStrings:BI_OAS.ProviderName %>" SelectCommand="SELECT * FROM SERVICES WHERE IS_DELETED = 0 ORDER BY SERVICE_NAME" />
    <asp:SqlDataSource runat="server" ID="dsCountry" ConnectionString="<%$ ConnectionStrings:BI_OAS %>" ProviderName="<%$ ConnectionStrings:BI_OAS.ProviderName %>" SelectCommand="SELECT * FROM COUNTRIES WHERE IS_DELETED = 0 ORDER BY COUNTRY_NAME" />
    <asp:SqlDataSource runat="server" ID="dsAppointment" ConnectionString="<%$ ConnectionStrings:BI_OAS %>" ProviderName="<%$ ConnectionStrings:BI_OAS.ProviderName %>" SelectCommand="SELECT TO_CHAR(APPOINTMENT_DATE, 'HH:MI AM') APPOINTMENT_DATE_STR FROM APPOINTMENTS WHERE SERVICE_ID IS NULL AND TRUNC(APPOINTMENT_DATE) = TRUNC(SYSDATE) AND IS_DELETED = 0 ORDER BY APPOINTMENT_DATE" />
</asp:Content>
