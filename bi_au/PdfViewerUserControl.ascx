<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="PdfViewerUserControl.ascx.cs" Inherits="BIIS_PORTAL.bi_au.PdfViewerUserControl" %>
<dx:ASPxLabel ID="lbErrorMessage" runat="server" ForeColor="Red">
</dx:ASPxLabel>
<dx:ASPxDataView ID="dvPdfViewer" ClientInstanceName="dvPdfViewer" runat="server" PagerSettings-Visible="False" PagerAlign="Left" AlwaysShowPager="True">
    <SettingsTableLayout ColumnCount="1" RowsPerPage="1" />
    <PagerSettings ShowNumericButtons="True" Visible="True" Position="TopAndBottom" ShowSeparators="True" SEOFriendly="Enabled" />
    <ItemTemplate>
        <dx:ASPxBinaryImage ID="bimPdfPage" runat="server" OnDataBinding="bimPdfPage_DataBinding">
        </dx:ASPxBinaryImage>
    </ItemTemplate>
    <ItemStyle>
        <Paddings Padding="0px" />
    </ItemStyle>
</dx:ASPxDataView>