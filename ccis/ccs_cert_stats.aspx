<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ccs_cert_stats.aspx.cs" Inherits="BIIS_PORTAL.ccis.ccs_cert_stats" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script>
        function search(s, e) {
            ASPxGridViewTravel.PerformCallback();
            //TabSetImage(ASPxPageControlMain.GetTabByName('TabTravel'), '../assets/images/rolling.svg');
        }
        function Grid_EndCallback(s, e) {
            if (s.name.includes('Travel')) {

                var count = s.cpRecordCount;
                var error = s.cpError;
                var t = ASPxPageControlMain.GetTabByName('TabTravel');

                t.SetText('TRAVEL [' + count + ']');

                TabSetImage(t, '../assets/images/Apply_32x32.png');
                if (error != null) {
                    t.SetText('TRAVEL');
                    TabSetImage(t, '../assets/images/Cancel_32x32.png');
                }
                End(travelStartTime, 'lblTravelElapsed');
            }
        }
        function get_travel_id(s, e) {
            cb_gettravel_id.PerformCallback();
        }
        function cb_print_cert(s, e) {

            var reportPath = 'ccs_print_cert.aspx'
            popup_atbo.Show();
            popup_atbo.SetContentUrl(reportPath);
            {
                popup_atbo.Hide();
            }
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <br />
    <br />
    <div class="row container">
        <div class="col m6 offset-m3 s12">
            <h3 style="text-align: center">Travel Verification</h3>
            <h6 style="text-align: center">Note: The current version, you may use a person name or passport number as your search parameters. </h6>

            <div class="row ">
                <div class="col l10 m4 s6">
                    <dx:ASPxTextBox runat="server" ID="applic_txt" AutoPostBack="false" ClientInstanceName="applic_txt" Font-Bold="true" NullText="Search here...." Font-Size="Large" NullTextStyle-Font-Italic="true" Width="100%">
                    </dx:ASPxTextBox>
                </div>
                <div class="col l2 m4 s6">
                    <dx:ASPxButton runat="server" ID="cmdSearch" ClientInstanceName="cmdSearch" Height="60px" Text="SEARCH" Width="30%" AutoPostBack="false">
                        <ClientSideEvents Click="search" />
                    </dx:ASPxButton>
                </div>
            </div>
        </div>
    </div>

    <dx:ASPxPopupControl HeaderText="PRINT ATBO" Font-Names="NewsCycle" CssClass="popup-panel" ScrollBars="None" Width="800" Height="700" AutoUpdatePosition="true" AllowResize="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ID="ASPxPopupControl1" ClientInstanceName="popup_atbo" runat="server" CloseAction="OuterMouseClick" ShowHeader="false" CloseOnEscape="true">
        <HeaderStyle CssClass="popup-header" />
    </dx:ASPxPopupControl>

    <dx:ASPxCallback runat="server" ID="cb_gettravel_id" ClientInstanceName="cb_gettravel_id" OnCallback="cb_gettravel_id_Callback">
        <ClientSideEvents CallbackComplete="cb_print_cert" />
    </dx:ASPxCallback>
    <div class="row container">
    </div>

    <dx:ASPxPageControl ID="ASPxPageControlMain" ClientIDMode="Predictable" EnableTabScrolling="true" ClientInstanceName="ASPxPageControlMain" runat="server" TabPosition="Left" Width="100%">
        <TabPages>
            <dx:TabPage Name="Tab1" Text="TRAVEL">

                <ContentCollection>
                    <dx:ContentControl>

                        <dx:ASPxGridView ID="ASPxGridViewTravel" runat="server" Border-BorderStyle="None" BorderBottom-BorderColor="Transparent" Width="100%" Settings-GridLines="Horizontal" ClientInstanceName="ASPxGridViewTravel" AutoGenerateColumns="False" KeyFieldName="TRAVEL_ID" OnCustomCallback="ASPxGridViewTravel_CustomCallback">
                            <Images>
                                <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                            </Images>
                            <SettingsLoadingPanel ImagePosition="Top" />
                            <EditFormLayoutProperties>
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                <SettingsItemCaptions VerticalAlign="Middle" />
                            </EditFormLayoutProperties>
                            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                            <SettingsEditing EditFormColumnCount="2"></SettingsEditing>
                            <SettingsDataSecurity AllowDelete="false" AllowEdit="false" AllowInsert="false" />
                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                            </SettingsPager>
                            <SettingsSearchPanel CustomEditorID="txtSearchTravel" />
                            <Styles>
                                <AlternatingRow Enabled="True">
                                </AlternatingRow>
                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                <LoadingPanel CssClass="GridLoading"></LoadingPanel>
                            </Styles>
                            <Toolbars>
                                <dx:GridViewToolbar Visible="true">
                                    <Items>
                                        <dx:GridViewToolbarItem>
                                            <Template>
                                                <dx:ASPxButtonEdit ID="txtSearchTravel" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                            </Template>
                                        </dx:GridViewToolbarItem>
                                        <dx:GridViewToolbarItem Text="&#xf0c7;" BeginGroup="true">
                                            <Items>
                                                <dx:GridViewToolbarItem Name="ExportToPDF" Text="&#xf1c1; PDF" DisplayMode="Text" />
                                                <dx:GridViewToolbarItem Name="ExportToXLSX" Text="&#xf1c3; XLSX" />
                                                <dx:GridViewToolbarItem Name="ExportToXLS" Text="&#xf1c3; XLS" />
                                            </Items>
                                        </dx:GridViewToolbarItem>
                                        <dx:GridViewToolbarItem BeginGroup="true">
                                            <Template>
                                                <dx:ASPxButton runat="server" AutoPostBack="false" CssClass="transparent" AllowFocus="false" ForeColor="GrayText" Height="65px" Text="&#xf02f; PRINT RECORDS">
                                                    <ClientSideEvents Click="get_travel_id" />
                                                </dx:ASPxButton>
                                            </Template>
                                        </dx:GridViewToolbarItem>
                                    </Items>
                                </dx:GridViewToolbar>
                            </Toolbars>
                            <Columns>
                                <dx:GridViewCommandColumn Width="10px" SelectAllCheckboxMode="Page" ShowSelectCheckbox="true" VisibleIndex="0"></dx:GridViewCommandColumn>
                                <dx:GridViewDataTextColumn VisibleIndex="1" Caption="&#xf085;">
                                    <DataItemTemplate>
                                        <a href="../cqss/travel_image_print.aspx?TRAVEL_ID=<%# Container.KeyValue %>" target="_blank">IMAGE</a>
                                    </DataItemTemplate>
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn Width="50px" FieldName="TRAVEL_ID" Caption="Travel Id" ReadOnly="True" Visible="false" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="LASTNAME" CellStyle-Font-Bold="true" Caption="Last Name" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="GIVENNAME" CellStyle-Font-Bold="true" Caption="Given Name" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="MIDDLENAME" CellStyle-Font-Bold="true" Caption="Middle Name" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="BDATE" CellStyle-Font-Bold="true" Caption="Dob" VisibleIndex="6">
                                    <SettingsHeaderFilter Mode="CheckedList">
                                    </SettingsHeaderFilter>
                                    <Settings AllowHeaderFilter="True" />
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="GENDER" Caption="Sex" VisibleIndex="7"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataDateColumn FieldName="CTRY_CITZ" Caption="Citz" VisibleIndex="8"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataDateColumn FieldName="TRAVEL_TYPE" CellStyle-Font-Bold="true" Caption="Travel Type" VisibleIndex="9"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataDateColumn FieldName="TRAVEL_DATE" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy h:mm:ss tt" SortOrder="Descending" Caption="Travel Date" VisibleIndex="10">
                                    <SettingsHeaderFilter Mode="DateRangeCalendar"></SettingsHeaderFilter>
                                </dx:GridViewDataDateColumn>
                                <dx:GridViewDataTextColumn FieldName="ADMIT_STATUS" Caption="Admit Status" VisibleIndex="11"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="TRAVEL_PORT" Caption="Port" VisibleIndex="12"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="FLIGHT_NO" Caption="Flight No" VisibleIndex="13"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="ORIGIN" Caption="Origin" VisibleIndex="14"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="DESTINATION" Caption="Destination" VisibleIndex="15"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="TRAVEL_DOC_NUM" Caption="Travel Doc" VisibleIndex="16"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="PRIMARY_OFFICER" Caption="PRIMARY_OFFICER" VisibleIndex="17"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="PRIMARY_NOTES" Caption="PRIMARY_NOTES" Visible="false" VisibleIndex="22"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="SECONDARY_OFFICER" Caption="SECONDARY_OFFICER" Visible="false" VisibleIndex="19"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="SECONDARY_NOTES" Caption="SECONDARY_NOTES" Visible="false" VisibleIndex="23"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="DIS_SECONDARY_OFFICER" Caption="DIS_SECONDARY_OFFICER" Visible="false" VisibleIndex="18"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="DIS_SECONDARY_NOTES" Caption="DIS_SECONDARY_NOTES" Visible="false" VisibleIndex="24"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="TCEU_SECONDARY_OFFICER" Caption="TCEU_SECONDARY_OFFICER" Visible="false" VisibleIndex="20"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="TCEU_SECONDARY_NOTES" Caption="TCEU_SECONDARY_NOTES" Visible="false" VisibleIndex="25"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="SUPERVISOR_OR_REFERRED_TO" Caption="SUPERVISOR_OR_REFERRED_TO" Visible="false" VisibleIndex="21"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="DataSource" AdaptivePriority="10" Visible="false" Caption="DS" VisibleIndex="26"></dx:GridViewDataTextColumn>
                            </Columns>
                            <Templates>
                                <StatusBar>
                                    <span id="lblTravelElapsed" class=" fa-clock-o   badge"></span>
                                </StatusBar>
                                <EmptyDataRow>
                                    <%if (ASPxGridViewTravel.JSProperties.Any(a => a.Key == "cpError"))
                                        { %>

                                    <h6 style="color: red;"><%= ASPxGridViewTravel.JSProperties["cpError"] %></h6>
                                    <%}
                                        else
                                        { %>
                                    <h4>No Result Found</h4>

                                    <%} %>
                                </EmptyDataRow>
                            </Templates>
                        </dx:ASPxGridView>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
        </TabPages>
    </dx:ASPxPageControl>
</asp:Content>
