<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="application-reprinting.aspx.cs" Inherits="BIIS_PORTAL.bi_bsi.Admin.NewFolder1.application_reprinting" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        var officer = null;
        var ApplicationID = null;
        let alias = true;
        let ApplicationAction = null;
        let ApplicationReferenceNo = null;
        let ServiceID = null;
        let PopupMessage = null;
        /*print cert code*/
        function OnPrintClick(s, e) {
            s.GetRowValues(e.visibleIndex, 'ID;PRINCIPAL_ID', ongetdetails);

        }
        function ongetdetails(values) {
            ApplicationID = values[0];
            hfselectedid.Set("applicid", values[0]);
            hfselectedid.Set("principalid", values[1]);
            DocumentPrint1.Show();
        }
        function DocumentViewInit1() {
            DocumentPrintCallbackPanel1.PerformCallback();
        }
        function onActionButtonClick1(s, e) {
            if (e.buttonID == 'Preview')
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnDocumentPreview);
            if (e.buttonID == 'Download')
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDocumentDownload);
            if (e.buttonID == 'PrintDownload')
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onDownloadPrincipal);
            if (e.buttonID == 'PrintDependentDownload')
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', oDownloadDependent);
            if (e.buttonID == 'PrintPreview')
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onPreviewPrincipal);
            if (e.buttonID == 'PrintDependentPreview')
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onPreviewDependent);
        }
        function OnDocumentPreview(values) {
            DocumentPreview.SetContentUrl("../../IHandler/DocumentPreview.aspx?Id=" + values + "&DocuType=" + 'Principal');
            DocumentPreview.Show();
        }
        function onDocumentDownload(values) {
            window.open('../../IHandler/DocumentDownload.aspx?Id=' + values + "&DocuType=" + 'Principal' + '', '_self');
        }
        function onDownloadPrincipal(values) {
            //if (btngender.GetText() != "")
            //window.open('../IHandler/DownloadPrincipalIC.aspx?Id=' + ApplicationID + "&Officer=" + officer + '', '_self');
            window.open('../../IHandler/DownloadPrincipalIC.aspx?Id=' + ApplicationID + "&Officer=" + officer + "&Receiving=true" + '', '_self');
            //else {
            //    alert("Please Select Officer");
            //    btngender.Focus();
            //    btngender.ShowDropDown();
            //}
        }
        function oDownloadDependent(values) {
            //if (btngender.GetText() != "")
            window.open('../../IHandler/DocumentDependentIC.aspx?Id=' + values + "&Officer=" + officer + '', '_self');
            //else {
            //    alert("Please Select Officer");
            //    btngender.Focus();
            //    btngender.ShowDropDown();
            //}
        }
        function onPreviewPrincipal(values) {
            //if (btngender.GetText() != "")
            window.open('../../IHandler/DownloadPrincipalIC.aspx?Id=' + ApplicationID + "&Officer=" + officer + "&Preview=" + 'Yes' + "&Alias=" + alias + "&Receiving=true" + '', '_blank', "toolbar=yes,scrollbars=yes,resizable=yes,top=500,left=500,width=1000,height=800");
            //else {
            //    PopupMessage = "Please select officer";
            //    popupMessageControl.Show();
            //}

        }
        function onPreviewDependent(values) {
            //if (btngender.GetText() != "")
            window.open('../../IHandler/DocumentDependentIC.aspx?Id=' + values + "&Officer=" + officer + "&Preview=" + 'Yes' + '', '_blank', "toolbar=yes,scrollbars=yes,resizable=yes,top=300,left=500,width=1000,height=800");
            //else {
            //    PopupMessage = "Please select officer";
            //    popupMessageControl.Show();
            //}
        }
        function onPrintAllClick1() {
            //if (btngender.GetText() != "")
            //window.open('../IHandler/DocumentPrintAll.aspx?Id=' + ApplicationID + "&Officer=" + officer + "&Preview=" + 'Yes' + "&Alias=" + alias + '', '_blank', "toolbar=yes,scrollbars=yes,resizable=yes,top=500,left=500,width=1000,height=800");
            window.open('../../IHandler/DocumentPrintAll.aspx?Id=' + ApplicationID + "&Officer=" + officer + "&Preview=" + 'Yes' + "&Alias=" + alias + "&Receiving=true" + '', '_blank', "toolbar=yes,scrollbars=yes,resizable=yes,top=500,left=500,width=1000,height=800");
            //else {
            //    PopupMessage = "Please select officer";
            //    popupMessageControl.Show();

            //}
        }
        function onOfficersChange(s, e) {
            officer = btngender.GetText();
        }
        function DownGradeChange(s, e) {
            if (chkdowngrade.GetChecked()) {
                alias = true;
            } else {
                alias = false;
            }
        }
