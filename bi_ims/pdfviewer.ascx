<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="pdfviewer.ascx.cs" Inherits="BIIS_PORTAL.bi_ims.pdfviewer" %>
<dx:ASPxLabel ID="lbErrorMessage" runat="server" ForeColor="Red">
</dx:ASPxLabel>
<dx:ASPxDataView ID="dvDocument" runat="server" PagerSettings-Visible="False">
    <SettingsTableLayout ColumnCount="1" RowsPerPage="1" />
    <ItemTemplate>
        <dx:ASPxBinaryImage ID="bimPdfPage" runat="server" OnDataBinding="bimPdfPage_DataBinding">
        </dx:ASPxBinaryImage>
    </ItemTemplate>
    <ItemStyle>
        <Paddings Padding="0px" />
    </ItemStyle>
</dx:ASPxDataView>