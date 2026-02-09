<%@ Page Title="List of Applications" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="Applications.aspx.cs" Inherits="BIIS_PORTAL.bi_au.Applications" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">

        function gvApplicationsOnRowDblClick(s, e) {
            s.StartEditRow(e.visibleIndex);
        }

        function previewRequirementOnGetRowValues(params) {
            pcPreviewRequirement.SetContentUrl("RequirementPreview.aspx?Id=" + params);
            pcPreviewRequirement.Show();
        }

        function downloadRequirementOnGetRowValues(params) {
            window.open(`Download_Applicant_Requirement.aspx?Id=${params}&DownloadTime=${new Date().getTime()}`, '_parent');
        }

        function gvApplicationsDetailTab2OnCustomButtonClick(s, e) {
            switch (e.buttonID) {
                case 'btnPreview':
                    s.GetRowValues(e.visibleIndex, "ID", previewRequirementOnGetRowValues);
                    break;
                case "btnDownload":
                    s.GetRowValues(e.visibleIndex, "ID", downloadRequirementOnGetRowValues);
                    break;
            }
        }

        function gvApplicationsOnEndCallback(s, e) {
            if (s.cpGvApplicationsMessage) {
                alert(s.cpGvApplicationsMessage);
                s.cpGvApplicationsMessage = null;
                s.Refresh();
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container">
        <div class="row">
            <div class="col s12">
                <div class="center-align">
                    <h3><%: Page.Title %></h3>
                </div>
                <dx:ASPxGridView runat="server" ID="gvApplications" ClientInstanceName="gvApplications" Width="100%" KeyFieldName="ID" AutoGenerateColumns="False" EnableRowsCache="False" OnCustomUnboundColumnData="gvApplications_CustomUnboundColumnData" OnHtmlDataCellPrepared="gvApplications_HtmlDataCellPrepared" OnRowUpdating="gvApplications_RowUpdating">
                    <ClientSideEvents RowDblClick="gvApplicationsOnRowDblClick" EndCallback="gvApplicationsOnEndCallback" />
                    <SettingsBehavior AllowSelectByRowClick="True" />
                    <SettingsAdaptivity AdaptivityMode="HideDataCells" />
                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" ShowEmptyDataRows="True">
                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true" />
                    </SettingsPager>
                    <SettingsSearchPanel CustomEditorID="txtSearch" />
                    <StylesToolbar>
                        <Style BackColor="#fcfcfc"></Style>
                    </StylesToolbar>
                    <SettingsText EmptyDataRow="--- No records found! ---" />
                    <SettingsCommandButton EditButton-Image-IconID="edit_edit_16x16office2013" EditButton-Text=" " />
                    <SettingsDetail ShowDetailRow="true" AllowOnlyOneMasterRowExpanded="True" />
                    <Styles>
                        <AlternatingRow Enabled="True" />
                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                        <LoadingPanel BackColor="Transparent" CssClass="z-depth-0" Border-BorderWidth="0" />
                    </Styles>
                    <SettingsLoadingPanel ImagePosition="Top" Mode="ShowAsPopup" />
                    <Images>
                        <LoadingPanel Height="120px" Url="../../assets/images/rolling.svg" />
                    </Images>
                    <Toolbars>
                        <dx:GridViewToolbar>
                            <Items>
                                <dx:GridViewToolbarItem>
                                    <Template>
                                        <dx:ASPxTextBox runat="server" ID="txtSearch" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..." />
                                    </Template>
                                </dx:GridViewToolbarItem>
                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="True" DisplayMode="ImageWithText" />
                            </Items>
                        </dx:GridViewToolbar>
                    </Toolbars>
                    <Columns>
                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false" ReadOnly="True" />
                        <dx:GridViewDataTextColumn FieldName="DOCKET_NO" Visible="false" />
                        <dx:GridViewDataMemoColumn FieldName="REMARKS" Visible="false">
                            <PropertiesMemoEdit Width="100%" Height="100px"></PropertiesMemoEdit>
                        </dx:GridViewDataMemoColumn>
                        <dx:GridViewDataTextColumn FieldName="ApplicantPersonalInfo.FIRST_NAME" Visible="False" />
                        <dx:GridViewDataTextColumn FieldName="ApplicantPersonalInfo.MIDDLE_NAME" Visible="False" />
                        <dx:GridViewDataTextColumn FieldName="ApplicantPersonalInfo.LAST_NAME" Visible="False" />
                        <dx:GridViewDataComboBoxColumn FieldName="APPLICATION_TYPE_ID" Caption="Application Type">
                            <PropertiesComboBox DataSourceID="dsApplicationType" ValueField="ID" TextField="NAME" ValueType="System.Int32" />
                            <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                            <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                        </dx:GridViewDataComboBoxColumn>
                        <dx:GridViewDataComboBoxColumn FieldName="CATEGORY_TYPE_ID" Caption="Category Type">
                            <PropertiesComboBox DataSourceID="dsCategoryType" ValueField="ID" TextField="NAME" ValueType="System.Int32" />
                            <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                            <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                        </dx:GridViewDataComboBoxColumn>
                        <dx:GridViewDataTextColumn FieldName="ApplicantPersonalInfo.EMAIL_ADDRESS" Caption="Email Address">
                            <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                            <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn Caption="Full Name" FieldName="FULLNAME" UnboundType="String">
                            <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                            <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="ApplicantEmployments.OFFICE_NAME" Caption="Company" ReadOnly="True">
                            <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                            <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="ApplicantEmployments.DESIGNATION" Caption="Designation" ReadOnly="True">
                            <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                            <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataComboBoxColumn FieldName="APP_STATUS_ID" Caption="Application Status">
                            <PropertiesComboBox DataSourceID="dsAppStatus" ValueField="ID" TextField="STATUS_DESC" ValueType="System.String" DropDownStyle="DropDownList">
                                <ValidationSettings Display="Dynamic" SetFocusOnError="True" ErrorTextPosition="Bottom" ErrorDisplayMode="Text">
                                    <RequiredField IsRequired="True" ErrorText="Required" />
                                </ValidationSettings>
                            </PropertiesComboBox>
                            <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                            <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                        </dx:GridViewDataComboBoxColumn>
                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date Created" SortOrder="Descending" SortIndex="0" ReadOnly="True">
                            <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                            <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                            <PropertiesDateEdit DisplayFormatString="dddd, MMMM dd, yyyy hh:mm tt" />
                        </dx:GridViewDataDateColumn>
                        <dx:GridViewCommandColumn Caption="Edit" ShowEditButton="True" Width="100">
                            <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                            <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                        </dx:GridViewCommandColumn>
                    </Columns>
                    <EditFormLayoutProperties ColumnCount="12" AlignItemCaptionsInAllGroups="True">
                        <SettingsItemCaptions Location="Top" />
                        <SettingsAdaptivity GridSettings-StretchLastItem="True" />
                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
                        <SettingsItems Width="100%" />
                        <Items>
                            <dx:GridViewColumnLayoutItem ColumnName="ID" ColumnSpan="12" ClientVisible="False" />
                            <dx:GridViewColumnLayoutItem ColumnName="ApplicantEmployments.COMPANY_NO" ClientVisible="False" ColumnSpan="12" />
                            <dx:GridViewColumnLayoutItem ColumnName="APP_STATUS_ID" Caption="Application Status" ColumnSpan="12" />
                            <dx:GridViewColumnLayoutItem ColumnName="DOCKET_NO" Caption="Docket No" ColumnSpan="12" />
                            <dx:GridViewColumnLayoutItem ColumnName="REMARKS" Caption="Remarks" ColumnSpan="12" />
                            <dx:EditModeCommandLayoutItem Width="100%" HorizontalAlign="Right" ColumnSpan="12" />
                        </Items>
                    </EditFormLayoutProperties>
                    <SettingsCommandButton>
                        <CancelButton Text="Cancel" Styles-Style-CssClass="fa fa-times orange-text pull-right" />
                        <UpdateButton Text="Save Changes" Styles-Style-CssClass="fa fa-save pull-right" />
                    </SettingsCommandButton>
                    <Templates>
                        <DetailRow>
                            <dx:ASPxPageControl runat="server" ID="pcApplicationsDetail" ClientInstanceName="pcApplicationsDetail" Width="100%">
                                <TabPages>
                                    <dx:TabPage Text="PERSONAL INFORMATION">
                                        <ContentCollection>
                                            <dx:ContentControl runat="server">
                                                <dx:ASPxFormLayout runat="server" ID="flApplicationsDetailTab0" Width="100%" ColumnCount="12">
                                                    <SettingsItemCaptions Location="Top" />
                                                    <SettingsAdaptivity GridSettings-StretchLastItem="True" />
                                                    <Items>
                                                        <dx:LayoutGroup Caption="APPLICATION" ColumnSpan="12" ColumnCount="12" GroupBoxDecoration="HeadingLine">
                                                            <Items>
                                                                <dx:LayoutItem Caption="Application Type" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxComboBox runat="server" Width="100%" ID="cmbDetailApplicationType" Value='<%# Eval("APPLICATION_TYPE_ID") %>' ValueField="ID" TextField="NAME" ValueType="System.Int32" DataSourceID="dsApplicationType" DropDownStyle="DropDownList" ReadOnly="True" />
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Category Type" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxComboBox runat="server" Width="100%" ID="cmbDetailCategoryType" Value='<%# Eval("CATEGORY_TYPE_ID") %>' ValueField="ID" TextField="NAME" ValueType="System.Int32" DataSourceID="dsCategoryType" DropDownStyle="DropDownList" ReadOnly="True" />
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Cashbond No" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtDetailCashbondNo" Width="100%" Text='<%# Eval("CASHBOND_NO") %>' ReadOnly="True"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>
                                                        <dx:LayoutGroup Caption="PERSONAL INFORMATION" ColumnSpan="12" ColumnCount="12" GroupBoxDecoration="HeadingLine">
                                                            <Items>
                                                                <dx:LayoutItem Caption="First Name" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtDetailFirstName" Width="100%" Text='<%# Eval("ApplicantPersonalInfo.FIRST_NAME") %>' ReadOnly="True"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Middle Name" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtDetailMiddleName" Width="100%" Text='<%# Eval("ApplicantPersonalInfo.MIDDLE_NAME") %>' ReadOnly="True"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Last Name" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtDetailLastName" Width="100%" Text='<%# Eval("ApplicantPersonalInfo.LAST_NAME") %>' ReadOnly="True"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Gender" ColumnSpan="3">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtDetailGender" Width="100%" Text='<%# Eval("ApplicantPersonalInfo.GENDER") %>' ReadOnly="True"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Civil Status" ColumnSpan="3">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtDetailCivilStatus" Width="100%" Text='<%# Eval("ApplicantPersonalInfo.CIVIL_STATUS") %>' ReadOnly="True"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Date of Birth" ColumnSpan="3">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtDetailDob" Width="100%" Text='<%# Convert.ToDateTime(Eval("ApplicantPersonalInfo.DOB")).ToString("dddd, dd MMMM yyyy") %>' ReadOnly="True"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Country of Citizenship" ColumnSpan="3">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxComboBox runat="server" Width="100%" ID="cmbDetailCitizenship" Value='<%# Eval("ApplicantPersonalInfo.CITIZENSHIP_ID") %>' ValueField="COUNTRY_ID" TextField="COUNTRY_NAME" ValueType="System.String" DataSourceID="dsCountry" DropDownStyle="DropDownList" ReadOnly="True" />
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>
                                                        <dx:LayoutGroup Caption="CONTACT DETAILS" ColumnSpan="12" ColumnCount="12" GroupBoxDecoration="HeadingLine">
                                                            <Items>
                                                                <dx:LayoutItem Caption="Mobile No" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtDetailMobileNo" Width="100%" Text='<%# Eval("ApplicantPersonalInfo.MOBILE_NO") %>' ReadOnly="True"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Landline No" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtDetailLandlineNo" Width="100%" Text='<%# Eval("ApplicantPersonalInfo.LANDLINE_NO") %>' ReadOnly="True"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Email Address" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtDetailEmailAddress" Width="100%" Text='<%# Eval("ApplicantPersonalInfo.EMAIL_ADDRESS") %>' ReadOnly="True"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>
                                                        <dx:LayoutGroup Caption="RESIDENTIAL ADDRESS IN THE PHILIPPINES" ColumnSpan="12" ColumnCount="12" GroupBoxDecoration="HeadingLine">
                                                            <Items>
                                                                <dx:LayoutItem Caption="Region" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxComboBox runat="server" Width="100%" ID="cmbDetailRegion" Value='<%# Eval("ApplicantPersonalInfo.REGION_ID") %>' ValueField="REGION_ID" TextField="REGION_NAME" ValueType="System.String" DataSourceID="dsRegion" DropDownStyle="DropDownList" ReadOnly="True" />
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Province" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxComboBox runat="server" Width="100%" ID="cmbDetailProvince" Value='<%# Eval("ApplicantPersonalInfo.PROVINCE_ID") %>' ValueField="PROVINCE_ID" TextField="PROVINCE_NAME" ValueType="System.String" DataSourceID="dsProvince" DropDownStyle="DropDownList" ReadOnly="True" />
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Municipality" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxComboBox runat="server" Width="100%" ID="cmbDetailMunicipality" Value='<%# Eval("ApplicantPersonalInfo.MUNICIPALITY_ID") %>' ValueField="MUNICIPALITY_ID" TextField="MUNICIPALITY_NAME" ValueType="System.String" DataSourceID="dsMunicipality" DropDownStyle="DropDownList" ReadOnly="True" />
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Barangay" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxComboBox runat="server" Width="100%" ID="cmbDetailBarangay" Value='<%# Eval("ApplicantPersonalInfo.BARANGAY_ID") %>' ValueField="BARANGAY_ID" TextField="BARANGAY_NAME" ValueType="System.String" DataSourceID="dsBarangay" DropDownStyle="DropDownList" ReadOnly="True" />
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Address Line" ColumnSpan="6">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtDetailAddress" Width="100%" Text='<%# Eval("ApplicantPersonalInfo.ADDRESS_LINE") %>' ReadOnly="True"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Zip Code" ColumnSpan="2">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtDetailZipCode" Width="100%" Text='<%# Eval("ApplicantPersonalInfo.ZIP_CODE") %>' ReadOnly="True"></dx:ASPxTextBox>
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
                                    <dx:TabPage Text="EMPLOYMENT INFORMATION">
                                        <ContentCollection>
                                            <dx:ContentControl runat="server">
                                                <dx:ASPxFormLayout runat="server" ID="flApplicationsDetailTab1" Width="100%" ColumnCount="12">
                                                    <SettingsAdaptivity GridSettings-StretchLastItem="True" />
                                                    <SettingsItemCaptions Location="Top" />
                                                    <Items>
                                                        <dx:LayoutGroup Caption="COMPANY INFORMATION" ColumnSpan="12" ColumnCount="12" GroupBoxDecoration="HeadingLine">
                                                            <Items>
                                                                <dx:LayoutItem Caption="Office" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtDetailEmploymentOffice" Width="100%" Text='<%# Eval("ApplicantEmployments.OFFICE_NAME") %>' ReadOnly="True"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Designation" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtDetailEmploymentDesignation" Width="100%" Text='<%# Eval("ApplicantEmployments.DESIGNATION") %>' ReadOnly="True"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Responsible Officer" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtDetailEmploymentResponsibleOfficer" Width="100%" Text='<%# Eval("ApplicantEmployments.RESPONSIBLE_OFFICER") %>' ReadOnly="True"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>
                                                        <dx:LayoutGroup Caption="COMPANY CONTACT DETAILS" ColumnSpan="12" ColumnCount="12" GroupBoxDecoration="HeadingLine">
                                                            <Items>
                                                                <dx:LayoutItem Caption="Mobile No" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtDetailEmploymentMobileNo" Width="100%" Text='<%# Eval("ApplicantEmployments.MOBILE_NO") %>' ReadOnly="True"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Landline No" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtDetailEmploymentLandlineNo" Width="100%" Text='<%# Eval("ApplicantEmployments.LANDLINE_NO") %>' ReadOnly="True"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Email Address" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtDetailEmploymentEmailAddress" Width="100%" Text='<%# Eval("ApplicantEmployments.EMAIL_ADDRESS") %>' ReadOnly="True"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>
                                                        <dx:LayoutGroup Caption="COMPANY ADDRESS IN THE PHILIPPINES" ColumnSpan="12" ColumnCount="12" GroupBoxDecoration="HeadingLine">
                                                            <Items>
                                                                <dx:LayoutItem Caption="Region" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxComboBox runat="server" Width="100%" ID="cmbDetailEmploymentRegion" Value='<%# Eval("ApplicantEmployments.REGION_ID") %>' ValueField="REGION_ID" TextField="REGION_NAME" ValueType="System.String" DataSourceID="dsRegion" DropDownStyle="DropDownList" ReadOnly="True" />
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Province" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxComboBox runat="server" Width="100%" ID="cmbDetailEmploymentProvince" Value='<%# Eval("ApplicantEmployments.PROVINCE_ID") %>' ValueField="PROVINCE_ID" TextField="PROVINCE_NAME" ValueType="System.String" DataSourceID="dsProvince" DropDownStyle="DropDownList" ReadOnly="True" />
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Municipality" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxComboBox runat="server" Width="100%" ID="cmbDetailEmploymentMunicipality" Value='<%# Eval("ApplicantEmployments.MUNICIPALITY_ID") %>' ValueField="MUNICIPALITY_ID" TextField="MUNICIPALITY_NAME" ValueType="System.String" DataSourceID="dsMunicipality" DropDownStyle="DropDownList" ReadOnly="True" />
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Barangay" ColumnSpan="4">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxComboBox runat="server" Width="100%" ID="cmbDetailEmploymentBarangay" Value='<%# Eval("ApplicantEmployments.BARANGAY_ID") %>' ValueField="BARANGAY_ID" TextField="BARANGAY_NAME" ValueType="System.String" DataSourceID="dsBarangay" DropDownStyle="DropDownList" ReadOnly="True" />
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Address Line" ColumnSpan="6">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtDetailEmploymentAddress" Width="100%" Text='<%# Eval("ApplicantEmployments.ADDRESS_LINE") %>' ReadOnly="True"></dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Zip Code" ColumnSpan="2">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                                            <dx:ASPxTextBox runat="server" ID="txtDetailEmploymentZipCode" Width="100%" Text='<%# Eval("ApplicantEmployments.ZIP_CODE") %>' ReadOnly="True"></dx:ASPxTextBox>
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
                                    <dx:TabPage Text="REQUIREMENTS">
                                        <ContentCollection>
                                            <dx:ContentControl runat="server">
                                                <dx:ASPxGridView runat="server" ID="gvApplicationsDetailTab2" ClientInstanceName="gvApplicationsDetailTab2" Width="100%" KeyFieldName="ID" AutoGenerateColumns="False" OnBeforePerformDataSelect="gvApplicationsDetailTab2_BeforePerformDataSelect">
                                                    <ClientSideEvents CustomButtonClick="gvApplicationsDetailTab2OnCustomButtonClick" />
                                                    <SettingsText EmptyDataRow="--- No records found! ---" />
                                                    <SettingsBehavior AllowSelectByRowClick="True" />
                                                    <SettingsPager Visible="True" AlwaysShowPager="True" Position="TopAndBottom" />
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false" />
                                                        <dx:GridViewDataTextColumn Caption="File Name" FieldName="NAME">
                                                            <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                                            <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewBandColumn Caption="Action">
                                                            <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                                            <Columns>
                                                                <dx:GridViewCommandColumn Caption="Preview">
                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                    <CustomButtons>
                                                                        <dx:GridViewCommandColumnCustomButton ID="btnPreview" Text=" ">
                                                                            <Image IconID="print_preview_16x16office2013" />
                                                                        </dx:GridViewCommandColumnCustomButton>
                                                                    </CustomButtons>
                                                                </dx:GridViewCommandColumn>
                                                                <dx:GridViewCommandColumn Caption="Download">
                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                    <CustomButtons>
                                                                        <dx:GridViewCommandColumnCustomButton ID="btnDownload" Text=" ">
                                                                            <Image IconID="actions_download_16x16office2013" />
                                                                        </dx:GridViewCommandColumnCustomButton>
                                                                    </CustomButtons>
                                                                </dx:GridViewCommandColumn>
                                                            </Columns>
                                                        </dx:GridViewBandColumn>
                                                    </Columns>
                                                </dx:ASPxGridView>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>
                                </TabPages>
                            </dx:ASPxPageControl>
                        </DetailRow>
                    </Templates>
                </dx:ASPxGridView>
            </div>
        </div>
    </div>
    <dx:ASPxPopupControl runat="server" ID="pcPreviewRequirement" ClientInstanceName="pcPreviewRequirement" Width="700" Height="700" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ScrollBars="Auto" CloseAnimationType="Fade" Modal="True" AutoUpdatePosition="True" HeaderText="Preview" HeaderStyle-HorizontalAlign="Center"></dx:ASPxPopupControl>
    <asp:SqlDataSource runat="server" ID="dsApplicationType" ConnectionString="<%$ ConnectionStrings:BI_AU %>" ProviderName="<%$ ConnectionStrings:BI_AU.ProviderName %>" SelectCommand="SELECT * FROM APPLICATION_TYPE" />
    <asp:SqlDataSource runat="server" ID="dsCategoryType" ConnectionString="<%$ ConnectionStrings:BI_AU %>" ProviderName="<%$ ConnectionStrings:BI_AU.ProviderName %>" SelectCommand="SELECT * FROM CATEGORY_TYPE" />
    <asp:SqlDataSource runat="server" ID="dsAppStatus" ConnectionString="<%$ ConnectionStrings:BI_OAS %>" ProviderName="<%$ ConnectionStrings:BI_OAS.ProviderName %>" SelectCommand="SELECT * FROM APP_STATUS WHERE ID = '31' OR ID = '102' OR ID = '32' OR ID = '30' OR ID = '5' " />
    <asp:SqlDataSource runat="server" ID="dsCountry" ConnectionString="<%$ ConnectionStrings:BI_OAS %>" ProviderName="<%$ ConnectionStrings:BI_OAS.ProviderName %>" SelectCommand="SELECT * FROM COUNTRIES WHERE IS_DELETED = 0 ORDER BY COUNTRY_NAME" />
    <asp:SqlDataSource runat="server" ID="dsRegion" ConnectionString="<%$ ConnectionStrings:BI_OAS %>" ProviderName="<%$ ConnectionStrings:BI_OAS.ProviderName %>" SelectCommand="SELECT * FROM REGIONS WHERE IS_DELETED = 0 ORDER BY REGION_NAME" />
    <asp:SqlDataSource runat="server" ID="dsProvince" ConnectionString="<%$ ConnectionStrings:BI_OAS %>" ProviderName="<%$ ConnectionStrings:BI_OAS.ProviderName %>" SelectCommand="SELECT * FROM PROVINCES WHERE IS_DELETED = 0 ORDER BY PROVINCE_NAME"></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="dsMunicipality" ConnectionString="<%$ ConnectionStrings:BI_OAS %>" ProviderName="<%$ ConnectionStrings:BI_OAS.ProviderName %>" SelectCommand="SELECT * FROM MUNICIPALITIES WHERE IS_DELETED = 0 ORDER BY MUNICIPALITY_NAME" />
    <asp:SqlDataSource runat="server" ID="dsBarangay" ConnectionString="<%$ ConnectionStrings:BI_OAS %>" ProviderName="<%$ ConnectionStrings:BI_OAS.ProviderName %>" SelectCommand="SELECT * FROM BARANGAYS WHERE IS_DELETED = 0 ORDER BY BARANGAY_NAME" />
</asp:Content>