/*print cert code*/
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxHiddenField runat="server" ID="hfselectedid" ClientInstanceName="hfselectedid"></dx:ASPxHiddenField>
    <div class="container">
        <div class="col xl11 offset-xl1 s12 m12">
            <div class="col s12 m12 xl11">
                <h3 style="color: black; text-align: center; font-size: 36px">RA 9225 APPLICATION</h3>
                <h5 style="color: black; text-align: center; color: #194569">REPRINT APPLICATION CERTIFICATE</h5>
                <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" DataSourceID="sqlgridmain" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" Font-Names="Varela Round!important">
                    <ClientSideEvents CustomButtonClick="OnPrintClick" />
                    <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />
                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" AllowEllipsisInText="false" />
                    <Settings ColumnMinWidth="90" />
                    <SettingsCommandButton>
                        <CancelButton Text=" Cancel">
                            <Styles>
                                <Style CssClass="fa fa-times orange-text pull-right"></Style>
                            </Styles>
                        </CancelButton>
                        <UpdateButton Text=" Save">
                            <Styles>
                                <Style CssClass="fa fa-save pull-right"></Style>
                            </Styles>
                        </UpdateButton>
                    </SettingsCommandButton>

                    <SettingsPopup>
                        <HeaderFilter Height="350" Width="250" />
                    </SettingsPopup>

                    <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                    <Columns>
                        <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="TRANSACTION_CODE" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="REFERENCE ID" VisibleIndex="1">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="2">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="APPLIC_TYPE" Caption="APPLICATION TYPE" VisibleIndex="3">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="STATUS_DESC" Caption="APPLICATION STATUS" VisibleIndex="4">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                            <HeaderStyle HorizontalAlign="Center" />
                            <CustomButtons>
                                <dx:GridViewCommandColumnCustomButton ID="DETAILS" Text="REPRINT" Visibility="AllDataRows">
                                    <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true"></Styles>
                                </dx:GridViewCommandColumnCustomButton>
                            </CustomButtons>
                        </dx:GridViewCommandColumn>

                        <dx:GridViewDataTextColumn FieldName="PRINCIPAL_ID" Visible="false"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="DATE_CREATED" Visible="false" SortOrder="Descending"></dx:GridViewDataTextColumn>
                    </Columns>
                    <Styles>
                        <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" Border-BorderColor="#7986CD" Border-BorderWidth="0" BackColor="#7986CD" ForeColor="White"></Header>
                        <Cell Border-BorderStyle="Solid" BorderBottom-BorderStyle="Solid"></Cell>
                        <FocusedRow BackColor="#fafbfc" ForeColor="Black"></FocusedRow>
                    </Styles>
                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                    </SettingsPager>
                    <%--<Toolbars>
                    <dx:GridViewToolbar Visible="true">
                        <Items>
                            <dx:GridViewToolbarItem>
                                <Template>
                                    <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                    </dx:ASPxButtonEdit>
                                </Template>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                            <dx:GridViewToolbarItem BeginGroup="true" Name="COMPLIANCE" Text="FOR COMPLIANCE" DisplayMode="ImageWithText">
                                <Image IconID="richedit_documentproperties_svg_16x16"></Image>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem BeginGroup="true" Name="CANCELATION" Text="FOR CANCELLATION" DisplayMode="ImageWithText">
                                <Image IconID="richedit_documentproperties_svg_16x16"></Image>
                            </dx:GridViewToolbarItem>
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>--%>
                </dx:ASPxGridView>
            </div>
        </div>
    </div>


    <%--print cert code copy paste--%>
    <dx:ASPxLoadingPanel ID="LoadingPanel1" runat="server" ClientInstanceName="LoadingPanel1" Modal="true" Width="10%" LoadingDivStyle-Opacity="50" ImagePosition="Left" ImageSpacing="10px" />
    <dx:ASPxPopupControl ID="DocumentPrint1" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="DocumentPrint1"
        ShowFooter="true"
        ShowCloseButton="true"
        FooterText="RA 9225 System | Bureau of Immigration"
        Font-Names="Roboto !important"
        FooterStyle-Font-Names="Roboto !important"
        HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" ShowHeader="false" BorderTop-BorderColor="#007BFF" BorderTop-BorderWidth="5" FooterStyle-BackColor="#eeeeee" FooterStyle-Paddings-PaddingTop="5px">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="100%" MaxWidth="1200px" />
        <ClientSideEvents PopUp="DocumentViewInit1" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="DocumentPrintCallbackPanel1" ClientInstanceName="DocumentPrintCallbackPanel1" runat="server" OnCallback="DocumentPrintCallbackPanel1_Callback" Width="100%">
                    <ClientSideEvents BeginCallback="function(s,e){LoadingPanel1.SetText('Generating Document.....'); LoadingPanel1.Show();}" EndCallback="function(s,e){LoadingPanel1.Hide();}" />
                    <SettingsLoadingPanel Enabled="false" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout11" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                <Items>
                                    <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="16" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="left" VerticalAlign="Middle" BorderBottom-BorderWidth="1" BorderBottom-BorderStyle="None" BorderBottom-BorderColor="#dfdfdf">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxLabel ID="ASPxLabel20" Wrap="true" runat="server" Text="Application Information" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                                        <dx:ASPxLabel ID="ASPxLabel21" Wrap="True" runat="server" Text="List of application ready to be printed." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                    <dx:LayoutGroup ColCount="3" GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                                        <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                            <Breakpoints>
                                                <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="1" Name="S" />
                                                <dx:LayoutBreakpoint MaxWidth="768" ColumnCount="1" Name="M" />
                                                <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="3" Name="L" />
                                            </Breakpoints>
                                        </GridSettings>
                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="16" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem ShowCaption="False" ColumnSpan="3">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <div class="center-align" style="margin-bottom: 10px">
                                                            <dx:ASPxLabel ID="ASPxLabel22" Wrap="True" runat="server" Text="Principal Document" Font-Bold="false" Font-Size="Medium" Font-Names="Roboto !important"></dx:ASPxLabel>
                                                        </div>

                                                        <dx:ASPxGridView ID="PrintPrincipalDocuments" Theme="iOS" ClientInstanceName="PrintPrincipalDocuments" runat="server" AutoGenerateColumns="False" OnDataBinding="PrintPrincipalDocuments_DataBinding" Width="100%">
                                                            <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                            <ClientSideEvents CustomButtonClick="onActionButtonClick1" />
                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                            <SettingsBehavior AllowDragDrop="false" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                            <Settings ColumnMinWidth="90" />
                                                            <SettingsPopup>
                                                                <HeaderFilter Height="350" Width="250" />
                                                            </SettingsPopup>
                                                            <SettingsSearchPanel CustomEditorID="txtfileSearch" Delay="1000" />
                                                            <Styles>
                                                                <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="Solid" Border-BorderColor="#dfdfdf" Border-BorderWidth="1" BackColor="#f8f9fa" ForeColor="Black"></Header>
                                                                <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                                                <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                            </Styles>
                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5" Visible="false">
                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                            </SettingsPager>
                                                            <Toolbars>
                                                                <dx:GridViewToolbar Visible="false">
                                                                    <Items>
                                                                        <dx:GridViewToolbarItem>
                                                                            <Template>
                                                                                <dx:ASPxButtonEdit ID="txtfileSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                </dx:ASPxButtonEdit>
                                                                            </Template>
                                                                        </dx:GridViewToolbarItem>
                                                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                    </Items>
                                                                </dx:GridViewToolbar>
                                                            </Toolbars>
                                                            <SettingsBehavior AllowFocusedRow="True" />
                                                            <Columns>
                                                                <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false" VisibleIndex="0">
                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="PRINCIPAL NAME" VisibleIndex="1">
                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="2">
                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                    <CustomButtons>
                                                                        <dx:GridViewCommandColumnCustomButton ID="PrintPreview" Text="Preview" Visibility="AllDataRows">
                                                                            <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true" FocusRectStyle-ForeColor="Black"></Styles>
                                                                        </dx:GridViewCommandColumnCustomButton>
                                                                        <dx:GridViewCommandColumnCustomButton ID="PrintDownload" Text="Download" Visibility="AllDataRows">
                                                                            <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true" FocusRectStyle-ForeColor="Black"></Styles>
                                                                        </dx:GridViewCommandColumnCustomButton>
                                                                    </CustomButtons>
                                                                </dx:GridViewCommandColumn>

                                                            </Columns>
                                                        </dx:ASPxGridView>
                                                        <%--  --%>

                                                        <div class="center-align" style="margin-bottom: 10px">
                                                            <dx:ASPxLabel ID="ASPxLabel26" Wrap="True" runat="server" Text="Dependent Document" Font-Bold="false" Font-Size="Medium" Font-Names="Roboto !important"></dx:ASPxLabel>
                                                        </div>

                                                        <dx:ASPxGridView ID="PrintDependentDocuments" Theme="iOS" ClientInstanceName="PrintDependentDocuments" runat="server" AutoGenerateColumns="False" OnDataBinding="PrintDependentDocuments_DataBinding" Width="100%">
                                                            <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                            <ClientSideEvents CustomButtonClick="onActionButtonClick1" />
                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                            <SettingsBehavior AllowDragDrop="false" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                            <Settings ColumnMinWidth="90" />
                                                            <SettingsPopup>
                                                                <HeaderFilter Height="350" Width="250" />
                                                            </SettingsPopup>
                                                            <SettingsSearchPanel CustomEditorID="txtfileSearch" Delay="1000" />
                                                            <Styles>
                                                                <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="Solid" Border-BorderColor="#dfdfdf" Border-BorderWidth="1" BackColor="#f8f9fa" ForeColor="Black"></Header>
                                                                <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                                                <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                            </Styles>
                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5" Visible="false">
                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                            </SettingsPager>
                                                            <Toolbars>
                                                                <dx:GridViewToolbar Visible="false">
                                                                    <Items>
                                                                        <dx:GridViewToolbarItem>
                                                                            <Template>
                                                                                <dx:ASPxButtonEdit ID="txtfileSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                </dx:ASPxButtonEdit>
                                                                            </Template>
                                                                        </dx:GridViewToolbarItem>
                                                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                    </Items>
                                                                </dx:GridViewToolbar>
                                                            </Toolbars>
                                                            <SettingsBehavior AllowFocusedRow="True" />
                                                            <Columns>
                                                                <dx:GridViewDataTextColumn FieldName="ID" Visible="false">
                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="DEPENDENT FULLNAME" VisibleIndex="0">
                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="2">
                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                    <CustomButtons>
                                                                        <dx:GridViewCommandColumnCustomButton ID="PrintDependentPreview" Text="Preview" Visibility="AllDataRows">
                                                                            <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true" FocusRectStyle-ForeColor="Black"></Styles>
                                                                        </dx:GridViewCommandColumnCustomButton>
                                                                        <dx:GridViewCommandColumnCustomButton ID="PrintDependentDownload" Text="Download" Visibility="AllDataRows">
                                                                            <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true" FocusRectStyle-ForeColor="Black"></Styles>
                                                                        </dx:GridViewCommandColumnCustomButton>
                                                                    </CustomButtons>
                                                                </dx:GridViewCommandColumn>
                                                            </Columns>
                                                        </dx:ASPxGridView>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem ShowCaption="False" ClientVisible="false" Width="1px">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <div class="card">
                                                            <div class="card-header">
                                                                <span class="card-title"></span>
                                                            </div>
                                                            <div class="card-content">
                                                                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout12" CssClass="formLayout" Width="100%" Height="100%" UseDefaultPaddings="false">
                                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                                    <Items>
                                                                        <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                                                                            <GroupBoxStyle>
                                                                                <Caption Font-Bold="true" Font-Size="16" />
                                                                            </GroupBoxStyle>
                                                                            <Items>
                                                                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="Medium" CaptionStyle-Font-Bold="true">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxLabel ID="ASPxLabel27" Text="SOLEMNIZING LEGAL OFFICERS" runat="server" Font-Size="Medium" Font-Bold="false" Font-Names="Roboto !important"></dx:ASPxLabel>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>
                                                                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="Medium" CaptionStyle-Font-Bold="true">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxComboBox runat="server" ID="btngender" ClientInstanceName="btngender" Width="100%" ValueField="ID" TextField="NAME" EnableCallbackMode="true" AllowMouseWheel="false" NullText="SOLEMNIZING LEGAL OFFICERS" NullTextStyle-Font-Italic="true" DataSourceID="OfficersSQL">
                                                                                                <ClientSideEvents TextChanged="onOfficersChange" />
                                                                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                                                                                <SettingsLoadingPanel ImagePosition="Top" />
                                                                                            </dx:ASPxComboBox>
                                                                                            <asp:SqlDataSource runat="server" ID="OfficersSQL" ConnectionString='<%$ ConnectionStrings:BI_BSI_DB %>' ProviderName='<%$ ConnectionStrings:BI_BSI_DB.ProviderName %>' SelectCommand='SELECT "ID", "NAME" FROM "LEGAL_OFFICERS"'></asp:SqlDataSource>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>
                                                                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="Medium" CaptionStyle-Font-Bold="true">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxCheckBox ID="chkdowngrade" ClientInstanceName="chkdowngrade" Text="Include Alias" Font-Size="Large" runat="server" Checked="true">
                                                                                                <ClientSideEvents CheckedChanged="DownGradeChange" />
                                                                                            </dx:ASPxCheckBox>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>
                                                                            </Items>
                                                                        </dx:LayoutGroup>
                                                                    </Items>
                                                                </dx:ASPxFormLayout>
                                                            </div>
                                                        </div>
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
            </dx:PopupControlContentControl>
        </ContentCollection>
        <FooterTemplate>
            <dx:ASPxFormLayout runat="server" ID="footerFormLayout" Width="100%" CssClass="clearPaddings">
                <Styles LayoutItem-CssClass="clearPaddings" LayoutGroup-CssClass="clearPaddings" />
                <Items>
                    <dx:LayoutGroup GroupBoxDecoration="None">
                        <Paddings Padding="0" />
                        <Items>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="buttonsContainer">
                                            <table>
                                                <tr>
                                                    <td style="padding-right: 8px;">
                                                        <dx:ASPxButton ID="ASPxButton12" runat="server" Text="Cancel" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Right" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                            <ClientSideEvents Click="function(s,e){ DocumentPrint1.Hide(); }" />
                                                        </dx:ASPxButton>
                                                    </td>
                                                    <td style="padding-right: 10px">
                                                        <dx:ASPxButton Visible="false" ID="ASPxButton1" ClientInstanceName="txtDecline" CssClass="submitButton" runat="server" Text="PRINT ALL DOCUMENTS" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                            <ClientSideEvents Click="onPrintAllClick1" />
                                                        </dx:ASPxButton>
                                                    </td>
                                                </tr>
                                            </table>
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                </Items>
            </dx:ASPxFormLayout>
        </FooterTemplate>
    </dx:ASPxPopupControl>
    <%--print cert code copy paste--%>



    <asp:SqlDataSource ID="sqlgridmain" runat="server" ConnectionString='<%$ ConnectionStrings:BI_BSI_DB %>' ProviderName='<%$ ConnectionStrings:BI_BSI_DB.ProviderName %>'
        SelectCommand="SELECT A.ID, A.TRANSACTION_CODE, A.REFERENCE_NO, B.FIRST_NAME || ' ' || B.MIDDLE_NAME || ' ' ||  B.LAST_NAME AS FULLNAME, 'PETITION FOR REACQUISITION/RETENTION OF PHILIPPINE CITIZENSHIP (PRINCIPAL)' AS APPLIC_TYPE, C.STATUS_DESC, B.ID AS PRINCIPAL_ID, A.DATE_CREATED FROM APPLICATIONS A INNER JOIN PRINCIPALS B ON A.ID = B.APPLICATION_ID INNER JOIN APPLICATION_STATUS C ON A.APP_STATUS_ID = C.ID WHERE A.APP_STATUS_ID IN ('6', '7', '8', '9')"></asp:SqlDataSource>
</asp:Content>
