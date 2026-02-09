<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="StudentJmall.aspx.cs" Inherits="BIIS_PORTAL.Student.StudentJmall" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function toolbarclick(s, e) {
            if (Export(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }
        }
        function toolbarclick_offices_misc(s, e) {
            if (Export(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }
        }
        function Export(command) {
            return command == "ExportToPDF" || command == "ExportToXLSX" || command == "ExportToXLS";
        }
        function gridrefresh(s, e) {
            jmall_callbackpanel.PerformCallback();
        }
        function gridexport(s, e) {
            callbackExport.PerformCallback();
            document.addEventListener("contextmenu", function (e) {
                e.preventDefault();
            }, false);

            function SetTarget() {
                document.forms[0].target = "_blank";
            }

            function goBack() {
                window.history.back();
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxCallback runat="server" ID="callbackExport" ClientInstanceName="callbackExport" OnCallback="callbackExport_Callback"></dx:ASPxCallback>
    <dx:ASPxCallbackPanel runat="server" ID="jmall_callbackpanel" ClientInstanceName="jmall_callbackpanel" OnCallback="jmall_callbackpanel_Callback">
        <PanelCollection>
            <dx:PanelContent>
                <dx:ASPxFormLayout ID="frmMains" Width="100%" Styles-LayoutItem-Caption-Font-Bold="true" runat="server">
                    <SettingsItemCaptions Location="Top" />
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                    <Items>
                        <dx:LayoutGroup ColCount="3" Width="100%" Caption="CEBU DISTRICT OFFICE REGION 7 FRONT LINE SERVICES - STUDENT DESK SECTION" GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxDecoration="HeadingLine">
                            <GroupBoxStyle>
                                <Caption Font-Bold="True" Font-Size="Large"></Caption>
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem Caption="">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxDateEdit runat="server" ID="txtDateFrom" DisplayFormatString="dd MMM yyyy" EditFormatString="MM/dd/yyyy" NullText="MM/dd/yyyy"></dx:ASPxDateEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxDateEdit runat="server" ID="txtDateUntil" DisplayFormatString="dd MMM yyyy" EditFormatString="MM/dd/yyyy" NullText="MM/dd/yyyy"></dx:ASPxDateEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxButton runat="server" ID="cmdGenerate" Text="GENERATE" Width="100%" AutoPostBack="false">
                                                <ClientSideEvents Click="gridrefresh" />
                                            </dx:ASPxButton>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                        <dx:LayoutItem Caption="">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer>
                                    <dx:ASPxGridViewExporter runat="server" ID="gridexporter" GridViewID="gridjmall" FileName="JMALL_STUDENTDESK"></dx:ASPxGridViewExporter>

                                    <dx:ASPxGridView runat="server" ID="gridjmall" KeyFieldName="APPLIC_ID" Width="100%" Theme="MetropolisBlue" EnableTheming="True" CssClass="grid-view mail-box" DataSourceID="SqlDataSource1" OnToolbarItemClick="gridjmall_ToolbarItemClick">
                                        <SettingsSearchPanel Visible="false" />
                                        <SettingsPager PageSizeItemSettings-DropDownImage-Height="19px" Position="Bottom">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true">
                                                <DropDownImage Height="19px"></DropDownImage>
                                            </PageSizeItemSettings>
                                        </SettingsPager>
                                        <Settings ShowHeaderFilterButton="true"></Settings>
                                        <ClientSideEvents ToolbarItemClick="toolbarclick_offices_misc" />
                                        <Columns>
                                            <%--<dx:GridViewCommandColumn ShowSelectCheckbox="True" SelectAllCheckboxMode="Page" VisibleIndex="0"></dx:GridViewCommandColumn>--%>
                                            <dx:GridViewDataTextColumn FieldName="APPLIC_ID" VisibleIndex="1" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="LASTNAME" VisibleIndex="2" Visible="True"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="FIRSTNAME" VisibleIndex="3" Visible="True"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="MIDDLENAME" VisibleIndex="4" Visible="True"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="BIRTHDATE" VisibleIndex="5" Visible="True"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="CITIZENSHIP" VisibleIndex="6" Visible="True"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="VALIDITY" VisibleIndex="7" Visible="True"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="SSP_NO" VisibleIndex="8" Visible="True"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="COURSE" VisibleIndex="9" Visible="True"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="SCHOOL" VisibleIndex="10" Visible="True"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="MISC" VisibleIndex="11" Visible="True"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="EXPRESS" VisibleIndex="12" Visible="True"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ORDATE" VisibleIndex="13" Visible="True"></dx:GridViewDataTextColumn>
                                        </Columns>

                                        <SettingsSearchPanel CustomEditorID="txtSearchAll" />

                                        <SettingsPager AlwaysShowPager="true" Position="Bottom" PageSize="20">
                                            <PageSizeItemSettings Visible="true" ShowAllItem="true" Position="Right"></PageSizeItemSettings>
                                        </SettingsPager>

                                        <Styles Header-CssClass="grid-view-header" Header-ForeColor="#ffffff" SearchPanel-CssClass="grid-view-search-panel white-bg" Row-Cursor="pointer">
                                            <Header CssClass="grid-view-header" ForeColor="Black"></Header>
                                            <EditForm BackColor="#f2f2f2"></EditForm>
                                            <Row Cursor="auto"></Row>
                                            <Footer BackColor="#323232"></Footer>
                                            <SearchPanel CssClass="grid-view-search-panel white-bg"></SearchPanel>
                                            <CommandColumn Spacing="10"></CommandColumn>
                                        </Styles>
                                        <Toolbars>
                                            <dx:GridViewToolbar   Visible="true">
                                                <Items>                                                    
                                                    <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                                        <Items>
                                                            <dx:GridViewToolbarItem Name="ExportToPDF" Text="&#xf1c1; PDF" DisplayMode="Text" />
                                                            <dx:GridViewToolbarItem Name="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                                            <dx:GridViewToolbarItem Name="ExportToXLS" Text="&#xf1c3; XLS" />
                                                        </Items>
                                                    </dx:GridViewToolbarItem>
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                    </dx:ASPxGridView>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        
                    </Items>
                </dx:ASPxFormLayout>

            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString='<%$ ConnectionStrings:BI_Student_JMALL %>' ProviderName='<%$ ConnectionStrings:BI_Student_JMALL.ProviderName %>' SelectCommand=''></asp:SqlDataSource>
</asp:Content>
