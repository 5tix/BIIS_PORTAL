<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DeroV2.aspx.cs" Inherits="BIIS_PORTAL.DeroV2" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link rel="stylesheet" href="assets/css/materialize.min.css" type="text/css" />
    <link rel="stylesheet" href="assets/css/font-awesome.min.css" type="text/css" />
    <link rel="stylesheet" href="assets/css/main.css" type="text/css" />
    <script src="/assets/js/jquery-3.1.1.min.js"></script>
    <script src="/assets/js/materialize.min.js"></script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">

            <h4>DERO VERSION 2</h4>

            <div class="row">
                <dx:ASPxTextBox runat="server" ID="txtName"></dx:ASPxTextBox>
                <dx:ASPxDateEdit runat="server" ID="dateBdate"></dx:ASPxDateEdit>
                <dx:ASPxTextBox runat="server" ID="txtPassportNumber"></dx:ASPxTextBox>
                <dx:ASPxButton runat="server" Text="Search" AutoPostBack="false">
                    <ClientSideEvents Click="function(s,e) { gridDero.Refresh(); }" />
                </dx:ASPxButton>
            </div>

            <div class="row">
                <div class="col s12">
                    <dx:ASPxGridView Width="100%" runat="server" ID="gridDero" ClientInstanceName="gridDero" AutoGenerateColumns="False">

                        <SettingsEditing EditFormColumnCount="2"></SettingsEditing>
                        <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                        <Images>
                            <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
                        </Images>
                        <SettingsLoadingPanel ImagePosition="Top" />
                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                        <SettingsBehavior AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />

                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                        </SettingsPager>
                        <%--<SettingsSearchPanel Visible="true" />
                <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />--%>
                        <Styles>
                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                        </Styles>
                        <Columns>
                            <dx:GridViewDataTextColumn FieldName="SCORE" Visible="true"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="PPHIT" Visible="true"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="CTRL_NO"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="DERO_TYPE" CellStyle-Font-Bold="true"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="STATUS_DISPLAY" Caption="DERO STATUS" CellStyle-Font-Bold="true"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="FULLNAME" CellStyle-Font-Bold="true"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="SURNAME" CellStyle-Font-Bold="true"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="FIRSTNAME" CellStyle-Font-Bold="true"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="MIDDLENAME" CellStyle-Font-Bold="true"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataDateColumn FieldName="BIRTHDATE" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" CellStyle-Font-Bold="true">
                                <SettingsHeaderFilter Mode="CheckedList">
                                </SettingsHeaderFilter>
                                <Settings AllowHeaderFilter="True" />
                            </dx:GridViewDataDateColumn>
                            <dx:GridViewDataTextColumn FieldName="PASSPORT_NO" CellStyle-Font-Bold="true"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="CASE_DESC" CellStyle-Font-Bold="true"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="ORD_REF_NO" CellStyle-Font-Bold="true"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataDateColumn FieldName="ORD_DATE" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" CellStyle-Font-Bold="true">
                                <SettingsHeaderFilter Mode="CheckedList">
                                </SettingsHeaderFilter>
                                <Settings AllowHeaderFilter="True" />
                            </dx:GridViewDataDateColumn>
                        </Columns>
                    </dx:ASPxGridView>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
