<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="Disbursment_Documents.aspx.cs" Inherits="BIIS_PORTAL.bi_payroll.Disbursment_Documents" Async="true" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
     <script type="text/javascript">
        var ID = null;
        var isPopulated = false;
        function onComplianceClick(s, e) {
            switch (e.item.name) {

                case "PROCESSING":
                    var indexTab = (ApprovalGridPage.GetActiveTab()).index;
                    ApprovalGridPage.SetActiveTab(ApprovalGridPage.GetTab(indexTab - 1));
                    grdvwProcessingAdmin.Refresh();
                    break;
                case "RELEASED":
                    var indexTab = (ApprovalGridPage.GetActiveTab()).index;
                    ApprovalGridPage.SetActiveTab(ApprovalGridPage.GetTab(indexTab + 1));
                    grdvwReleased.Refresh();
                    break;
                default:
                    break;
            }
        }

        function gridviewReleased_CustomButtonClick(s, e) {
            var i = e.visibleIndex;
            var btnId = e.buttonID;
            if (btnId == 'downloadPayrollDocs') {
                s.GetRowValues(i, 'ID', OnGetRowValues);
            }
        }

        function gridviewProcessing_CustomButtonClick(s, e) {
            var i = e.visibleIndex;
            var btnId = e.buttonID;
            if (btnId == 'cancelPayrollDoc') {
                s.GetRowValues(i, 'ID', OnGetRowValuesCancel);
            }
        }

        function onUploadClick(s, e) {
            if (e.buttonID = "uploadPayrollDocs") {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID;USER_ID;STATUS;DOCUMENT_TYPE;DOCUMENT_PERIOD;FULLNAME', OnDetailsValues);
                UploadDocsPopUp.Show();
            }
        }

        function OnFileUploadComplete(s, e) {
            if (e.callbackData) {
                alert("File is uploaded");
                isPopulated = true;
            }
        }

        function onSubmitUploadClickPayroll(s, e) {
            if (isPopulated)
                cbpanelProcessingAdmin.PerformCallback(ID);
            else
                alert("please select a File to upload");
        }

        function OnDetailsValues(values) {
            ID = values[0];
          
            var uploads = [];
            uploads.push(values[0]);
            uploads.push(values[1]);
            uploads.push(values[2]);
            uploads.push(values[3]);
            uploads.push(values[4]);
            uploads.push(values[5]);
            $("uploadHidden").val(uploads);
        }

        function onEnd() {
            alert("You have successfully Uploaded the file!");
            UploadDocsPopUp.Hide();
            LoadingPanel.Hide();
            grdvwProcessingAdmin.Refresh();
        }
     </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
     <div class="container">
        <div class="row">
            <div class="col s12">
                <dx:ASPxPageControl ID="ASPxPageControl1" ClientInstanceName="PayrollAdminPage" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true">
                    <TabPages>
                        <dx:TabPage Text="Payroll Document Upload">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxCallbackPanel runat="server" ID="cbpanelProcessingAdmin" ClientInstanceName="cbpanelProcessingAdmin" OnCallback="cbpanelProcessingAdmin_Callback">
                                        <SettingsLoadingPanel Enabled="false"/>
                                        <ClientSideEvents EndCallback="onEnd" BeginCallback="function(s,e) {LoadingPanel.Show();}"/>
                                        <PanelCollection>
                                            <dx:PanelContent>
                                         <asp:HiddenField ID="uploadHidden" runat="server" ClientIDMode="Static"/>
                                                <dx:ASPxPageControl ID="ProcessingPayrollAdmin" ClientInstanceName="ApprovalGridPage" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                                                    <TabPages>
                                                        <dx:TabPage Text="PROCESSING">
                                                            <ContentCollection>
                                                                <dx:ContentControl>
                                                                    <div class="row">
                                                                        <div class="col s12">
                                                                            <dx:ASPxGridView ID="grdvwProcessingAdmin" ClientInstanceName="grdvwProcessingAdmin" runat="server" AutoGenerateColumns="False" Width="100%" OnDataBinding="grdvwProcessingAdmin_DataBinding">
                                                                                <ClientSideEvents ToolbarItemClick="onComplianceClick" CustomButtonClick="onUploadClick" />
                                                                                <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                <Settings ColumnMinWidth="90" />
                                                                                <SettingsPopup>
                                                                                    <HeaderFilter Height="350" Width="250" />
                                                                                </SettingsPopup>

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
                                                                                            <dx:GridViewToolbarItem>
                                                                                                <Template>
                                                                                                    <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                    </dx:ASPxButtonEdit>
                                                                                                </Template>
                                                                                            </dx:GridViewToolbarItem>
                                                                                            <dx:GridViewToolbarItem BeginGroup="true" Name="REQUEST_DOCUMENT" Text="PENDING REQUEST(S)" DisplayMode="ImageWithText">
                                                                                                <Image IconID="richedit_documentproperties_svg_16x16"></Image>
                                                                                            </dx:GridViewToolbarItem>
                                                                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />

                                                                                            <dx:GridViewToolbarItem BeginGroup="true" Name="RELEASED" Text="RELEASED" DisplayMode="ImageWithText">
                                                                                                <Image IconID="richedit_documentproperties_svg_16x16"></Image>
                                                                                            </dx:GridViewToolbarItem>
                                                                                        </Items>
                                                                                    </dx:GridViewToolbar>
                                                                                </Toolbars>
                                                                                <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="false" />
                                                                                <Columns>
                                                                                    <dx:GridViewDataTextColumn FieldName="ID" Visible="true" Caption="REQUEST ID" VisibleIndex="0">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="REQUESTED DATE" VisibleIndex="1">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                        <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                                                                                    </dx:GridViewDataDateColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="DOCUMENT_TYPE" Caption="REQUESTED DOCUMENT" VisibleIndex="3">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                          <dx:GridViewDataTextColumn FieldName="DOCUMENT_ID" Visible="false" Caption="DOCUMENT ID" VisibleIndex="3">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="DOCUMENT_PERIOD" Caption="DOCUMENT PERIOD" VisibleIndex="4">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="CREATED_BY" VisibleIndex="5">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataComboBoxColumn FieldName="STATUS" Caption="STATUS" VisibleIndex="2">
                                                                                        <PropertiesComboBox>
                                                                                            <Items>
                                                                                                <dx:ListEditItem Value="0" Text="PROCESSING" />
                                                                                            </Items>
                                                                                        </PropertiesComboBox>
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataComboBoxColumn>

                                                                                    <dx:GridViewCommandColumn Caption="UPLOAD" VisibleIndex="6">
                                                                                        <CustomButtons>
                                                                                            <dx:GridViewCommandColumnCustomButton ID="uploadPayrollDocs" Text=" ">
                                                                                                <Image IconID="actions_export_16x16devav"></Image>
                                                                                            </dx:GridViewCommandColumnCustomButton>
                                                                                        </CustomButtons>
                                                                                    </dx:GridViewCommandColumn>

                                                                                </Columns>
                                                                                <Settings ShowGroupPanel="true" />
                                                                            </dx:ASPxGridView>
                                                                        </div>
                                                                    </div>
                                                                </dx:ContentControl>
                                                            </ContentCollection>
                                                        </dx:TabPage>
                                                         <dx:TabPage Text="RELEASED">
                                                            <ContentCollection>
                                                                <dx:ContentControl>
                                                                    <div class="row">
                                                                        <div class="col s12">
                                                                            <dx:ASPxGridView ID="grdvwReleased" ClientInstanceName="grdvwReleased" runat="server" AutoGenerateColumns="False" Width="100%">
                                                                                <ClientSideEvents ToolbarItemClick="onComplianceClick" CustomButtonClick="gridviewReleased_CustomButtonClick" />
                                                                                <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                <Settings ColumnMinWidth="90" />
                                                                                <SettingsPopup>
                                                                                    <HeaderFilter Height="350" Width="250" />
                                                                                </SettingsPopup>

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
                                                                                            <dx:GridViewToolbarItem>
                                                                                                <Template>
                                                                                                    <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                    </dx:ASPxButtonEdit>
                                                                                                </Template>
                                                                                            </dx:GridViewToolbarItem>
                                                                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                            <dx:GridViewToolbarItem BeginGroup="true" Name="PROCESSING" Text="FOR PROCESSING" DisplayMode="ImageWithText">
                                                                                                <Image IconID="richedit_documentproperties_svg_16x16"></Image>
                                                                                            </dx:GridViewToolbarItem>
                                                                                        </Items>
                                                                                    </dx:GridViewToolbar>
                                                                                </Toolbars>
                                                                                <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="false" />
                                                                                <Columns>
                                                                                    <dx:GridViewDataTextColumn FieldName="ID" Caption="REQUEST ID" Visible="true" VisibleIndex="0">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="REQUESTED DATE" VisibleIndex="1">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                        <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                                                                                    </dx:GridViewDataDateColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="DOCUMENT_TYPE" Caption="REQUESTED DOCUMENT" VisibleIndex="2">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataComboBoxColumn FieldName="STATUS" Caption="STATUS" VisibleIndex="2">
                                                                                        <PropertiesComboBox>
                                                                                            <Items>
                                                                                                <dx:ListEditItem Value="1" Text="RELEASED" />
                                                                                            </Items>
                                                                                        </PropertiesComboBox>
                                                                                    </dx:GridViewDataComboBoxColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="DOCUMENT_PERIOD" Caption="DOCUMENT PERIOD" VisibleIndex="3">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="RELEASED BY" VisibleIndex="4">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataDateColumn FieldName="UP_DATE" Caption="DATE RELEASED" VisibleIndex="5">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                        <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                                                                                    </dx:GridViewDataDateColumn>
                                                                                    <dx:GridViewCommandColumn Caption="FILE" VisibleIndex="6">
                                                                                        <CustomButtons>
                                                                                            <dx:GridViewCommandColumnCustomButton ID="downloadPayrollDocs" Text=" ">
                                                                                                <Image IconID="actions_export_16x16devav"></Image>
                                                                                            </dx:GridViewCommandColumnCustomButton>
                                                                                        </CustomButtons>
                                                                                    </dx:GridViewCommandColumn>
                                                                                </Columns>
                                                                            </dx:ASPxGridView>
                                                                        </div>
                                                                    </div>
                                                                </dx:ContentControl>
                                                            </ContentCollection>
                                                        </dx:TabPage>
                                                    </TabPages>
                                                </dx:ASPxPageControl>
                                                </dx:PanelContent>
                                            </PanelCollection>
                                    </dx:ASPxCallbackPanel>

                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                    </TabPages>
                </dx:ASPxPageControl>
            </div>
        </div>
    </div>

    <dx:ASPxPopupControl ID="UploadDocsPopUp" runat="server" CloseAction="OuterMouseClick" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="Center" PopupVerticalAlign="Above" ClientInstanceName="UploadDocsPopUp"
        HeaderText="&#xf06e; UPLOAD DOCUMENT" HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True" HeaderStyle-ForeColor="Black" HeaderStyle-Font-Names="Roboto Regular" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="900px" />
        <HeaderStyle Wrap="True" Font-Names="Roboto Regular" ForeColor="Black">
            <Paddings PaddingTop="5px" PaddingBottom="5px"></Paddings>
        </HeaderStyle>
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout14" CssClass="formLayout" UseDefaultPaddings="false" Paddings-PaddingLeft="20px" Paddings-PaddingBottom="20px">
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
                                            <h6 style="color: black; text-align: left; font-size: 17px">Please select the document you want to upload. *</h6>
                                            <dx:ASPxUploadControl ID="ASPxUploadControl3" runat="server" AutoStartUpload="true" UploadMode="Auto" AdvancedModeSettings-EnableMultiSelect="false" OnFileUploadComplete="documentUpload_FileUploadComplete">
                                                <ClientSideEvents FileUploadComplete="OnFileUploadComplete" />
                                                <ValidationSettings
                                                    AllowedFileExtensions=".pdf" NotAllowedFileExtensionErrorText="Please upload only PDF file.">
                                                </ValidationSettings>
                                                <AdvancedModeSettings EnableMultiSelect="false" EnableFileList="True" EnableDragAndDrop="True" />
                                            </dx:ASPxUploadControl>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                    <Paddings PaddingLeft="20px"></Paddings>
                </dx:ASPxFormLayout>

                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout1" CssClass="formLayout" UseDefaultPaddings="false" Paddings-PaddingLeft="20px" Paddings-PaddingBottom="20px" ClientInstanceName="ASPxFormLayout1">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup ColCount="2" GroupBoxDecoration="None" UseDefaultPaddings="false" Paddings-PaddingTop="10">
                            <Paddings PaddingTop="10px"></Paddings>

                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <table>
                                                <tr>
                                                    <td style="padding-right: 0px; padding-top: 0px">
                                                        <dx:ASPxButton ID="ASPxButton4" ClientInstanceName="txtsubmit" runat="server" Text="Upload" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                            <ClientSideEvents Click="onSubmitUploadClickPayroll" />
                                                        </dx:ASPxButton>
                                                    </td>
                                                </tr>
                                            </table>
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
    <dx:ASPxLoadingPanel ID="LoadingPanel" runat="server" ClientInstanceName="LoadingPanel" Modal="true" Width="10%" LoadingDivStyle-Opacity="50" ImagePosition="Top" Image-Url="/assets/images/rolling.svg" />


</asp:Content>
