<%@ Page Title="Daily Appointments" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="DailyAppointments.aspx.cs" Inherits="BIIS_PORTAL.oas.DailyAppointments" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style type="text/css">
        .dxpcLite_MaterialCompact .dxpc-content, .dxdpLite_MaterialCompact .dxpc-content {
            padding: 0 !important;
        }

        #qrCodeReader {
            width: 100%;
            height: 250px;
            border: 1px solid;
            background: black;
            box-shadow: 2px 1px 2px grey;
        }

        .groupCaption {
            position: relative;
            left: 50% !important;
            -webkit-transform: translateX(-50%);
            transform: translateX(-50%);
        }
    </style>
    <script type="text/javascript" src="<%= ResolveUrl("~/assets/js/instascan.min.js") %>"></script>
    <script type="text/javascript" src="<%= ResolveUrl("~/assets/js/moment.min.js") %>"></script>
    <script type="text/javascript">
        let scanner;
        function gvTransactionOnCustomButtonClick(s, e) {
            s.PerformCallback(s.GetRowKey(e.visibleIndex));
        }

        function gvTransactionOnEndCallback(s, e) {
            if (s.cpGvTransactionMessage) {
                alert(s.cpGvTransactionMessage);
                s.cpGvTransactionMessage = null;
                s.Refresh();
            }
        }

        function pcQrCodeScannerOnPopUp(s, e) {
            var options = {
                // Whether to scan continuously for QR codes. If false, use scanner.scan() to manually scan.
                // If true, the scanner emits the "scan" event when a QR code is scanned. Default true.
                continuous: true,
                // The HTML element to use for the camera's video preview. Must be a <video> element.
                // When the camera is active, this element will have the "active" CSS class, otherwise,
                // it will have the "inactive" class. By default, an invisible element will be created to
                // host the video.
                video: document.getElementById('qrCodeReader')
            }
            scanner = new Instascan.Scanner(options);
            Instascan.Camera.getCameras().then(function (cameras) {
                cameras.forEach(function (camera, index) {
                    cmbCamera.AddItem(camera.name, index);
                });
            }).catch(function (errorMessage) {
                console.error(errorMessage);
            });
            scanner.addListener('scan', function (content) {
                $.ajax({
                    type: 'POST',
                    url: 'DailyAppointments.aspx/GetTransactionByReferenceNoAsync',
                    contentType: 'application/json; charset=utf-8',
                    data: "{ referenceNo: '" + content + "'}",
                    success: function (response) {
                        var result = JSON.parse(response.d);
                        if (result.ResultType === 'Record successfully admitted!') {
                            lblReferenceNo.SetText(result.Transaction.REFERENCE_NO);
                            lblName.SetText(`${result.Transaction.User.ProfileInformation.FIRSTNAME} ${result.Transaction.User.ProfileInformation.MIDDLENAME} ${result.Transaction.User.ProfileInformation.LASTNAME}`);
                            lblAccountType.SetText(result.Transaction.User.AccountType.ACCOUNT_TYPE_NAME);
                            lblAppointmentDateTime.SetText(moment(result.Transaction.APPOINTMENT_DATE_STR).format("dddd, MMMM D YYYY h:mm A"));
                            lblOffice.SetText(result.Transaction.Office.OFFICE_NAME);
                            lblTransactionType.SetText(result.Transaction.Service.SERVICE_NAME);
                            lblTransactionLocation.SetText(result.Transaction.Service.SERVICE_LOCATION);
                        }
                        lblMessage.SetText(result.ResultType);
                        lblMessage.SetVisible(true);
                    },
                    complete: function () {
                        setTimeout(function () {
                            lblMessage.SetVisible(false);
                        }, 3000);
                    }
                });
            });
        }

        function pcQrCodeScannerOnClosing(s, e) {
            scanner.stop();
            cmbCamera.ClearItems();
            ASPxClientEdit.ClearGroup('vgQrCodeScanner');
            clearLabels();
            gvTransaction.Refresh();
        }

        function gvTransactionOnToolbarItemClick(s, e) {
            switch (e.item.name) {
                case 'tbScanQrCode':
                    pcQrCodeScanner.Show();
                    break;
            }

        }

        function clearLabels() {
            lblReferenceNo.SetText(null);
            lblName.SetText(null);
            lblAccountType.SetText(null);
            lblAppointmentDateTime.SetText(null);
            lblOffice.SetText(null);
            lblTransactionType.SetText(null);
            lblTransactionLocation.SetText(null);
        }

        function cmbCameraOnSelectedIndexChanged(s, e) {
            Instascan.Camera.getCameras().then(function (cameras) {
                var cameraIndex = s.GetValue();
                if (cameraIndex !== null) {
                    scanner.start(cameras[cameraIndex]);
                } else {
                    console.error('No cameras found.');
                }
            }).catch(function (e) {
                console.error(e);
            });
        }

        function cpTransactionOnEndCallback(s, e) {
            if (s.cpTransactionMessage) {
                alert(s.cpTransactionMessage);
                s.cpTransactionMessage = null;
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
            <dx:ASPxCallbackPanel runat="server" ID="cpTransaction" ClientInstanceName="cpTransaction" Width="100%" OnCallback="cpTransaction_Callback">
                <ClientSideEvents EndCallback="cpTransactionOnEndCallback" />
                <PanelCollection>
                    <dx:PanelContent runat="server">
                        <dx:ASPxFormLayout runat="server" ID="flSearchTransaction" ClientInstanceName="flSearchTransaction" Width="100%">
                            <SettingsItemCaptions Location="Top" />
                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700">
                                <GridSettings StretchLastItem="True" />
                            </SettingsAdaptivity>
                            <Items>
                                <dx:LayoutItem Caption="From">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxDateEdit runat="server" ID="deFrom" ClientInstanceName="deFrom" Width="100%" DisplayFormatString="MMMM d, yyyy" AllowNull="False" EditFormat="Custom" EditFormatString="MM/d/yyyy">
                                                <ClientSideEvents DateChanged="function(s, e) { cpTransaction.PerformCallback('Search'); }" />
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
                                                <ClientSideEvents DateChanged="function(s, e) { cpTransaction.PerformCallback('Search'); }" />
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
                        <dx:ASPxGridView runat="server" ID="gvTransaction" ClientInstanceName="gvTransaction" Width="100%" AutoGenerateColumns="False" KeyFieldName="TRANSACTION_ID" OnCustomCallback="gvTransaction_CustomCallback" OnCustomColumnDisplayText="gvTransaction_CustomColumnDisplayText">
                            <ClientSideEvents CustomButtonClick="gvTransactionOnCustomButtonClick" EndCallback="gvTransactionOnEndCallback" ToolbarItemClick="gvTransactionOnToolbarItemClick" />
                            <SettingsAdaptivity AdaptivityMode="HideDataCells" />
                            <StylesToolbar>
                                <Style BackColor="#fcfcfc"></Style>
                            </StylesToolbar>
                            <SettingsBehavior AllowSelectByRowClick="True" AllowSelectSingleRowOnly="True" />
                            <SettingsSearchPanel Visible="True" />
                            <Toolbars>
                                <dx:GridViewToolbar ItemAlign="Left">
                                    <Items>
                                        <dx:GridViewToolbarItem Name="tbScanQrCode" Text="&#xf029; Scan QR Code" BeginGroup="true" Command="Custom">
                                            <ItemStyle Height="50px" />
                                        </dx:GridViewToolbarItem>
                                        <dx:GridViewToolbarItem Name="ExportToXLS" BeginGroup="true" Command="ExportToXls">
                                            <ItemStyle Height="50px" />
                                        </dx:GridViewToolbarItem>
                                    </Items>
                                </dx:GridViewToolbar>
                            </Toolbars>
                            <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" FileName="List of Daily Transactions" Landscape="true" PaperKind="Folio" MaxColumnWidth="135" BottomMargin="0" TopMargin="0" RightMargin="0" LeftMargin="0">
                            </SettingsExport>
                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20" ShowEmptyDataRows="false">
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
                            <Columns>
                                <dx:GridViewDataTextColumn FieldName="TRANSACTION_ID" Visible="False"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn Caption="No." FieldName="RowIndex" ReadOnly="True" UnboundType="Integer" Width="100"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="Reference No." Width="100">
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="User.ProfileInformation.LASTNAME" Caption="Last Name" SortOrder="Ascending" Width="100"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="User.ProfileInformation.FIRSTNAME" Caption="First Name" Width="100"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="User.ProfileInformation.MIDDLENAME" Caption="Middle Name" Width="90">
                                    <PropertiesTextEdit NullDisplayText="N/A"></PropertiesTextEdit>
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="User.ProfileInformation.MOBILE_NO" Caption="Mobile No." Width="85"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataComboBoxColumn FieldName="OFFICE_ID" Caption="Office" Width="110">
                                    <PropertiesComboBox DataSourceID="dsOffice" ValueField="OFFICE_ID" TextField="OFFICE_NAME" ValueType="System.String" DropDownStyle="DropDownList">
                                    </PropertiesComboBox>
                                </dx:GridViewDataComboBoxColumn>
                                <dx:GridViewDataComboBoxColumn FieldName="SERVICE_ID" Caption="Transaction Type" Width="110">
                                    <PropertiesComboBox DataSourceID="dsService" ValueField="SERVICE_ID" TextField="SERVICE_NAME" ValueType="System.String" DropDownStyle="DropDownList">
                                    </PropertiesComboBox>
                                </dx:GridViewDataComboBoxColumn>
                                <dx:GridViewDataDateColumn FieldName="APPOINTMENT_DATE" Caption="Appointment Date" PropertiesDateEdit-DisplayFormatString="MMMM d, yyyy h:mm tt" Width="130"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataCheckColumn FieldName="IS_ADMITTED" Caption="Admitted" SortOrder="Descending" SortIndex="0" Width="50">
                                    <PropertiesCheckEdit ValueType="System.Boolean" />
                                    <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                </dx:GridViewDataCheckColumn>
                                <dx:GridViewDataComboBoxColumn FieldName="User.ACCOUNT_TYPE_ID" Caption="Account Type" Width="110">
                                    <PropertiesComboBox DataSourceID="dsAccountType" ValueField="ACCOUNT_TYPE_ID" TextField="ACCOUNT_TYPE_NAME" ValueType="System.String" DropDownStyle="DropDownList">
                                    </PropertiesComboBox>
                                </dx:GridViewDataComboBoxColumn>
                                <dx:GridViewCommandColumn Caption="Action" Width="50">
                                    <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                    <CustomButtons>
                                        <dx:GridViewCommandColumnCustomButton ID="btnAdmitted" Text="Admitted" />
                                    </CustomButtons>
                                </dx:GridViewCommandColumn>
                            </Columns>
                            <Settings ShowFooter="True" />
                            <TotalSummary>
                                <dx:ASPxSummaryItem FieldName="RowIndex" SummaryType="Count" />
                            </TotalSummary>
                        </dx:ASPxGridView>
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>
            <dx:ASPxPopupControl runat="server" ID="pcQrCodeScanner" ClientInstanceName="pcQrCodeScanner" Modal="True" PopupAnimationType="Fade" CloseAnimationType="Fade" CloseAction="CloseButton" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" CloseOnEscape="true" AutoUpdatePosition="true" HeaderText="QR Code Scanner" FooterText="Bureau of Immigration &copy; 2021" ScrollBars="Auto">
                <HeaderStyle VerticalAlign="Middle" HorizontalAlign="Center"></HeaderStyle>
                <SettingsAdaptivity Mode="Always" />
                <ClientSideEvents PopUp="pcQrCodeScannerOnPopUp" Closing="pcQrCodeScannerOnClosing" />
                <ContentCollection>
                    <dx:PopupControlContentControl runat="server">
                        <dx:ASPxFormLayout runat="server" ID="flQrCodeScanner" ClientInstanceName="flQrCodeScanner" Width="100%">
                            <SettingsAdaptivity GridSettings-StretchLastItem="True" AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                            <Items>
                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel runat="server" ID="lblMessage" ClientInstanceName="lblMessage" Font-Bold="true" Font-Size="Large" ClientVisible="False" Width="100%" CssClass="blue-text" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <video id="qrCodeReader"></video>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxComboBox runat="server" ID="cmbCamera" ClientInstanceName="cmbCamera" Width="100%" DropDownStyle="DropDownList" IncrementalFilteringMode="Contains" ValueType="System.Int32">
                                                <ValidationSettings Display="Dynamic" ValidationGroup="vgQrCodeScanner" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                                </ValidationSettings>
                                                <ClientSideEvents SelectedIndexChanged="cmbCameraOnSelectedIndexChanged" />
                                            </dx:ASPxComboBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutGroup Caption="Appointment Details" GroupBoxStyle-Caption-CssClass="groupCaption">
                                    <Items>
                                        <dx:LayoutItem Caption="Reference Number" CaptionStyle-Font-Size="Medium">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxLabel runat="server" ID="lblReferenceNo" ClientInstanceName="lblReferenceNo" Width="100%" Font-Size="Medium" />

                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Name" CaptionStyle-Font-Size="Medium">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxLabel runat="server" ID="lblName" ClientInstanceName="lblName" Width="100%" Font-Size="Medium" />
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Account Type" CaptionStyle-Font-Size="Medium">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxLabel runat="server" ID="lblAccountType" ClientInstanceName="lblAccountType" Width="100%" Font-Size="Medium" />
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Appointment Date & Time" CaptionStyle-Font-Size="Medium">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxLabel runat="server" ID="lblAppointmentDateTime" ClientInstanceName="lblAppointmentDateTime" Width="100%" Font-Size="Medium" />
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Office" CaptionStyle-Font-Size="Medium">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxLabel runat="server" ID="lblOffice" ClientInstanceName="lblOffice" Width="100%" Font-Size="Medium" />
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Transaction Type" CaptionStyle-Font-Size="Medium">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxLabel runat="server" ID="lblTransactionType" ClientInstanceName="lblTransactionType" Width="100%" Font-Size="Medium" />
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Transaction Location" CaptionStyle-Font-Size="Medium">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxLabel runat="server" ID="lblTransactionLocation" ClientInstanceName="lblTransactionLocation" Width="100%" Font-Size="Medium" />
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
        </div>
    </div>
    <asp:SqlDataSource runat="server" ID="dsOffice" ConnectionString="<%$ ConnectionStrings:BI_OAS %>" ProviderName="<%$ ConnectionStrings:BI_OAS.ProviderName %>" SelectCommand="SELECT * FROM OFFICES WHERE IS_DELETED = 0 ORDER BY OFFICE_NAME" />
    <asp:SqlDataSource runat="server" ID="dsService" ConnectionString="<%$ ConnectionStrings:BI_OAS %>" ProviderName="<%$ ConnectionStrings:BI_OAS.ProviderName %>" SelectCommand="SELECT * FROM SERVICES WHERE IS_DELETED = 0 ORDER BY SERVICE_NAME" />
    <asp:SqlDataSource runat="server" ID="dsAccountType" ConnectionString="<%$ ConnectionStrings:BI_OAS %>" ProviderName="<%$ ConnectionStrings:BI_OAS.ProviderName %>" SelectCommand="SELECT * FROM ACCOUNT_TYPE WHERE IS_DELETED = 0 ORDER BY ACCOUNT_TYPE_NAME" />
</asp:Content>
