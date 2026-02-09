<%@ Page Title="Forms" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="Forms.aspx.cs" Inherits="BIIS_PORTAL.bi_au.Forms" Async="true" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style type="text/css">
        .remove-button {
            display: none;
        }
    </style>
    <script type="text/javascript">

        function gvFormsOnToolbarItemClick(s, e) {
            switch (e.item.name) {
                case 'btnAdd':
                    pcAddForm.Show();
                    break;
            }
        }

        function ucFileOnFileUploadComplete(s, e) {
            if (e.callbackData) {
                tbFile.ClearTokenCollection();
                tbFile.AddToken(e.callbackData);
                tbFile.SetIsValid(true);
                tbFile.SetErrorText(null);
            }
        }

        function btnClearOnClick(s, e) {
            cpAddForm.PerformCallback("Clear");
            tbFile.ClearTokenCollection();
        }

        function btnSaveOnClick(s, e) {
            var tbFileLength = tbFile.GetTokenCollection().length;

            if (ASPxClientEdit.ValidateGroup("vgAddForm") && tbFileLength) {
                cpAddForm.PerformCallback("Save");
                return;
            }

            tbFile.SetIsValid(false);
            tbFile.SetErrorText("Required");

        }

        function cpAddFormOnEndCallback(s, e) {
            setTimeout(function () {
                lblMessage.SetVisible(false);
            }, 3000);
            ASPxClientEdit.ClearGroup("vgAddForm");
            tbFile.ClearTokenCollection();
        }

        function pcAddFormOnClosing(s, e) {
            ASPxClientEdit.ClearGroup("vgAddForm");
            tbFile.ClearTokenCollection();
            gvForms.Refresh();
        }

        function deleteFormOnGetRowValues(val) {
            if (confirm("You want to delete this record?")) {
                gvForms.PerformCallback(`Delete;${val}`);
            }
        }

        function downloadFormOnGetRowValues(val) {
            window.open(`DownloadForm.aspx?Id=${val}&DownloadTime=${new Date().getTime()}`, '_parent');
        }

        function gvFormsOnCustomButtonClick(s, e) {
            switch (e.buttonID) {
                case "btnDownload":
                    s.GetRowValues(e.visibleIndex, "ID", downloadFormOnGetRowValues);
                    break;
                case "btnDelete":
                    s.GetRowValues(e.visibleIndex, "ID", deleteFormOnGetRowValues);
                    break;
            }
        }

        function gvFormsOnEndCallback(s, e) {
            if (s.cpGvFormsMessage) {
                alert(s.cpGvFormsMessage);
                s.cpGvFormsMessage = null;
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
            </div>
        </div>
        <div class="row">
            <div class="col s12">
                <dx:ASPxGridView runat="server" ID="gvForms" ClientInstanceName="gvForms" Width="100%" AutoGenerateColumns="False" KeyFieldName="ID" OnCustomCallback="gvForms_CustomCallback">
                    <ClientSideEvents ToolbarItemClick="gvFormsOnToolbarItemClick" CustomButtonClick="gvFormsOnCustomButtonClick" EndCallback="gvFormsOnEndCallback" />
                    <SettingsBehavior AllowSelectByRowClick="True" />
                    <Settings ShowFilterRow="True"></Settings>
                    <SettingsPager Visible="True" AlwaysShowPager="True" Position="TopAndBottom" SEOFriendly="Enabled" Mode="ShowPager">
                        <Summary Visible="True" Position="Left"></Summary>
                    </SettingsPager>
                    <Toolbars>
                        <dx:GridViewToolbar>
                            <Items>
                                <dx:GridViewToolbarItem Name="btnAdd" Text="Add" BeginGroup="True">
                                    <Image IconID="actions_insert_16x16office2013" />
                                    <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Height="50px" />
                                </dx:GridViewToolbarItem>
                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="True" DisplayMode="ImageWithText">
                                    <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Height="50px" />
                                </dx:GridViewToolbarItem>
                            </Items>
                        </dx:GridViewToolbar>
                    </Toolbars>
                    <StylesToolbar>
                        <Style BackColor="#fcfcfc"></Style>
                    </StylesToolbar>
                    <Columns>
                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false" ReadOnly="True" />
                        <dx:GridViewDataTextColumn FieldName="NAME" Caption="Form Name">
                            <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                            <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="FILE_NAME" Caption="File Name">
                            <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                            <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date Uploaded" SortOrder="Descending" SortIndex="0">
                            <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                            <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                            <PropertiesDateEdit DisplayFormatString="dddd, MMMM dd, yyyy hh:mm tt" />
                        </dx:GridViewDataDateColumn>
                        <dx:GridViewBandColumn Caption="Action">
                            <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                            <Columns>
                                <dx:GridViewCommandColumn Caption="Download">
                                    <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                    <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                    <CustomButtons>
                                        <dx:GridViewCommandColumnCustomButton ID="btnDownload" Text=" ">
                                            <Image IconID="actions_download_16x16office2013" />
                                        </dx:GridViewCommandColumnCustomButton>
                                    </CustomButtons>
                                </dx:GridViewCommandColumn>
                                <dx:GridViewCommandColumn Caption="Delete">
                                    <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" Font-Bold="True" />
                                    <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                                    <CustomButtons>
                                        <dx:GridViewCommandColumnCustomButton ID="btnDelete" Text=" ">
                                            <Image IconID="actions_deletelist_16x16office2013" />
                                        </dx:GridViewCommandColumnCustomButton>
                                    </CustomButtons>
                                </dx:GridViewCommandColumn>
                            </Columns>
                        </dx:GridViewBandColumn>
                    </Columns>
                </dx:ASPxGridView>
            </div>
        </div>
    </div>
    <dx:ASPxPopupControl runat="server" ID="pcAddForm" ClientInstanceName="pcAddForm" PopupAnimationType="Fade" Height="100%" Width="450" CloseAnimationType="Fade" CloseAction="CloseButton" Modal="true" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" CloseOnEscape="true" AutoUpdatePosition="true" AllowResize="True" ShowFooter="True" HeaderText="Add Form" HeaderStyle-HorizontalAlign="Center">
        <ClientSideEvents Closing="pcAddFormOnClosing" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel runat="server" ID="cpAddForm" ClientInstanceName="cpAddForm" Width="100%" OnCallback="cpAddForm_Callback">
                    <ClientSideEvents EndCallback="cpAddFormOnEndCallback" />
                    <PanelCollection>
                        <dx:PanelContent runat="server">
                            <dx:ASPxFormLayout runat="server" ID="flAddForm" ClientInstanceName="flAddForm" Width="100%" ColumnCount="12">
                                <SettingsItemCaptions Location="Top" />
                                <SettingsAdaptivity>
                                    <GridSettings StretchLastItem="True" />
                                </SettingsAdaptivity>
                                <Items>
                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center" ColumnSpan="12">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel runat="server" ID="lblMessage" ClientInstanceName="lblMessage" Font-Bold="true" Font-Size="Medium" Visible="false" />
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="Form Name" ColumnSpan="12">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTextBox runat="server" ID="txtFormName" ClientInstanceName="txtFormName" Width="100%">
                                                    <ValidationSettings ValidationGroup="vgAddForm" Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" SetFocusOnError="True">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxTextBox>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem Caption="File" ColumnSpan="12">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxTokenBox runat="server" ID="tbFile" ClientInstanceName="tbFile" Width="100%" AllowCustomTokens="False" NullText="Format: (.pdf)" NullTextDisplayMode="UnfocusedAndFocused" ClientReadOnly="True">
                                                    <TokenRemoveButtonStyle CssClass="remove-button" />
                                                    <ValidationSettings ValidationGroup="vgAddform" ErrorDisplayMode="Text" Display="Dynamic" ErrorTextPosition="Bottom" SetFocusOnError="True">
                                                        <RequiredField IsRequired="true" ErrorText="Required" />
                                                    </ValidationSettings>
                                                </dx:ASPxTokenBox>
                                                <dx:ASPxUploadControl runat="server" ID="ucFile" ClientInstanceName="ucFile" ShowProgressPanel="true" AutoStartUpload="true" Width="100%" OnFileUploadComplete="ucFile_FileUploadComplete">
                                                    <ValidationSettings AllowedFileExtensions=".pdf" ShowErrors="true" NotAllowedFileExtensionErrorText="Please upload .pdf format only." />
                                                    <AdvancedModeSettings EnableMultiSelect="False" EnableDragAndDrop="true" EnableFileList="False" DropZoneText="Attach supported documents." />
                                                    <BrowseButton Text="&#xf0c6; Add File" />
                                                    <ClientSideEvents FileUploadComplete="ucFileOnFileUploadComplete" />
                                                </dx:ASPxUploadControl>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColumnSpan="12" HorizontalAlign="Left" ShowCaption="False">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxButton runat="server" ID="btnClear" ClientInstanceName="btnClear" Text="Clear" RenderMode="Link" AutoPostBack="False" UseSubmitBehavior="False">
                                                    <ClientSideEvents Click="btnClearOnClick" />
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
        <FooterContentTemplate>
            <dx:ASPxButton runat="server" Width="100%" Height="50px" ID="btnSave" ClientInstanceName="btnSave" RenderMode="Button" Text="SAVE" AutoPostBack="False" UseSubmitBehavior="True" CssClass="btn green darken-1 waves-effect waves-light">
                <ClientSideEvents Click="btnSaveOnClick" />
            </dx:ASPxButton>
        </FooterContentTemplate>
    </dx:ASPxPopupControl>
</asp:Content>
