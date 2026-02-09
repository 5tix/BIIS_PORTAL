<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="view-registrants.aspx.cs" Inherits="BIIS_PORTAL.oar.view_registrants" %>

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
            <dx:ASPxGridView ID="grdvwRegistrants" ClientInstanceName="grdvwRegistrants" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="datasrcRegistrants" OnToolbarItemClick="grdvwRegistrants_ToolbarItemClick" KeyFieldName="REG_NO">
                <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" />
                <Images>
                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <EditFormLayoutProperties>
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                    <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                </EditFormLayoutProperties>
                <SettingsLoadingPanel ImagePosition="Top" />
                <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                <Settings ColumnMinWidth="90" />
                <SettingsCommandButton>
                    <CancelButton Text=" Cancel">
                        <Styles>
                            <Style CssClass="fa fa-times orange-text pull-right"></Style>
                        </Styles>
                    </CancelButton>
                    <UpdateButton Text=" Update">
                        <Styles>
                            <Style CssClass="fa fa-save pull-right"></Style>
                        </Styles>
                    </UpdateButton>
                </SettingsCommandButton>
                <SettingsEditing EditFormColumnCount="2"></SettingsEditing>
                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                </SettingsPager>
                <SettingsSearchPanel CustomEditorID="txtSearch" />
                <Columns>
                    <dx:GridViewCommandColumn SelectAllCheckboxMode="AllPages" ShowSelectCheckbox="true" VisibleIndex="0" Width="20px"></dx:GridViewCommandColumn>
                    <dx:GridViewDataTextColumn FieldName="REG_NO" ReadOnly="True" Caption="Reg. No."></dx:GridViewDataTextColumn>
                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" ReadOnly="True" Caption="Reg. Date"></dx:GridViewDataDateColumn>
                    <dx:GridViewDataTextColumn FieldName="FULL_NAME" ReadOnly="True" Caption="Full Name"></dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="SEX" Caption="Sex">
                        <Settings AllowHeaderFilter="True" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataComboBoxColumn FieldName="CITZ" Caption="Citizenship">
                        <Settings AllowHeaderFilter="True" />
                        <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                        <PropertiesComboBox DataSourceID="datasrcCitizenship" ValueField="ALPHA_2_CODE" TextField="EN_SHORT_NAME"></PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataDateColumn FieldName="B_DATE" ReadOnly="True" Caption="Birth Date"></dx:GridViewDataDateColumn>                    
                    <dx:GridViewDataComboBoxColumn FieldName="LOC_CODE" ReadOnly="True" Caption="Office">
                        <Settings AllowHeaderFilter="True" />
                        <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                        <PropertiesComboBox DataSourceID="datasrcOffices" ValueField="LOC_CODE" TextField="LOC_NAME"></PropertiesComboBox>
                    </dx:GridViewDataComboBoxColumn>
                    <dx:GridViewDataDateColumn FieldName="APPNT_DATE" ReadOnly="True" Caption="Scheduled Date">
                        <Settings AllowHeaderFilter="True" />
                    </dx:GridViewDataDateColumn>
                </Columns>
                <Styles>
                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                    <SearchPanel CssClass="col l4 s12"></SearchPanel>
                </Styles>
                <Toolbars>
                    <dx:GridViewToolbar   Visible="true">
                        <Items>
                            <dx:GridViewToolbarItem>
                                <Template>
                                    <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search here..."></dx:ASPxButtonEdit>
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
            </dx:ASPxGridView>
        </div>
    </div>
    <dx:ASPxGridViewExporter ID="xportr" GridViewID="grdvwRegistrants" ExportEmptyDetailGrid="false" Landscape="true" ExportSelectedRowsOnly="true" runat="server"></dx:ASPxGridViewExporter>
    <asp:SqlDataSource ID="datasrcRegistrants" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ONLINE_REG_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ONLINE_REG_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT ENCODING_INFO.REG_NO, ENCODING_INFO.FULL_NAME, ENCODING_INFO.SEX, ENCODING_INFO.CITZ, ENCODING_INFO.B_DATE, ENCODING_INFO.EMAIL, ENCODING_INFO.DATE_CREATED, SCHED_APPNTMNT.LOC_CODE, SCHED_APPNTMNT.APPNT_DATE FROM ENCODING_INFO INNER JOIN SCHED_APPNTMNT ON SCHED_APPNTMNT.REG_NO = ENCODING_INFO.REG_NO ORDER BY ENCODING_INFO.DATE_CREATED DESC'></asp:SqlDataSource>
    <asp:SqlDataSource ID="datasrcCitizenship" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ONLINE_REG_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ONLINE_REG_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM COUNTRIES'></asp:SqlDataSource>
    <asp:SqlDataSource ID="datasrcOffices" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ONLINE_REG_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ONLINE_REG_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM OFFICES'></asp:SqlDataSource>
</asp:Content>
