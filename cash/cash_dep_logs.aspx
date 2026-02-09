<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="cash_dep_logs.aspx.cs" Inherits="BIIS_PORTAL.cash.cash_dep_logs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

     <script type="text/javascript">
        function toolbarclick(s, e) {
            if (Export(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }
        }
        function Export(command) {
            return command == "ExportToPDF" || command == "ExportToXLSX" || command == "ExportToXLS";
        }
     </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
     <div class="row">
        <div class="col s12">
            <dx:ASPxGridViewExporter ID="dep_logs" GridViewID="item_inventory_logs" FileName="ITEM LOGS" ExportEmptyDetailGrid="false" Landscape="true" ExportSelectedRowsOnly="true" runat="server"></dx:ASPxGridViewExporter>
            <dx:ASPxGridView ID="item_dep_logs" OnToolbarItemClick="item_dep_logs_ToolbarItemClick" runat="server" Width="100%" DataSourceID="MisdInventoryLogs" KeyFieldName="DEP_ID" AutoGenerateColumns="False">
                <ClientSideEvents ToolbarItemClick="toolbarclick" />
                <SettingsLoadingPanel ImagePosition="Top" />
                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" EnableRowHotTrack="true" />
                <Settings ColumnMinWidth="90" />
                <SettingsCommandButton>
                    <CancelButton Text=" Cancel">
                        <Styles>
                            <Style CssClass="fa fa-times orange-text pull-right"></Style>
                        </Styles>
                    </CancelButton>
                    <UpdateButton Text=" Save">
                        <Styles>
                            <Style CssClass="fa fa-save pull-right"></Style>
                        </Styles>
                    </UpdateButton>
                </SettingsCommandButton>
                <SettingsDataSecurity AllowDelete="false" AllowEdit="false" AllowInsert="false" />
                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <SettingsSearchPanel CustomEditorID="txtSearch" />
                <Columns>
                   <dx:GridViewDataTextColumn FieldName="DEP_ID" Caption="DEPOSITE ID">
                        <EditFormSettings Visible="False" />
                    </dx:GridViewDataTextColumn>
                </Columns>
                <Styles>
                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                </Styles>
                <Toolbars>
                    <dx:GridViewToolbar   Visible="true">
                        <Items>
                            <dx:GridViewToolbarItem>
                                <Template>
                                    <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..." Width="300px"></dx:ASPxButtonEdit>
                                </Template>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                <Items>
                                    <dx:GridViewToolbarItem Name="ExportToPDF" Text="&#xf1c1; PDF" DisplayMode="Text" />
                                    <dx:GridViewToolbarItem Name="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                    <dx:GridViewToolbarItem Name="ExportToXLS" Text="&#xf1c3; XLS" />
                                </Items>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Command="Refresh" Text="Refresh" BeginGroup="true" DisplayMode="ImageWithText" />
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <Columns>
                    <dx:GridViewDataTextColumn FieldName="DEP_ID" Caption="DEPOSIT ID" Visible="false"></dx:GridViewDataTextColumn>
                     <dx:GridViewDataTextColumn FieldName="OFFICE_NAME" Caption="OFFICE NAME"></dx:GridViewDataTextColumn>
                      <dx:GridViewDataTextColumn FieldName="DEP_CODE" Caption="DEPOSIT CODE"></dx:GridViewDataTextColumn>
                      <dx:GridViewDataTextColumn FieldName="DEP_AMOUNT" Caption="DEPOSIT AMOUNT"></dx:GridViewDataTextColumn>
                      <dx:GridViewDataDateColumn FieldName="DATE_ENCODE" Caption="DATE ENCODE">
                        <EditFormSettings Visible="True" />
                        <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" AllowMouseWheel="false" NullText="DD/MM/YYYY">
                        </PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>
                     <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="REMARKS"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataBinaryImageColumn Caption="ATTACHMENT" FieldName="SCAN_DEP" ReadOnly="True">
                        <PropertiesBinaryImage ImageHeight="80" ImageWidth="200" >
                        </PropertiesBinaryImage>
                        <Settings AllowAutoFilter="False" AllowAutoFilterTextInputTimer="False" AllowCellMerge="False" AllowDragDrop="False" AllowEllipsisInText="False" AllowFilterBySearchPanel="False" AllowGroup="False" AllowHeaderFilter="False" AllowSort="False" ShowFilterRowMenu="False" ShowFilterRowMenuLikeItem="False" ShowInFilterControl="False" />
                        <DataItemTemplate>
                            <dx:ASPxImageZoom runat="server" ID="zoom" Height="100px" Width="200px" LargeImageLoadMode="OnPageLoad" ShowHintText="true"
                                ImageContentBytes='<%# (byte[])Eval("SCAN_DEP") %>' LargeImageContentBytes='<%# (byte[])Eval("SCAN_DEP") %>'>
                                <SettingsAutoGeneratedImages ImageCacheFolder="~/Thumb/" />
                                <SettingsZoomMode ZoomWindowWidth="100%" ZoomWindowHeight="100%" ZoomWindowPosition="Bottom" />
                                <Border BorderStyle="Solid" />
                            </dx:ASPxImageZoom>
                        </DataItemTemplate>
                    </dx:GridViewDataBinaryImageColumn>
                    <dx:GridViewDataDateColumn FieldName="UP_DATE" Caption="DATE UPDATED">
                        <EditFormSettings Visible="True" />
                        <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" AllowMouseWheel="false" NullText="DD/MM/YYYY">
                        </PropertiesDateEdit>
                    </dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="UP_USER_FULLNAME" Caption="UPDATED BY"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="ACTION" Caption="ACTION"></dx:GridViewDataTextColumn>
                </Columns>
            </dx:ASPxGridView>
        </div>
    </div>
    <asp:SqlDataSource ID="MisdInventoryLogs" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "CASH_DEPOSITE_LOGS"'></asp:SqlDataSource>
</asp:Content>
