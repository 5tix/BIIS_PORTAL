<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="imageuploadtest.aspx.cs" Inherits="BIIS_PORTAL.swp.imageuploadtest" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">


    <dx:ASPxPopupControl runat="server" ID="ppc_print" ClientInstanceName="ppc_print" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowOnPageLoad="true" HeaderText="Card Preview" Width="965px" Height="720px">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <div class="col s12 row" style="height: 650px">
                    <dx:ASPxCallbackPanel runat="server" ID="cbp_print" ClientInstanceName="cbp_print" Height="100%" OnCallback="cbp_print_Callback">
                        <SettingsLoadingPanel Enabled="false" />
                        <PanelCollection>
                            <dx:PanelContent>
                                <dx:ASPxSplitter runat="server" Height="100%">
                                    <Panes>
                                        <dx:SplitterPane ContentUrl="carddesign/printpopup.aspx">
                                        </dx:SplitterPane>
                                    </Panes>
                                </dx:ASPxSplitter>
                            </dx:PanelContent>
                        </PanelCollection>
                    </dx:ASPxCallbackPanel>
                </div>
                <div class="col s12 row">
                    <dx:ASPxLabel runat="server" Text="IMAGE UPLOAD"></dx:ASPxLabel>
                </div>
                <div class="col s12 row">
                    <dx:ASPxUploadControl runat="server" ID="uploadtest" ClientInstanceName="uploadtest" ShowProgressPanel="true" OnFileUploadComplete="uploadtest_FileUploadComplete">
                        <ClientSideEvents FileUploadComplete="function(){ cbp_print.PerformCallback(); }" />
                        <ValidationSettings AllowedFileExtensions=".jpg,.jpeg,.jpe,.gif">
                        </ValidationSettings>
                    </dx:ASPxUploadControl>

                </div>
                <div class="col s12 pull-right">
                    <dx:ASPxButton runat="server" ID="btntest" ClientInstanceName="btntest" Text="Upload" AutoPostBack="false">
                        <ClientSideEvents Click="function(){ uploadtest.Upload(); }" />
                    </dx:ASPxButton>
                </div>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <dx:ASPxCallbackPanel runat="server" ID="cbptest" ClientInstanceName="cbptest" OnCallback="cbptest_Callback">
        <PanelCollection>
            <dx:PanelContent>
                <dx:ASPxImage runat="server" ID="imagetest" ClientInstanceName="imagetest" BackColor="Beige" Height="300px" Width="300px"></dx:ASPxImage>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
</asp:Content>
