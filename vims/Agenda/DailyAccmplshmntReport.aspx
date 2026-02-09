<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="DailyAccmplshmntReport.aspx.cs" Inherits="BIIS_PORTAL.vims.Agenda.DailyAccmplshmntReport" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script>       
        function OnBtnClick()
        {
            agenda_Grid_Callback_Panel.PerformCallback('Search');
            grdVwApprovedTransmittal.PerformCallback('Search');            
        }
        function OnPrntClick()
        {
            ASPxCallbackPanel_ResultDailyRprt.PerformCallback('Print');
        }
        function OnToolbarItemClickClnt(s, e) {
            if (IsExportToolbarCommand(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }            
        }        
        function IsExportToolbarCommand(command) {
            return command == "ExportToPDF" || command == "ExportToXLSX" || command == "ExportToXLS";
        }
        function UpdateInfo() {
            SearchInfo();
        }
        function SearchInfo() {
            agenda_Grid_Callback_Panel.PerformCallback('Search');
            grdVwApprovedTransmittal.PerformCallback('Search'); 
        }
        function UpdateInfo() {
           var daysTotal = ASPx_dteTo.GetRangeDayCount();
            tbInfo.SetText(daysTotal !== -1 ? daysTotal + ' days' : '');
        }
        function OnToolBarTransmittalItmClk(s, e) {
            switch (e.item.name) {
                case 'SelectAll':
                    grdVwApprovedTransmittal.SelectRows();
                    break;
                case 'UnselectAll':
                    grdVwApprovedTransmittal.UnselectRows();
                    break;
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
<div class="row">
    <div class="row s12 m12 l12 right-align">
    <%-- Date Range Control Section --%>
    <div class =" row s12 right-align">
        <div id="hidden" hidden="hidden">
            <dx:ASPxSpinEdit ID="seMaxDayCount" runat="server" Number="365" MinValue="0" MaxValue="365" NumberType="Integer" AutoPostBack="True"
                                    HelpText="<b>0</b> means there is no upper limit." EncodeHtml="false">
            </dx:ASPxSpinEdit>
            <dx:ASPxSpinEdit ID="seMinDayCount" runat="server" Number="2" MinValue="0" MaxValue="365" NumberType="Integer" AutoPostBack="True">
            </dx:ASPxSpinEdit>
            <dx:ASPxTextBox ID="tbInfo" ClientInstanceName="tbInfo" runat="server" ReadOnly="True">
            </dx:ASPxTextBox>
        </div>
    </div>
    <div id="dvDtFrmSctn" class="col">
        <div class="col">
            <dx:ASPxDateEdit ID="dteFromImput" runat="server" ClientInstanceName="dteFromImput" DisplayFormatString="MMM dd yyyy" 
                Caption="DATE TO:" EditFormatString="MM/dd/yyyy" NullText="MM/dd/yyyy" TabIndex="1">
                <ClientSideEvents DateChanged="UpdateInfo"></ClientSideEvents>
                <CalendarProperties>
                    <FastNavProperties DisplayMode="Inline" />
                </CalendarProperties>
                <ValidationSettings Display="Dynamic" SetFocusOnError="True" CausesValidation="True" ErrorDisplayMode="ImageWithTooltip">
                    <RequiredField IsRequired="True" ErrorText="Start date is required"></RequiredField>
                </ValidationSettings>
            </dx:ASPxDateEdit>            
        </div>
    </div>
    <div id="dvDtToSctn" class="col">
        <div class="col">
            <dx:ASPxDateEdit ID="dteToImput" runat="server" ClientInstanceName="dteToImput" DisplayFormatString="MMM dd yyyy" 
                Caption="DATE TO:" EditFormatString="MM/dd/yyyy" NullText="MM/dd/yyyy" TabIndex="1">
                <CalendarProperties>
                    <FastNavProperties DisplayMode="Inline" />
                </CalendarProperties>
                <DateRangeSettings StartDateEditID="ASPx_dteFrom"></DateRangeSettings>
                <ClientSideEvents DateChanged="UpdateInfo"></ClientSideEvents>
                <ValidationSettings Display="Dynamic" SetFocusOnError="True" CausesValidation="True" ErrorDisplayMode="ImageWithTooltip">
                    <RequiredField IsRequired="True" ErrorText="End date is required"></RequiredField>
                </ValidationSettings>
            </dx:ASPxDateEdit>            
        </div>
    </div>
    <div id="dvSrchBtn" class="col" hidden="hidden">
        <dx:ASPxButton ID="ASPx_btSrchBtn" runat="server" Text="Search &nbsp; &#xf090;" Width="10%" Font-Bold="true" CssClass="z-depth-3" TabIndex="3" AutoPostBack="false">
            <ClientSideEvents Click="OnBtnClick" />
        </dx:ASPxButton>
    </div>
    <%-- Grid View --%>
    <div class ="row s12 m12 l12">
        <div id="BCSReportViewId" class="row">
            <dx:ASPxPageControl ID="pgCtrlBCSReport" runat="server" Width="100%" TabPosition="Top">
                <TabStyle HorizontalAlign="Right"></TabStyle>
                <LoadingPanelImage Url="../assets/images/rolling.svg"></LoadingPanelImage>
                <SettingsLoadingPanel ImagePosition="Top" />
                <LoadingPanelStyle BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanelStyle>
                <TabPages>
                    <dx:TabPage Name="IODailyReport" Text="Implemented Application">
                        <ContentCollection>
                            <dx:ContentControl>
                                <div class="row s12 m12 l12">
                                    <dx:ASPxCallbackPanel ID="agenda_Grid_Callback_Panel" runat="server" ClientInstanceName="agenda_Grid_Callback_Panel" OnCallback="agenda_Grid_Callback_Panel_Callback" >
                                        <PanelCollection>
                                            <dx:PanelContent ID="PanelContent2" runat="server" SupportsDisabledAttribute="True">
                                                <div class="row s12 m12 l12">
                                                    <dx:ASPxGridView ID="grdVwIODailyAccompReport" Width="100%" runat="server" DataSourceID="SQL_GRID_VIEW_DAILYACCOMP" KeyFieldName="APPLIC_ID" ClientInstanceName="grdVwIODailyAccompReport" 
                                                        OnCustomColumnDisplayText="grdVwIODailyAccompReport_CustomColumnDisplayText" OnToolbarItemClick="grdVwIODailyAccompReport_ToolbarItemClick">
                                                        <Styles CssFilePath="Scripts/GridView_Styles.css">
                                                            <AlternatingRow CssClass="GridAlternatingItem">
                                                            </AlternatingRow>
                                                            <Header CssClass="GridHeader" ForeColor="Black" Font-Bold="True" Font-Underline="false" Cursor="pointer">
                                                                <Paddings Padding="3px"></Paddings>
                                                            </Header>
                                                            <Cell HorizontalAlign="Center">
                                                                <Paddings Padding="3px" />
                                                            </Cell>
                                                            <SelectedRow BackColor="Silver">
                                                            </SelectedRow>
                                                            <GroupPanel BackColor="#009688" ForeColor="White" >
                                                                <Paddings Padding="10px" />
                                                            </GroupPanel>
                                                            <Footer CssClass="GridFooter">
                                                            </Footer>
                                                            <PagerBottomPanel CssClass="no-padding" />
                                                            <FilterBar Font-Names="Arial" Font-Size="8pt">
                                                            </FilterBar>
                                                        </Styles>                                                                
                                                        <Settings VerticalScrollBarMode="Visible" VerticalScrollableHeight="400" />
                                                        <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="DataAware" PageHeader-Font-Bold="true" PageHeader-Font-Size="Larger"
                                                            PageHeader-Center="IMPLEMENTING OFFICER DAILY ACCOMPLISHMENT REPORT" ExportSelectedRowsOnly="true" Landscape="true" PaperKind="LegalExtra" MaxColumnWidth="230"/>
                                                        <StylesToolbar>
                                                        <Style CssClass="ToolbarItem" HorizontalAlign="Right" Paddings-PaddingLeft="30px" Paddings-PaddingBottom="10px"  Paddings-PaddingTop="10px">                        
                                                        </Style>
                                                        </StylesToolbar>
                                                        <Toolbars>
                                                            <dx:GridViewToolbar   Visible="true" ItemAlign="Right">
                                                                <Items>
                                                                    <dx:GridViewToolbarItem Command="ExportToPDF" Name="ExportToPDF" Text="&#xf1c1; Export To PDF"/>
                                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />  
                                                                </Items>
                                                            </dx:GridViewToolbar>
                                                        </Toolbars>
                                                        <Columns>
                                                            <dx:GridViewDataTextColumn HeaderStyle-Wrap="True" ReadOnly="True" UnboundType="String" HeaderStyle-Font-Bold="true" ExportWidth="25" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" CellStyle-VerticalAlign="Middle" Width="25" Visible="true" VisibleIndex="0" Caption="NO">
                                                            </dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="APPLIC_ID" HeaderStyle-Wrap="True" ExportWidth="70" HeaderStyle-Font-Bold="true" Width="60" HeaderStyle-VerticalAlign ="Middle" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" Visible="true" VisibleIndex="1" Caption="APPLIC ID">
                                                            </dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="APPLICANT_NAME" HeaderStyle-Wrap="True" ExportWidth="200" HeaderStyle-Font-Bold="true" Width="150" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" Visible="true" VisibleIndex="2" Caption="NAME">
                                                                <Settings AllowHeaderFilter="True" />
                                                            </dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="BDATE" HeaderStyle-Wrap="True" HeaderStyle-Font-Bold="true" ExportWidth="80" Width="60" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" Visible="true" VisibleIndex="3" Caption="DOB">
                                                                <Settings AllowHeaderFilter="True" />
                                                                <PropertiesTextEdit DisplayFormatString="dd-MMM-yyyy"></PropertiesTextEdit>
                                                            </dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="NATIONALITY" HeaderStyle-Wrap="True" HeaderStyle-Font-Bold="true" Width="38" ExportWidth="40" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" Visible="true" VisibleIndex="4" Caption="NATL">
                                                                <Settings AllowHeaderFilter="True" />
                                                            </dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="PETITIONER" HeaderStyle-Wrap="True" HeaderStyle-Font-Bold="true" Width="105" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" Visible="false" VisibleIndex="5" Caption="PETITIONER"></dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="VISA_TYPE" HeaderStyle-Wrap="True" HeaderStyle-Font-Bold="true" Width="140" ExportWidth="200" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" Visible="true" VisibleIndex="6" Caption="VISA">
                                                                <Settings AllowHeaderFilter="True" />
                                                            </dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="AGENDA_DATE" HeaderStyle-Wrap="True" HeaderStyle-Font-Bold="true" Width="60" ExportWidth="80" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" Visible="true" VisibleIndex="7" Caption="DATE OF AGENDA">
                                                                <Settings AllowHeaderFilter="True" />
                                                                <PropertiesTextEdit DisplayFormatString="dd-MMM-yyyy"></PropertiesTextEdit>
                                                            </dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="MORNO" HeaderStyle-Wrap="True" ExportWidth="150" HeaderStyle-Font-Bold="true" Width="100" Visible="true" VisibleIndex="8" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" Caption="MISCELLANEOUS O. R. NUMBER"></dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="MORAMT" HeaderStyle-Wrap="True" ExportWidth="70" HeaderStyle-Font-Bold="true" Width="50" Visible="true" VisibleIndex="9" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" Caption="AMOUNT">
                                                                <PropertiesTextEdit DisplayFormatString="0,000.00"></PropertiesTextEdit>
                                                            </dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="EORNO" HeaderStyle-Wrap="True" ExportWidth="140" HeaderStyle-Font-Bold="true" Width="100" Visible="true" VisibleIndex="10" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" Caption="EXPRESS O. R. NUMBER"></dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="EORAMT" HeaderStyle-Wrap="True" ExportWidth="70" HeaderStyle-Font-Bold="true" Width="50" Visible="true" VisibleIndex="11" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" Caption="AMOUNT">
                                                                <PropertiesTextEdit DisplayFormatString="0,000.00"></PropertiesTextEdit>
                                                            </dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="IMPLEMENTOR" HeaderStyle-Wrap="True" ExportWidth="105" HeaderStyle-Font-Bold="true" Width="105" Visible="true" VisibleIndex="12" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" Caption="IMPLEMENTOR">
                                                                <Settings AllowHeaderFilter="True" />
                                                            </dx:GridViewDataTextColumn>
                                                        </Columns>
                                                    </dx:ASPxGridView>
                                                </div>
                                            </dx:PanelContent>
                                        </PanelCollection>
                                    </dx:ASPxCallbackPanel>
                                 </div>
                                <dx:ASPxGridViewExporter ID="export_IOReport" ExportEmptyDetailGrid="false" PaperKind="LegalExtra"
                                    PageHeader-Center="IMPLEMENTING OFFICER DAILY ACCOMPLISHMENT REPORT" Landscape="true" runat="server"
                                    PageHeader-VerticalAlignment="Center" >
                                    <Styles Header-ForeColor="Black" Cell-Wrap="True" >
                                        <Cell HorizontalAlign="Center" VerticalAlign="Middle" ForeColor="Black">
                                        </Cell>
                                    </Styles>
                                </dx:ASPxGridViewExporter>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Name="ApprvdTrnsmtl" Text="Transmittal To VCD">
                        <ContentCollection>
                            <dx:ContentControl>
                                <div class="row s12 m12 l12">
                                    <dx:ASPxGridView ID="grdVwApprovedTransmittal" runat="server" ClientInstanceName="grdVwApprovedTransmittal" Width="100%" KeyFieldName="APPLIC_ID" DataSourceID="SQL_GRID_VIEW_TRANSMITTAL" OnCustomCallback="grdVwApprovedTransmittal_CustomCallback">
                                        <Styles CssFilePath="Scripts/GridView_Styles.css">
                                            <AlternatingRow CssClass="GridAlternatingItem"></AlternatingRow>
                                            <Header CssClass="GridHeader" ForeColor="#0A4E92" Font-Bold="True" Font-Underline="false" Cursor="pointer">
                                                <Paddings Padding="3px"></Paddings>
                                            </Header>
                                            <Cell HorizontalAlign="Center">
                                                <Paddings Padding="3px" />
                                            </Cell>
                                            <SelectedRow BackColor="Silver"></SelectedRow>
                                            <GroupPanel BackColor="#009688" ForeColor="White" >
                                                <Paddings Padding="10px" />
                                            </GroupPanel>
                                            <Footer CssClass="GridFooter">
                                            </Footer>
                                            <PagerBottomPanel CssClass="no-padding" />
                                            <FilterBar Font-Names="Arial" Font-Size="8pt"></FilterBar>
                                        </Styles>
                                        <Styles CssFilePath="Scripts/CqssStyles.css">
                                            <Header CssClass="GridHeader" BackColor="WhiteSmoke" Font-Bold="true" Cursor="pointer" Paddings-Padding="3px"></Header>
                                        </Styles>
                                        <Styles CssFilePath="Scripts/CqssStyles.css">
                                            <Header CssClass="GridHeader" BackColor="WhiteSmoke" Font-Bold="true" Cursor="pointer" Paddings-Padding="3px"></Header>
                                        </Styles>
                                        <Settings VerticalScrollBarMode="Visible" VerticalScrollableHeight="400" />
                                        <StylesToolbar>
                                            <Style CssClass="ToolbarItem" HorizontalAlign="Right" Paddings-PaddingLeft="30px" Paddings-PaddingBottom="10px"  Paddings-PaddingTop="10px"></Style>
                                        </StylesToolbar>
                                        <Toolbars>
                                            <dx:GridViewToolbar   Visible="true" ItemAlign="Right">
                                                <Items>
                                                    <dx:GridViewToolbarItem BeginGroup="true" >
                                                        <Template>
                                                            <dx:ASPxButton ID="ASPx_btPrint" runat="server" Text="Print Transmittal" Width="10%" Height="30%" Font-Bold="true" CssClass="z-depth-3" TabIndex="7" AutoPostBack="false" >
                                                                <ClientSideEvents Click="OnPrntClick" />
                                                            </dx:ASPxButton>
                                                        </Template>
                                                    </dx:GridViewToolbarItem>
                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                    <dx:GridViewToolbarItem Name="SelectAll" Text="Select All" BeginGroup="true" ItemStyle-Height="10px" Image-IconID="actions_selectall2_16x16"/>
                                                    <dx:GridViewToolbarItem Name="UnselectAll" Text="Unselect All" ItemStyle-Height="10px" Image-IconID="actions_cancel_16x16"/>
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                        <ClientSideEvents ToolbarItemClick="OnToolBarTransmittalItmClk" />
                                        <Columns>
                                            <dx:GridViewCommandColumn SelectAllCheckboxMode="Page"  ShowSelectCheckbox="true" CellStyle-HorizontalAlign="center" Width="50" ShowClearFilterButton="true" VisibleIndex="0"></dx:GridViewCommandColumn>
                                            <dx:GridViewDataTextColumn FieldName="APPLIC_ID" HeaderStyle-Wrap="True" HeaderStyle-Font-Bold="true" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" Width="105" Visible="true" VisibleIndex="1" Caption="APPLIC ID"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="FOLDER_NO" HeaderStyle-Wrap="True" HeaderStyle-Font-Bold="true" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" Width="105" Visible="true" VisibleIndex="2" Caption="FOLDER NO"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="APPLICANT_NAME" HeaderStyle-Wrap="True" HeaderStyle-Font-Bold="true" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" Width="105" Visible="true" VisibleIndex="3" Caption="NAME">
                                                <Settings AllowHeaderFilter="True" />
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="BDATE" HeaderStyle-Wrap="True" HeaderStyle-Font-Bold="true" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" Width="105" Visible="true" VisibleIndex="4" Caption="DOB">
                                                <Settings AllowHeaderFilter="True" />
                                                <PropertiesTextEdit DisplayFormatString="dd-MM-yyyy"></PropertiesTextEdit>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="NATIONALITY" HeaderStyle-Wrap="True" HeaderStyle-Font-Bold="true" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" Width="105" Visible="true" VisibleIndex="5" Caption="NATL">
                                                <Settings AllowHeaderFilter="True" />
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="PETITIONER" HeaderStyle-Wrap="True" HeaderStyle-Font-Bold="true" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" Width="105" Visible="true" VisibleIndex="6" Caption="PETITIONER">
                                                <Settings AllowHeaderFilter="True" />
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="VISA_TYPE" HeaderStyle-Wrap="True" HeaderStyle-Font-Bold="true" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" Width="105" Visible="true" VisibleIndex="7" Caption="VISA">
                                                <Settings AllowHeaderFilter="True" />
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="DATEACTION" HeaderStyle-Wrap="True" HeaderStyle-Font-Bold="true" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" Width="105" Visible="true" VisibleIndex="8" Caption="AGENDA DATE">
                                                <Settings AllowHeaderFilter="True" />
                                                <PropertiesTextEdit DisplayFormatString="dd-MM-yyyy"></PropertiesTextEdit>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ISSUEDATE" HeaderStyle-Wrap="True" HeaderStyle-Font-Bold="true" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center" Width="105" Visible="true" VisibleIndex="9" Caption="DATE IMPLEMENTED">
                                                <Settings AllowHeaderFilter="True" />
                                                <PropertiesTextEdit DisplayFormatString="dd-MM-yyyy"></PropertiesTextEdit>
                                            </dx:GridViewDataTextColumn>
                                        </Columns>
                                    </dx:ASPxGridView>
                                </div>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                </TabPages>                
            </dx:ASPxPageControl>
        </div>
    </div>
    <%-- Report Session --%>
    <div id="RsltDailyRprtId" class="row s12 m12 l12">
        <dx:ASPxCallbackPanel ID="ASPxCallbackPanel_ResultDailyRprt" runat="server" ClientInstanceName="ASPxCallbackPanel_ResultDailyRprt" OnCallback="ASPxCallbackPanel_ResultDailyRprt_Callback">
                <PanelCollection>
                    <dx:PanelContent ID="PanelContent1" runat="server" SupportsDisabledAttribute="True">
                        <dx:ASPxPopupControl ID="Popup_spltrResultDailyRprt" runat="server" ClientInstanceName="Popup_spltrResultDailyRprt" ShowCloseButton="true"
                            EnableViewState="false" HeaderText="APPROVED TRANSMITAL TO VCD " AllowDragging="true"  PopupHorizontalAlign="WindowCenter" 
                            PopupVerticalAlign="WindowCenter" Width="900px" Height="800px" CloseAnimationType="Fade" Modal="False" CloseOnEscape="true">
                            <ContentCollection>
                                <dx:PopupControlContentControl runat="server">
                                    <asp:Panel ID="rmssPanelTmp" runat="server" CssClass="PopupContentControls">
                                    </asp:Panel>
                                </dx:PopupControlContentControl>
                            </ContentCollection>
                        </dx:ASPxPopupControl>
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>        
        </div>
    </div>
    <asp:SqlDataSource runat="server" ID="SQL_GRID_VIEW_TRANSMITTAL" ConnectionString='<%$ConnectionStrings:BOC_Agenda%>' ProviderName='<%$ConnectionStrings: BOC_Agenda.ProviderName %>'></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="SQL_GRID_VIEW_DAILYACCOMP" ConnectionString='<%$ConnectionStrings:BOC_Agenda%>' ProviderName='<%$ConnectionStrings: BOC_Agenda.ProviderName %>'></asp:SqlDataSource>
</div>
</asp:Content>
