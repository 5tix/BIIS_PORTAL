<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="default.aspx.cs" Inherits="BIIS_PORTAL.cqss.cqss" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

    <style>
        .GridLoading {
            max-width: 500px;
        }
    </style>
     <script src="Interpol/Interpol.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <script>
        function TabSetImage(t, uri) {
            t.SetImageUrl(uri);
            t.SetActiveImageUrl(uri);
        }
        function Grid_EndCallback(s, e) {

            if (s.name.includes('ARPS')) {
                var count = s.cpRecordCount;
                var error = s.cpError;
                var t = ASPxPageControlMain.GetTabByName('TabArps');

                t.SetText('ARPS [' + count + ']');
                TabSetImage(t, '../assets/images/Apply_32x32.png');

                if (error != null) {
                    t.SetText('ARPS');
                    TabSetImage(t, '../assets/images/Cancel_32x32.png');
                }
                End(arpsStartTime, 'lblARPSElapsed');
            }
            else if (s.name.includes('Dero')) {
                var count = s.cpRecordCount;
                var error = s.cpError;
                var t = ASPxPageControlMain.GetTabByName('TabDero');

                t.SetText('DERO [' + count + ']');

                TabSetImage(t, '../assets/images/Apply_32x32.png');

                if (error != null) {
                    t.SetText('DERO');
                    TabSetImage(t, '../assets/images/Cancel_32x32.png');
                }
                End(deroStartTime, 'lblDeroElapsed');
            }

            else if (s.name.includes('Travel')) {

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

            else if (s.name.includes('Vims')) {
                var count = s.cpRecordCount;
                var error = s.cpError;
                var t = ASPxPageControlMain.GetTabByName('TabVims');

                t.SetText('VIMS [' + count + ']');
                TabSetImage(t, '../assets/images/Apply_32x32.png');

                if (error != null) {
                    t.SetText('VIMS');
                    TabSetImage(t, '../assets/images/Cancel_32x32.png');
                }
                End(vimsStartTime, 'lblVimsElapsed');
            }
            else if (s.name.includes('Annual')) {
                var count = s.cpRecordCount;
                var error = s.cpError;
                var t = ASPxPageControlMain.GetTabByName('TabAnnual');

                t.SetText('ANNUAL 2022 [' + count + ']');
                TabSetImage(t, '../assets/images/Apply_32x32.png');

                if (error != null) {
                    t.SetText('ANNUAL');
                    TabSetImage(t, '../assets/images/Cancel_32x32.png');
                }
                End(annualStartTime, 'lblAnnualElapsed');
            }
            else if (s.name.includes('Drvs')) {
                var count = s.cpRecordCount;
                var error = s.cpError;
                var t = ASPxPageControlMain.GetTabByName('TabDrvs');

                t.SetText('DRVS [' + count + ']');
                TabSetImage(t, '../assets/images/Apply_32x32.png');

                if (error != null) {
                    t.SetText('DRVS');
                    TabSetImage(t, '../assets/images/Cancel_32x32.png');
                }
                End(drvsStartTime, 'lblDrvsElapsed');
            }
        }

        function Search() {

            /* If for no user group */

            if (!ASPxClientEdit.ValidateGroup(null))
                return;
            document.getElementById("divMain").classList.remove("hide");
            ASPxGridViewARPS.PerformCallback('search');
            TabSetImage(ASPxPageControlMain.GetTabByName('TabArps'), '../assets/images/rolling.svg');

            ASPxGridViewDero.PerformCallback('search');
            TabSetImage(ASPxPageControlMain.GetTabByName('TabDero'), '../assets/images/rolling.svg');

            ASPxGridViewTravel.PerformCallback('search');
            TabSetImage(ASPxPageControlMain.GetTabByName('TabTravel'), '../assets/images/rolling.svg');

            ASPxGridView_Vims.PerformCallback('search');
            TabSetImage(ASPxPageControlMain.GetTabByName('TabVims'), '../assets/images/rolling.svg');

            ASPxGridView_Annual.PerformCallback('search');
            TabSetImage(ASPxPageControlMain.GetTabByName('TabAnnual'), '../assets/images/rolling.svg');

            ASPxGridView_Drvs.PerformCallback('search');
            TabSetImage(ASPxPageControlMain.GetTabByName('TabDrvs'), '../assets/images/rolling.svg');
        }
    </script>
    <script>
        var arpsStartTime, travelStartTime, deroStartTime, vimsStartTime, annualStartTime, drvsStartTime;

        function ARPSStart() {
            arpsStartTime = new Date();
        }

        function TravelStart() {
            travelStartTime = new Date();
        }

        function DeroStart() {
            deroStartTime = new Date();
        }

        function VimsStart() {
            vimsStartTime = new Date();
        }

        function AnnualStart() {
            annualStartTime = new Date();
        }

        function DrvsStart() {
            drvsStartTime = new Date();
        }

        function End(startTime, type) {

            var endTime = new Date();
            var timeDiff = endTime - startTime; //in ms
            timeDiff /= 1000;  // strip the ms
            var seconds = Math.round(timeDiff); // get seconds 

            document.getElementById(type).innerText = timeDiff + 'ms';
        }
        ///// dero reason of printing
        function print_dero(s, e) {
            popup_purpose_dero.Show();
        }
        function print_dero_afterreason(s, e) {
            if (ASPxClientEdit.ValidateGroup('single_detail')) {
                cbDeroCert.PerformCallback();
                {
                    ASPxClientEdit.ClearEditorsInContainerById("dero_clear");
                    popup_purpose_dero.Hide();
                }
            }
        }
        ///// travel reason of printing
        function print_travel(s, e) {
            popup_purpose_travel.Show();
        }
        function print_travel_afterreason(s, e) {
            if (ASPxClientEdit.ValidateGroup('single_detail')) {
                cbTravelCert.PerformCallback();
                {
                    ASPxClientEdit.ClearEditorsInContainerById("travel_clear");
                    popup_purpose_travel.Hide();
                }
            }
        }
        function travel_pop(s, e) {
            var reportPath = 'TravelCertificate.aspx'
            popupCertificate.Show();
            popupCertificate.SetContentUrl(reportPath);
            {
                popupCertificate.Hide();

            }
        }
        function dero_pop(s, e) {
            var reportPath = 'DeroCertificate.aspx'
            popupCertificate.Show();
            popupCertificate.SetContentUrl(reportPath);
            {
                popupCertificate.Hide();
            }
        }
        function toolbarclick_travel(s, e) {
            if (Export(e.item.name)) {
                e.processOnServer = true;
                e.usePostBack = true;
            }
        }
        /////////////////////////////vims
        function print_vimsdetails(s, e) {
            print_vims.PerformCallback();
        }
        function cb_print_vims(s, e) {
            var reportPath = 'print_vimsDetails.aspx'
            popupCertificate.Show();
            popupCertificate.SetContentUrl(reportPath);
            {
                popupCertificate.Hide();
            }
        }

        function Export(command) {
            return command == "ExportToPDF" || command == "ExportToXLSX" || command == "ExportToXLS";
        }

    </script>
    <dx:ASPxCallback ID="print_vims" runat="server" ClientInstanceName="print_vims" OnCallback="print_vims_Callback">
        <ClientSideEvents CallbackComplete="cb_print_vims" />
    </dx:ASPxCallback>
    <dx:ASPxCallback ID="cbTravelCert" runat="server" ClientInstanceName="cbTravelCert" OnCallback="cbTravelCert_Callback">
        <ClientSideEvents CallbackComplete="travel_pop" />
    </dx:ASPxCallback>
    <dx:ASPxCallback ID="cbDeroCert" runat="server" ClientInstanceName="cbDeroCert" OnCallback="cbDeroCert_Callback">
        <ClientSideEvents CallbackComplete="dero_pop" />
    </dx:ASPxCallback>


    <div class="row">
        <div class="col s12">

            <dx:ASPxPageControl runat="server" Width="100%">
                <TabPages>
                    <dx:TabPage Text="Internal">
                        <ContentCollection>
                            <dx:ContentControl>

                                <h3 style="text-align: center">UNIFIED INFORMATION SYSTEM</h3>
                                <h6 style="text-align: center">Note: The current version, you may use a person name, identification number such as passport number and ssrn as your search parameters. </h6>
                                <br />
                                <div class="row">
                                    <div class="col m6 offset-m3 s12">
                                        <dx:ASPxButtonEdit runat="server" ID="txtSearchBox" ClientInstanceName="txtSearchBox" NullTextDisplayMode="UnfocusedAndFocused" NullText="Search here." Width="100%" AutoPostBack="false">
                                            <ValidationSettings ErrorDisplayMode="Text" Display="Dynamic">
                                                <RequiredField IsRequired="true" ErrorText="Required." />
                                            </ValidationSettings>
                                            <Buttons>
                                                <dx:EditButton Text="&#xf002;" />
                                            </Buttons>
                                            <ButtonStyle BackColor="#35B86B" Font-Size="X-Large" ForeColor="White"></ButtonStyle>
                                            <ClientSideEvents ButtonClick="function(s, e) { Search(); }" />
                                            <ClientSideEvents KeyPress="function(s,e){ if (event.keyCode === 13) { Search(); } }" />
                                        </dx:ASPxButtonEdit>
                                    </div>
                                </div>
                                <br />


                                <div id="divMain" class="hide">
                                    <dx:ASPxPageControl ID="ASPxPageControlMain" ClientIDMode="Predictable" EnableTabScrolling="true" ClientInstanceName="ASPxPageControlMain" runat="server" TabPosition="Left" Width="100%">
                                        <TabPages>
                                            <dx:TabPage Name="TabArps" Text="ARPS">
                                                <TabImage Url="../assets/images/rolling.svg" Height="20px"></TabImage>
                                                <ContentCollection>
                                                    <dx:ContentControl>
                                                        <dx:ASPxGridView ID="ASPxGridViewARPS" runat="server" Width="100%" Settings-GridLines="Horizontal" ClientInstanceName="ASPxGridViewARPS" AutoGenerateColumns="False" KeyFieldName="Id" OnCustomCallback="ASPxGridViewARPS_CustomCallback">
                                                            <ClientSideEvents EndCallback="Grid_EndCallback" />
                                                            <ClientSideEvents BeginCallback="function(s,e){ ARPSStart(); }" />
                                                            <Images>
                                                                <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                                            </Images>
                                                            <SettingsLoadingPanel ImagePosition="Top" />
                                                            <EditFormLayoutProperties>
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                            </EditFormLayoutProperties>
                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                            <Settings ColumnMinWidth="90" ShowStatusBar="Visible" />
                                                            <SettingsDataSecurity AllowDelete="false" AllowEdit="false" AllowInsert="false" />
                                                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                            </SettingsPager>
                                                            <SettingsSearchPanel CustomEditorID="txtSearchArps" />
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
                                                                                <dx:ASPxButtonEdit ID="txtSearchArps" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                                            </Template>
                                                                        </dx:GridViewToolbarItem>
                                                                        <dx:GridViewToolbarItem BeginGroup="true">
                                                                            <Template>
                                                                                <dx:ASPxButton runat="server" AutoPostBack="false" CssClass="transparent" ForeColor="GrayText" Height="65px" Text="&#xf02f; PRINT RECORDS">
                                                                                    <ClientSideEvents Click="" />
                                                                                </dx:ASPxButton>
                                                                            </Template>
                                                                        </dx:GridViewToolbarItem>
                                                                    </Items>
                                                                </dx:GridViewToolbar>
                                                            </Toolbars>
                                                            <Columns>
                                                                <dx:GridViewCommandColumn Visible="true" SelectAllCheckboxMode="Page" ShowSelectCheckbox="true" VisibleIndex="0"></dx:GridViewCommandColumn>
                                                                <dx:GridViewDataTextColumn VisibleIndex="9" Caption="&#xf085;">
                                                                    <DataItemTemplate>
                                                                        <a href="../arp/reports/profile1.aspx?Id=<%# Container.KeyValue %>" target="_blank">Report</a>
                                                                    </DataItemTemplate>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="Id" ReadOnly="True" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="SSRN" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="LastName" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="FirstName" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="MiddleName" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataDateColumn FieldName="BirthDate" VisibleIndex="5"></dx:GridViewDataDateColumn>
                                                                <dx:GridViewDataTextColumn FieldName="Sex" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="Citizenship" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="VisaStatus" VisibleIndex="8"></dx:GridViewDataTextColumn>
                                                            </Columns>
                                                            <Templates>
                                                                <StatusBar>
                                                                    <span id="lblARPSElapsed" class="fa-clock-o   badge"></span>
                                                                </StatusBar>
                                                                <EmptyDataRow>
                                                                    <%if (ASPxGridViewARPS.JSProperties.Any(a => a.Key == "cpError"))
                                                                        { %>
                                                                    <h6 style="color: red;"><%= ASPxGridViewARPS.JSProperties["cpError"] %></h6>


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

                                            <dx:TabPage Name="TabDero" Text="DERO">
                                                <TabImage Url="../assets/images/rolling.svg" Height="20px"></TabImage>
                                                <ContentCollection>
                                                    <dx:ContentControl>
                                                        <dx:ASPxGridView ID="ASPxGridViewDero" runat="server" Width="100%" ClientInstanceName="ASPxGridViewDero" AutoGenerateColumns="False" KeyFieldName="CTRL_NO" OnCustomCallback="ASPxGridViewDero_CustomCallback">
                                                            <ClientSideEvents EndCallback="Grid_EndCallback" />
                                                            <ClientSideEvents BeginCallback="function(s,e){ DeroStart(); }" />
                                                            <Images>
                                                                <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                                            </Images>
                                                            <EditFormLayoutProperties>
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                            </EditFormLayoutProperties>
                                                            <SettingsLoadingPanel ImagePosition="Top" />
                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                            <Settings ShowHeaderFilterButton="true" ShowStatusBar="Visible" />
                                                            <SettingsDataSecurity AllowDelete="false" AllowEdit="false" AllowInsert="false" />
                                                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                            </SettingsPager>
                                                            <SettingsSearchPanel CustomEditorID="txtSearchDero" />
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
                                                                                <dx:ASPxButtonEdit ID="txtSearchDero" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                                            </Template>
                                                                        </dx:GridViewToolbarItem>
                                                                        <dx:GridViewToolbarItem BeginGroup="true">
                                                                            <Template>
                                                                                <dx:ASPxButton runat="server" AutoPostBack="false" ID="ASA" ClientInstanceName="ASA" CssClass="transparent" ForeColor="GrayText" Height="65px" Text="&#xf02f; PRINT RECORDS">
                                                                                    <ClientSideEvents Click="print_dero" />
                                                                                </dx:ASPxButton>
                                                                            </Template>
                                                                        </dx:GridViewToolbarItem>
                                                                    </Items>
                                                                </dx:GridViewToolbar>
                                                            </Toolbars>
                                                            <Columns>
                                                                <dx:GridViewCommandColumn Visible="true" SelectAllCheckboxMode="Page" ShowSelectCheckbox="true" VisibleIndex="0"></dx:GridViewCommandColumn>
                                                                <dx:GridViewDataTextColumn FieldName="SCORE" Visible="true" Caption="Score" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="CTRL_NO" Visible="false" Caption="Ctrl No" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="DERO_TYPE" Caption="Type" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="SURNAME" CellStyle-Font-Bold="true" Caption="Surname" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="FIRSTNAME" CellStyle-Font-Bold="true" Caption="First Name" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="MIDDLENAME" CellStyle-Font-Bold="true" Caption="Middle Name" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataDateColumn FieldName="BIRTHDATE" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" CellStyle-Font-Bold="true" Caption="Dob" VisibleIndex="5">
                                                                    <SettingsHeaderFilter Mode="CheckedList">
                                                                    </SettingsHeaderFilter>
                                                                    <Settings AllowHeaderFilter="True" />
                                                                </dx:GridViewDataDateColumn>
                                                                <dx:GridViewDataDateColumn FieldName="SEX" Caption="Sex" VisibleIndex="6"></dx:GridViewDataDateColumn>
                                                                <dx:GridViewDataDateColumn FieldName="CITIZENSHIP" Caption="Citz" VisibleIndex="7"></dx:GridViewDataDateColumn>
                                                                <dx:GridViewDataTextColumn FieldName="PASSPORT_NO" Caption="Passport No" VisibleIndex="9"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataDateColumn FieldName="DOC_DATE" Visible="false"></dx:GridViewDataDateColumn>
                                                                <dx:GridViewDataTextColumn FieldName="CASE_NO" Caption="CASE NO"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="CASE_DESC" Caption="CASE DESC" Visible="true"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="CASE_AUTH" Caption="CASE AUTH"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="ORD_REF_NO" Caption="ORD REF NO"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="DAT_ENT" CellStyle-Font-Bold="true" Caption="DATE ENTERED">
                                                                    <SettingsHeaderFilter Mode="CheckedList">
                                                                    </SettingsHeaderFilter>
                                                                    <Settings AllowHeaderFilter="True" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataDateColumn FieldName="ORD_DATE" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" CellStyle-Font-Bold="true" Caption="ORD DATE">
                                                                    <SettingsHeaderFilter Mode="CheckedList">
                                                                    </SettingsHeaderFilter>
                                                                    <Settings AllowHeaderFilter="True" />
                                                                </dx:GridViewDataDateColumn>
                                                                <dx:GridViewDataTextColumn FieldName="ORD_BY" Visible="false"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="DERO_STATUS_DISPLAY_TEXT" Caption="STATUS" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="USERID" Caption="ENCODED BY" Visible="TRUE"></dx:GridViewDataTextColumn>
                                                            </Columns>
                                                            <Templates>
                                                                <StatusBar>
                                                                    <span id="lblDeroElapsed" class=" fa-clock-o badge "></span>
                                                                </StatusBar>
                                                                <EmptyDataRow>
                                                                    <%if (ASPxGridViewDero.JSProperties.Any(a => a.Key == "cpError"))
                                                                        { %>

                                                                    <h6 style="color: red;"><%= ASPxGridViewDero.JSProperties["cpError"] %></h6>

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

                                            <dx:TabPage Name="TabTravel" Text="TRAVEL">
                                                <TabImage Url="../assets/images/rolling.svg" Height="20px"></TabImage>
                                                <ContentCollection>
                                                    <dx:ContentControl>
                                                        <dx:ASPxGridViewExporter ID="expo_travel" GridViewID="ASPxGridViewTravel" ExportSelectedRowsOnly="true" FileName="TRAVE REPORT" ExportEmptyDetailGrid="false" runat="server"></dx:ASPxGridViewExporter>

                                                        <dx:ASPxGridView ID="ASPxGridViewTravel" runat="server" Border-BorderStyle="None" BorderBottom-BorderColor="Transparent" Width="100%" Settings-GridLines="Horizontal" ClientInstanceName="ASPxGridViewTravel" OnToolbarItemClick="ASPxGridViewTravel_ToolbarItemClick" AutoGenerateColumns="False" KeyFieldName="TRAVEL_ID" OnCustomCallback="ASPxGridViewTravel_CustomCallback">
                                                            <ClientSideEvents EndCallback="Grid_EndCallback" />
                                                            <ClientSideEvents BeginCallback="function(s,e){ TravelStart(); }" />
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
                                                                                <dx:ASPxButton runat="server" AutoPostBack="false" CssClass="transparent" ForeColor="GrayText" Height="65px" Text="&#xf02f; PRINT RECORDS">
                                                                                    <ClientSideEvents Click="print_travel" />
                                                                                </dx:ASPxButton>
                                                                            </Template>
                                                                        </dx:GridViewToolbarItem>
                                                                    </Items>
                                                                </dx:GridViewToolbar>
                                                            </Toolbars>

                                                            <Columns>
                                                                <dx:GridViewCommandColumn Width="10px" SelectAllCheckboxMode="Page" ShowSelectCheckbox="true" VisibleIndex="0"></dx:GridViewCommandColumn>
                                                                <dx:GridViewDataTextColumn VisibleIndex="16" Caption="&#xf085;">
                                                                    <DataItemTemplate>
                                                                        <a href="travel_image_print.aspx?TRAVEL_ID=<%# Container.KeyValue %>" target="_blank">IMAGE</a>
                                                                    </DataItemTemplate>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn Width="50px" FieldName="TRAVEL_ID" Caption="Travel Id" ReadOnly="True" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="LASTNAME" CellStyle-Font-Bold="true" Caption="Last Name" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="GIVENNAME" CellStyle-Font-Bold="true" Caption="Given Name" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="MIDDLENAME" CellStyle-Font-Bold="true" Caption="Middle Name" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataDateColumn FieldName="BDATE" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" CellStyle-Font-Bold="true" Caption="Dob" VisibleIndex="4">
                                                                    <SettingsHeaderFilter Mode="CheckedList">
                                                                    </SettingsHeaderFilter>
                                                                    <Settings AllowHeaderFilter="True" />
                                                                </dx:GridViewDataDateColumn>
                                                                <dx:GridViewDataDateColumn FieldName="GENDER" Caption="Sex" VisibleIndex="5"></dx:GridViewDataDateColumn>
                                                                <dx:GridViewDataDateColumn FieldName="CTRY_CITZ" Caption="Citz" VisibleIndex="6"></dx:GridViewDataDateColumn>
                                                                <dx:GridViewDataDateColumn FieldName="TRAVEL_TYPE" CellStyle-Font-Bold="true" Caption="Travel Type" VisibleIndex="7"></dx:GridViewDataDateColumn>
                                                                <dx:GridViewDataDateColumn FieldName="TRAVEL_DATE" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" SortOrder="Descending" Caption="Travel Date" VisibleIndex="8">
                                                                    <SettingsHeaderFilter Mode="DateRangeCalendar"></SettingsHeaderFilter>
                                                                </dx:GridViewDataDateColumn>
                                                                <dx:GridViewDataTextColumn FieldName="ADMIT_STATUS" Caption="Admit Status" VisibleIndex="9"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="TRAVEL_PORT" Caption="Port" VisibleIndex="10"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="FLIGHT_NO" Caption="Flight No" VisibleIndex="11"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="ORIGIN" Caption="Origin" VisibleIndex="12"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="DESTINATION" Caption="Destination" VisibleIndex="13"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="TRAVEL_DOC_NUM" Caption="Travel Doc" VisibleIndex="14"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="DataSource" AdaptivePriority="10" Caption="DS" VisibleIndex="15"></dx:GridViewDataTextColumn>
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

                                            <dx:TabPage Name="TabVims" Text="VIMS">
                                                <TabImage Url="../assets/images/rolling.svg" Height="20px"></TabImage>
                                                <ContentCollection>
                                                    <dx:ContentControl>
                                                        <%-- <h4 class="center red-text">&#xf071; &nbsp; Unavailable &nbsp; &#xf071;</h4>--%>
                                                        <dx:ASPxGridView ID="ASPxGridView_Vims" runat="server" Width="100%" Settings-GridLines="Horizontal" ClientInstanceName="ASPxGridView_Vims" KeyFieldName="APPLIC_ID" AutoGenerateColumns="False" OnToolbarItemClick="ASPxGridView_Vims_ToolbarItemClick" OnCustomCallback="ASPxGridView_Vims_CustomCallback">
                                                            <ClientSideEvents EndCallback="Grid_EndCallback" />
                                                            <ClientSideEvents BeginCallback="function(s,e){ VimsStart(); }" />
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
                                                            <SettingsSearchPanel CustomEditorID="txtSearchVims" />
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
                                                                                <dx:ASPxButtonEdit ID="txtSearchVims" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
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
                                                                                <%--<dx:ASPxButton runat="server" AutoPostBack="false" CssClass="transparent" ForeColor="GrayText" Height="65px" Text="&#xf02f; PRINT DETAILS">
                                                       <ClientSideEvents Click="print_vimsdetails" />
                                                    </dx:ASPxButton>--%>
                                                                            </Template>
                                                                        </dx:GridViewToolbarItem>
                                                                    </Items>
                                                                </dx:GridViewToolbar>
                                                            </Toolbars>
                                                            <Columns>
                                                                <dx:GridViewCommandColumn Width="10px" SelectAllCheckboxMode="Page" ShowSelectCheckbox="true" VisibleIndex="0"></dx:GridViewCommandColumn>
                                                                <dx:GridViewDataTextColumn VisibleIndex="16" Caption="&#xf085;">
                                                                    <DataItemTemplate>
                                                                        <a href="print_vimsDetails.aspx?APPLIC_ID=<%# Container.KeyValue %>" target="_blank">Report</a>
                                                                    </DataItemTemplate>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="APPLIC_ID" CellStyle-Font-Bold="true" Caption="APPLIC ID" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="LASTNAME" CellStyle-Font-Bold="true" Caption="LASTNAME" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="FIRSTNAME" CellStyle-Font-Bold="true" Caption="FIRSTNAME" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="MIDDLENAME" CellStyle-Font-Bold="true" Caption="MIDDLENAME" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataDateColumn FieldName="BDATE" CellStyle-Font-Bold="true" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" Caption="DATE OF BIRTH" VisibleIndex="5">
                                                                    <SettingsHeaderFilter Mode="CheckedList">
                                                                    </SettingsHeaderFilter>
                                                                    <Settings AllowHeaderFilter="True" />
                                                                </dx:GridViewDataDateColumn>
                                                                <dx:GridViewDataTextColumn FieldName="GENDER" CellStyle-Font-Bold="true" Caption="GENDER" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="CTRY_CITZ" CellStyle-Font-Bold="true" Caption="CITIZENSHIP" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataDateColumn FieldName="APPLIC_DESC" Caption="APPLIC TYPE" VisibleIndex="8"></dx:GridViewDataDateColumn>
                                                                <dx:GridViewDataDateColumn FieldName="ORDATE" Caption="OR DATE" VisibleIndex="8"></dx:GridViewDataDateColumn>
                                                            </Columns>
                                                            <Templates>
                                                                <StatusBar>
                                                                    <span id="lblVimsElapsed" class=" fa-clock-o badge"></span>
                                                                </StatusBar>
                                                                <EmptyDataRow>
                                                                    <%if (ASPxGridView_Vims.JSProperties.Any(a => a.Key == "cpError"))
                                                                        { %>

                                                                    <h6 style="color: red;"><%= ASPxGridView_Vims.JSProperties["cpError"] %></h6>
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

                                            <dx:TabPage Name="TabAnnual" Text="ANNUAL 2022">
                                                <TabImage Url="../assets/images/rolling.svg" Height="20px"></TabImage>
                                                <ContentCollection>
                                                    <dx:ContentControl>
                                                        <%-- <h4 class="center red-text">&#xf071; &nbsp; Unavailable &nbsp; &#xf071;</h4>--%>
                                                        <dx:ASPxGridView ID="ASPxGridView_Annual" runat="server" Width="100%" Settings-GridLines="Horizontal" ClientInstanceName="ASPxGridView_Annual" KeyFieldName="ID" AutoGenerateColumns="False" OnToolbarItemClick="ASPxGridView_Annual_ToolbarItemClick" OnCustomCallback="ASPxGridView_Annual_CustomCallback">
                                                            <ClientSideEvents EndCallback="Grid_EndCallback" />
                                                            <ClientSideEvents BeginCallback="function(s,e){ AnnualStart(); }" />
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
                                                            <SettingsSearchPanel CustomEditorID="txtSearchAnnual" />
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
                                                                                <dx:ASPxButtonEdit ID="txtSearchAnnual" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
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
                                                                                <%--<dx:ASPxButton runat="server" AutoPostBack="false" CssClass="transparent" ForeColor="GrayText" Height="65px" Text="&#xf02f; PRINT DETAILS">
                                                       <ClientSideEvents Click="print_vimsdetails" />
                                                    </dx:ASPxButton>--%>
                                                                            </Template>
                                                                        </dx:GridViewToolbarItem>
                                                                    </Items>
                                                                </dx:GridViewToolbar>
                                                            </Toolbars>
                                                            <Columns>
                                                                <dx:GridViewCommandColumn Width="10px" SelectAllCheckboxMode="Page" ShowSelectCheckbox="true" VisibleIndex="0"></dx:GridViewCommandColumn>
                                                                <dx:GridViewDataTextColumn VisibleIndex="16" Caption="&#xf085;">
                                                                    <DataItemTemplate>
                                                                        <a href="Annual_Report.aspx?ID=<%# Container.KeyValue %>" target="_blank">Report</a>
                                                                    </DataItemTemplate>
                                                                </dx:GridViewDataTextColumn>

                                                                <dx:GridViewDataTextColumn FieldName="ID" CellStyle-Font-Bold="true" Caption="APPLIC ID" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="ICARD_NO" CellStyle-Font-Bold="true" Caption="ICARD NO" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataDateColumn FieldName="VISA_TYPE" Caption="VISA TYPE" VisibleIndex="8"></dx:GridViewDataDateColumn>
                                                                <dx:GridViewDataTextColumn FieldName="LAST_NAME" CellStyle-Font-Bold="true" Caption="LASTNAME" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="FIRST_NAME" CellStyle-Font-Bold="true" Caption="FIRSTNAME" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="MIDDLE_NAME" CellStyle-Font-Bold="true" Caption="MIDDLENAME" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataDateColumn FieldName="DOB" CellStyle-Font-Bold="true" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" Caption="DATE OF BIRTH" VisibleIndex="5">
                                                                    <SettingsHeaderFilter Mode="CheckedList">
                                                                    </SettingsHeaderFilter>
                                                                    <Settings AllowHeaderFilter="True" />

                                                                </dx:GridViewDataDateColumn>
                                                                <dx:GridViewDataTextColumn FieldName="GENDER" CellStyle-Font-Bold="true" Caption="GENDER" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="COUNTRY_CITIZENSHIP" CellStyle-Font-Bold="true" Caption="CITIZENSHIP" VisibleIndex="7"></dx:GridViewDataTextColumn>

                                                                <%--<dx:GridViewDataDateColumn FieldName="OR_DATE" Caption="OR DATE" VisibleIndex="8"></dx:GridViewDataDateColumn>--%>
                                                            </Columns>
                                                            <Templates>
                                                                <StatusBar>
                                                                    <span id="lblAnnualElapsed" class=" fa-clock-o badge"></span>
                                                                </StatusBar>
                                                                <EmptyDataRow>
                                                                    <%if (ASPxGridView_Annual.JSProperties.Any(a => a.Key == "cpError"))
                                                                        { %>

                                                                    <h6 style="color: red;"><%= ASPxGridView_Annual.JSProperties["cpError"] %></h6>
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

                                            <%--    DERO IMAGE     --%>
                                            <dx:TabPage Name="TabDrvs" Text="DRVS (DERO IMAGES)">
                                                <TabImage Url="../assets/images/rolling.svg" Height="20px"></TabImage>
                                                <ContentCollection>
                                                    <dx:ContentControl>
                                                        <%--  <h4 class="center red-text">&#xf071; &nbsp; Unavailable &nbsp; &#xf071;</h4>--%>
                                                        <dx:ASPxGridView ID="ASPxGridView_Drvs" runat="server" Width="100%" Settings-GridLines="Horizontal" KeyFieldName="REFERENCE_NUMBER" OnCustomCallback="ASPxGridView_Drvs_CustomCallback" ClientInstanceName="ASPxGridView_Drvs" AutoGenerateColumns="False">
                                                            <ClientSideEvents EndCallback="Grid_EndCallback" />
                                                            <ClientSideEvents BeginCallback="function(s,e){ DrvsStart(); }" />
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
                                                            <SettingsSearchPanel CustomEditorID="txtSearchAnnual" />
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
                                                                                <dx:ASPxButtonEdit ID="txtSearchDRVS" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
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
                                                                <dx:GridViewDataTextColumn FieldName="SUBJECT_PROFILE" CellStyle-Font-Bold="true" Caption="SUBJECT PROFILE" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="FOLDER_NUMBER" CellStyle-Font-Bold="true" Caption="FOLDER NO" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="RECORD_TYPE" CellStyle-Font-Bold="true" Caption="RECORD TYPE" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="RECORD_SUB_TYPE" Caption="RECORD SUB TYPE" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="REFERENCE_NUMBER" CellStyle-Font-Bold="true" Caption="REFERENCE NO" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="NUMBER_OF_PAGES" CellStyle-Font-Bold="true" Caption="NUMBER OF PAGE" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="DOCUMENT_PATH" CellStyle-Font-Bold="true" Visible="false" Caption="DOCUMENT PATH" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn VisibleIndex="16" Caption="&#xf085;">
                                                                    <DataItemTemplate>
                                                                        <a href="travel_image_print.aspx?REFERENCE_NUMBER=<%# Container.KeyValue %>" target="_blank">IMAGE</a>
                                                                    </DataItemTemplate>
                                                                </dx:GridViewDataTextColumn>
                                                            </Columns>
                                                            <Templates>
                                                                <StatusBar>
                                                                    <span id="lblDrvsElapsed" class=" fa-clock-o badge"></span>
                                                                </StatusBar>
                                                                <EmptyDataRow>
                                                                    <%if (ASPxGridView_Drvs.JSProperties.Any(a => a.Key == "cpError"))
                                                                        { %>

                                                                    <h6 style="color: red;"><%= ASPxGridView_Drvs.JSProperties["cpError"] %></h6>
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

                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Text="External">
                        <ContentCollection>
                            <dx:ContentControl>

                                <h3 style="text-align: center">UNIFIED INFORMATION SYSTEM</h3>
                                <h6 style="text-align: center">Note: This tab is for External Databases. </h6>
                                <br />
                                <br />
                                <br />
                                <dx:ASPxPageControl runat="server" Width="100%" ID="ASPxPageControlExternal" ClientInstanceName="ASPxPageControlExternal" TabPosition="Left">
                                    <TabPages>
                                        <dx:TabPage Name="TabInterpolNominal" Text="Interpol/Nominal">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <div class="row" id="divInterpolNominalSearchParameters">


                                                        <div class="col s12 m4">
                                                            Name / Surname
                                    <dx:ASPxTextBox runat="server" ID="txtInterpolName" NullTextDisplayMode="UnfocusedAndFocused" NullText="Name / Surname" Width="100%">
                                        <ValidationSettings Display="Dynamic">
                                            <RequiredField IsRequired="true" />
                                        </ValidationSettings>
                                    </dx:ASPxTextBox>
                                                        </div>
                                                        <div class="col s12 m4">
                                                            Forename / Givenname
                                    <dx:ASPxTextBox runat="server" ID="txtInterpolForename" NullTextDisplayMode="UnfocusedAndFocused" NullText="Forename / Givename" Width="100%"></dx:ASPxTextBox>
                                                        </div>
                                                        <div class="col s12 m4">
                                                            Dob
                                    <dx:ASPxDateEdit runat="server" ID="dateInterpolDob" Width="100%"></dx:ASPxDateEdit>
                                                        </div>

                                                    </div>
                                                    <div class="row">
                                                        <div class="col offset-m3 m6 s12">
                                                            &nbsp;
                                    <dx:ASPxButton runat="server" Text="Search" Width="100%" AutoPostBack="false" CausesValidation="false">
                                        <ClientSideEvents Click="function(s,e){ InterpolNominalSearch('divInterpolNominalSearchParameters'); }" />
                                    </dx:ASPxButton>
                                                        </div>
                                                    </div>
                                                    <div class="row">
                                                        <div class="col s12">

                                                            <dx:ASPxGridView ID="ASPxGridViewInterpol" runat="server" Width="100%" ClientInstanceName="ASPxGridViewInterpol" AutoGenerateColumns="False" KeyFieldName="item_id" OnCustomCallback="ASPxGridViewInterpol_CustomCallback">
                                                                <SettingsDetail ShowDetailRow="false" ShowDetailButtons="false" />
                                                                <Images>
                                                                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                </Images>
                                                                <EditFormLayoutProperties>
                                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                    <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                </EditFormLayoutProperties>
                                                                <SettingsLoadingPanel ImagePosition="Top" />
                                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                <Settings ShowHeaderFilterButton="true" ColumnMinWidth="90" ShowStatusBar="Visible" />
                                                                <SettingsDataSecurity AllowDelete="false" AllowEdit="false" AllowInsert="false" />
                                                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                </SettingsPager>
                                                                <Styles>
                                                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                    <LoadingPanel CssClass="GridLoading"></LoadingPanel>
                                                                </Styles>
                                                                <Toolbars>
                                                                </Toolbars>
                                                                <Columns>


                                                                    <%--       <dx:GridViewDataTextColumn VisibleIndex="9" Caption="&#xf085;">
                                                                    <DataItemTemplate>
                                                                    
                                                                        <a href="javascript:void(0);" onclick="OnInterpolMoreInfoClick(ASPxCallbackPanelInterpolDetails, 'nominaldetails', '<%# Container.KeyValue %>')">More Info...</a>

                                                                    </DataItemTemplate>
                                                                </dx:GridViewDataTextColumn>--%>
                                                                    <dx:GridViewDataTextColumn FieldName="item_id" Caption="Item Id" CellStyle-Font-Bold="true" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="query_score.value" Caption="Score" CellStyle-Font-Bold="true" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="name" Caption="Name" CellStyle-Font-Bold="true" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="forename" Caption="Forename" CellStyle-Font-Bold="true" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="date_of_birth" Caption="DoB" CellStyle-Font-Bold="true" VisibleIndex="4">
                                                                        <SettingsHeaderFilter Mode="CheckedList">
                                                                        </SettingsHeaderFilter>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <%--                   <dx:GridViewDataTextColumn FieldName="Nationality" VisibleIndex="5"></dx:GridViewDataTextColumn>--%>
                                                                    <%-- <dx:GridViewDataTextColumn FieldName="MainStatusId" Visible="false" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="MainPurposeId" Visible="false" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="OwnerOfficeId" Visible="false" VisibleIndex="5"></dx:GridViewDataTextColumn>--%>
                                                                </Columns>
                                                                <Templates>
                                                                    <StatusBar>
                                                                        <span id="lblInterpolNominalElapsed" class=" fa-clock-o badge"></span>
                                                                    </StatusBar>
                                                                    <EmptyDataRow>
                                                                        <%if (ASPxGridViewInterpol.JSProperties.Any(a => a.Key == "cpError"))
                                                                            { %>

                                                                        <h6 style="color: red;"><%= ASPxGridViewInterpol.JSProperties["cpError"] %></h6>
                                                                        <%}
                                                                            else
                                                                            { %>
                                                                        <h4>No Result Found</h4>

                                                                        <%} %>
                                                                    </EmptyDataRow>
                                                                    <DetailRow>

                                                                        <dx:ASPxGridView ID="detailGridNominalNationalities" runat="server" KeyFieldName="country_id" Caption="Nationality"
                                                                            Width="100%" EnablePagingGestures="False" OnBeforePerformDataSelect="detailGridNominalDetails_BeforePerformDataSelect">
                                                                            <Columns>
                                                                                <dx:GridViewDataColumn FieldName="country_id" VisibleIndex="1" />
                                                                                <dx:GridViewDataColumn FieldName="confirmed" VisibleIndex="1" />
                                                                            </Columns>
                                                                            <SettingsPager EnableAdaptivity="true" />
                                                                            <Styles Header-Wrap="True" />

                                                                        </dx:ASPxGridView>

                                                                        <dx:ASPxGridView ID="ASPxGridViewNominalAddInfo" runat="server" KeyFieldName="type_id" Caption="Add Info"
                                                                            Width="100%" EnablePagingGestures="False" OnBeforePerformDataSelect="detailGridNominalDetails_BeforePerformDataSelect">
                                                                            <Columns>
                                                                                <dx:GridViewDataColumn FieldName="type_id" VisibleIndex="1" />
                                                                                <dx:GridViewDataColumn FieldName="value" VisibleIndex="1" />
                                                                            </Columns>
                                                                            <SettingsPager EnableAdaptivity="true" />
                                                                            <Styles Header-Wrap="True" />

                                                                        </dx:ASPxGridView>

                                                                        <dx:ASPxGridView ID="ASPxGridViewNominalCaution" runat="server" KeyFieldName="type_id" Caption="Caution"
                                                                            Width="100%" EnablePagingGestures="False" OnBeforePerformDataSelect="detailGridNominalDetails_BeforePerformDataSelect">
                                                                            <Columns>
                                                                                <dx:GridViewDataColumn FieldName="caution_id" VisibleIndex="1" />
                                                                                <dx:GridViewDataColumn FieldName="caution" VisibleIndex="1" />
                                                                            </Columns>
                                                                            <SettingsPager EnableAdaptivity="true" />
                                                                            <Styles Header-Wrap="True" />

                                                                        </dx:ASPxGridView>

                                                                        <dx:ASPxGridView ID="ASPxGridViewNominalDocument" runat="server" KeyFieldName="type_id" Caption="Document"
                                                                            Width="100%" EnablePagingGestures="False" OnBeforePerformDataSelect="detailGridNominalDetails_BeforePerformDataSelect">
                                                                            <Columns>
                                                                                <dx:GridViewDataColumn FieldName="type_id" VisibleIndex="1" />
                                                                                <dx:GridViewDataColumn FieldName="nr" VisibleIndex="1" />
                                                                                <dx:GridViewDataColumn FieldName="country_of_issuance_id" VisibleIndex="1" />
                                                                            </Columns>
                                                                            <SettingsPager EnableAdaptivity="true" />
                                                                            <Styles Header-Wrap="True" />

                                                                        </dx:ASPxGridView>



                                                                    </DetailRow>
                                                                </Templates>
                                                            </dx:ASPxGridView>

                                                        </div>
                                                    </div>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:TabPage>

                                        <dx:TabPage Name="TabInterpolSltdandTdawn" Text="Interpol/SLTD-TDAWN">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <div class="row" id="divInterpolSltdTdawnSearchParameters">

                                                        <div class="col s12 m4">
                                                            Passport Number
                                    <dx:ASPxTextBox runat="server" ID="txtInterpolPassportNumber" NullTextDisplayMode="UnfocusedAndFocused" NullText="Passport Number" Width="100%">
                                        <ValidationSettings Display="Dynamic">
                                            <RequiredField IsRequired="true" />
                                        </ValidationSettings>
                                    </dx:ASPxTextBox>
                                                        </div>
                                                        <div class="col s12 m4">
                                                            Country of Registration
                                    <dx:ASPxTextBox runat="server" ID="txtInterpolCountryOfRegistration" NullTextDisplayMode="UnfocusedAndFocused" NullText="Alpha 3 Code (PHL, USA, GBR)" Width="100%">
                                        <ValidationSettings Display="Dynamic">
                                            <RequiredField IsRequired="true" />
                                        </ValidationSettings>
                                    </dx:ASPxTextBox>
                                                        </div>
                                                        <div class="col s12 m4">
                                                            Document Type (P)
                                    <dx:ASPxTextBox runat="server" ID="txtTypeOfDocument" Text="P" NullTextDisplayMode="UnfocusedAndFocused" NullText="Passport Number" Width="100%"></dx:ASPxTextBox>
                                                        </div>
                                                    </div>
                                                    <div class="row">
                                                        <div class="col offset-m3 m6 s12">
                                                            &nbsp;
                                    <dx:ASPxButton runat="server" Text="Search" Width="100%" AutoPostBack="false" CausesValidation="false">
                                        <ClientSideEvents Click="function(s,e){ InterpolSltdSearch('divInterpolSltdTdawnSearchParameters'); }" />
                                    </dx:ASPxButton>
                                                        </div>
                                                    </div>
                                                    <div class="row">

                                                        <div class="col s12">
                                                            <dx:ASPxGridView ID="ASPxGridViewInterpolSltdTdawn" runat="server" Width="100%" ClientInstanceName="ASPxGridViewInterpolSltdTdawn" AutoGenerateColumns="False" KeyFieldName="item_id" OnCustomCallback="ASPxGridViewInterpolSltdTdawn_CustomCallback">

                                                                <Images>
                                                                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                </Images>
                                                                <EditFormLayoutProperties>
                                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                    <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                                                </EditFormLayoutProperties>
                                                                <SettingsLoadingPanel ImagePosition="Top" />
                                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                <Settings ShowHeaderFilterButton="true" ColumnMinWidth="90" ShowStatusBar="Visible" />
                                                                <SettingsDataSecurity AllowDelete="false" AllowEdit="false" AllowInsert="false" />
                                                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                </SettingsPager>
                                                                <%-- <SettingsSearchPanel CustomEditorID="txtSearchTravel" />--%>
                                                                <Styles>
                                                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                    <LoadingPanel CssClass="GridLoading"></LoadingPanel>
                                                                </Styles>
                                                                <Toolbars>
                                                                </Toolbars>
                                                                <Columns>
                                                                    <dx:GridViewDataTextColumn FieldName="item_id" Caption="Item Id" CellStyle-Font-Bold="true" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="nr" Caption="NR" CellStyle-Font-Bold="true" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="type_id" Caption="Type Id" CellStyle-Font-Bold="true" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="country_of_issuance_id" Caption="Ctry Issuance Id" CellStyle-Font-Bold="true" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="item_qualification" Caption="Item Qualification" CellStyle-Font-Bold="true" VisibleIndex="3"></dx:GridViewDataTextColumn>


                                                                </Columns>
                                                                <Templates>
                                                                    <StatusBar>
                                                                        <span id="lblInterpolSltdTdawnElapsed" class=" fa-clock-o badge"></span>
                                                                    </StatusBar>
                                                                    <EmptyDataRow>
                                                                        <%if (ASPxGridViewInterpolSltdTdawn.JSProperties.Any(a => a.Key == "cpError"))
                                                                            { %>

                                                                        <h6 style="color: red;"><%= ASPxGridViewInterpolSltdTdawn.JSProperties["cpError"] %></h6>
                                                                        <%}
                                                                            else
                                                                            { %>
                                                                        <h4>No Result Found</h4>

                                                                        <%} %>
                                                                    </EmptyDataRow>
                                                                </Templates>
                                                            </dx:ASPxGridView>
                                                        </div>
                                                    </div>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:TabPage>

                                        <dx:TabPage Name="TabICard" Text="I-Card">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <h4 class="center red-text">&#xf071; &nbsp; Unavailable &nbsp; &#xf071;</h4>

                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:TabPage>
                                    </TabPages>
                                </dx:ASPxPageControl>




                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                </TabPages>
            </dx:ASPxPageControl>

        </div>
    </div>





    <%-- ----------------------------------------------------------------------------------------------------------------------------- --%>
    <div id="dero_clear">
        <dx:ASPxPopupControl ID="popup_purpose_dero" runat="server" Modal="True" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="popup_purpose_dero" EnableViewState="False" HeaderText="Purpose Of Printing" HeaderStyle-Font-Size="30px" HeaderStyle-Font-Bold="true" HeaderStyle-HorizontalAlign="Center" Height="100%" Width="400px" ShowHeader="True" CloseAction="None" AutoUpdatePosition="True" ShowCloseButton="False" EnableCallbackAnimation="True" ShowOnPageLoad="False" CssClass="popup-panel" ModalBackgroundStyle-Opacity="-1">
            <HeaderStyle CssClass="popup-header" />
            <ContentCollection>
                <dx:PopupControlContentControl runat="server">

                    <dx:ASPxCallbackPanel runat="server" ID="cbpanel_purpose_dero" ClientInstanceName="cbpanel_purpose_dero" OnCallback="cbpanel_purpose_dero_Callback">
                        <PanelCollection>
                            <dx:PanelContent>

                                <dx:ASPxFormLayout ID="sg_info_view" ClientInstanceName="sg_info_view" Font-Size="15px" Font-Bold="true" Width="100%" runat="server" Theme="MetropolisBlue">
                                    <SettingsItemCaptions VerticalAlign="Middle" />
                                    <Items>
                                        <dx:LayoutItem Caption="Purposes" CaptionSettings-Location="Left">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer Width="100%" runat="server">

                                                    <dx:ASPxComboBox ID="cb_txtpurpose_dero" ClientInstanceName="cb_txtpurpose_dero" AutoPostBack="false" runat="server" Width="100%">
                                                        <ValidationSettings Display="Dynamic" ValidationGroup="single_detail" SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Right">
                                                            <RequiredField IsRequired="true" ErrorText="" />
                                                        </ValidationSettings>
                                                        <Items>
                                                            <dx:ListEditItem Text="INVESTIGATION" Value="INVESTIGATION" />
                                                            <dx:ListEditItem Text="COMPLIANCE TO A SUBPOENA DucesTecum/COURT ORDER" Value="COMPLIANCE TO A SUBPOENA DucesTecum/COURT ORDER" />
                                                            <dx:ListEditItem Text="REPLY TO OFFICIAL QUERIES" Value="REPLY TO OFFICIAL QUERIES" />
                                                            <dx:ListEditItem Text="UPON INSTRUCTION OF SUPERVISING OFFICER" Value="UPON INSTRUCTION OF SUPERVISING OFFICER" />
                                                            <dx:ListEditItem Text="OTHERS (Encode the Reason)" Value="OTHERS (Encode the Reason)" />
                                                        </Items>
                                                    </dx:ASPxComboBox>

                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>

                                        <dx:LayoutItem Caption="Other Reason" CaptionSettings-Location="Left">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">

                                                    <dx:ASPxTextBox runat="server" ID="txt_reason_dero" AutoPostBack="false" ClientInstanceName="txt_reason_dero" Font-Bold="true" NullText="OTHERS (Encode the Reason)" NullTextStyle-Font-Italic="true" Width="100%">
                                                        <ValidationSettings Display="Dynamic" ValidationGroup="single_detail" SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Right">
                                                            <RequiredField IsRequired="true" ErrorText="" />
                                                        </ValidationSettings>
                                                    </dx:ASPxTextBox>

                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                    </Items>
                                </dx:ASPxFormLayout>
                                <div class="center-align">
                                    <dx:ASPxButton ID="sen" runat="server" AutoPostBack="false" CssClass="btn btn-black " Text="Print">
                                        <ClientSideEvents Click="print_dero_afterreason" />
                                    </dx:ASPxButton>
                                    <dx:ASPxButton ID="Cancel" runat="server" Text="Cancel" AutoPostBack="False" CssClass="btn btn-black ">
                                        <ClientSideEvents Click="function(s,e) {popup_purpose_dero.Hide();}" />
                                    </dx:ASPxButton>
                                </div>
                            </dx:PanelContent>
                        </PanelCollection>
                    </dx:ASPxCallbackPanel>
                </dx:PopupControlContentControl>
            </ContentCollection>
        </dx:ASPxPopupControl>
    </div>

    <div id="travel_clear">
        <dx:ASPxPopupControl ID="popup_purpose_travel" runat="server" Modal="True" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="popup_purpose_travel" EnableViewState="False" HeaderText="Purpose Of Printing" HeaderStyle-Font-Size="30px" HeaderStyle-Font-Bold="true" HeaderStyle-HorizontalAlign="Center" Height="100%" Width="400px" ShowHeader="True" CloseAction="None" AutoUpdatePosition="True" ShowCloseButton="False" EnableCallbackAnimation="True" ShowOnPageLoad="False" CssClass="popup-panel" ModalBackgroundStyle-Opacity="-1">
            <HeaderStyle CssClass="popup-header" />
            <ContentCollection>
                <dx:PopupControlContentControl runat="server">
                    <dx:ASPxCallbackPanel runat="server" ID="cbpanel_purpose_travel" ClientInstanceName="cbpanel_purpose_travel" OnCallback="cbpanel_purpose_travel_Callback">
                        <PanelCollection>
                            <dx:PanelContent>
                                <dx:ASPxFormLayout ID="ASPxFormLayout1" ClientInstanceName="sg_info_view" Font-Size="15px" Font-Bold="true" Width="100%" runat="server" Theme="MetropolisBlue">
                                    <SettingsItemCaptions VerticalAlign="Middle" />
                                    <Items>
                                        <dx:LayoutItem Caption="Purposes" CaptionSettings-Location="Left">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer Width="100%" runat="server">

                                                    <dx:ASPxComboBox ID="travel_txtpurposes" AutoPostBack="false" runat="server" Width="100%">
                                                        <ValidationSettings Display="Dynamic" ValidationGroup="single_detail" SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Right">
                                                            <RequiredField IsRequired="true" ErrorText="" />
                                                        </ValidationSettings>
                                                        <Items>
                                                            <dx:ListEditItem Text="INVESTIGATION" Value="INVESTIGATION" />
                                                            <dx:ListEditItem Text="COMPLIANCE TO A SUBPOENA DucesTecum/COURT ORDER" Value="COMPLIANCE TO A SUBPOENA DucesTecum/COURT ORDER" />
                                                            <dx:ListEditItem Text="REPLY TO OFFICIAL QUERIES" Value="REPLY TO OFFICIAL QUERIES" />
                                                            <dx:ListEditItem Text="UPON INSTRUCTION OF SUPERVISING OFFICER" Value="UPON INSTRUCTION OF SUPERVISING OFFICER" />
                                                            <dx:ListEditItem Text="OTHERS (Encode the Reason)" Value="OTHERS (Encode the Reason)" />
                                                        </Items>
                                                    </dx:ASPxComboBox>

                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Other Reason" CaptionSettings-Location="Left">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">

                                                    <dx:ASPxTextBox runat="server" ID="travel_txtreason" AutoPostBack="false" ClientInstanceName="travel_txtreason" Font-Bold="true" NullText="OTHERS (Encode the Reason)" NullTextStyle-Font-Italic="true" Width="100%">
                                                        <ValidationSettings Display="Dynamic" ValidationGroup="single_detail" SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Right">
                                                            <RequiredField IsRequired="true" ErrorText="" />
                                                        </ValidationSettings>
                                                    </dx:ASPxTextBox>

                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                    </Items>
                                </dx:ASPxFormLayout>
                                <div class="center-align">
                                    <dx:ASPxButton ID="ASPxButton1" runat="server" AutoPostBack="false" CssClass="btn btn-black " Text="Print">
                                        <ClientSideEvents Click="print_travel_afterreason" />
                                    </dx:ASPxButton>
                                    <dx:ASPxButton ID="ASPxButton2" runat="server" Text="Cancel" AutoPostBack="False" CssClass="btn btn-black ">
                                        <ClientSideEvents Click="function(s,e) {popup_purpose_travel.Hide();}" />
                                    </dx:ASPxButton>
                                </div>
                            </dx:PanelContent>
                        </PanelCollection>
                    </dx:ASPxCallbackPanel>
                </dx:PopupControlContentControl>
            </ContentCollection>
        </dx:ASPxPopupControl>

    </div>

    <%-- ----------------------------------------------------------------------------------------------------------------------------------------- --%>

    <dx:ASPxPopupControl HeaderText="PASSPORT IMAGE" ShowCloseButton="false" CssClass="popup-panel" ScrollBars="None" Width="1000px" Height="1000px" AutoUpdatePosition="true" AllowResize="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ID="pop_travel_image" ClientInstanceName="pop_travel_image" runat="server" CloseAction="CloseButton" CloseOnEscape="true">
        <HeaderStyle CssClass="popup-header" />
    </dx:ASPxPopupControl>

    <dx:ASPxPopupControl HeaderText="CERTIFICATE" ShowCloseButton="false" CssClass="popup-panel" ScrollBars="None" Width="1000px" Height="1000px" AutoUpdatePosition="true" AllowResize="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ID="popupCertificate" ClientInstanceName="popupCertificate" runat="server" CloseAction="CloseButton" CloseOnEscape="true">
        <HeaderStyle CssClass="popup-header" />
    </dx:ASPxPopupControl>
    <script>
        function CreateCertificate(path, popup) {
            popup.Show();
            popup.SetContentUrl(path);
            alert();
        }
        for (var i = 0; i < ASPxPageControlMain.GetTabCount(); i++) {
            TabSetImage(ASPxPageControlMain.GetTab(i), '');
        }

    </script>
</asp:Content>
