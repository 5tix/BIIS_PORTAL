<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ListEservices.aspx.cs" Inherits="BIIS_PORTAL.eServices_report.ListEservices" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script>
        function toolbarclick_travel(s, e) {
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
    <dx:ASPxTimer ID="callbackTimer" ClientInstanceName="callbackTimer" runat="server" Interval="60000">
        <ClientSideEvents Tick="function(s, e) { ASPxGridViewRpsrcreport.Refresh();  ASPxGridViewVisaMainreport.Refresh();}" />
    </dx:ASPxTimer>
    <h3 style="text-align: center">List of Online Applicant</h3>

    <%--<div class="row container">--%>
    <div id="divMain">
        <dx:ASPxPageControl ID="ASPxPageControlMain1" ClientIDMode="Predictable" EnableTabScrolling="true" ClientInstanceName="ASPxPageControlMain1" runat="server" TabPosition="Left" Width="100%">
            <TabPages>
                <dx:TabPage Name="TabRpsrc" Text="RPSRC">
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:ASPxGridViewExporter ID="Export_ASPxGridViewRpsrcreport" GridViewID="ASPxGridViewRpsrcreport" ExportSelectedRowsOnly="true" FileName="Rpsrcreport" ExportEmptyDetailGrid="false" runat="server"></dx:ASPxGridViewExporter>


                            <dx:ASPxGridView ID="ASPxGridViewRpsrcreport" runat="server" Border-BorderStyle="None" BorderBottom-BorderColor="Transparent" Width="100%" Settings-GridLines="Horizontal" ClientInstanceName="ASPxGridViewRpsrcreport" AutoGenerateColumns="False" KeyFieldName="ID" OnToolbarItemClick="ASPxGridViewRpsrcreport_ToolbarItemClick" OnLoad="ASPxGridViewRpsrcreport_Load">
                                
                                <ClientSideEvents ToolbarItemClick="toolbarclick_travel" />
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
                                <SettingsSearchPanel CustomEditorID="txtSearchRpsrc" />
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
                                                    <dx:ASPxButtonEdit ID="txtSearchRpsrc" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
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
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>

                                <Columns>
                                    <dx:GridViewCommandColumn Width="10px" SelectAllCheckboxMode="Page" ShowSelectCheckbox="true" VisibleIndex="0"></dx:GridViewCommandColumn>
                                    <dx:GridViewDataTextColumn Width="50px" FieldName="ID" Caption="ID" ReadOnly="True" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="StatusDisplay" Caption="STATUS" ReadOnly="True" Visible="true" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="REF_NO" Caption="REF_NO" ReadOnly="True" Visible="true" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="SSRN" CellStyle-Font-Bold="true" Caption="SSRN" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="ICARD_NO" CellStyle-Font-Bold="true" Caption="ICARD_NO" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="ISSUE_DATE" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy h:mm:ss tt" CellStyle-Font-Bold="true" Caption="ISSUE_DATE" VisibleIndex="3">
                                        <SettingsHeaderFilter Mode="CheckedList">
                                        </SettingsHeaderFilter>
                                        <Settings AllowHeaderFilter="True" />
                                    </dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="RPSRCNO" CellStyle-Font-Bold="true" Caption="RPSRCNO" VisibleIndex="4">
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="RPSRC_EXPIRY" CellStyle-Font-Bold="true" Caption="RPSRC_EXPIRY" VisibleIndex="4">
                                    </dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="ECCCENO" Caption="ECCCENO" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="ECCCE_EXPIRY" Caption="ECCCE_EXPIRY" VisibleIndex="6"></dx:GridViewDataDateColumn>
                                    <dx:GridViewDataDateColumn FieldName="ECCCE_EXPIRY" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy h:mm:ss tt" CellStyle-Font-Bold="true" Caption="ECCCE_EXPIRY" VisibleIndex="6">
                                        <SettingsHeaderFilter Mode="CheckedList">
                                        </SettingsHeaderFilter>
                                        <Settings AllowHeaderFilter="True" />
                                    </dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="LASTNAME" CellStyle-Font-Bold="true" Caption="LASTNAME" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="FIRSTNAME" Caption="FIRSTNAME" VisibleIndex="8">
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="BIRTHDATE" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" CellStyle-Font-Bold="true" Caption="BIRTHDATE" VisibleIndex="9">
                                        <SettingsHeaderFilter Mode="CheckedList">
                                        </SettingsHeaderFilter>
                                        <Settings AllowHeaderFilter="True" />
                                    </dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="CITIZENSHIP" Caption="CITIZENSHIP" VisibleIndex="10"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="SEX" Caption="SEX" VisibleIndex="11"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="PASSPORT_NO" Caption="PASSPORT_NO" VisibleIndex="12"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="CREATED" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" SortOrder="Descending" CellStyle-Font-Bold="true" Caption="CREATED" VisibleIndex="13">
                                        <SettingsHeaderFilter Mode="CheckedList">
                                        </SettingsHeaderFilter>
                                        <Settings AllowHeaderFilter="True" />
                                    </dx:GridViewDataDateColumn>
                                </Columns>
                                <Templates>
                                    <%--<StatusBar>
                                        <span id="lblRpsrcElapsed" class=" fa-clock-o   badge"></span>
                                    </StatusBar>--%>
                                    <EmptyDataRow>
                                        <%if (ASPxGridViewRpsrcreport.JSProperties.Any(a => a.Key == "cpError"))
                                            { %>

                                        <h6 style="color: red;"><%= ASPxGridViewRpsrcreport.JSProperties["cpError"] %></h6>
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

                <dx:TabPage Name="TabVisaMain" Text="VISAMAIN">

                    <ContentCollection>
                        <dx:ContentControl>


                            <dx:ASPxGridViewExporter ID="Export_ASPxGridViewVisaMainreport" GridViewID="ASPxGridViewVisaMainreport" ExportSelectedRowsOnly="true" FileName="VisaMainreport" ExportEmptyDetailGrid="false" runat="server"></dx:ASPxGridViewExporter>


                            <dx:ASPxGridView ID="ASPxGridViewVisaMainreport" runat="server" Border-BorderStyle="None" BorderBottom-BorderColor="Transparent" Width="100%" Settings-GridLines="Horizontal" ClientInstanceName="ASPxGridViewVisaMainreport" AutoGenerateColumns="False" OnToolbarItemClick="ASPxGridViewVisaMainreport_ToolbarItemClick" KeyFieldName="REF_NO" OnLoad="ASPxGridViewVisaMainreport_Load">
                               
                                <ClientSideEvents ToolbarItemClick="toolbarclick_travel" />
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
                                <SettingsSearchPanel CustomEditorID="txtSearchVisaMain" />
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
                                                    <dx:ASPxButtonEdit ID="txtSearchVisaMain" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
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
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                                <Columns>
                                    <dx:GridViewCommandColumn Width="10px" SelectAllCheckboxMode="Page" ShowSelectCheckbox="true" VisibleIndex="0"></dx:GridViewCommandColumn>
                                    <dx:GridViewDataTextColumn Width="50px" FieldName="APP_ID" Caption="APP_ID" ReadOnly="True" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="StatusDisplay" Caption="STATUS" ReadOnly="True" Visible="true" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="REF_NO" Caption="REF_NO" ReadOnly="True" Visible="true" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="ISSUE_DATE" CellStyle-Font-Bold="true" Caption="ISSUE_DATE" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="VISA_TYPE" CellStyle-Font-Bold="true" Caption="VISA_TYPE" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="VISA_CATEGORY" CellStyle-Font-Bold="true" Caption="VISA_CATGORY" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="VISA_VALIDITY" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy h:mm:ss tt" CellStyle-Font-Bold="true" Caption="VISA_VALIDITY" VisibleIndex="5">
                                        <SettingsHeaderFilter Mode="CheckedList">
                                        </SettingsHeaderFilter>
                                        <Settings AllowHeaderFilter="True" />
                                    </dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="PASSPORT_NO" CellStyle-Font-Bold="true" Caption="PASSPORT_NO" VisibleIndex="6">
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="PASSPORT_EXP" Caption="PASSPORT_EXP" VisibleIndex="7"></dx:GridViewDataDateColumn>
                                    <dx:GridViewDataDateColumn FieldName="PASSPORT_EXP" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" CellStyle-Font-Bold="true" Caption="PASSPORT_EXP" VisibleIndex="8">
                                        <SettingsHeaderFilter Mode="CheckedList">
                                        </SettingsHeaderFilter>
                                        <Settings AllowHeaderFilter="True" />
                                    </dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="LASTNAME" Caption="LASTNAME" VisibleIndex="9"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="FIRSTNAME" CellStyle-Font-Bold="true" Caption="FIRSTNAME" VisibleIndex="10"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="MIDDLENAME" Caption="MIDDLENAME" VisibleIndex="11">
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="DOB" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" CellStyle-Font-Bold="true" Caption="BIRTHDATE" VisibleIndex="12">
                                        <SettingsHeaderFilter Mode="CheckedList">
                                        </SettingsHeaderFilter>
                                        <Settings AllowHeaderFilter="True" />
                                    </dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="GENDER" Caption="GENDER" VisibleIndex="13"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="CITIZENSHIP" Caption="CITIZENSHIP" VisibleIndex="14"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="CREATED" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" CellStyle-Font-Bold="true" Caption="CREATED" VisibleIndex="15">
                                        <SettingsHeaderFilter Mode="CheckedList">
                                        </SettingsHeaderFilter>
                                        <Settings AllowHeaderFilter="True" />
                                    </dx:GridViewDataDateColumn>
                                </Columns>
                                <Templates>
                                    <%--  <StatusBar>
                                        <span id="lblVisaMainElapsed" class=" fa-clock-o   badge"></span>
                                    </StatusBar>--%>
                                    <EmptyDataRow>
                                        <%if (ASPxGridViewVisaMainreport.JSProperties.Any(a => a.Key == "cpError"))
                                            { %>

                                        <h6 style="color: red;"><%= ASPxGridViewVisaMainreport.JSProperties["cpError"] %></h6>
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
    </div>
    <%-- </div>--%>
</asp:Content>
