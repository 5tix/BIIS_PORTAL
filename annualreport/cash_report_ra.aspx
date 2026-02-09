<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="cash_report_ra.aspx.cs" Inherits="BIIS_PORTAL.annualreport.cash_report_ra" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function gridclick() {
            gvmainlist.GetRowValues(gvmainlist.GetFocusedRowIndex(), 'OR_BY_FULLNAME;OR_START;OR_END;OTHERS;FINES;LRF;TOTAL_1;TOTAL_2;EXPRESS;EOR_START;EOR_END', OnGetRowValues);
        }

        function OnGetRowValues(values) {

            var val0 = "reports/print_ra.aspx?";
            var val1 = "a=" + values[0];
            var val2 = "&b=" + values[1];
            var val3 = "&c=" + values[2];
            var val4 = "&d=" + values[3];
            var val5 = "&e=" + values[4];
            var val6 = "&f=" + values[5];
            var val7 = "&g=" + values[6];
            var val8 = "&h=" + values[7];
            var val9 = "&s=" + values[8];
            var val10 = "&t=" + values[9];
            var val11 = "&u=" + values[10];

            hfradetails.Set("a", val0.concat(val1, val2, val3, val4, val5, val6, val7, val8, val9, val10, val11));
            ppcra.Show();
            //var val0 = "reports/print_ra.aspx?";
            //var val1 = "a=" + values[0];
            //var val2 = "&b=" + values[1];
            //var val3 = "&c=" + values[2];
            //var val4 = "&d=" + values[3];
            //var val4 = "&e=" + values[4];
            //window.open(val0.concat(val1, val2, val3, val4), "_blank")
        }

        function btnraclick() {
            ppcprintload.Show();
            var val = hfradetails.Get("a");
            var val0 = "&i=" + tbrano.GetText();
            var val1 = "&j=" + deremittance.GetText();
            var val2 = "&k=" + se1.GetText();
            var val3 = "&l=" + se2.GetText();
            var val4 = "&m=" + se3.GetText();
            var val5 = "&n=" + se4.GetText();
            var val6 = "&o=" + se5.GetText();
            var val7 = "&p=" + se6.GetText();
            var val8 = "&q=" + se7.GetText();
            var val9 = "&r=" + destartdate.GetText();
            var val10 = "&v=" + se8.GetText();

            var val11 = "&xa=" + xe1.GetText();
            var val12 = "&xb=" + xe2.GetText();
            var val13 = "&xc=" + xe3.GetText();
            var val14 = "&xd=" + xe4.GetText();
            var val15 = "&xe=" + xe5.GetText();
            var val16 = "&xf=" + xe6.GetText();
            var val17 = "&xg=" + xe7.GetText();
            var val18 = "&xh=" + xe8.GetText();


            let urlParams = val.concat(val0, val1, val2, val3, val4, val5, val6, val7, val8, val9, val10, val11, val12, val13, val14, val15, val16, val17, val18);
            document.getElementById("FrameToPrint").src = urlParams;
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxCallback runat="server" ID="cbdatefilter" ClientInstanceName="cbdatefilter"></dx:ASPxCallback>
    <dx:ASPxHiddenField runat="server" ID="hfradetails" ClientInstanceName="hfradetails"></dx:ASPxHiddenField>
    <div class="row container">
        <%-- search application --%>
        <div class="row">
            <div class="col s12">
                <div class="col s12">
                    <dx:ASPxLabel runat="server" ID="lblofficename" ClientInstanceName="lblofficename" Text="Main Office (101)" Font-Bold="true" Font-Size="XX-Large" ForeColor="#008b6b"></dx:ASPxLabel>
                </div>
                <hr />
            </div>
        </div>
        <%--<br />--%>
        <div class="col s12">
            <dx:ASPxFormLayout runat="server" ID="fldetails" ClientInstanceName="fldetails" Width="100%" ColumnCount="1">
                <Styles>
                    <LayoutItem>
                        <Caption Font-Size="Large"></Caption>
                    </LayoutItem>
                </Styles>
                <Items>
                    <%-- report details --%>
                    <dx:LayoutGroup Caption="" ColumnCount="5">
                        <Items>
                            <dx:LayoutItem Caption="" ColumnSpan="5" HorizontalAlign="Center">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer></dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:EmptyLayoutItem Width="35%"></dx:EmptyLayoutItem>
                            <dx:LayoutItem Caption="Date" CaptionSettings-Location="Top" CaptionStyle-Font-Size="Medium">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxDateEdit runat="server" ID="destartdate" ClientInstanceName="destartdate" Width="100%"></dx:ASPxDateEdit>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem Caption="" CaptionSettings-Location="Top" CaptionStyle-Font-Size="Medium" Width="10%" Paddings-PaddingTop="18px">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxButton runat="server" AutoPostBack="false" Text="&#xf00c;" Width="50px" Height="50px">
                                            <ClientSideEvents Click="function() { cbdatefilter.PerformCallback(); gvmainlist.Refresh();}" />
                                        </dx:ASPxButton>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:EmptyLayoutItem Width="30%"></dx:EmptyLayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                </Items>
            </dx:ASPxFormLayout>
        </div>
        <div class="col s12">
            <dx:ASPxFormLayout runat="server" Width="100%">
                <Items>
                    <%-- item details --%>
                    <dx:LayoutGroup Caption="Cashier List">
                        <GroupBoxStyle>
                            <Caption Font-Bold="true" Font-Size="Large"></Caption>
                        </GroupBoxStyle>
                        <SettingsItemCaptions Location="Top" />
                        <Items>
                            <dx:LayoutItem Caption="" ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxGridView runat="server" ID="gvmainlist" ClientInstanceName="gvmainlist" DataSourceID="sqlmainlist" KeyFieldName="OR_START" Width="100%">
                                            <ClientSideEvents CustomButtonClick="gridclick" />
                                            <Paddings Padding="19" />
                                            <Images>
                                                <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                            </Images>
                                            <SettingsLoadingPanel ImagePosition="Top" Mode="ShowOnStatusBar" />
                                            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                            <SettingsBehavior AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AutoExpandAllGroups="true" />
                                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10" ShowEmptyDataRows="false">
                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                            </SettingsPager>
                                            <SettingsPopup>
                                                <HeaderFilter Height="350" Width="250" />
                                            </SettingsPopup>
                                            <SettingsSearchPanel CustomEditorID="txtSearch" />
                                            <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                                            <Styles>
                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                <GroupRow CssClass="lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                <Footer Font-Bold="true" Font-Size="Large"></Footer>
                                            </Styles>
                                            <SettingsPager Mode="ShowPager">
                                                <PageSizeItemSettings ShowAllItem="true"></PageSizeItemSettings>
                                            </SettingsPager>
                                            <Settings GroupFormat="{1}" ShowColumnHeaders="true" ShowFooter="false" />
                                            <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="Default" />
                                            <%--  <TotalSummary>
                                                <dx:ASPxSummaryItem FieldName="OTHERS" ShowInColumn="OTHERS" SummaryType="Sum" DisplayFormat="#,#.##" />
                                                <dx:ASPxSummaryItem FieldName="FINES" ShowInColumn="FINES" SummaryType="Sum" DisplayFormat="#,#.##" />
                                                <dx:ASPxSummaryItem FieldName="LRF" ShowInColumn="LRF" SummaryType="Sum" DisplayFormat="#,#.##" />
                                                <dx:ASPxSummaryItem FieldName="EXPRESS" ShowInColumn="EXPRESS" SummaryType="Sum" DisplayFormat="#,#.##" />
                                                <dx:ASPxSummaryItem FieldName="TOTAL" ShowInColumn="TOTAL" SummaryType="Sum" DisplayFormat="#,#.##" />
                                            </TotalSummary>--%>
                                            <%--<SettingsDetail ShowDetailRow="true" />--%>
                                            <Toolbars>
                                                <dx:GridViewToolbar Visible="true">
                                                    <Items>
                                                        <dx:GridViewToolbarItem>
                                                            <Template>
                                                                <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002;  Search here..." Height="68px" Width="500px"></dx:ASPxButtonEdit>
                                                            </Template>
                                                        </dx:GridViewToolbarItem>
                                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                        <%--  <dx:GridViewToolbarItem Name="ExportToXLS" BeginGroup="true" Command="ExportToXls" />
                                                        <dx:GridViewToolbarItem Name="ExportToXLSX" Command="ExportToXlsx" />--%>
                                                    </Items>
                                                </dx:GridViewToolbar>
                                            </Toolbars>
                                            <Columns>
                                                <dx:GridViewDataTextColumn FieldName="OR_BY_FULLNAME" Caption="CASHIER"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OR_START" Caption="FIRST OR"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OR_END" Caption="LAST OR"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="OTHERS" Caption="OTHER"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="FINES" Caption="FINES"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="LRF" Caption="LRF"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="TOTAL_2" Caption="TOTAL"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="EXPRESS" Caption="EXPRESS"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="EXPRESS_PERC" Caption="11%"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="EOR_START" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="EOR_END" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewCommandColumn Caption=" ">
                                                    <CustomButtons>
                                                        <dx:GridViewCommandColumnCustomButton Text="&#xf044; Generate RA" Styles-FocusRectStyle-Font-Size="Large">
                                                        </dx:GridViewCommandColumnCustomButton>
                                                    </CustomButtons>
                                                </dx:GridViewCommandColumn>

                                                <dx:GridViewDataTextColumn FieldName="TOTAL_1" Visible="false"></dx:GridViewDataTextColumn>
                                            </Columns>
                                        </dx:ASPxGridView>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                </Items>
            </dx:ASPxFormLayout>
        </div>
    </div>

    <dx:ASPxPopupControl runat="server" ID="ppcra" ClientInstanceName="ppcra" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowOnPageLoad="false" HeaderText="Print Remittance Advice (R.A)" Width="1000px" Height="500px">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxFormLayout runat="server" ID="flradetails" ClientInstanceName="flradetails" Width="100%" Paddings-PaddingLeft="20px" ColumnCount="3">
                    <Items>
                        <dx:LayoutGroup Caption="">
                            <Items>
                                <dx:LayoutItem Caption="R.A. NO." CaptionSettings-VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxTextBox runat="server" ID="tbrano" ClientInstanceName="tbrano" Text="2021-" Width="100%">
                                                <Border BorderWidth="0px" />
                                                <BorderBottom BorderWidth="1px" />
                                            </dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Date of Remittance" CaptionSettings-VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxDateEdit runat="server" ID="deremittance" ClientInstanceName="deremittance" Width="100%">
                                                <Border BorderWidth="0px" />
                                                <BorderBottom BorderWidth="1px" />
                                            </dx:ASPxDateEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                        <dx:LayoutGroup Caption="Denomination">
                             <GroupBoxStyle Caption-Font-Size="Large" Caption-Font-Bold="true"></GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem Caption="Php 1000" CaptionSettings-VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxSpinEdit runat="server" ID="se1" ClientInstanceName="se1" MinValue="0" MaxValue="9999" AllowNull="false" Width="100%" Number="0">
                                                <Border BorderWidth="0px" />
                                                <BorderBottom BorderWidth="1px" />
                                            </dx:ASPxSpinEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Php 500" CaptionSettings-VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxSpinEdit runat="server" ID="se2" ClientInstanceName="se2" MinValue="0" MaxValue="9999" AllowNull="false" Width="100%" Number="0">
                                                <Border BorderWidth="0px" />
                                                <BorderBottom BorderWidth="1px" />
                                            </dx:ASPxSpinEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Php 200" CaptionSettings-VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxSpinEdit runat="server" ID="se3" ClientInstanceName="se3" MinValue="0" MaxValue="9999" AllowNull="false" Width="100%" Number="0">
                                                <Border BorderWidth="0px" />
                                                <BorderBottom BorderWidth="1px" />
                                            </dx:ASPxSpinEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Php 100" CaptionSettings-VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxSpinEdit runat="server" ID="se4" ClientInstanceName="se4" MinValue="0" MaxValue="9999" AllowNull="false" Width="100%" Number="0">
                                                <Border BorderWidth="0px" />
                                                <BorderBottom BorderWidth="1px" />
                                            </dx:ASPxSpinEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Php 50" CaptionSettings-VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxSpinEdit runat="server" ID="se5" ClientInstanceName="se5" MinValue="0" MaxValue="9999" AllowNull="false" Width="100%" Number="0">
                                                <Border BorderWidth="0px" />
                                                <BorderBottom BorderWidth="1px" />
                                            </dx:ASPxSpinEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Php 20" CaptionSettings-VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxSpinEdit runat="server" ID="se6" ClientInstanceName="se6" MinValue="0" MaxValue="9999" AllowNull="false" Width="100%" Number="0">
                                                <Border BorderWidth="0px" />
                                                <BorderBottom BorderWidth="1px" />
                                            </dx:ASPxSpinEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Php 10" CaptionSettings-VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxSpinEdit runat="server" ID="se7" ClientInstanceName="se7" MinValue="0" MaxValue="9999" AllowNull="false" Width="100%" Number="0">
                                                <Border BorderWidth="0px" />
                                                <BorderBottom BorderWidth="1px" />
                                            </dx:ASPxSpinEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Coins" CaptionSettings-VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxSpinEdit runat="server" ID="se8" ClientInstanceName="se8" MinValue="0" MaxValue="9999" AllowNull="false" Width="100%" Number="0">
                                                <Border BorderWidth="0px" />
                                                <BorderBottom BorderWidth="1px" />
                                            </dx:ASPxSpinEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                <dx:LayoutItem Caption="" CaptionSettings-Location="Top" CaptionSettings-VerticalAlign="Middle" Border-BorderWidth="0px" Paddings-Padding="0px">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxButton runat="server" Text="&#xf02f; Print Remittance Advice (R.A)" AutoPostBack="false" Width="100%" Font-Size="Larger">
                                                <ClientSideEvents Click="btnraclick" />
                                            </dx:ASPxButton>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                         <dx:LayoutGroup Caption="Express">
                             <GroupBoxStyle Caption-Font-Size="Large" Caption-Font-Bold="true"></GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem Caption="Php 1000" CaptionSettings-VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxSpinEdit runat="server" ID="xe1" ClientInstanceName="xe1" MinValue="0" MaxValue="9999" AllowNull="false" Width="100%" Number="0">
                                                <Border BorderWidth="0px" />
                                                <BorderBottom BorderWidth="1px" />
                                            </dx:ASPxSpinEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Php 500" CaptionSettings-VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxSpinEdit runat="server" ID="xe2" ClientInstanceName="xe2" MinValue="0" MaxValue="9999" AllowNull="false" Width="100%" Number="0">
                                                <Border BorderWidth="0px" />
                                                <BorderBottom BorderWidth="1px" />
                                            </dx:ASPxSpinEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Php 200" CaptionSettings-VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxSpinEdit runat="server" ID="xe3" ClientInstanceName="xe3" MinValue="0" MaxValue="9999" AllowNull="false" Width="100%" Number="0">
                                                <Border BorderWidth="0px" />
                                                <BorderBottom BorderWidth="1px" />
                                            </dx:ASPxSpinEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Php 100" CaptionSettings-VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxSpinEdit runat="server" ID="xe4" ClientInstanceName="xe4" MinValue="0" MaxValue="9999" AllowNull="false" Width="100%" Number="0">
                                                <Border BorderWidth="0px" />
                                                <BorderBottom BorderWidth="1px" />
                                            </dx:ASPxSpinEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Php 50" CaptionSettings-VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxSpinEdit runat="server" ID="xe5" ClientInstanceName="xe5" MinValue="0" MaxValue="9999" AllowNull="false" Width="100%" Number="0">
                                                <Border BorderWidth="0px" />
                                                <BorderBottom BorderWidth="1px" />
                                            </dx:ASPxSpinEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Php 20" CaptionSettings-VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxSpinEdit runat="server" ID="xe6" ClientInstanceName="xe6" MinValue="0" MaxValue="9999" AllowNull="false" Width="100%" Number="0">
                                                <Border BorderWidth="0px" />
                                                <BorderBottom BorderWidth="1px" />
                                            </dx:ASPxSpinEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Php 10" CaptionSettings-VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxSpinEdit runat="server" ID="xe7" ClientInstanceName="xe7" MinValue="0" MaxValue="9999" AllowNull="false" Width="100%" Number="0">
                                                <Border BorderWidth="0px" />
                                                <BorderBottom BorderWidth="1px" />
                                            </dx:ASPxSpinEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Coins" CaptionSettings-VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxSpinEdit runat="server" ID="xe8" ClientInstanceName="xe8" MinValue="0" MaxValue="9999" AllowNull="false" Width="100%" Number="0">
                                                <Border BorderWidth="0px" />
                                                <BorderBottom BorderWidth="1px" />
                                            </dx:ASPxSpinEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
                <br />
                <br />
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <dx:ASPxPopupControl runat="server" ShowOnPageLoad="false">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <iframe id="FrameToPrint" name="PrintingFrame" style="position: center; display: block; height: 0px; width: 0px"></iframe>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <dx:ASPxPopupControl ClientInstanceName="ppcprintload" runat="server" ShowOnPageLoad="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter"  HeaderText="&#xf02f; Loading" Modal="true" Width="450px" Height="150px">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <div style="padding-left:20px">
                <dx:ASPxLabel runat="server" Text="Please wait for the print preview." Font-Size="XX-Large"></dx:ASPxLabel>
                </div>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <asp:SqlDataSource ID="sqlmainlist" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT OR_BY_FULLNAME, MIN(OR_ID) AS OR_START, MAX(OR_ID) AS OR_END, MIN(EOR_ID) AS EOR_START, MAX(EOR_ID) AS EOR_END, SUM(OTHERS) AS OTHERS, SUM(FINES) AS FINES, SUM(OTHERS + FINES) AS TOTAL_1, SUM(LRF) AS LRF, SUM(OTHERS + FINES + LRF) AS TOTAL_2, SUM(EXPRESS) AS EXPRESS, SUM(EXPRESS) * 0.11 AS EXPRESS_PERC FROM APPS A INNER JOIN (SELECT APP_ID, SUM(QTY *(CASE WHEN ITMFEE_ID !='88888' AND ITMFEE_ID !='20018' AND ITMFEE_ID !='0010' THEN ITEM_FEE ELSE 0 END)) AS OTHERS, SUM(QTY *(CASE WHEN ITMFEE_ID ='20018' THEN ITEM_FEE ELSE 0 END)) AS FINES, SUM(QTY *(CASE WHEN ITMFEE_ID ='0010' THEN ITEM_FEE ELSE 0 END)) AS LRF, SUM(QTY *(CASE WHEN ITMFEE_ID ='88888' THEN ITEM_FEE ELSE 0 END)) AS EXPRESS FROM APP_FEES WHERE STATUS = 'PAID' GROUP BY APP_ID) B ON A.ID = B.APP_ID INNER JOIN ARIS_DETAILS C ON A.ID = C.APP_ID WHERE A.STATUS = '9' AND A.OFFLOC_ID = :OFFLOC_ID AND TRUNC(C.OR_DATE) = TRUNC(:OR_DATE) GROUP BY OR_BY_FULLNAME">
        <SelectParameters>
            <asp:Parameter Name="OFFLOC_ID"/>
            <asp:Parameter Name="OR_DATE" Type="DateTime"/>
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
