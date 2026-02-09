<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="default.aspx.cs" Inherits="BIIS_PORTAL.eServices_report._default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">


    <h3 style="text-align: center">Online Reports</h3>

    <div class="row container">
        <div class="col s12">
            <div id="divMain">
                <div class="row">
                    <div class="col s12 m6 l4">
                        <dx:ASPxFormLayout Font-Bold="true" runat="server" Width="100%" CssClass="center-block">
                            <Items>
                                <dx:LayoutGroup Caption="" ColCount="4" GroupBoxStyle-Border-BorderStyle="None">
                                    <Items>
                                        <dx:LayoutItem Caption=" ">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer>
                                                    <dx:ASPxComboBox runat="server" AutoPostBack="false" ID="TRANSACTIONTYPE" Caption="TRANSACTION TYPE" AllowNull="true" Width="400px" ClientInstanceName="TRANSACTIONTYPE">
                                                        
                                                        <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                        <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                        <Items>
                                                            <dx:ListEditItem Text="ECC B (ONLINE)" Value="TECC B (ONLINE)" />
                                                            <dx:ListEditItem Text="VISA WAIVER (ONLINE)" Value="VISA WAIVER (ONLINE)" />
                                                        </Items>
                                                    </dx:ASPxComboBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption=" ">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer>
                                                    <dx:ASPxDateEdit ID="date_from" Caption="DATE FROM" ClientInstanceName="date_from" DisplayFormatString="dd MMM yyyy" EditFormatString="MM/dd/yyyy" NullText="MM/dd/yyyy" runat="server">
                                                        <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                        <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                    </dx:ASPxDateEdit>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption=" ">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer>
                                                    <dx:ASPxDateEdit ID="date_to" Caption="DATE TO" ClientInstanceName="date_to" DateRangeSettings-StartDateEditID="date_from" runat="server" DisplayFormatString="dd MMM yyyy" EditFormatString="MM/dd/yyyy" NullText="MM/dd/yyyy">
                                                        <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                        <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                    </dx:ASPxDateEdit>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption=" ">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer>
                                                    <dx:ASPxButton runat="server" ID="btn_search" AutoPostBack="false" Text="SEARCH">
                                                    </dx:ASPxButton>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                    </Items>
                                </dx:LayoutGroup>
                            </Items>
                        </dx:ASPxFormLayout>
                    </div>
                </div>
                <dx:ASPxPageControl ID="ASPxPageControlMain" ClientIDMode="Predictable" EnableTabScrolling="true" ClientInstanceName="ASPxPageControlMain" runat="server" TabPosition="Top" Width="100%">
                    <TabPages>
                        <dx:TabPage Name="Tab1" Text="FOR PAYMENTS">
                            <%--<TabImage Url="../assets/images/rolling.svg" Height="20px"></TabImage>--%>
                            <ContentCollection>
                                <dx:ContentControl>

                                    <dx:ASPxGridView runat="server" EnableRowsCache="true" Settings-GridLines="Horizontal" Caption="FOR PAYMENTS" ID="GRID_FOR_PAYMENT" Width="100%" KeyFieldName="APP_ID" DataSourceID="SQL_FOR_PAYMENTS" ClientInstanceName="GRID_FOR_PAYMENT">

                                        <EditFormLayoutProperties>
                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                            <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                        </EditFormLayoutProperties>
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                        <Settings ColumnMinWidth="90" />
                                        <SettingsCommandButton>
                                            <CancelButton Text=" Cancel">
                                                <Styles>
                                                    <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                </Styles>
                                            </CancelButton>
                                            <UpdateButton Text="Save">
                                                <Styles>
                                                    <Style CssClass="fa fa-save pull-right"></Style>
                                                </Styles>
                                            </UpdateButton>
                                        </SettingsCommandButton>
                                        <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                        <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" PageSize="10" Mode="ShowPager">
                                            <PageSizeItemSettings Position="Right" Visible="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <SettingsSearchPanel CustomEditorID="misc_search" />
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <Footer Font-Bold="true" Font-Names="Tahoma" Font-Size="Large"></Footer>
                                        </Styles>
                                        <Toolbars>
                                            <dx:GridViewToolbar Visible="true">
                                                <Items>
                                                    <dx:GridViewToolbarItem>
                                                        <Template>
                                                            <dx:ASPxButtonEdit ID="misc_search" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                        </Template>
                                                    </dx:GridViewToolbarItem>
                                                    <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                                        <Items>
                                                            <dx:GridViewToolbarItem Name="ExportToPDF" Text="&#xf1c1; PDF" DisplayMode="Text" />
                                                            <dx:GridViewToolbarItem Name="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                                            <dx:GridViewToolbarItem Name="ExportToXLS" Text="&#xf1c3; XLS" />
                                                        </Items>
                                                    </dx:GridViewToolbarItem>
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="APP_ID" Caption="APP_ID" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="LASTNAME" Caption="LASTNAME" VisibleIndex="1" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="FIRSTNAME" Caption="FIRSTNAME" SortOrder="Ascending" VisibleIndex="2" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="MIDDLENAME" Caption="MIDDLENAME" VisibleIndex="3" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="DOB" Caption="DOB" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" VisibleIndex="4" Visible="true"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="CITZ" Caption="CITZ" VisibleIndex="5" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="SEX" Caption="SEX" SortOrder="Ascending" VisibleIndex="6" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="PASSPORT_NO" Caption="PASSPORT_NO" VisibleIndex="7" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="OR_ID" Caption="OR_ID" SortOrder="Ascending" VisibleIndex="8" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="CREATED" Caption="CREATED" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" VisibleIndex="9" Visible="true"></dx:GridViewDataDateColumn>

                                        </Columns>
                                        <Settings ShowFooter="true" />
                                    </dx:ASPxGridView>



                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Name="Tab2" Text="FOR EVALUATION">
                            <%--<TabImage Url="../assets/images/rolling.svg" Height="20px"></TabImage>--%>
                            <ContentCollection>
                                <dx:ContentControl>

                                    <dx:ASPxGridView runat="server" EnableRowsCache="true" Settings-GridLines="Horizontal" Caption="FOR EVALUATION" ID="GRID_FOR_EVALUATION" Width="100%" KeyFieldName="APP_ID" DataSourceID="SQL_FOR_EVALUATION" ClientInstanceName="GRID_FOR_EVALUATION">

                                        <EditFormLayoutProperties>
                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                            <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                        </EditFormLayoutProperties>
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                        <Settings ColumnMinWidth="90" />
                                        <SettingsCommandButton>
                                            <CancelButton Text=" Cancel">
                                                <Styles>
                                                    <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                </Styles>
                                            </CancelButton>
                                            <UpdateButton Text="Save">
                                                <Styles>
                                                    <Style CssClass="fa fa-save pull-right"></Style>
                                                </Styles>
                                            </UpdateButton>
                                        </SettingsCommandButton>
                                        <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                        <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" PageSize="10" Mode="ShowPager">
                                            <PageSizeItemSettings Position="Right" Visible="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <SettingsSearchPanel CustomEditorID="misc_search" />
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <Footer Font-Bold="true" Font-Names="Tahoma" Font-Size="Large"></Footer>
                                        </Styles>
                                        <Toolbars>
                                            <dx:GridViewToolbar Visible="true">
                                                <Items>
                                                    <dx:GridViewToolbarItem>
                                                        <Template>
                                                            <dx:ASPxButtonEdit ID="misc_search" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                        </Template>
                                                    </dx:GridViewToolbarItem>
                                                    <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                                        <Items>
                                                            <dx:GridViewToolbarItem Name="ExportToPDF" Text="&#xf1c1; PDF" DisplayMode="Text" />
                                                            <dx:GridViewToolbarItem Name="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                                            <dx:GridViewToolbarItem Name="ExportToXLS" Text="&#xf1c3; XLS" />
                                                        </Items>
                                                    </dx:GridViewToolbarItem>
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="APP_ID" Caption="APP_ID" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="LASTNAME" Caption="LASTNAME" VisibleIndex="1" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="FIRSTNAME" Caption="FIRSTNAME" SortOrder="Ascending" VisibleIndex="2" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="MIDDLENAME" Caption="MIDDLENAME" VisibleIndex="3" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="DOB" Caption="DOB" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" VisibleIndex="4" Visible="true"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="CITZ" Caption="CITZ" VisibleIndex="5" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="SEX" Caption="SEX" SortOrder="Ascending" VisibleIndex="6" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="PASSPORT_NO" Caption="PASSPORT_NO" VisibleIndex="7" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="OR_ID" Caption="OR_ID" SortOrder="Ascending" VisibleIndex="8" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="CREATED" Caption="CREATED" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" VisibleIndex="9" Visible="true"></dx:GridViewDataDateColumn>

                                        </Columns>
                                        <Settings ShowFooter="true" />
                                    </dx:ASPxGridView>

                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Name="Tab3" Text="COMPLETED">
                            <%--<TabImage Url="../assets/images/rolling.svg" Height="20px"></TabImage>--%>
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView runat="server" EnableRowsCache="true" Settings-GridLines="Horizontal" Caption="COMPLETED" ID="GRID_FOR_COMPLETED" Width="100%" KeyFieldName="APP_ID" DataSourceID="SQL_COMPLETED" ClientInstanceName="GRID_FOR_COMPLETED">

                                        <EditFormLayoutProperties>
                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                            <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                        </EditFormLayoutProperties>
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                        <Settings ColumnMinWidth="90" />
                                        <SettingsCommandButton>
                                            <CancelButton Text=" Cancel">
                                                <Styles>
                                                    <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                </Styles>
                                            </CancelButton>
                                            <UpdateButton Text="Save">
                                                <Styles>
                                                    <Style CssClass="fa fa-save pull-right"></Style>
                                                </Styles>
                                            </UpdateButton>
                                        </SettingsCommandButton>
                                        <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                        <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" PageSize="10" Mode="ShowPager">
                                            <PageSizeItemSettings Position="Right" Visible="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <SettingsSearchPanel CustomEditorID="misc_search" />
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                            <Footer Font-Bold="true" Font-Names="Tahoma" Font-Size="Large"></Footer>
                                        </Styles>
                                        <Toolbars>
                                            <dx:GridViewToolbar Visible="true">
                                                <Items>
                                                    <dx:GridViewToolbarItem>
                                                        <Template>
                                                            <dx:ASPxButtonEdit ID="misc_search" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                        </Template>
                                                    </dx:GridViewToolbarItem>
                                                    <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                                        <Items>
                                                            <dx:GridViewToolbarItem Name="ExportToPDF" Text="&#xf1c1; PDF" DisplayMode="Text" />
                                                            <dx:GridViewToolbarItem Name="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                                            <dx:GridViewToolbarItem Name="ExportToXLS" Text="&#xf1c3; XLS" />
                                                        </Items>
                                                    </dx:GridViewToolbarItem>
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="APP_ID" Caption="APP_ID" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="LASTNAME" Caption="LASTNAME" VisibleIndex="1" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="FIRSTNAME" Caption="FIRSTNAME" SortOrder="Ascending" VisibleIndex="2" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="MIDDLENAME" Caption="MIDDLENAME" VisibleIndex="3" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="DOB" Caption="DOB" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" VisibleIndex="4" Visible="true"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="CITZ" Caption="CITZ" VisibleIndex="5" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="SEX" Caption="SEX" SortOrder="Ascending" VisibleIndex="6" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="PASSPORT_NO" Caption="PASSPORT_NO" VisibleIndex="7" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="OR_ID" Caption="OR_ID" SortOrder="Ascending" VisibleIndex="8" Visible="true"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="CREATED" Caption="CREATED" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" VisibleIndex="9" Visible="true"></dx:GridViewDataDateColumn>
                                        </Columns>
                                        <Settings ShowFooter="true" />
                                    </dx:ASPxGridView>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                    </TabPages>
                </dx:ASPxPageControl>
            </div>
        </div>
    </div>


    <asp:SqlDataSource runat="server" ID="SQL_FOR_PAYMENTS" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT APP_PROFILES.LASTNAME, APP_PROFILES.FIRSTNAME,APP_PROFILES.MIDDLENAME, APP_PROFILES.DOB,APP_PROFILES.CITZ,APP_PROFILES.SEX,APP_PROFILES.PASSPORT_NO,APP_PROFILES.CREATED, APPS.OR_ID FROM APP_PROFILES FULL OUTER JOIN APPS ON APP_PROFILES.PROFILE_ID = APPS.PROFILE_ID WHERE APP_NAME = '' AND STATUS = '5'"></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="SQL_FOR_EVALUATION" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT APP_PROFILES.LASTNAME, APP_PROFILES.FIRSTNAME,APP_PROFILES.MIDDLENAME, APP_PROFILES.DOB,APP_PROFILES.CITZ,APP_PROFILES.SEX,APP_PROFILES.PASSPORT_NO,APP_PROFILES.CREATED, APPS.OR_ID FROM APP_PROFILES FULL OUTER JOIN APPS ON APP_PROFILES.PROFILE_ID = APPS.PROFILE_ID WHERE APP_NAME = 'ECC B (ONLINE)' AND STATUS = '3'"></asp:SqlDataSource>


    <asp:SqlDataSource runat="server" ID="SQL_COMPLETED" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT APP_PROFILES.LASTNAME, APP_PROFILES.FIRSTNAME,APP_PROFILES.MIDDLENAME, APP_PROFILES.DOB,APP_PROFILES.CITZ,APP_PROFILES.SEX,APP_PROFILES.PASSPORT_NO,APP_PROFILES.CREATED, APPS.OR_ID FROM APP_PROFILES FULL OUTER JOIN APPS ON APP_PROFILES.PROFILE_ID = APPS.PROFILE_ID WHERE APP_NAME = 'ECC B (ONLINE)' AND STATUS = '69'"></asp:SqlDataSource>

</asp:Content>
