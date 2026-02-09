<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="file-manager-support.aspx.cs" Inherits="BIIS_PORTAL.rdufm.file_manager_support" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function uploadStarted(s, e) {
            var fileNames = e.fileName.split(", ");
            var existsFiles = flmngrSupport.GetItems();
            var found = [];
            for (var i = 0; i < existsFiles.length; i++) {
                var ef = existsFiles[i];
                for (var j = 0; j < fileNames.length; j++) {
                    if (ef.name.toLowerCase() == fileNames[j].toLowerCase())
                        found.push(ef.name);
                }
            }
            if (found.length > 0) {
                if (confirm(found.length + " file(s) with the same name exist(s). Are you sure you want to overwrite?")) {
                    hiddenField.Set("overwrite", true);
                    return
                }
                e.cancel = true;
            }
            hiddenField.Set("overwrite", false);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container">
        <div class="row">
            <div class="col l12">
                <dx:ASPxHiddenField ID="HiddenField" ClientInstanceName="hiddenField" runat="server">
                </dx:ASPxHiddenField>
                <dx:ASPxFileManager ID="flmngrSupport" ClientInstanceName="flmngrSupport" runat="server" Width="100%" OnFileUploading="flmngrSupport_FileUploading" Height="700">
                    <ClientSideEvents FileUploading="uploadStarted"></ClientSideEvents>
                    <Images>
                        <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                    </Images>
                    <SettingsLoadingPanel Text="Loading" ImagePosition="Top" />
                    <SettingsEditing AllowCopy="true" AllowCreate="true" AllowDelete="true" AllowDownload="true" AllowMove="true" AllowRename="true" />
                    <SettingsFileList View="Details" ShowFolders="true">
                        <DetailsViewSettings AllowColumnResize="true" ShowHeaderFilterButton="true" AllowColumnSort="true" ShowSelectAllCheckbox="true"></DetailsViewSettings>
                    </SettingsFileList>
                    <Settings RootFolder="C:\FileManager\support" ThumbnailFolder="" />
                    <SettingsBreadcrumbs Visible="true" />
                    <SettingsUpload AutoStartUpload="true">
                        <AdvancedModeSettings EnableMultiSelect="true"></AdvancedModeSettings>
                        <ValidationSettings MaxFileSize="9999999999"></ValidationSettings>
                    </SettingsUpload>
                    <Styles>
                        <LoadingPanel BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanel>
                    </Styles>
                </dx:ASPxFileManager>
            </div>
        </div>
    </div>
</asp:Content>
