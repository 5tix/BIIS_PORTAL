<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="gridviewinfo.aspx.cs" Inherits="BIIS_PORTAL.bi_ims.gridviewinfo" Async="true" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <dx:ASPxGridView runat="server" ID="gvInfo" ClientInstanceName="gvInfo" Width="100%" KeyFieldName="Id">
            <SettingsDataSecurity AllowDelete="false" AllowEdit="false" AllowInsert="false" />
            <SettingsResizing ColumnResizeMode="Control" />
            <SettingsText EmptyDataRow="--- No records found! ---" />
            <SettingsAdaptivity AdaptivityMode="HideDataCells" />
            <SettingsPager Position="Bottom" AlwaysShowPager="false" Mode="ShowPager" SEOFriendly="Enabled">
                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true" />
            </SettingsPager>
            <Styles>
                <AlternatingRow Enabled="True" />
                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                <LoadingPanel BackColor="Transparent" CssClass="z-depth-0" Border-BorderWidth="0" />
            </Styles>
            <SettingsLoadingPanel ImagePosition="Top" Mode="ShowAsPopup" />
            <Images>
                <LoadingPanel Height="120px" Url="../../assets/images/rolling.svg" />
            </Images>
            <Columns>
                <dx:GridViewDataTextColumn FieldName="Id" Visible="false" />
                <dx:GridViewDataTextColumn FieldName="FullName" Caption="SEEN" VisibleIndex="0">
                    <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                    <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn FieldName="DateCreated" Caption="DATE" VisibleIndex="1" SortOrder="Descending">
                    <HeaderStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                    <CellStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                    <PropertiesDateEdit DisplayFormatString="dddd, hh:mm tt" DisplayFormatInEditMode="True" Width="100%">
                    </PropertiesDateEdit>
                </dx:GridViewDataDateColumn>
            </Columns>
        </dx:ASPxGridView>
    </form>
</body>
</html>
