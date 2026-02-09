<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="userprofile-ctr.aspx.cs" Inherits="BIIS_PORTAL.E_Learning.userprofile_ctr" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link href="css/style.css" rel="stylesheet" />
    <script type="text/javascript">
        function refreshFrmlyout() {
            personalinfoctrgrid.Refresh();
        }

        function onComplianceClick(s, e) {
            switch (e.item.name) {

                case "UPLOAD":
                    UploadDocsPopUp.Show();
                    break;
                case "ADDDOCTYPE":
                    AddDocsPopUp.Show();
                    break;
                default:
                    break;
            }
        }

        function onDocumentUpload(s, e) {
            var callbackData = e.callbackData;
            if (e.errorText.length > 0 || !e.isValid)
                return;
            lblDocument.SetText(callbackData);
            lblDocument.SetVisible(true);
            btn_submit.SetVisible(true);
            hffile.Set("documentname", callbackData);
        }

        function insertDocument(s, e) {
            UploadCallback.PerformCallback();
            UploadDocsPopUp.Hide();
            btn_submit.SetVisible(false);

            lblDocument.SetVisible(false);
            grdvwDocuments.Refresh();
        }

        function enableTabpages() {
            if (cboUserCTR.GetText() != "") {
                TabPages1.GetTabByName('tab1').SetVisible(true);
                TabPages1.GetTabByName('tab2').SetVisible(true);
                TabPages1.GetTabByName('tab3').SetVisible(true);
            }
            else {
                TabPages1.GetTabByName('tab1').SetVisible(false);
                TabPages1.GetTabByName('tab2').SetVisible(false);
                TabPages1.GetTabByName('tab3').SetVisible(false);

            }

        }

        function gridviewReleased_CustomButtonClick(s, e) {
            var rowVisibleIndex = e.visibleIndex;
            var rowKeyValue = s.GetRowKey(rowVisibleIndex)
            if (e.buttonID == 'downloadCTRDocs') {
                window.open('download-ctr-attachment1.aspx?ID=' + rowKeyValue + '&Action=Download', '_parent');
            }
        }

        function gridviewTrnDownload_CustomButtonClick(s, e) {
            var rowVisibleIndex = e.visibleIndex;
            var rowKeyValue = s.GetRowKey(rowVisibleIndex)
            if (e.buttonID == 'downloadTRNDocs') {
                window.open('download-trn-attachment1.aspx?ID=' + rowKeyValue + '&Action=Download', '_parent');
            }
        }


    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container" style="margin-top: 10px;">
        <div class="row">
            <h5 style="float: left; color: black; text-align: center; width: 100%; font-weight: lighter; letter-spacing: 1px; font-size: 40px;">Profile and Documents</h5>
            <dx:ASPxLabel ID="lbl1" ClientInstanceName="lbl1" runat="server" CssClass="lblUserLoc" Text="Center for Training and Research"></dx:ASPxLabel>
        </div>
        <div class="row">
            <div class="col s12 m6 l4">
                <dx:ASPxComboBox runat="server" ID="cboUserCTR" ClientInstanceName="cboUserCTR" Width="100%" Caption="USER:" DataSourceID="SqlDataSourceUserctr" ValueField="USER_ID" TextField="FULLNAME" AllowMouseWheel="false" ActiveTabStyle-Border-BorderColor="#507DC1" ActiveTabStyle-BackColor="#EEEEEE" Theme="Moderno" AllowNull="false">
                    <ClientSideEvents SelectedIndexChanged="function(s, e) {CTRUserprofile.PerformCallback(); grdvwDocuments.Refresh(); ctrtrainingdocgrdview.Refresh();}" />
                    <CaptionSettings Position="Left" VerticalAlign="Middle" />
                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                    <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                    <SettingsLoadingPanel ImagePosition="Top" />
                </dx:ASPxComboBox>
            </div>
        </div>
        <div class="row">

            <dx:ASPxPageControl ID="TabPages1" ClientInstanceName="TabPages1" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#EEEEEE" ActiveTabStyle-Border-BorderColor="#507DC1" runat="server" Width="100%" ActiveTabIndex="0" EnableTabScrolling="true">

                <TabPages>
                    <dx:TabPage Text="Employee Information" Name="tab1" ClientVisible="false">
                        <ContentCollection>
                            <dx:ContentControl>
                                <dx:ASPxCallbackPanel runat="server" ClientInstanceName="CTRUserprofile">
                                    <ClientSideEvents EndCallback="enableTabpages" />

                                    <PanelCollection>
                                        <dx:PanelContent>
                                            <%--User Profile--%>
                                            <dx:ASPxFormLayout ID="personalinfoctrgrid" runat="server" ClientInstanceName="personalinfoctrgrid" Styles-LayoutItem-Caption-Font-Bold="true" BackColor="WhiteSmoke" Width="100%" DataSourceID="employee_info_ctr" Enabled="false" Styles-LayoutItem-NestedControl-DisabledStyle-ForeColor="Black">
                                                <SettingsItemCaptions Location="Top" />
                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                                                <Items>
                                                    <dx:LayoutGroup ColCount="4" Caption="Personal Information" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxDecoration="HeadingLine">
                                                        <GroupBoxStyle>
                                                            <Caption Font-Bold="True" Font-Size="Large"></Caption>
                                                        </GroupBoxStyle>
                                                        <Items>
                                                            <dx:LayoutItem FieldName="FULLNAME" Caption="FULLNAME" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxTextBox runat="server" ID="txtfullname" ClientInstanceName="txtfullname" Text="" NullText="fullname" NullTextStyle-Font-Italic="true">
                                                                        </dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="LASTNAME" Caption="LASTNAME" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxTextBox runat="server" ID="txtlastname" ClientInstanceName="txtlastname" Text="" NullText="LastName" NullTextStyle-Font-Italic="true">
                                                                        </dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="FIRSTNAME" Caption="FIRSTNAME" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxTextBox runat="server" ID="txtfirstname" ClientInstanceName="txtlastname" Text="" NullText="Firstname" NullTextStyle-Font-Italic="true">
                                                                        </dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="MIDDLENAME" Caption="MIDDLENAME" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxTextBox runat="server" ID="txtmiddlename" ClientInstanceName="txtlastname" Text="" NullText="Middlename" NullTextStyle-Font-Italic="true">
                                                                        </dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="BIRTHDATE" Caption="BIRTHDATE" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxDateEdit ID="txtbirthdate" ClientInstanceName="txtbirthdate" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="BirthDate" NullTextStyle-Font-Italic="true">
                                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                        </dx:ASPxDateEdit>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="SEX" Caption="SEX" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxTextBox runat="server" ID="txtsex" Text="" NullText="Sex" NullTextStyle-Font-Italic="true">
                                                                        </dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="EMAIL" Caption="EMAIL" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxTextBox runat="server" ID="txtemail" Text="" NullText="Email" NullTextStyle-Font-Italic="true">
                                                                        </dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="MOBILE_NO" Caption="MOBILE NUMBER" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxTextBox runat="server" ID="txtmobile" Text="" NullText="Mobile Number" NullTextStyle-Font-Italic="true">
                                                                        </dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                        </Items>
                                                    </dx:LayoutGroup>
                                                </Items>

                                            </dx:ASPxFormLayout>
                                            <%-- Document Upload --%>
                                            <dx:ASPxHiddenField runat="server" ID="hffile" ClientInstanceName="hffile"></dx:ASPxHiddenField>
                                            <dx:ASPxFormLayout ID="employmentstatctr" runat="server" ClientInstanceName="employmentstatctr" Styles-LayoutItem-Caption-Font-Bold="true" BackColor="WhiteSmoke" Width="100%" DataSourceID="employee_det_ctr" Enabled="false" Styles-LayoutItem-NestedControl-DisabledStyle-ForeColor="Black">
                                                <SettingsItemCaptions Location="Top" />
                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                                                <Items>
                                                    <dx:LayoutGroup ColCount="3" Caption="Employmee Information" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxDecoration="HeadingLine">
                                                        <GroupBoxStyle>
                                                            <Caption Font-Bold="True" Font-Size="Large"></Caption>
                                                        </GroupBoxStyle>
                                                        <Items>
                                                            <dx:LayoutItem FieldName="CLUSTER_NAME" Caption="PRESENT OFFICE" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox1" ClientInstanceName="txtpresentoffice" Text="" NullText="N/A" NullTextStyle-Font-Italic="true">
                                                                        </dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="DESIGNATION" Caption="DESIGNATION" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox2" ClientInstanceName="txtdesignation" Text="" NullText="N/A" NullTextStyle-Font-Italic="true">
                                                                        </dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="NATURE_APPOINT1" Caption="NATURE OF APPOINTMENT" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox3" ClientInstanceName="txtnatureappoint" Text="" NullText="N/A" NullTextStyle-Font-Italic="true">
                                                                        </dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="PLANTILLA1" Caption="PLANTILLA" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox4" ClientInstanceName="txtplantilla" Text="" NullText="N/A" NullTextStyle-Font-Italic="true">
                                                                        </dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="ELIGIBILITY" Caption="ELIGIBILITY" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" ColumnSpan="2">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox5" ClientInstanceName="txteligs" Text="" NullText="N/A" NullTextStyle-Font-Italic="true">
                                                                        </dx:ASPxTextBox>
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
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Text="Employee Documents" Name="tab2" ClientVisible="false">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:ASPxGridView ID="grdvwDocuments" ClientInstanceName="grdvwDocuments" runat="server" AutoGenerateColumns="False" Width="100%" DataSourceID="employee_documents_ctr" KeyFieldName="ID" SettingsDataSecurity-AllowDelete="true" OnRowDeleting="grdvwDocuments_RowDeleting">
                                    <ClientSideEvents ToolbarItemClick="onComplianceClick" CustomButtonClick="gridviewReleased_CustomButtonClick" />
                                    <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                    <Settings ColumnMinWidth="90" />
                                    <SettingsPopup>
                                        <HeaderFilter Height="350" Width="250" />
                                    </SettingsPopup>

                                    <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                                    <Columns>
                                        <dx:GridViewCommandColumn ShowInCustomizationForm="True" Caption="" VisibleIndex="6" ShowDeleteButton="True">
                                        </dx:GridViewCommandColumn>
                                    </Columns>
                                    <Styles>
                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                    </Styles>
                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <Toolbars>
                                        <dx:GridViewToolbar Visible="true">
                                            <Items>
                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                <dx:GridViewToolbarItem BeginGroup="true" Name="UPLOAD" Text="UPLOAD" DisplayMode="ImageWithText">
                                                    <Image IconID="richedit_documentproperties_svg_16x16"></Image>
                                                </dx:GridViewToolbarItem>
                                                <dx:GridViewToolbarItem BeginGroup="true" Name="ADDDOCTYPE" Text="ADD DOC TYPE" DisplayMode="ImageWithText">
                                                    <Image IconID="richedit_documentproperties_svg_16x16"></Image>
                                                </dx:GridViewToolbarItem>
                                            </Items>
                                        </dx:GridViewToolbar>
                                    </Toolbars>
                                    <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="false" />
                                    <SettingsDataSecurity AllowDelete="true" />
                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="ID" Caption="REQUEST ID" Visible="false">
                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="DOCUMENT_TYPE1" Caption="DOCUMENT TYPE" VisibleIndex="0">
                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="FILE_BLOB" Caption="DOCUMENT TYPE" Visible="false" VisibleIndex="0">
                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="DOCUMENT_NAME" Caption="DOCUMENT NAME" VisibleIndex="1">
                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="DATE UPLOADED" VisibleIndex="2">
                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                            <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                                        </dx:GridViewDataDateColumn>
                                        <dx:GridViewCommandColumn Caption="FILE" VisibleIndex="3">
                                            <CustomButtons>
                                                <dx:GridViewCommandColumnCustomButton ID="downloadCTRDocs" Text=" ">
                                                    <Image IconID="actions_export_16x16devav"></Image>
                                                </dx:GridViewCommandColumnCustomButton>
                                            </CustomButtons>
                                        </dx:GridViewCommandColumn>
                                    </Columns>
                                </dx:ASPxGridView>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>

                    <dx:TabPage Text="Training Documents" Name="tab3" ClientVisible="false">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:ASPxGridView ID="ctrtrainingdocgrdview" ClientInstanceName="ctrtrainingdocgrdview" runat="server" AutoGenerateColumns="False" Width="100%" DataSourceID="TrainingDatasource" KeyFieldName="TRAINING_ID" SettingsDataSecurity-AllowDelete="true">
                                    <ClientSideEvents ToolbarItemClick="onComplianceClick" />
                                    <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                    <Settings ColumnMinWidth="90" />
                                    <SettingsPopup>
                                        <HeaderFilter Height="350" Width="250" />
                                    </SettingsPopup>
                                    <SettingsDetail ShowDetailRow="true" AllowOnlyOneMasterRowExpanded="true" />
                                    <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />

                                    <Styles>
                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                        <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                    </Styles>
                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <Toolbars>
                                        <dx:GridViewToolbar Visible="true">
                                            <Items>
                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                            </Items>
                                        </dx:GridViewToolbar>
                                    </Toolbars>
                                    <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="false" />
                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="TRAINING_ID" Caption="TRAINING_ID" Visible="false">
                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="TRAINING_NAME" Caption="TRAINING NAME" VisibleIndex="0">
                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                        </dx:GridViewDataTextColumn>
                                    </Columns>
                                    <Templates>
                                        <DetailRow>
                                            <dx:ASPxGridView ID="ctrtrainingdocgrdview2" ClientInstanceName="ctrtrainingdocgrdview2" runat="server" AutoGenerateColumns="False" Width="100%" DataSourceID="TrainingAttachmentDatasource" KeyFieldName="ID" OnBeforePerformDataSelect="ctrtrainingdocgrdview2_BeforePerformDataSelect" SettingsDataSecurity-AllowDelete="true">
                                                <ClientSideEvents ToolbarItemClick="onComplianceClick" CustomButtonClick="gridviewTrnDownload_CustomButtonClick" />

                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                <SettingsDetail AllowOnlyOneMasterRowExpanded="true" />


                                                <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />

                                                <Styles>
                                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                    <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                </Styles>
                                                <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="false" />
                                                <Columns>
                                                    <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" Visible="false">
                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="TRAINING_ID" Caption="TRAINING_ID" Visible="false">
                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="ATTACHMENT_NAME" Caption="ATTACHMENT NAME" VisibleIndex="1">
                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataDateColumn FieldName="DATE_ENCODED" Caption="DATE UPLOADED" VisibleIndex="2">
                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                                                    </dx:GridViewDataDateColumn>
                                                    <dx:GridViewCommandColumn Caption="FILE" VisibleIndex="3">
                                                        <CustomButtons>
                                                            <dx:GridViewCommandColumnCustomButton ID="downloadTRNDocs" Text=" ">
                                                                <Image IconID="actions_export_16x16devav"></Image>
                                                            </dx:GridViewCommandColumnCustomButton>
                                                        </CustomButtons>
                                                    </dx:GridViewCommandColumn>
                                                </Columns>
                                            </dx:ASPxGridView>
                                        </DetailRow>
                                    </Templates>
                                </dx:ASPxGridView>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                </TabPages>
            </dx:ASPxPageControl>

        </div>
    </div>

    <dx:ASPxCallback ID="UploadCallback" ClientInstanceName="UploadCallback" runat="server" OnCallback="UploadCallback_Callback">
    </dx:ASPxCallback>

    <%--UPLOAD--%>
    <dx:ASPxPopupControl ID="UploadDocsPopUp" runat="server" CloseAction="OuterMouseClick" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="Center" PopupVerticalAlign="Above" ClientInstanceName="UploadDocsPopUp"
        HeaderText="&#xf06e; UPLOAD DOCUMENTS" HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True" HeaderStyle-ForeColor="Black" HeaderStyle-Font-Names="Roboto Regular" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
        <ClientSideEvents Closing="function(s, e) {ASPxClientEdit.ClearEditorsInContainerById('contentDiv')}" />
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="500px" />
        <HeaderStyle Wrap="True" Font-Names="Roboto Regular" ForeColor="Black">
            <Paddings PaddingTop="5px" PaddingBottom="5px"></Paddings>
        </HeaderStyle>
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <div id="contentDiv">
                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout14" CssClass="formLayout" UseDefaultPaddings="false" Paddings-PaddingLeft="20px" Paddings-PaddingBottom="20px" Theme="Moderno">
                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                        <Items>
                            <dx:LayoutGroup ColCount="2" GroupBoxDecoration="None" UseDefaultPaddings="false" Paddings-PaddingTop="10">
                                <Paddings PaddingTop="10px"></Paddings>

                                <GroupBoxStyle>
                                    <Caption Font-Bold="true" Font-Size="16" />
                                </GroupBoxStyle>
                                <Items>
                                    <dx:LayoutItem ShowCaption="False" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" Width="100%">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxComboBox runat="server" ID="DocumentUploadcmb" ClientInstanceName="DocumentUploadcmb" Width="100%" Caption="Document Type:" DataSourceID="SqlDataSourceUploadDocumentctr" ValueField="ID" TextField="DOCUMENT_TYPE" AllowMouseWheel="false" Theme="Moderno">
                                                    <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                    <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                </dx:ASPxComboBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="" Width="100%">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxUploadControl runat="server" ID="uploadDocument" ClientInstanceName="uploadDocument" UploadMode="Advanced" AutoStartUpload="true" ShowTextBox="true" AddButton-Text="Browse documents" ShowProgressPanel="true" OnFileUploadComplete="uploadAll_FileUploadComplete" Width="100%" Theme="Moderno">
                                                    <ValidationSettings AllowedFileExtensions=".jpg, .pdf" NotAllowedFileExtensionErrorText="Invalid file format" MaxFileCount="1"></ValidationSettings>
                                                    <ClientSideEvents FileUploadComplete="onDocumentUpload" />
                                                </dx:ASPxUploadControl>
                                                <br />
                                                <dx:ASPxLabel runat="server" Width="100%" ID="lblDocument" ClientVisible="false" ClientInstanceName="lblDocument">
                                                </dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>
                            </dx:LayoutGroup>
                            <dx:LayoutItem Caption="" ColSpan="1" VerticalAlign="Middle">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer runat="server">
                                        <div class="centered" style="margin-top: 10px;">
                                            <dx:ASPxButton runat="server" AutoPostBack="False" Text="Submit" Theme="Moderno" Width="100%" CssClass="btn btn-black" ID="btn_submit" ClientInstanceName="btn_submit" HorizontalAlign="Center" ClientVisible="false">
                                                <ClientSideEvents Click="insertDocument"></ClientSideEvents>
                                            </dx:ASPxButton>
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                        <Paddings PaddingLeft="20px"></Paddings>
                    </dx:ASPxFormLayout>
                </div>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <%--ADD DOCUMENT--%>
    <dx:ASPxPopupControl ID="AddDocsPopUp" runat="server" CloseAction="OuterMouseClick" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="Center" PopupVerticalAlign="Above" ClientInstanceName="AddDocsPopUp"
        HeaderText="&#xf06e; ADD DOCUMENT TYPE" HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True" HeaderStyle-ForeColor="Black" HeaderStyle-Font-Names="Roboto Regular" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="500px" />
        <HeaderStyle Wrap="True" Font-Names="Roboto Regular" ForeColor="Black">
            <Paddings PaddingTop="5px" PaddingBottom="5px"></Paddings>
        </HeaderStyle>
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxGridView ID="gridAddDoc" ClientInstanceName="gridAddDoc" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSourceAddDocType" KeyFieldName="ID" OnRowUpdating="gridAddDoc_RowUpdating">
                    <SettingsBehavior ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AutoExpandAllGroups="true" AllowAutoFilter="true" />
                    <Columns>
                        <dx:GridViewCommandColumn ShowDeleteButton="True" VisibleIndex="0" ShowNewButtonInHeader="True" ShowEditButton="True"></dx:GridViewCommandColumn>
                        <dx:GridViewDataTextColumn FieldName="ID"
                            VisibleIndex="1" Visible="false">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="DOCUMENT_TYPE"
                            VisibleIndex="2">
                        </dx:GridViewDataTextColumn>
                    </Columns>
                </dx:ASPxGridView>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>



    <asp:SqlDataSource runat="server" ID="TrainingDatasource" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM TRAINING_PARTICIPANTS trp FULL OUTER JOIN TRAININGS tra ON tra.TRAINING_ID = trp.TRAINING_ID WHERE ("USER_ID" = :USER_ID)'>
        <SelectParameters>
            <asp:ControlParameter ControlID="cboUserCTR" PropertyName="Value" Name="USER_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="TrainingAttachmentDatasource" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM TRAINING_ATTACHMENTS WHERE ("TRAINING_ID" = :TRAINING_ID) AND (IS_DELETED = 0) AND (DOC_ACCESS_GROUP IN (1,2))'>
        <SelectParameters>
            <asp:Parameter Name="TRAINING_ID" Type="String"></asp:Parameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="SqlDataSourceUploadDocumentctr" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "CTR_UPLOADDOCUMENT_TYPE"'></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="SqlDataSourceAddDocType" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' DeleteCommand='DELETE FROM "CTR_UPLOADDOCUMENT_TYPE" WHERE ("ID" = :original_ID)' InsertCommand='INSERT INTO "CTR_UPLOADDOCUMENT_TYPE" ("DOCUMENT_TYPE") VALUES (:DOCUMENT_TYPE)' OldValuesParameterFormatString="original_{0}" ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "CTR_UPLOADDOCUMENT_TYPE"'>
        <DeleteParameters>
            <asp:Parameter Name="original_ID" Type="String"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="DOCUMENT_TYPE" Type="String"></asp:Parameter>
        </InsertParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="SqlDataSourceUserctr" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "USER_ID", "FULLNAME" FROM "EMP_INFO" ORDER BY FULLNAME'></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="employee_info_ctr" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "FULLNAME", "LASTNAME", "FIRSTNAME", "MIDDLENAME", "BIRTHDATE", "SEX", "EMAIL", "MOBILE_NO", "PERMA_ADDRESS" FROM "PDS_PERSONAL" WHERE ("USER_ID" = :USER_ID)'>
        <SelectParameters>
            <asp:ControlParameter ControlID="cboUserCTR" PropertyName="Value" Name="USER_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="employee_documents_ctr" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM CTR_EMP_DOCS ced FULL OUTER JOIN CTR_UPLOADDOCUMENT_TYPE cut ON cut.ID = ced.DOCUMENT_TYPE WHERE ("USER_ID" = :USER_ID)' DeleteCommand='DELETE FROM "CTR_EMP_DOCS" WHERE ("ID" = :ID)'>
        <SelectParameters>
            <asp:ControlParameter ControlID="cboUserCTR" PropertyName="Value" Name="USER_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
        <DeleteParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </DeleteParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="employee_det_ctr" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM EMP_INFO ei FULL OUTER JOIN DIVISION_CLUSTER dc ON dc.ID = ei.PRESENT_DIV_CLUSTER FULL OUTER JOIN  LK_NATURE_APPOINT lnp ON lnp.ID = ei.NATURE_APPOINT FULL OUTER JOIN  LK_PLANTILLA lp ON lp.ID = ei.PLANTILLA WHERE ("USER_ID" = :USER_ID)'>
        <SelectParameters>
            <asp:ControlParameter ControlID="cboUserCTR" PropertyName="Value" Name="USER_ID" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
