<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="oa.aspx.cs" Inherits="BIIS_PORTAL.BI_OA.oa" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <%--<dx:ASPxGridViewExporter runat="server" ID="gvexport"  ExportEmptyDetailGrid="false" Landscape="true" TopMargin="5" RightMargin="5" BottomMargin="5" LeftMargin="5"></dx:ASPxGridViewExporter>--%>
    <dx:ASPxPageControl runat="server" Width="100%">
        <TabPages>
            <dx:TabPage Text="Individual">
                <ContentCollection>
                    <dx:ContentControl>
                        <dx:ASPxGridView runat="server" ID="gvmainindividual" ClientInstanceName="gvmainindividual" DataSourceID="sqlmainindividual" Width="100%" SettingsAdaptivity-AdaptivityMode="HideDataCells">
                            <Toolbars>
                                <dx:GridViewToolbar ItemAlign="Left">
                                    <Items>
                                        <dx:GridViewToolbarItem BeginGroup="true">
                                            <Template>
                                                <dx:ASPxButtonEdit runat="server" ID="tbToolbarSearch1" ClientInstanceName="tbToolbarSearch1" NullText="Search" Height="100%" Width="400px">
                                                    <Buttons>
                                                        <dx:SpinButtonExtended Image-IconID="find_find_16x16gray" />
                                                    </Buttons>
                                                </dx:ASPxButtonEdit>
                                            </Template>
                                        </dx:GridViewToolbarItem>
                                        <dx:GridViewToolbarItem Name="ExportToXLS" BeginGroup="true" Command="ExportToXls" />
                                        <dx:GridViewToolbarItem Name="ExportToXLSX" Command="ExportToXlsx" />
                                    </Items>
                                </dx:GridViewToolbar>
                            </Toolbars>
                            <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" FileName="BIOAS_Individual" Landscape="true" PaperKind="Folio" MaxColumnWidth="135" BottomMargin="0" TopMargin="0" RightMargin="0" LeftMargin="0"/>
                            <SettingsSearchPanel CustomEditorID="tbToolbarSearch1" />
                            <Paddings Padding="19" />
                            <SettingsEditing Mode="EditForm" EditFormColumnCount="3">
                            </SettingsEditing>
                            <EditFormLayoutProperties>
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                <SettingsItemCaptions VerticalAlign="Middle" />
                            </EditFormLayoutProperties>
                            <SettingsLoadingPanel ImagePosition="Top" />
                            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                            <SettingsBehavior AutoExpandAllGroups="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />
                            <SettingsCommandButton>
                                <EditButton Text="&#xf114;">
                                    <Styles>
                                        <Style ForeColor="Black" Font-Size="20px" Font-Names="FontAwesome"></Style>
                                    </Styles>
                                </EditButton>
                            </SettingsCommandButton>
                            <SettingsEditing EditFormColumnCount="1"></SettingsEditing>
                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20" ShowEmptyDataRows="false">
                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                            </SettingsPager>
                            <SettingsSearchPanel Visible="true" />
                            <SettingsText SearchPanelEditorNullText="&#xf002; Search..." />
                            <Styles>
                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                <SearchPanel CssClass="col l4 s12"></SearchPanel>
                            </Styles>
                            <Columns>
                                <dx:GridViewDataTextColumn FieldName="LASTNAME" Caption="LAST NAME" SortOrder="Ascending" Width="100"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="FIRSTNAME" Caption="FIRS TNAME" Width="100"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="MIDDLENAME" Caption="MIDDLE NAME" Width="90"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="SUFFIX" Caption="SUFFIX" Width="50"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="MOBILE_NO" Caption="MOBILE NO." Width="85"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" Caption="TRANSACTION" Settings-AllowHeaderFilter="True" Width="110"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="REF. NO." Width="100"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="APPOINTMENT_DATE" Caption="APPT. DATE" Settings-AllowHeaderFilter="True" PropertiesDateEdit-DisplayFormatString="MMM dd, yyyy HH:mm tt" Width="130"></dx:GridViewDataDateColumn>
                            </Columns>
                        </dx:ASPxGridView>
                        <asp:SqlDataSource ID="sqlmainindividual" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient.ProviderName %>'
                            SelectCommand="SELECT A.LASTNAME, A.FIRSTNAME, A.MIDDLENAME, A.SUFFIX, A.MOBILE_NO, E.SERVICE_NAME, C.REFERENCE_NO, C.APPOINTMENT_DATE FROM PROFILE_INFORMATION A INNER JOIN TRANSACTIONS C ON A.USER_ID = C.USER_ID INNER JOIN SERVICES E ON C.SERVICE_ID = E.SERVICE_ID INNER JOIN USERS F ON A.USER_ID = F.ID WHERE ACCOUNT_TYPE_ID = 'A4CF2D4D4AD948D6B6833CE7E1D9A0CC' AND C.IS_DELETED = 0"></asp:SqlDataSource>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Text="Liaison Officer">
                <ContentCollection>
                    <dx:ContentControl>
                        <dx:ASPxGridView runat="server" ID="gvmaingroup" ClientInstanceName="gvmaingroup" DataSourceID="sqlmaingroup" Width="100%" SettingsAdaptivity-AdaptivityMode="HideDataCells">
                            <Toolbars>
                                <dx:GridViewToolbar ItemAlign="Left">
                                    <Items>
                                        <dx:GridViewToolbarItem BeginGroup="true">
                                            <Template>
                                                <dx:ASPxButtonEdit runat="server" ID="tbToolbarSearch2" ClientInstanceName="tbToolbarSearch2" NullText="Search" Height="100%" Width="400px">
                                                    <Buttons>
                                                        <dx:SpinButtonExtended Image-IconID="find_find_16x16gray" />
                                                    </Buttons>
                                                </dx:ASPxButtonEdit>
                                            </Template>
                                        </dx:GridViewToolbarItem>
                                        <dx:GridViewToolbarItem BeginGroup="true" Command="ExportToXls" />
                                        <dx:GridViewToolbarItem Command="ExportToXlsx" />
                                    </Items>
                                </dx:GridViewToolbar>
                            </Toolbars>
                            <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" FileName="BIOAS_Liaison_Officer" Landscape="true" PaperKind="Folio" MaxColumnWidth="135" BottomMargin="0" TopMargin="0" RightMargin="0" LeftMargin="0"/>
                            <SettingsSearchPanel CustomEditorID="tbToolbarSearch2" />
                            <Paddings Padding="19" />
                            <SettingsEditing Mode="EditForm" EditFormColumnCount="3">
                            </SettingsEditing>
                            <EditFormLayoutProperties>
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                <SettingsItemCaptions VerticalAlign="Middle" />
                            </EditFormLayoutProperties>
                            <SettingsLoadingPanel ImagePosition="Top" />
                            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                            <SettingsBehavior AutoExpandAllGroups="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />
                            <SettingsCommandButton>
                                <EditButton Text="&#xf114;">
                                    <Styles>
                                        <Style ForeColor="Black" Font-Size="20px" Font-Names="FontAwesome"></Style>
                                    </Styles>
                                </EditButton>
                            </SettingsCommandButton>
                            <SettingsEditing EditFormColumnCount="1"></SettingsEditing>
                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="20" ShowEmptyDataRows="false">
                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                            </SettingsPager>
                            <SettingsSearchPanel Visible="true" />
                            <SettingsText SearchPanelEditorNullText="&#xf002; Search..." />
                            <Styles>
                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                <SearchPanel CssClass="col l4 s12"></SearchPanel>
                            </Styles>
                            <Columns>
                                <dx:GridViewDataTextColumn FieldName="LASTNAME" Caption="LAST NAME" SortOrder="Ascending" Width="100"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="FIRSTNAME" Caption="FIRST NAME" Width="100"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="MIDDLENAME" Caption="MIDDLE NAME" Width="100"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="SUFFIX" Caption="SUFFIX" Width="50"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="MOBILE_NO" Caption="MOBILE NO" Width="85"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="COMPANY_NAME" Caption="COMPANY NAME" Settings-AllowHeaderFilter="True" Width="135"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="ACCREDITED_NO" Caption="ACRED. NO." Width="100"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="REF. NO." Width="100"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="APPOINTMENT_DATE" Caption="APPOINTMENT DATE" Settings-AllowHeaderFilter="True" PropertiesDateEdit-DisplayFormatString="MMM dd, yyyy HH:mm tt" Width="130"></dx:GridViewDataDateColumn>
                            </Columns>
                        </dx:ASPxGridView>
                        <asp:SqlDataSource ID="sqlmaingroup" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ESERVICES_OracleDataAccessClient.ProviderName %>'
                            SelectCommand="SELECT A.LASTNAME, A.FIRSTNAME, A.MIDDLENAME, A.SUFFIX, A.MOBILE_NO, E.COMPANY_NAME, E.ACCREDITED_NO, C.REFERENCE_NO, C.APPOINTMENT_DATE FROM PROFILE_INFORMATION A INNER JOIN TRANSACTIONS C ON A.USER_ID = C.USER_ID INNER JOIN COMPANY_DETAILS E ON A.USER_ID = E.USER_ID INNER JOIN USERS F ON A.USER_ID = F.ID WHERE ACCOUNT_TYPE_ID = 'B1CA787A913C4D42B9BC732CC6F994ED' AND C.IS_DELETED = 0"></asp:SqlDataSource>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
        </TabPages>
    </dx:ASPxPageControl>
</asp:Content>
