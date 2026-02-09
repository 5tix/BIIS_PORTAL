<%@ Page Title="List of Received Applications" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="Accreditations.aspx.cs" Inherits="BIIS_PORTAL.bi_au.Accreditations" Async="true" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function gvAccreditationOnToolbarItemClick(s, e) {
            switch (e.item.name) {
                case "ExportToXLS":
                case "ExportToXLSX":
                    e.processOnServer = true;
                    e.usePostBack = true;
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <div class="center-align">
                <h3><%: Page.Title %></h3>
            </div>
            <dx:ASPxGridView runat="server" ID="gvAccreditation" ClientInstanceName="gvAccreditation" Width="100%" AutoGenerateColumns="False" KeyFieldName="ID" OnToolbarItemClick="gvAccreditation_ToolbarItemClick">
                <ClientSideEvents ToolbarItemClick="gvAccreditationOnToolbarItemClick"></ClientSideEvents>
                <Settings ShowFilterRow="True" />
                <SettingsAdaptivity AdaptivityMode="HideDataCells" />
                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" ShowEmptyDataRows="True">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true" />
                </SettingsPager>
                <SettingsText EmptyDataRow="--- No records found! ---" />
                <SettingsBehavior AllowSelectByRowClick="True" />
                <SettingsDetail ShowDetailRow="True" AllowOnlyOneMasterRowExpanded="True" />
                <StylesToolbar>
                    <Style BackColor="#fcfcfc"></Style>
                </StylesToolbar>
                <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" FileName="List of Received Applications" Landscape="true" PaperKind="Folio" MaxColumnWidth="135" BottomMargin="0" TopMargin="0" RightMargin="0" LeftMargin="0" ExportSelectedRowsOnly="True" />
                <Toolbars>
                    <dx:GridViewToolbar>
                        <Items>
                            <dx:GridViewToolbarItem Name="ExportToXLS" Text="Export to XLS" Image-IconID="export_exporttoxls_16x16office2013" BeginGroup="True">
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Height="50px" />
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Name="ExportToXLSX" Text="Export to XLSX" Image-IconID="export_exporttoxlsx_16x16office2013">
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Height="50px" />
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="True" DisplayMode="ImageWithText">
                                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Height="50px" />
                            </dx:GridViewToolbarItem>
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <Columns>
                    <dx:GridViewCommandColumn ShowSelectCheckbox="True" SelectAllCheckboxMode="Page" VisibleIndex="0" />
                    <dx:GridViewDataComboBoxColumn FieldName="APPLICATION_TYPE_ID" Caption="Nature of Application" VisibleIndex="1">
                        <PropertiesComboBox DataSourceID="dsApplicationType" ValueField="ID" TextField="NAME" ValueType="System.Int32" />
                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="CATEGORY_TYPE_ID" Caption="Category" VisibleIndex="2">
                        <PropertiesComboBox DataSourceID="dsCategoryType" ValueField="ID" TextField="NAME" ValueType="System.Int32" />
                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataTextColumn FieldName="LIAISON_OFFICER" Caption="Name" VisibleIndex="3">
                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="DOB" Caption="Date of Birth" VisibleIndex="4">
                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                        <PropertiesDateEdit DisplayFormatString="dddd, MMMM dd, yyyy" />
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn Caption="Email Address" FieldName="EMAIL_ADDRESS" VisibleIndex="5">
                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn Caption="Contact No." FieldName="CONTACT_NO" VisibleIndex="6">
                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DOCKET_NO" Caption="Docket No." VisibleIndex="7">
                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="COMPANY_NAME" Caption="Company" VisibleIndex="8">
                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn Caption="Responsible Officer" FieldName="RESPONSIBLE_OFFICER" VisibleIndex="9">
                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="ADDRESS" Visible="False" VisibleIndex="10" />
                    <dx:GridViewDataTextColumn FieldName="ROUTING" Visible="False" VisibleIndex="11" />
                    <dx:GridViewDataTextColumn FieldName="NBI" Visible="False" VisibleIndex="12" />
                    <dx:GridViewDataTextColumn FieldName="RECEIPT_NO" Visible="False" VisibleIndex="13" />
                    <dx:GridViewDataComboBoxColumn FieldName="APP_STATUS_ID" Caption="App Status" VisibleIndex="14">
                        <PropertiesComboBox DataSourceID="dsStatus" ValueField="ID" TextField="STATUS_DESC" ValueType="System.String" />
                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataTextColumn FieldName="REMARKS" Visible="False" VisibleIndex="15" />
                    <dx:GridViewDataDateColumn FieldName="STATUS_UPDATED" Caption="Status Updated" VisibleIndex="16">
                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                        <PropertiesDateEdit DisplayFormatString="dddd, MMMM dd, yyyy hh:mm tt" />
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date Created" VisibleIndex="17" SortOrder="Descending" SortIndex="0">
                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                        <PropertiesDateEdit DisplayFormatString="dddd, MMMM dd, yyyy hh:mm tt" />
                    </dx:GridViewDataDateColumn>
                </Columns>
                <Templates>
                    <DetailRow>
                        <div class="container">
                            <div class="row">
                                <div class="col s12">
                                    <dx:ASPxFormLayout runat="server" ID="flDetail" ClientInstanceName="flDetail" Width="100%" ColumnCount="12" SettingsItemCaptions-Location="Top">
                                        <SettingsAdaptivity GridSettings-StretchLastItem="True" />
                                        <Items>
                                            <dx:LayoutItem Caption="Nature of Application" ColumnSpan="4">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxComboBox runat="server" Width="100%" ID="cmbDetailApplication" Value='<%# Eval("APPLICATION_TYPE_ID") %>' ValueField="ID" TextField="NAME" ValueType="System.Int32" DataSourceID="dsApplicationType" DropDownStyle="DropDownList" ReadOnly="True" ReadOnlyStyle-ForeColor="Black" />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Category" ColumnSpan="4">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxComboBox runat="server" Width="100%" ID="cmbDetailCategory" Value='<%# Eval("CATEGORY_TYPE_ID") %>' ValueField="ID" TextField="NAME" ValueType="System.Int32" DataSourceID="dsCategoryType" DropDownStyle="DropDownList" ReadOnly="True" ReadOnlyStyle-ForeColor="Black" />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Name" ColumnSpan="4">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxTextBox runat="server" ID="txtDetailLiaisonOfficer" Width="100%" Text='<%# Eval("LIAISON_OFFICER") %>' ReadOnly="True" ReadOnlyStyle-ForeColor="Black" />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Date of Birth" ColumnSpan="4">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxTextBox runat="server" ID="txtDetailDob" Width="100%" Text='<%# Convert.ToDateTime(Eval("DOB")).ToString("dddd, dd MMMM yyyy") %>' ReadOnly="True" ReadOnlyStyle-ForeColor="Black" />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Email Address" ColumnSpan="4">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxTextBox runat="server" ID="txtDetailEmailAddress" Width="100%" Text='<%# Eval("EMAIL_ADDRESS") %>' ReadOnly="True" ReadOnlyStyle-ForeColor="Black" />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Contact No" ColumnSpan="4">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxTextBox runat="server" ID="txtDetailContactNo" Width="100%" Text='<%# Eval("CONTACT_NO") %>' ReadOnly="True" ReadOnlyStyle-ForeColor="Black" />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Docket No" ColumnSpan="4">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxTextBox runat="server" ID="txtDetailDocketNo" Width="100%" Text='<%# Eval("DOCKET_NO") %>' ReadOnly="True" ReadOnlyStyle-ForeColor="Black" />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Company" ColumnSpan="4">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxTextBox runat="server" ID="txtDetailCompany" Width="100%" Text='<%# Eval("COMPANY_NAME") %>' ReadOnly="True" ReadOnlyStyle-ForeColor="Black" />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Responsible Officer" ColumnSpan="4">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxTextBox runat="server" ID="txtDetailResponsibleOfficer" Width="100%" Text='<%# Eval("RESPONSIBLE_OFFICER") %>' ReadOnly="True" ReadOnlyStyle-ForeColor="Black" />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Address" ColumnSpan="4">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxTextBox runat="server" ID="txtDetailAddress" Width="100%" Text='<%# Eval("ADDRESS") %>' ReadOnly="True" ReadOnlyStyle-ForeColor="Black" />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Routing" ColumnSpan="4">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxTextBox runat="server" ID="txtDetailRouting" Width="100%" Text='<%# Eval("ROUTING") %>' ReadOnly="True" ReadOnlyStyle-ForeColor="Black" />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="NBI" ColumnSpan="4">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxTextBox runat="server" ID="txtDetailNbi" Width="100%" Text='<%# Eval("NBI") %>' ReadOnly="True" ReadOnlyStyle-ForeColor="Black" />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Receipt No" ColumnSpan="8">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxTextBox runat="server" ID="txtDetailReceiptNo" Width="100%" Text='<%# Eval("RECEIPT_NO") %>' ReadOnly="True" ReadOnlyStyle-ForeColor="Black" />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="App Status" ColumnSpan="4">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxComboBox runat="server" Width="100%" ID="cmbAppStatus" Value='<%# Eval("APP_STATUS_ID") %>' ValueField="ID" TextField="STATUS_DESC" ValueType="System.String" DataSourceID="dsStatus" DropDownStyle="DropDownList" ReadOnly="True" ReadOnlyStyle-ForeColor="Black" />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Status Updated" ColumnSpan="6">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxTextBox runat="server" ID="txtDetailStatusUpdated" Width="100%" Text='<%# Convert.ToDateTime(Eval("STATUS_UPDATED")).ToString("dddd, dd MMMM yyyy") %>' ReadOnly="True" ReadOnlyStyle-ForeColor="Black" />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Date Created" ColumnSpan="6">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxTextBox runat="server" ID="txtDetailDateCreated" Width="100%" Text='<%# Convert.ToDateTime(Eval("DATE_CREATED")).ToString("dddd, dd MMMM yyyy") %>' ReadOnly="True" ReadOnlyStyle-ForeColor="Black" />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Remarks" ColumnSpan="12">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                        <dx:ASPxMemo runat="server" ID="txtDetailRemarks" ClientInstanceName="txtDetailRemarks" Width="100%" Height="100px" Text='<%# Eval("REMARKS") %>' ReadOnly="True" ReadOnlyStyle-ForeColor="Black" />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:ASPxFormLayout>
                                </div>
                            </div>
                        </div>
                    </DetailRow>
                </Templates>
            </dx:ASPxGridView>
        </div>
    </div>
    <asp:SqlDataSource runat="server" ID="dsStatus" ConnectionString='<%$ ConnectionStrings:BI_OAS %>' ProviderName='<%$ ConnectionStrings:BI_OAS.ProviderName %>' SelectCommand="SELECT * FROM APP_STATUS WHERE IS_DELETED = 0 ORDER BY STATUS_DESC" />
    <asp:SqlDataSource runat="server" ID="dsApplicationType" ConnectionString='<%$ ConnectionStrings:BI_AU %>' ProviderName='<%$ ConnectionStrings:BI_AU.ProviderName %>' SelectCommand="SELECT * FROM APPLICATION_TYPE" />
    <asp:SqlDataSource runat="server" ID="dsCategoryType" ConnectionString='<%$ ConnectionStrings:BI_AU %>' ProviderName='<%$ ConnectionStrings:BI_AU.ProviderName %>' SelectCommand="SELECT * FROM CATEGORY_TYPE" />
</asp:Content>
