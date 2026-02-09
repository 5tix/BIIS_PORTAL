<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="view-logs.aspx.cs" Inherits="BIIS_PORTAL.downgrading.view_logs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function OnToolbarItemClick(s, e) {
            if (IsExportToolbarCommand(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }
        }
        function IsExportToolbarCommand(command) {
            return command == "ExportToPDF" || command == "ExportToXLSX" || command == "ExportToXLS";
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <dx:ASPxGridView ID="grdvwCancellationLogs" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcCancellationLogs" KeyFieldName="ID" OnToolbarItemClick="grdvwCancellationLogs_ToolbarItemClick">
                <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" />
                <Images>
                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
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
                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <Columns>
                    <dx:GridViewCommandColumn ShowSelectCheckbox="true" SelectAllCheckboxMode="AllPages" VisibleIndex="0"></dx:GridViewCommandColumn>
                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="RECEIPT_DATE" Caption="Receipt Date"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="RECEIPT_NO" Caption="Receipt No."></dx:GridViewDataTextColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="ORDER_TYPE" Caption="Type"></dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataTextColumn FieldName="ORDER_NO" Caption="Order No."></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="F_NAME" Caption="First Name"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="M_NAME" Caption="Middle Name" AdaptivePriority="1"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="L_NAME" Caption="Last Name"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="SEX" Caption="Sex"></dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="CITZ" Caption="Citizenship"></dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataDateColumn FieldName="B_DATE" Caption="Date of Birth"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="PETITIONER" Caption="Petitioner" AdaptivePriority="1"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="CURR_VISA_TYPE" Caption="Current Visa" AdaptivePriority="1"></dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataDateColumn FieldName="VISA_EXPIRY" Caption="Visa Expiration" AdaptivePriority="1"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataDateColumn FieldName="IMPLEM_DATE" Caption="Implem. Date" AdaptivePriority="1"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="DG_REASON" Caption="Downgrade Reason" AdaptivePriority="1"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="Remarks" AdaptivePriority="1"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date Created" VisibleIndex="1"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="UP_BY_FULLNAME" Visible="false"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="UP_DATE" Visible="false"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataDateColumn FieldName="OPERATION" Caption="Operation"></dx:GridViewDataDateColumn>
                </Columns>
            </dx:ASPxGridView>
        </div>
    </div>

    <dx:ASPxGridViewExporter ID="xportr" GridViewID="grdvwCancellationLogs" runat="server" Landscape="true" ExportSelectedRowsOnly="true" />
    <asp:SqlDataSource ID="datasrcCancellationLogs" runat="server" ConnectionString='<%$ ConnectionStrings:BI_DG_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_DG_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM "T_CANCEL_MAIN"'></asp:SqlDataSource>

</asp:Content>
