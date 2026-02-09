<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-applicants-v2.aspx.cs" Inherits="BIIS_PORTAL.ojas.manage_applicants_v2" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style>
        .dxmLite_MaterialCompact .dxctToolbar_MaterialCompact.dxm-main.dxmtb {
            background-color: #fcfcfc !important;
        }

        input:not([type]):disabled, input:not([type])[readonly="readonly"], input[type=text]:disabled, input[type=text][readonly="readonly"], input[type=password]:disabled, input[type=password][readonly="readonly"], input[type=email]:disabled, input[type=email][readonly="readonly"], input[type=url]:disabled, input[type=url][readonly="readonly"], input[type=time]:disabled, input[type=time][readonly="readonly"], input[type=date]:disabled, input[type=date][readonly="readonly"], input[type=datetime]:disabled, input[type=datetime][readonly="readonly"], input[type=datetime-local]:disabled, input[type=datetime-local][readonly="readonly"], input[type=tel]:disabled, input[type=tel][readonly="readonly"], input[type=number]:disabled, input[type=number][readonly="readonly"], input[type=search]:disabled, input[type=search][readonly="readonly"], textarea.materialize-textarea:disabled, textarea.materialize-textarea[readonly="readonly"] {
            color: black !important;
        }
    </style>
    <script type="text/javascript" src="<%= ResolveUrl("~/assets/js/moment.min.js") %>"></script>
    <script type="text/javascript">
        function gvApplicantsOnCustomButtonClick(s, e) {
            window.open(`download-requirement.aspx?applicId=${s.GetRowKey(e.visibleIndex)}&action=download_zip`, '_blank');
        }

        function gvDocumentRequirementsOnCustomButtonClick(s, e) {
            window.open(`download-requirement.aspx?ojaFileId=${s.GetRowKey(e.visibleIndex)}&action=download_file`, '_blank');
        }

        function btnDownloadBulkOnClick(s, e) {
            if (!gvApplicants.GetSelectedRowCount()) {
                alert('Please select the record that you want to export.');
                return;
            }
            if (ASPxClientEdit.ValidateGroup('vgDownloadBulk')) {
                cpDownloadBulk.PerformCallback();
            }
        }

        function cpDownloadBulkOnEndCallback(s, e) {
            window.open(`download-requirement.aspx?requirement=${cmbListOfRequirements.GetValue()}&action=download_bulk`, '_blank');
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <div class="center-align">
                <h3>ONLINE JOB APPLICATION</h3>
                <h4>VIEW APPLICATIONS</h4>
                <hr />
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col s3 offset-s9">
            <dx:ASPxCallbackPanel runat="server" ID="cpDownloadBulk" ClientInstanceName="cpDownloadBulk" Width="100%" OnCallback="cpDownloadBulk_Callback">
                <ClientSideEvents EndCallback="cpDownloadBulkOnEndCallback" />
                <PanelCollection>
                    <dx:PanelContent runat="server">
                        <dx:ASPxFormLayout runat="server" ID="flHeader" ClientInstanceName="flHeader" Width="100%" ColumnCount="12" UseDefaultPaddings="False">
                            <SettingsAdaptivity GridSettings-StretchLastItem="True" />
                            <SettingsItemCaptions Location="Top" />
                            <Items>
                                <dx:LayoutGroup Caption="Download Document Requirements" ColumnSpan="12" ColumnCount="12">
                                    <Items>
                                        <dx:LayoutItem Caption="Requirements" ColumnSpan="12">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxComboBox runat="server" ID="cmbListOfRequirements" ClientInstanceName="cmbListOfRequirements" Width="100%" AllowNull="True">
                                                        <Items>
                                                            <dx:ListEditItem Value="ORIGINAL SCHOOL DIPLOMA" />
                                                            <dx:ListEditItem Value="CERTIFICATE OF ELIGIBILITY" />
                                                            <dx:ListEditItem Value="LETTER OF INTENT" />
                                                            <dx:ListEditItem Value="ORIGINAL TRANSCRIPT OF RECORDS" />
                                                            <dx:ListEditItem Value="PERSONAL DATA SHEET" />
                                                            <dx:ListEditItem Value="ID PICTURE" />
                                                        </Items>
                                                        <ValidationSettings ValidationGroup="vgDownloadBulk" Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                                            <RequiredField IsRequired="true" ErrorText="*" />
                                                            <ErrorFrameStyle Wrap="True" />
                                                        </ValidationSettings>
                                                    </dx:ASPxComboBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" ColumnSpan="12">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxButton runat="server" ID="btnDownloadBulk" ClientInstanceName="btnDownloadBulk" AutoPostBack="False" Width="150px" Height="50px" Text="Download Bulk" Image-IconID="actions_download_16x16" CssClass="btn green darken-1 waves-effect waves-light" UseSubmitBehavior="True">
                                                        <ClientSideEvents Click="btnDownloadBulkOnClick" />
                                                    </dx:ASPxButton>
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
        </div>
    </div>
    <div class="row">
        <div class="col s12">
            <dx:ASPxGridView runat="server" ID="gvApplicants" ClientInstanceName="gvApplicants" Width="100%" AutoGenerateColumns="False" KeyFieldName="APPLIC_ID" OnCustomUnboundColumnData="gvApplicants_CustomUnboundColumnData">
                <ClientSideEvents CustomButtonClick="gvApplicantsOnCustomButtonClick" />
                <Styles>
                    <AlternatingRow Enabled="True" />
                    <Header Font-Bold="true" HorizontalAlign="Center" VerticalAlign="Middle"></Header>
                    <Cell HorizontalAlign="Center" VerticalAlign="Middle"></Cell>
                    <LoadingPanel BackColor="Transparent" CssClass="z-depth-0" Border-BorderWidth="0" />
                </Styles>
                <Settings AutoFilterCondition="Contains" ShowHeaderFilterButton="True" ShowFooter="True" ShowFilterBar="Visible" ShowHeaderFilterBlankItems="True" />
                <SettingsBehavior AllowFocusedRow="True" AllowSelectByRowClick="True" />
                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="200">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <SettingsDetail ShowDetailRow="true" ShowDetailButtons="True" />
                <SettingsAdaptivity AdaptivityMode="HideDataCells" AllowOnlyOneAdaptiveDetailExpanded="True" />
                <SettingsPopup>
                    <HeaderFilter Height="200">
                        <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchAtWindowInnerWidth="768" MinHeight="300" />
                    </HeaderFilter>
                </SettingsPopup>
                <Toolbars>
                    <dx:GridViewToolbar>
                        <Items>
                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="True">
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Height="50px" />
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Name="ExportToXLS" BeginGroup="true" Command="ExportToXls">
                                <ItemStyle Height="50px" />
                            </dx:GridViewToolbarItem>
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" FileName="List of Job Applications" Landscape="true" PaperKind="Folio" MaxColumnWidth="135" BottomMargin="0" TopMargin="0" RightMargin="0" LeftMargin="0" ExportSelectedRowsOnly="False" ReportHeader="List of Job Applications">
                </SettingsExport>
                <Columns>
                    <dx:GridViewCommandColumn ShowSelectCheckbox="True" SelectAllCheckboxMode="AllPages" />
                    <dx:GridViewDataColumn FieldName="APPLIC_ID" Visible="False" />
                    <dx:GridViewDataTextColumn Caption="Applic No." FieldName="APPLIC_CODE">
                         <SettingsHeaderFilter Mode="CheckedList" />
                     </dx:GridViewDataTextColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="APPLIC_TYPE" Caption="Application Type">
                        <SettingsHeaderFilter Mode="CheckedList" />
                        <PropertiesComboBox Width="100%" DropDownStyle="DropDownList" AllowEllipsisInText="True" NullDisplayText="Application Type" NullTextDisplayMode="UnfocusedAndFocused">
                            <Items>
                                <dx:ListEditItem Value="NEW" Text="NEW HIRE" />
                                <dx:ListEditItem Value="PROMOTION" Text="PROMOTION" />
                                <dx:ListEditItem Value="JOB ORDER" Text="JOB ORDER" />
                            </Items>
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="APPLIC_EXAM_LOC" Caption="Exam Location">
                        <SettingsHeaderFilter Mode="CheckedList" />
                        <PropertiesComboBox DataSourceID="dsExamLocation" ValueField="EXAM_LOC" TextField="EXAM_LOC" ValueType="System.String" />
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="JOB_ITEM_NAME" Caption="Plantilla">
                        <SettingsHeaderFilter Mode="CheckedList" />
                        <PropertiesComboBox DataSourceID="dsPlantilla" ValueField="PLANTILLA" TextField="PLANTILLA" ValueType="System.String" />
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataColumn FieldName="FIRST_NAME" Visible="False"></dx:GridViewDataColumn>
                    <dx:GridViewDataColumn FieldName="MIDDLE_NAME" Visible="False"></dx:GridViewDataColumn>
                    <dx:GridViewDataColumn FieldName="LAST_NAME" Visible="False"></dx:GridViewDataColumn>
                     
                    <dx:GridViewDataTextColumn Caption="Name" FieldName="FULL_NAME" UnboundType="String">
                        <SettingsHeaderFilter Mode="CheckedList" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="SEX" Caption="Sex">
                        <PropertiesComboBox Width="100%" DropDownStyle="DropDownList" AllowEllipsisInText="True" NullDisplayText="Sex" NullTextDisplayMode="UnfocusedAndFocused">
                            <Items>
                                <dx:ListEditItem Value="MALE" />
                                <dx:ListEditItem Value="FEMALE" />
                            </Items>
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataTextColumn Caption="Email Address" FieldName="EMAIL"></dx:GridViewDataTextColumn>
                     <dx:GridViewDataTextColumn Caption="Contact No." FieldName="PHONE"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="EDUCATIONAL_ATTAINMENT" Caption="Educational Attainment">
                        <SettingsHeaderFilter Mode="CheckedList" />
                        <PropertiesTextEdit Width="100%"></PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="ELIGIBILITY" Caption="Eligibility">
                        <SettingsHeaderFilter Mode="CheckedList" />
                        <PropertiesTextEdit Width="100%"></PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Application Date" SortIndex="0" SortOrder="Descending">
                        <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt" />
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewCommandColumn Caption="Download">
                        <CustomButtons>
                            <dx:GridViewCommandColumnCustomButton ID="btnDownload" Text=" ">
                                <Image IconID="actions_download_16x16" />
                            </dx:GridViewCommandColumnCustomButton>
                        </CustomButtons>
                    </dx:GridViewCommandColumn>
                </Columns>
                <Templates>
                    <DetailRow>
                        <div class="row">
                            <div class="col s6">
                                <h5 class="center-align">JOB APPLICATION INFORMATION</h5>
                                <hr />
                                <dx:ASPxFormLayout runat="server" ID="flDetailRow" ClientInstanceName="flDetailRow" Width="100%" ColumnCount="12">
                                    <SettingsItemCaptions Location="Top" />
                                    <SettingsAdaptivity GridSettings-StretchLastItem="True" />
                                    <Items>
                                        <dx:LayoutGroup Caption="Application Details" ColumnSpan="12" ColumnCount="12" GroupBoxDecoration="HeadingLine">
                                            <Items>
                                                <dx:LayoutItem Caption="Application Date" ColumnSpan="12">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxDateEdit runat="server" ID="ASPxTextBox1" ClientInstanceName="txtExamLocation" DisplayFormatString="MMMM dd, yyyy" Width="100%" ReadOnly="True" Date='<%# Eval("DATE_CREATED") %>'>
                                                            </dx:ASPxDateEdit>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Caption="Application Type" ColumnSpan="6">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="txtApplicationType" ClientInstanceName="txtApplicationType" Width="100%" ReadOnly="True" Text='<%# Eval("APPLIC_TYPE") %>'>
                                                            </dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Caption="Exam Location" ColumnSpan="6">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="txtExamLocation" ClientInstanceName="txtExamLocation" Width="100%" ReadOnly="True" Text='<%# Eval("APPLIC_EXAM_LOC") %>'>
                                                            </dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Caption="Plantilla" ColumnSpan="12">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="txtPlantilla" ClientInstanceName="txtPlantilla" Width="100%" ReadOnly="True" Text='<%# Eval("JOB_ITEM_NAME") %>'>
                                                            </dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                            </Items>
                                        </dx:LayoutGroup>

                                        <dx:LayoutGroup Caption="Personal Information" ColumnSpan="12" ColumnCount="12" GroupBoxDecoration="HeadingLine">
                                            <Items>

                                                <dx:LayoutItem Caption="Last Name" ColumnSpan="4">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="ASPxTextBox3" ClientInstanceName="txtLastName" Width="100%" ReadOnly="True" Text='<%# Eval("LAST_NAME") %>'>
                                                            </dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Caption="First Name" ColumnSpan="4">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="txtFirstName" ClientInstanceName="txtFirstName" Width="100%" ReadOnly="True" Text='<%# Eval("FIRST_NAME") %>'>
                                                            </dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Caption="Middle Name" ColumnSpan="4">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="txtMiddleName" ClientInstanceName="txtMiddleName" Width="100%" ReadOnly="True" Text='<%# Eval("MIDDLE_NAME") %>'>
                                                            </dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Caption="Date of Birth" ColumnSpan="4">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxDateEdit runat="server" ID="deDob" ClientInstanceName="deDob" Width="100%" ReadOnly="True" DisplayFormatString="MMMM dd, yyyy" Date='<%# Eval("BIRTHDATE") %>'>
                                                            </dx:ASPxDateEdit>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Caption="Place of Birth (Province)" ColumnSpan="4">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="txtPlaceOfBirthProvince" ClientInstanceName="txtPlaceOfBirthProvince" Width="100%" ReadOnly="True" Text='<%# Eval("POB_PROVINCE_LABEL") %>'>
                                                            </dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Caption="Place of Birth (City/Municipality)" ColumnSpan="4">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="txtPlaceofBirthMunicipality" ClientInstanceName="txtPlaceofBirthMunicipality" Width="100%" ReadOnly="True" Text='<%# Eval("POB_MUNICIPALITY_LABEL") %>'>
                                                            </dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Caption="Sex" ColumnSpan="4">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="txtSex" ClientInstanceName="txtSex" Width="100%" ReadOnly="True" Text='<%# Eval("SEX") %>'>
                                                            </dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Caption="Nationality" ColumnSpan="4">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="txtNationality" ClientInstanceName="txtNationality" Width="100%" ReadOnly="True" Text='<%# Eval("NATIONALITY") %>'>
                                                            </dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                            </Items>
                                        </dx:LayoutGroup>

                                        <dx:LayoutGroup Caption="Contact Information" ColumnSpan="12" ColumnCount="12" GroupBoxDecoration="HeadingLine">
                                            <Items>
                                                <dx:LayoutItem Caption="Contact No." ColumnSpan="6">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="txtContactNo" ClientInstanceName="txtContactNo" Width="100%" ReadOnly="True" Text='<%# Eval("PHONE") %>'>
                                                            </dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Caption="Email Address" ColumnSpan="6">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="txtEmailAddress" ClientInstanceName="txtEmailAddress" Width="100%" ReadOnly="True" Text='<%# Eval("EMAIL") %>'>
                                                            </dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Caption="Complete Address" ColumnSpan="12">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="txtAddress" ClientInstanceName="txtAddress" Width="100%" ReadOnly="True" Text='<%# Eval("ADDRESS") %>' HelpText="House/Block/Lot No. | Street | Subdivision/Village">
                                                            </dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                            </Items>
                                        </dx:LayoutGroup>

                                        <dx:LayoutGroup Caption="Education & Eligibility" ColumnSpan="12" ColumnCount="12" GroupBoxDecoration="HeadingLine">
                                            <Items>
                                                <dx:LayoutItem Caption="Highest Educational Attainment" ColumnSpan="6">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="txtHighestEducationalAttainment" ClientInstanceName="txtHighestEducationalAttainment" Width="100%" ReadOnly="True" Text='<%# Eval("EDUCATIONAL_ATTAINMENT") %>'>
                                                            </dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Caption="No. of Units Earned" ColumnSpan="6">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="txtNoOfUnitsEarned" ClientInstanceName="txtNoOfUnitsEarned" Width="100%" ReadOnly="True" Text='<%# Eval("NO_OF_UNITS") %>'>
                                                            </dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Caption="Graduated Course" ColumnSpan="6">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="txtGraduatedCourse" ClientInstanceName="txtGraduatedCourse" Width="100%" ReadOnly="True" Text='<%# Eval("GRADUATED_COURSE") %>'>
                                                            </dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Caption="Eligibility" ColumnSpan="6">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="txtEligibility" ClientInstanceName="txtEligibility" Width="100%" ReadOnly="True" Text='<%# Eval("ELIGIBILITY") %>'>
                                                            </dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                            </Items>
                                        </dx:LayoutGroup>

                                        <dx:LayoutGroup Caption="Trainings & Work Experience" ColumnSpan="12" ColumnCount="12" GroupBoxDecoration="HeadingLine">
                                            <Items>
                                                <dx:LayoutItem Caption="Total No. of Trainings" ColumnSpan="4">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="txtTotalNoOfTrainings" ClientInstanceName="txtTotalNoOfTrainings" Width="100%" ReadOnly="True" Text='<%# Eval("TOTAL_NO_OF_TRAININGS") %>'>
                                                            </dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Caption="Total No. of Hours" ColumnSpan="4">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="txtTotalNoOfHours" ClientInstanceName="txtTotalNoOfHours" Width="100%" ReadOnly="True" Text='<%# Eval("TOTAL_NO_OF_HOURS") %>'>
                                                            </dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Caption="Years of Work Experience" ColumnSpan="4">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="txtWorkExperience" ClientInstanceName="txtWorkExperience" Width="100%" ReadOnly="True" Text='<%# Eval("YEARS_OF_WORK_EXPERIENCE") %>'>
                                                            </dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                            </Items>
                                        </dx:LayoutGroup>
                                    </Items>
                                </dx:ASPxFormLayout>
                            </div>
                            <div class="col s6">
                                <h5 class="center-align">DOCUMENT REQUIREMENTS</h5>
                                <hr />
                                <dx:ASPxGridView runat="server" ID="gvDocumentRequirements" ClientInstanceName="gvDocumentRequirements" Width="100%" OnBeforePerformDataSelect="gvDocumentRequirements_BeforePerformDataSelect" KeyFieldName="ID">
                                    <ClientSideEvents CustomButtonClick="gvDocumentRequirementsOnCustomButtonClick" />
                                    <Styles>
                                        <AlternatingRow Enabled="True" />
                                        <Header Font-Bold="true" HorizontalAlign="Center" VerticalAlign="Middle"></Header>
                                        <Cell HorizontalAlign="Center" VerticalAlign="Middle"></Cell>
                                        <LoadingPanel BackColor="Transparent" CssClass="z-depth-0" Border-BorderWidth="0" />
                                    </Styles>
                                    <Settings ShowFilterRow="True" AutoFilterCondition="Contains" />
                                    <SettingsBehavior AllowFocusedRow="True" />
                                    <SettingsPager Visible="True" AlwaysShowPager="True" Position="TopAndBottom" EnableAdaptivity="True" />
                                    <Columns>
                                        <dx:GridViewDataColumn FieldName="ID" Visible="False" />
                                        <dx:GridViewDataTextColumn FieldName="NAME" Caption="Requirement"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="FILE_TYPE" Caption="File Type"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date Created" SortOrder="Descending">
                                            <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt" />
                                        </dx:GridViewDataDateColumn>
                                        <dx:GridViewCommandColumn Caption="Download">
                                            <CustomButtons>
                                                <dx:GridViewCommandColumnCustomButton ID="btnDownload" Text=" ">
                                                    <Image IconID="actions_download_16x16" />
                                                </dx:GridViewCommandColumnCustomButton>
                                            </CustomButtons>
                                        </dx:GridViewCommandColumn>
                                    </Columns>
                                </dx:ASPxGridView>
                            </div>
                        </div>
                    </DetailRow>
                </Templates>
            </dx:ASPxGridView>
        </div>
    </div>
    <asp:SqlDataSource runat="server" ID="dsExamLocation" ConnectionString='<%$ ConnectionStrings:BI_OJAS_DB %>' ProviderName='<%$ ConnectionStrings:BI_OJAS_DB.ProviderName %>' SelectCommand="SELECT * FROM OJA_EXAM_LOC WHERE DELETED_AT IS NULL ORDER BY ORDER_NO" />
    <asp:SqlDataSource runat="server" ID="dsPlantilla" ConnectionString='<%$ ConnectionStrings:BI_OJAS_DB %>' ProviderName='<%$ ConnectionStrings:BI_OJAS_DB.ProviderName %>' SelectCommand="SELECT * FROM OJA_PLANTILLA ORDER BY PLANTILLA" />
</asp:Content>
