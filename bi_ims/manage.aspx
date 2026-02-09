<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage.aspx.cs" Inherits="BIIS_PORTAL.bi_ims.manage" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style type="text/css">
        .dxmLite_MaterialCompact .dxctToolbar_MaterialCompact.dxm-main.dxmtb {
            background-color: #fcfcfc !important;
        }

        .btn-margin-5 {
            margin: 5px;
        }

        .remove-button {
            display: none;
        }

        .dxpcLite_MaterialCompact .dxpc-content, .dxdpLite_MaterialCompact .dxpc-content {
            padding: 0 !important;
        }

        .captionCell {
            min-width: 120px !important;
            font-weight: bold;
        }
    </style>
    <script type="text/javascript">
        var isFileEditUploaded = false;
        function gvManageIssuanceToolbarItemClick(s, e) {
            switch (e.item.name) {
                case 'btnAdd':
                    pcAddRecord.Show();
                    break;
            }
        }

        function cpAddRecordEndCallback(s, e) {
            if (cpAddRecord.cpAddRecordDisplayLabelMessage) {
                setTimeout(function () {
                    lblMessage.SetVisible(false);
                }, 3000);
            }
            ASPxClientEdit.ClearGroup('vgAddRecord');
        }

        function ucAddFileFileUploadComplete(s, e) {
            tbAddFile.AddToken(e.callbackData);
        }

        function PreviewOnGetRowValues(val) {
            pcPreview.SetContentUrl(`preview.aspx?IssuanceId=${val}`);
            pcPreview.Show();
        }

        function DownloadOnGetRowValues(val) {
            window.open(`download.aspx?IssuanceId=${val}&DownloadTime=${new Date()}`, '_parent');
        }

        function ViewOnGetRowValues(val) {
            pcInfo.SetContentUrl(`gridviewinfo.aspx?IssuanceId=${val}`);
            pcInfo.Show();
        }
        function gvManageIssuanceCustomButtonClick(s, e) {
            switch (e.buttonID) {
                case 'btnPreview':
                    s.GetRowValues(e.visibleIndex, 'Id', PreviewOnGetRowValues);
                    break;
                case 'btnDownload':
                    s.GetRowValues(e.visibleIndex, 'Id', DownloadOnGetRowValues);
                    break;
                case 'btnView':
                    s.GetRowValues(e.visibleIndex, 'Id', ViewOnGetRowValues);
                    break;
            }
        }

        function txtReferenceNoValidation(s, e) {
            $.ajax({
                type: 'POST',
                url: 'manage.aspx/IsReferenceNoExist',
                async: true,
                dataType: 'json',
                contentType: 'application/json; charset=utf-8',
                data: "{ referenceNo: '" + s.GetText() + "'}",
                success: function (response) {
                    if (response.d === true) {
                        txtReferenceNoIsValid = false;
                        s.SetIsValid(false);
                        s.SetErrorText('Reference No. must be unique.');
                    } else {
                        txtReferenceNoIsValid = true;
                    }
                }
            });
        }

        function txtTitleValidation(s, e) {
            $.ajax({
                type: 'POST',
                url: 'manage.aspx/IsTitleExist',
                async: true,
                dataType: 'json',
                contentType: 'application/json; charset=utf-8',
                data: "{ title: '" + s.GetText() + "'}",
                success: function (response) {
                    if (response.d === true) {
                        txtTitleIsValid = false;
                        s.SetIsValid(false);
                        s.SetErrorText('Title must be unique.');
                    } else {
                        txtTitleIsValid = true;
                    }
                }
            });
        }

        function btnSubmitClick(s, e) {
            if (ASPxClientEdit.ValidateGroup('vgAddRecord') && txtReferenceNoIsValid && txtTitleIsValid) {
                cpAddRecord.PerformCallback('Submit');
            }
        }

        function ucEditAttachmentFileFileUploadComplete(s, e) {
            if (!isFileEditUploaded) {
                tbEditFile.ClearTokenCollection();
                isFileEditUploaded = true;
            }
            tbEditFile.AddToken(e.callbackData);
        }

        function gvManageIssuanceEndCallback(s, e) {
            isFileEditUploaded = false;
            if (s.cpGridViewManageIssuanceResultMessage) {
                alert(s.cpGridViewManageIssuanceResultMessage);
                s.cpGridViewManageIssuanceResultMessage = null;
                gvManageIssuance.Refresh();
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <dx:ASPxGridView runat="server" ID="gvManageIssuance" ClientInstanceName="gvManageIssuance" KeyFieldName="Id" Width="100%" OnCancelRowEditing="gvManageIssuance_CancelRowEditing" OnRowUpdating="gvManageIssuance_RowUpdating" OnRowValidating="gvManageIssuance_RowValidating" OnHtmlDataCellPrepared="gvManageIssuance_HtmlDataCellPrepared">
                <ClientSideEvents ToolbarItemClick="gvManageIssuanceToolbarItemClick" CustomButtonClick="gvManageIssuanceCustomButtonClick" EndCallback="gvManageIssuanceEndCallback" RowDblClick="function(s, e) { s.ExpandDetailRow(e.visibleIndex); }" />
                <Settings ShowFilterBar="Visible" />
                <SettingsDetail ShowDetailRow="true" />
                <SettingsFilterControl ViewMode="VisualAndText" MaxHierarchyDepth="1" />
                <SettingsBehavior AllowFocusedRow="true" EnableCustomizationWindow="true" />
                <SettingsPopup>
                    <HeaderFilter MinHeight="140px" />
                    <FilterControl Width="450" ScrollBars="Auto" HorizontalAlign="WindowCenter" VerticalAlign="WindowCenter">
                        <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchAtWindowInnerWidth="768" />
                    </FilterControl>
                </SettingsPopup>
                <SettingsSearchPanel CustomEditorID="txtSearch" />
                <SettingsResizing ColumnResizeMode="Control" />
                <SettingsAdaptivity AdaptivityMode="HideDataCells" />
                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true" />
                </SettingsPager>
                <SettingsText EmptyDataRow="--- No records found! ---" />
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
                            <dx:GridViewToolbarItem Command="Edit" BeginGroup="True" DisplayMode="ImageWithText" />
                            <dx:GridViewToolbarItem Name="btnAdd" Text="Add" BeginGroup="True">
                                <Image IconID="actions_insert_16x16office2013" />
                            </dx:GridViewToolbarItem>
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <Columns>
                    <dx:GridViewDataTextColumn FieldName="Id" Visible="false" />
                    <dx:GridViewDataTextColumn FieldName="ReferenceNo" Caption="Reference No." VisibleIndex="0">
                        <PropertiesTextEdit MaxLength="255" NullDisplayText="Reference No." NullTextDisplayMode="UnfocusedAndFocused">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgEditColumns" ValidateOnLeave="true">
                                <RequiredField IsRequired="true" ErrorText="*" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="Title" Caption="Title" VisibleIndex="1">
                        <PropertiesTextEdit MaxLength="255" NullDisplayText="Title" NullTextDisplayMode="UnfocusedAndFocused">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgEditColumns" ValidateOnLeave="true">
                                <RequiredField IsRequired="true" ErrorText="*" />
                            </ValidationSettings>
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="DocumentType" Caption="Document Type" VisibleIndex="2">
                        <CellStyle HorizontalAlign="Center" />
                        <PropertiesComboBox Width="100%" DropDownStyle="DropDownList" AllowEllipsisInText="True" NullDisplayText="Document Type" NullTextDisplayMode="UnfocusedAndFocused">
                            <Items>
                                <dx:ListEditItem Value="DOJ DEPARTMENT ORDER" />
                                <dx:ListEditItem Value="MEMORANDUM ORDER" />
                                <dx:ListEditItem Value="ADMIN ORDER" />
                                <dx:ListEditItem Value="OPERATION ORDER" />
                                <dx:ListEditItem Value="MEMO DISULAR" />
                                <dx:ListEditItem Value="ADVISORY" />
                                <dx:ListEditItem Value="OPERATION CIRCULAR" />
                            </Items>
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgEditColumns" ValidateOnLeave="true">
                                <RequiredField IsRequired="true" ErrorText="*" />
                            </ValidationSettings>
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataDateColumn FieldName="DateEffectivity" Caption="Date of Effectivity" VisibleIndex="3" SortOrder="Descending">
                        <PropertiesDateEdit DisplayFormatString="dddd, MMMM dd, yyyy" DisplayFormatInEditMode="True" Width="100%" NullDisplayText="Date of Effectivity" NullTextDisplayMode="UnfocusedAndFocused" HelpText="Format (MM/DD/YYYY)">
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgEditColumns" ValidateOnLeave="true">
                                <RequiredField IsRequired="true" ErrorText="*" />
                            </ValidationSettings>
                        </PropertiesDateEdit>
                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="CreatedBy" Caption="Issued By" VisibleIndex="4" ReadOnly="true">
                        <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="Status" Caption="Status" VisibleIndex="5">
                        <CellStyle HorizontalAlign="Center" />
                        <PropertiesComboBox MaxLength="255" NullDisplayText="Status" NullTextDisplayMode="UnfocusedAndFocused">
                            <Items>
                                <dx:ListEditItem Value="ACTIVE" />
                                <dx:ListEditItem Value="INACTIVE" />
                            </Items>
                            <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgEditColumns" ValidateOnLeave="true">
                                <RequiredField IsRequired="true" ErrorText="*" />
                            </ValidationSettings>
                        </PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataTextColumn Name="AttachmentFile" Visible="false">
                        <EditItemTemplate>
                            <dx:ASPxUploadControl runat="server" ShowProgressPanel="true" AutoStartUpload="true" ID="ucEditAttachmentFile" ClientInstanceName="ucEditAttachmentFile" UploadMode="Auto" OnFileUploadComplete="ucEditAttachmentFile_FileUploadComplete">
                                <ClientSideEvents FileUploadComplete="ucEditAttachmentFileFileUploadComplete" />
                                <BrowseButton Text="&#xf0c6; Add Attachment" />
                                <AdvancedModeSettings EnableMultiSelect="true" EnableDragAndDrop="true" DropZoneText="Attach supported documents." EnableFileList="true" />
                                <ValidationSettings AllowedFileExtensions=".pdf" ShowErrors="true" NotAllowedFileExtensionErrorText="Please upload .pdf format only." MaxFileSize="100000000" />
                            </dx:ASPxUploadControl>
                        </EditItemTemplate>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTokenBoxColumn FieldName="AttachmentFileName" Caption="File Name" Visible="false">
                        <PropertiesTokenBox ClientInstanceName="tbEditFile" AllowCustomTokens="false" HelpText="Format (.pdf)" NullDisplayText="Format (.pdf)" NullTextDisplayMode="UnfocusedAndFocused">
                            <TokenStyle CssClass="btn-margin-5" />
                            <TokenRemoveButtonStyle CssClass="remove-button" />
                            <ValidationSettings ErrorDisplayMode="Text" Display="Dynamic" ErrorTextPosition="Bottom" SetFocusOnError="true" ValidationGroup="vgEditColumns" ValidateOnLeave="true">
                                <RequiredField IsRequired="true" ErrorText="*" />
                            </ValidationSettings>
                        </PropertiesTokenBox>
                    </dx:GridViewDataTokenBoxColumn>
                    <dx:GridViewDataTextColumn FieldName="AttachmentFileType" Visible="false" />
                    <dx:GridViewDataTextColumn FieldName="LockFieldVersion" Visible="false" />
                    <dx:GridViewCommandColumn Caption="Seen By" VisibleIndex="6">
                        <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                        <CustomButtons>
                            <dx:GridViewCommandColumnCustomButton ID="btnView" Text="View">
                            </dx:GridViewCommandColumnCustomButton>
                        </CustomButtons>
                    </dx:GridViewCommandColumn>
                    <dx:GridViewBandColumn Caption="Action" VisibleIndex="7">
                        <Columns>
                            <dx:GridViewCommandColumn Caption="Preview" VisibleIndex="0">
                                <HeaderStyle HorizontalAlign="Center" />
                                <CustomButtons>
                                    <dx:GridViewCommandColumnCustomButton ID="btnPreview" Text=" ">
                                        <Image IconID="print_preview_16x16office2013" />
                                    </dx:GridViewCommandColumnCustomButton>
                                </CustomButtons>
                            </dx:GridViewCommandColumn>
                            <dx:GridViewCommandColumn Caption="Download" VisibleIndex="1">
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
                <EditFormLayoutProperties ColumnCount="12" AlignItemCaptions="true">
                    <SettingsItemCaptions Location="Top" />
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
                    <SettingsItems Width="100%" />
                    <Items>
                        <dx:GridViewColumnLayoutItem ColumnName="Id" ClientVisible="false" />
                        <dx:GridViewColumnLayoutItem ColumnName="ReferenceNo" ColumnSpan="6" Width="100%" />
                        <dx:GridViewColumnLayoutItem ColumnName="DocumentType" ColumnSpan="6" Width="100%" />
                        <dx:GridViewColumnLayoutItem ColumnName="Title" ColumnSpan="6" Width="100%" />
                        <dx:GridViewColumnLayoutItem ColumnName="DateEffectivity" ColumnSpan="6" Width="100%" />
                        <dx:GridViewColumnLayoutItem ColumnName="AttachmentFile" ColumnSpan="6" Width="100%" />
                        <dx:GridViewColumnLayoutItem ColumnName="Status" ColumnSpan="6" Width="100%" />
                        <dx:GridViewColumnLayoutItem ColumnName="AttachmentFileName" ColumnSpan="6" Width="100%" ShowCaption="False" RequiredMarkDisplayMode="Hidden" />
                        <dx:GridViewColumnLayoutItem ColumnName="AttachmentFileType" ClientVisible="false" />
                        <dx:GridViewColumnLayoutItem ColumnName="LockFieldVersion" ClientVisible="false" />
                        <dx:EditModeCommandLayoutItem Width="100%" HorizontalAlign="Right" ColumnSpan="12" />
                    </Items>
                </EditFormLayoutProperties>
                <SettingsCommandButton>
                    <CancelButton Text="Cancel" Styles-Style-CssClass="fa fa-times orange-text pull-right" />
                    <UpdateButton Text="Save Changes" Styles-Style-CssClass="fa fa-save pull-right" />
                </SettingsCommandButton>
                <Templates>
                    <DetailRow>
                        <dx:ASPxFormLayout runat="server" ID="flGvManageIssuanceDetail" ClientInstanceName="flGvManageIssuanceDetail" Width="100%" ColumnCount="12" AlignItemCaptions="true" AlignItemCaptionsInAllGroups="true">
                            <Items>
                                <dx:LayoutItem Caption="Reference Number" ColumnSpan="6" FieldName="ReferenceNo">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel runat="server" ID="lblReferenceNo" ClientInstanceName="lblReferenceNo" Text='<%# Eval("ReferenceNo") %>' Width="100%"></dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="DocumentType" ColumnSpan="6" FieldName="DocumentType">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel runat="server" ID="lblDocumentType" ClientInstanceName="lblDocumentType" Text='<%# Eval("DocumentType") %>' Width="100%"></dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Title" ColumnSpan="6" FieldName="Title">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel runat="server" ID="lblTitle" ClientInstanceName="lblTitle" Text='<%# Eval("Title") %>' Width="100%"></dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Date Effectivity" ColumnSpan="6" FieldName="DateEffectivity">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel runat="server" ID="lblDateEffectivity" ClientInstanceName="lblDateEffectivity" Text='<%# Convert.ToDateTime(Eval("DateEffectivity"), System.Globalization.CultureInfo.InvariantCulture).ToString("dddd, dd MMMM yyyy") %>' Width="100%">
                                            </dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Issued By" ColumnSpan="6" FieldName="CreatedBy">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel runat="server" ID="lblIssuedBy" ClientInstanceName="lblIssuedBy" Text='<%# Eval("CreatedBy") %>' Width="100%">
                                            </dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Status" ColumnSpan="6" FieldName="Status">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel runat="server" ID="lblStatus" ClientInstanceName="lblStatus" Text='<%# Eval("Status") %>' Width="100%">
                                            </dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                            <Styles>
                                <LayoutItem CaptionCell-CssClass="captionCell" />
                            </Styles>
                        </dx:ASPxFormLayout>
                    </DetailRow>
                </Templates>
            </dx:ASPxGridView>
            <dx:ASPxPopupControl runat="server" ID="pcAddRecord" ClientInstanceName="pcAddRecord" Width="700" Height="700" PopupAnimationType="Fade" CloseAnimationType="Fade" CloseAction="CloseButton" Modal="true" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" CloseOnEscape="true" AutoUpdatePosition="true" HeaderText="Add Record" FooterText="Bureau of Immigration &copy; 2019" ShowFooter="true" ScrollBars="Auto">
                <HeaderStyle VerticalAlign="Middle" HorizontalAlign="Center" />
                <ContentStyle Paddings-Padding="0" />
                <ClientSideEvents Closing="function(s, e) { ASPxClientEdit.ClearGroup('vgAddRecord'); gvManageIssuance.Refresh(); cpAddRecord.PerformCallback('Clear'); }" />
                <ContentCollection>
                    <dx:PopupControlContentControl>
                        <dx:ASPxCallbackPanel runat="server" ID="cpAddRecord" ClientInstanceName="cpAddRecord" OnCallback="cpAddRecord_Callback">
                            <ClientSideEvents EndCallback="cpAddRecordEndCallback" />
                            <PanelCollection>
                                <dx:PanelContent>
                                    <dx:ASPxFormLayout runat="server" ID="flAddRecord" ClientInstanceName="flAddRecord" Width="100%" UseDefaultPaddings="true">
                                        <SettingsItemCaptions Location="Top" />
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                                        <Items>
                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxLabel runat="server" ID="lblMessage" ClientInstanceName="lblMessage" Font-Bold="true" Font-Size="Medium" Visible="false" />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Reference Number">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxTextBox runat="server" ID="txtReferenceNo" NullText="Please enter reference no." NullTextDisplayMode="UnfocusedAndFocused" Width="100%" ClientInstanceName="txtReferenceNo" MaxLength="255" HelpText="Value must be unique.">
                                                            <ValidationSettings ValidationGroup="vgAddRecord" Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                                                <RequiredField IsRequired="true" ErrorText="*" />
                                                                <ErrorFrameStyle Wrap="True" />
                                                            </ValidationSettings>
                                                            <ClientSideEvents Validation="txtReferenceNoValidation" />
                                                        </dx:ASPxTextBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Title">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxTextBox runat="server" ID="txtTitle" ClientInstanceName="txtTitle" NullText="Please enter title here..." NullTextDisplayMode="UnfocusedAndFocused" Width="100%" MaxLength="255" HelpText="Value must be unique.">
                                                            <ValidationSettings ValidationGroup="vgAddRecord" Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                                                <RequiredField IsRequired="true" ErrorText="*" />
                                                                <ErrorFrameStyle Wrap="True" />
                                                            </ValidationSettings>
                                                            <ClientSideEvents Validation="txtTitleValidation" />
                                                        </dx:ASPxTextBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Document Type">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxComboBox runat="server" ID="cmbDocumentType" ValueType="System.String" ClientInstanceName="cmbDocumentType" NullText="Document Type" NullTextDisplayMode="UnfocusedAndFocused">
                                                            <Items>
                                                                <dx:ListEditItem Value="DOJ DEPARTMENT ORDER" />
                                                                <dx:ListEditItem Value="MEMORANDUM ORDER" />
                                                                <dx:ListEditItem Value="ADMIN ORDER" />
                                                                <dx:ListEditItem Value="OPERATION ORDER" />
                                                                <dx:ListEditItem Value="MEMO DISULAR" />
                                                                <dx:ListEditItem Value="ADVISORY" />
                                                                <dx:ListEditItem Value="OPERATION CIRCULAR" />
                                                            </Items>
                                                            <ValidationSettings Display="Dynamic" ValidationGroup="vgAddRecord" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                                                <RequiredField IsRequired="true" ErrorText="*" />
                                                                <ErrorFrameStyle Wrap="True" />
                                                            </ValidationSettings>
                                                        </dx:ASPxComboBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Date of Effectivity">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxDateEdit runat="server" TabIndex="4" DisplayFormatString="MMMM dd, yyyy" ID="dtpDateEffectivity" ClientInstanceName="dtpDateEffectivity" NullText="Date of Effectivity" NullTextDisplayMode="UnfocusedAndFocused" HelpText="Format (MM/DD/YYYY)">
                                                            <ValidationSettings Display="Dynamic" ValidationGroup="vgAddRecord" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                                                <RequiredField IsRequired="true" ErrorText="*" />
                                                                <ErrorFrameStyle Wrap="True" />
                                                            </ValidationSettings>
                                                        </dx:ASPxDateEdit>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Status">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxComboBox runat="server" ID="cmbStatus" ClientInstanceName="cmbStatus" ValueType="System.String" NullText="Status" NullTextDisplayMode="UnfocusedAndFocused">
                                                            <Items>
                                                                <dx:ListEditItem Value="ACTIVE" />
                                                                <dx:ListEditItem Value="INACTIVE" />
                                                            </Items>
                                                            <ValidationSettings Display="Dynamic" ValidationGroup="vgAddRecord" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                                                <RequiredField IsRequired="true" ErrorText="*" />
                                                                <ErrorFrameStyle Wrap="True" />
                                                            </ValidationSettings>
                                                        </dx:ASPxComboBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Attachment" HelpText="Format: (.pdf)">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxTokenBox runat="server" ID="tbAddFile" ClientInstanceName="tbAddFile" Width="100%" AllowCustomTokens="false" NullText="Format: (.pdf)" NullTextDisplayMode="UnfocusedAndFocused">
                                                            <TokenStyle CssClass="btn-margin-5" />
                                                            <TokenRemoveButtonStyle CssClass="remove-button" />
                                                            <ValidationSettings ValidationGroup="vgAddRecord" ValidateOnLeave="true" ErrorDisplayMode="Text" Display="Dynamic" ErrorTextPosition="Top">
                                                                <RequiredField IsRequired="true" ErrorText="*" />
                                                                <ErrorFrameStyle Wrap="True" />
                                                            </ValidationSettings>
                                                        </dx:ASPxTokenBox>
                                                        <dx:ASPxUploadControl runat="server" ID="ucAddFile" ClientInstanceName="ucAddFile" ShowProgressPanel="true" AutoStartUpload="true" Width="100%" OnFileUploadComplete="ucAddFile_FileUploadComplete">
                                                            <ValidationSettings AllowedFileExtensions=".pdf" ShowErrors="true" NotAllowedFileExtensionErrorText="Please upload .pdf format only." MaxFileSize="100000000" />
                                                            <AdvancedModeSettings EnableMultiSelect="true" EnableDragAndDrop="true" EnableFileList="true" DropZoneText="Attach supported documents." />
                                                            <BrowseButton Text="&#xf0c6; Add Attachment" />
                                                            <ClientSideEvents FileUploadComplete="function(s, e) { ucAddFileFileUploadComplete(s, e); }" />
                                                        </dx:ASPxUploadControl>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:EmptyLayoutItem />
                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxButton runat="server" ID="btnClear" Text="&#xf1d9; Clear" CssClass="btn red darken-1 waves-effect waves-light btn-margin-5" AutoPostBack="false" Theme="MaterialCompact" Width="0%" CausesValidation="false">
                                                            <ClientSideEvents Click="function(s, e) { cpAddRecord.PerformCallback('Clear'); }" />
                                                        </dx:ASPxButton>
                                                        <dx:ASPxButton runat="server" Text="&#xf1d9; Submit" CssClass="btn green darken-1 waves-effect waves-light btn-margin-5" AutoPostBack="false" Width="0%" ClientInstanceName="btnSubmit" ID="btnSubmit" UseSubmitBehavior="false">
                                                            <ClientSideEvents Click="btnSubmitClick" />
                                                        </dx:ASPxButton>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:ASPxFormLayout>
                                </dx:PanelContent>
                            </PanelCollection>
                        </dx:ASPxCallbackPanel>
                    </dx:PopupControlContentControl>
                </ContentCollection>
            </dx:ASPxPopupControl>
            <dx:ASPxPopupControl runat="server" ID="pcPreview" ClientInstanceName="pcPreview" CloseAction="CloseButton" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Preview" ScrollBars="Auto" CloseAnimationType="Fade" PopupAnimationType="Fade" Modal="true" FooterText="Bureau of Immigration &copy; 2019" ShowFooter="true" AllowResize="true" Width="700" Height="700">
                <HeaderStyle VerticalAlign="Middle" HorizontalAlign="Center" />
                <ContentStyle Paddings-Padding="0" />
                <FooterStyle Wrap="True" />
            </dx:ASPxPopupControl>
            <dx:ASPxPopupControl runat="server" ID="pcInfo" ClientInstanceName="pcInfo" CloseAction="CloseButton" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="Info" ScrollBars="None" CloseAnimationType="Fade" PopupAnimationType="Fade" Modal="true" FooterText="Bureau of Immigration &copy; 2019" ShowFooter="true" Width="700px" Height="500px" AllowResize="true">
                <HeaderStyle VerticalAlign="Middle" HorizontalAlign="Center" />
            </dx:ASPxPopupControl>
        </div>
    </div>
</asp:Content>
