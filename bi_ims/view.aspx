<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="view.aspx.cs" Inherits="BIIS_PORTAL.bi_ims.view" Async="true" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style type="text/css">
        .dxmLite_MaterialCompact .dxctToolbar_MaterialCompact.dxm-main.dxmtb {
            background-color: #fcfcfc !important;
        }

        .dxpcLite_MaterialCompact .dxpc-content, .dxdpLite_MaterialCompact .dxpc-content {
            padding: 0 !important;
        }
    </style>
    <script type="text/javascript">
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

        function cvIssuanceCustomButtonClick(s, e) {
            switch (e.buttonID) {
                case 'btnPreview':
                    s.GetCardValues(e.visibleIndex, 'Id', PreviewOnGetRowValues);
                    break;
                case 'btnDownload':
                    s.GetCardValues(e.visibleIndex, 'Id', DownloadOnGetRowValues);
                    break;
                case 'btnView':
                    s.GetCardValues(e.visibleIndex, 'Id', ViewOnGetRowValues);
                    break;
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container">
        <div class="row">
            <div class="col s12">
                <dx:ASPxCardView runat="server" ID="cvIssuance" ClientInstanceName="cvIssuance" KeyFieldName="Id">
                    <ClientSideEvents CustomButtonClick="cvIssuanceCustomButtonClick" />
                    <SettingsPager   AlwaysShowPager="true" Position="TopAndBottom">
                        <SettingsTableLayout ColumnCount="1" RowsPerPage="3" />
                    </SettingsPager>
                    <SettingsText EmptyCard="--- No records found! ---" />
                    <Styles>
                        <LoadingPanel BackColor="Transparent" CssClass="z-depth-0" Border-BorderWidth="0" />
                    </Styles>
                    <Images>
                        <LoadingPanel Height="120px" Url="../../assets/images/rolling.svg" />
                    </Images>
                    <SettingsLoadingPanel ImagePosition="Top" Mode="ShowAsPopup" />
                    <SettingsDataSecurity AllowDelete="false" AllowEdit="false" AllowInsert="false" />
                    <SettingsSearchPanel CustomEditorID="txtSearch" />
                    <Toolbars>
                        <dx:CardViewToolbar Position="Top" ItemAlign="Left">
                            <Items>
                                <dx:CardViewToolbarItem>
                                    <Template>
                                        <dx:ASPxTextBox runat="server" ID="txtSearch" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..." />
                                    </Template>
                                </dx:CardViewToolbarItem>
                                <dx:CardViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="ImageWithText" />
                            </Items>
                        </dx:CardViewToolbar>
                    </Toolbars>
                    <Columns>
                        <dx:CardViewColumn FieldName="Id" Visible="False" />
                        <dx:CardViewColumn FieldName="ReferenceNo">
                            <Settings AllowEllipsisInText="True" />
                        </dx:CardViewColumn>
                        <dx:CardViewColumn FieldName="Title">
                            <Settings AllowEllipsisInText="True" />
                        </dx:CardViewColumn>
                        <dx:CardViewColumn FieldName="DocumentType">
                            <Settings AllowEllipsisInText="True" />
                        </dx:CardViewColumn>
                        <dx:CardViewColumn FieldName="AttachmentFileName">
                            <Settings AllowEllipsisInText="True" AllowFilterBySearchPanel="False" />
                        </dx:CardViewColumn>
                        <dx:CardViewColumn FieldName="CreatedBy">
                            <Settings AllowEllipsisInText="True" />
                        </dx:CardViewColumn>
                        <dx:CardViewDateColumn FieldName="DateEffectivity" SortOrder="Descending" SortIndex="0">
                            <PropertiesDateEdit DisplayFormatString="dddd, MMMM dd, yyyy" />
                            <Settings AllowEllipsisInText="True" />
                        </dx:CardViewDateColumn>
                        <dx:CardViewColumn FieldName="Status" />
                        <dx:CardViewCheckColumn Name="AttachmentFile">
                            <PropertiesCheckEdit>
                                <DisplayImageUndefined ToolTip="Has attachment" IconID="mail_attachmentobject_16x16gray" />
                                <DisplayImageGrayed IconID="mail_attachmentobject_16x16gray" ToolTip="Has attachment" />
                                <DisplayImageUnchecked IconID="mail_attachmentobject_16x16gray" ToolTip="Has attachment" />
                            </PropertiesCheckEdit>
                        </dx:CardViewCheckColumn>
                    </Columns>
                    <CardLayoutProperties>
                        <Items>
                            <dx:CardViewColumnLayoutItem ColumnName="AttachmentFile" HorizontalAlign="Right" ShowCaption="False" />
                            <dx:CardViewColumnLayoutItem ColumnName="ReferenceNo" Caption="Reference No." />
                            <dx:CardViewColumnLayoutItem ColumnName="Title" Caption="Title" />
                            <dx:CardViewColumnLayoutItem ColumnName="DocumentType" Caption="Document Type" />
                            <dx:CardViewColumnLayoutItem ColumnName="DateEffectivity" Caption="Date of Effectivity" />

                            <dx:CardViewColumnLayoutItem ColumnName="Status" Caption="Status" />
                            <dx:CardViewColumnLayoutItem ColumnName="CreatedBy" Caption="Issued By" />
                            <dx:CardViewCommandLayoutItem HorizontalAlign="Right">
                                <CustomButtons>
                                    <dx:CardViewCustomCommandButton ID="btnView" Text="Seen" />
                                    <dx:CardViewCustomCommandButton ID="btnPreview" Text="Preview" />
                                    <dx:CardViewCustomCommandButton ID="btnDownload" Text="Download" />
                                </CustomButtons>
                            </dx:CardViewCommandLayoutItem>
                        </Items>
                    </CardLayoutProperties>
                </dx:ASPxCardView>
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
    </div>
</asp:Content>
