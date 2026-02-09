<%@ Page Title="Walk-in Application" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="WalkInAppointments.aspx.cs" Inherits="BIIS_PORTAL.oas.WalkInAppointments" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function cpWalkInAppointmentOnEndCallback(s, e) {
            if (s.cpWalkInAppointmentMessage) {
                alert(s.cpWalkInAppointmentMessage);
                s.cpWalkInAppointmentMessage = null;
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <div class="center-align">
                <h3>ONLINE APPOINTMENT SYSTEM</h3>
                <h4><%= Page.Title %></h4>
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col s12">
            <dx:ASPxCallbackPanel runat="server" ID="cpWalkInAppointment" ClientInstanceName="cpWalkInAppointment" Width="100%" OnCallback="cpWalkInAppointment_Callback">
                <ClientSideEvents EndCallback="cpWalkInAppointmentOnEndCallback" />
                <PanelCollection>
                    <dx:PanelContent runat="server">
                        <dx:ASPxFormLayout runat="server" ID="flWalkInAppointment" ClientInstanceName="flWalkInAppointment" Width="100%">
                            <SettingsItemCaptions Location="Top" />
                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700">
                                <GridSettings StretchLastItem="True" />
                            </SettingsAdaptivity>
                            <Items>
                                <dx:LayoutItem Caption="From">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxDateEdit runat="server" ID="deFrom" ClientInstanceName="deFrom" Width="100%" DisplayFormatString="MMMM d, yyyy" AllowNull="False" EditFormat="Custom" EditFormatString="MM/d/yyyy">
                                                <ClientSideEvents DateChanged="function(s, e) { cpWalkInAppointment.PerformCallback('Search'); }" />
                                                <ValidationSettings Display="Dynamic" SetFocusOnError="True" ErrorTextPosition="Bottom" ErrorDisplayMode="Text">
                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                </ValidationSettings>
                                                <CalendarProperties>
                                                    <FastNavProperties DisplayMode="Inline" />
                                                </CalendarProperties>
                                            </dx:ASPxDateEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="To">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxDateEdit runat="server" ID="deTo" ClientInstanceName="deTo" Width="100%" DisplayFormatString="MMMM d, yyyy" AllowNull="False" EditFormat="Custom" EditFormatString="MM/d/yyyy">
                                                <ClientSideEvents DateChanged="function(s, e) { cpWalkInAppointment.PerformCallback('Search'); }" />
                                                <ValidationSettings Display="Dynamic" SetFocusOnError="True" ErrorTextPosition="Bottom" ErrorDisplayMode="Text">
                                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                                </ValidationSettings>
                                                <CalendarProperties>
                                                    <FastNavProperties DisplayMode="Inline" />
                                                </CalendarProperties>
                                            </dx:ASPxDateEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:ASPxFormLayout>
                        <hr />
                        <dx:ASPxGridView runat="server" ID="gvWalkInAppointments" ClientInstanceName="gvWalkInAppointments" Width="100%" AutoGenerateColumns="False" KeyFieldName="ID">
                            <SettingsAdaptivity AdaptivityMode="HideDataCells" />
                            <Toolbars>
                                <dx:GridViewToolbar ItemAlign="Left">
                                    <Items>
                                        <dx:GridViewToolbarItem Name="ExportToXLS" BeginGroup="true" Command="ExportToXls">
                                            <ItemStyle Height="50px" />
                                        </dx:GridViewToolbarItem>
                                    </Items>
                                </dx:GridViewToolbar>
                            </Toolbars>
                            <StylesToolbar>
                                <Style BackColor="#fcfcfc"></Style>
                            </StylesToolbar>
                            <SettingsSearchPanel Visible="True" />
                            <SettingsBehavior AllowSelectByRowClick="True" AllowSelectSingleRowOnly="True" />
                            <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" FileName="List of Walk-in Application" Landscape="true" PaperKind="Folio" MaxColumnWidth="135" BottomMargin="0" TopMargin="0" RightMargin="0" LeftMargin="0">
                            </SettingsExport>
                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10" ShowEmptyDataRows="false">
                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                            </SettingsPager>
                            <SettingsLoadingPanel ImagePosition="Top" Mode="ShowAsPopup" />
                            <Images>
                                <LoadingPanel Height="120px" Url="../../assets/images/rolling.svg" />
                            </Images>
                            <Styles>
                                <AlternatingRow Enabled="True"></AlternatingRow>
                                <Header Font-Bold="true" HorizontalAlign="Center" VerticalAlign="Middle"></Header>
                                <LoadingPanel BackColor="Transparent" CssClass="z-depth-0" Border-BorderWidth="0" />
                            </Styles>
                            <Settings ShowFooter="True" />
                            <Columns>
                                <dx:GridViewDataTextColumn FieldName="ID" Visible="False"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataComboBoxColumn FieldName="OFFICE_ID" Caption="Office" Width="110">
                                    <PropertiesComboBox DataSourceID="dsOffice" ValueField="OFFICE_ID" TextField="OFFICE_NAME" ValueType="System.String" DropDownStyle="DropDownList">
                                    </PropertiesComboBox>
                                </dx:GridViewDataComboBoxColumn>
                                <dx:GridViewDataComboBoxColumn FieldName="SERVICE_ID" Caption="Transaction Type" Width="110">
                                    <PropertiesComboBox DataSourceID="dsService" ValueField="SERVICE_ID" TextField="SERVICE_NAME" ValueType="System.String" DropDownStyle="DropDownList">
                                    </PropertiesComboBox>
                                </dx:GridViewDataComboBoxColumn>
                                <dx:GridViewDataTextColumn FieldName="FULL_NAME" Caption="Name" Width="100">
                                    <PropertiesTextEdit NullDisplayText="N/A"></PropertiesTextEdit>
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataComboBoxColumn FieldName="GENDER" Caption="Gender" Width="110">
                                    <PropertiesComboBox>
                                        <Items>
                                            <dx:ListEditItem Value="MALE" />
                                            <dx:ListEditItem Value="FEMALE" />
                                        </Items>
                                    </PropertiesComboBox>
                                </dx:GridViewDataComboBoxColumn>
                                <dx:GridViewDataTextColumn FieldName="MOBILE_NO" Caption="Mobile No." Width="85"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="EMAIL_ADDRESS" Caption="Email Address" Width="85">
                                    <PropertiesTextEdit NullDisplayText="N/A"></PropertiesTextEdit>
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="APPOINTMENT_DATE" Caption="Date of Visit" PropertiesDateEdit-DisplayFormatString="MMMM d, yyyy h:mm tt" PropertiesDateEdit-DisplayFormatInEditMode="True" Width="130" SortOrder="Descending" SortIndex="0" Settings-FilterMode="DisplayText"></dx:GridViewDataDateColumn>
                            </Columns>
                            <TotalSummary>
                                <dx:ASPxSummaryItem FieldName="LAST_NAME" SummaryType="Count" />
                            </TotalSummary>
                        </dx:ASPxGridView>
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>
            <asp:SqlDataSource runat="server" ID="dsService" ConnectionString="<%$ ConnectionStrings:BI_OAS %>" ProviderName="<%$ ConnectionStrings:BI_OAS.ProviderName %>" SelectCommand="SELECT * FROM SERVICES WHERE IS_DELETED = 0 ORDER BY SERVICE_NAME" />
            <asp:SqlDataSource runat="server" ID="dsOffice" ConnectionString="<%$ ConnectionStrings:BI_OAS %>" ProviderName="<%$ ConnectionStrings:BI_OAS.ProviderName %>" SelectCommand="SELECT * FROM OFFICES WHERE IS_DELETED = 0 ORDER BY OFFICE_NAME" />
        </div>
    </div>
</asp:Content>
