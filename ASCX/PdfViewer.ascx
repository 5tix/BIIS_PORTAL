<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="PdfViewer.ascx.cs" Inherits="BIIS_PORTAL.ASCX.PdfViewer" %>
<dx:ASPxLabel ID="lbErrorMessage" runat="server" ForeColor="Red">
</dx:ASPxLabel>
<dx:ASPxDataView ID="dvDocument" runat="server" ItemStyle-HorizontalAlign="Center" EnableScrolling="true">
    <SettingsTableLayout ColumnCount="1" RowsPerPage="1" />
    <PagerSettings ShowNumericButtons="True">
        <AllButton Visible="True">
        </AllButton>
    </PagerSettings>
    <ItemTemplate>
        <dx:ASPxBinaryImage ID="bimPdfPage" runat="server" OnDataBinding="bimPdfPage_DataBinding">
        </dx:ASPxBinaryImage>
    </ItemTemplate>
    <ItemStyle>
        <Paddings Padding="0px" />
    </ItemStyle>
</dx:ASPxDataView>
