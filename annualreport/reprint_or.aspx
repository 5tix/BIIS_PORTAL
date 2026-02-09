<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="reprint_or.aspx.cs" Inherits="BIIS_PORTAL.annualreport.reprint_or" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function gridclick() {
            gvmainlist.GetRowValues(gvmainlist.GetFocusedRowIndex(), 'ID;REF_NO;OPS_ID;OPS_BY_USERNAME;OR_ID;OR_BY_USERNAME;ICARD_NO;EOR_ID;HAS_MISC;HAS_EXP;OR_DATE', OnGetRowValues);
        }

        function OnGetRowValues(values) {
            hftransdetails.Set("appid", values[0]);//applic id
            hftransdetails.Set("orno", values[4]);//or no
            hftransdetails.Set("total", "");//total
            hftransdetails.Set("opsno", values[2]);//ops no
            hftransdetails.Set("assessor", values[3]);//assessor
            hftransdetails.Set("icard", values[6]);//icard no
            hftransdetails.Set("teller", values[5]);//cashiername
            hftransdetails.Set("eorid", values[7]);//express no
            hftransdetails.Set("hasmisc", values[8]);//has misc
            hftransdetails.Set("hasexp", values[9]);//has express
            hftransdetails.Set("ordate", values[10].toLocaleString("en-GB"));//has express
            cbpgeticardname.PerformCallback();

        }

        function openprint() {
            ppcprintload.Show();
            var val0 = "reports/reprint_or.aspx";
            var val1 = "?a=" + hftransdetails.Get("appid");//applic id
            var val2 = "&b=" + hftransdetails.Get("orno");//or no
            var val3 = "&c=" + hftransdetails.Get("payor");//payor
            var val4 = "&d=" + hftransdetails.Get("total");//total
            var val5 = "&e=" + hftransdetails.Get("opsno");//ops no
            var val6 = "&f=" + hftransdetails.Get("assessor");//assessor
            var val7 = "&g=" + hftransdetails.Get("eorid");//assessor
            var val8 = "&h=" + hftransdetails.Get("hasexp");//assessor
            var val9 = "&i=" + hftransdetails.Get("hasmisc");//assessor
            var val10 = "&j=" + hftransdetails.Get("teller");//assessor
            var val11 = "&k=" + hftransdetails.Get("ordate");//assessor

            let urlParams = val0.concat(val1, val2, val3, val4, val5, val6, val7, val8, val9, val10, val11);
            document.getElementById("FrameToPrint").src = urlParams;
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxCallbackPanel runat="server" ID="cbpgeticardname" ClientInstanceName="cbpgeticardname" OnCallback="cbpgeticardname_Callback">
        <ClientSideEvents EndCallback="openprint" />
        <PanelCollection>
            <dx:PanelContent>
                <dx:ASPxHiddenField runat="server" ID="hftransdetails" ClientInstanceName="hftransdetails" />
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
    <iframe id="FrameToPrint" name="PrintingFrame" style="position: center; display: block; height: 0px; width: 0px"></iframe>
    <div class="row container">
        <dx:ASPxGridView runat="server" ID="gvmainlist" ClientInstanceName="gvmainlist" DataSourceID="sqlmainlist">
            <ClientSideEvents CustomButtonClick="gridclick" />
            <Paddings Padding="19" />
            <Images>
                <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
            </Images>
            <SettingsLoadingPanel ImagePosition="Top" Mode="ShowOnStatusBar" />
            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
            <SettingsBehavior AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AutoExpandAllGroups="true" />
            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10" ShowEmptyDataRows="true">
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
            </Styles>
            <SettingsPager Mode="ShowPager">
                <PageSizeItemSettings ShowAllItem="true"></PageSizeItemSettings>
            </SettingsPager>
            <Settings GroupFormat="{1}" ShowColumnHeaders="true" ShowFooter="true" />
            <TotalSummary>
                <dx:ASPxSummaryItem FieldName="TOTAL" ShowInColumn="ITEM_FEE" SummaryType="Sum" DisplayFormat="Total Fee = #,#.##" />
            </TotalSummary>
            <Toolbars>
                <dx:GridViewToolbar Visible="true">
                    <Items>
                        <dx:GridViewToolbarItem>
                            <Template>
                                <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search using Applic #, Reference #, or OPS #" Height="68px" Width="500px"></dx:ASPxButtonEdit>
                            </Template>
                        </dx:GridViewToolbarItem>
                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                    </Items>
                </dx:GridViewToolbar>
            </Toolbars>
            <Columns>
                <dx:GridViewDataTextColumn FieldName="ID" Caption="Applic No."></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Name"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="REF_NO" Caption="Reference No."></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="OPS_ID" Caption="OPS No."></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="OPS_BY_USERNAME" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="OR_ID" Caption="OR No."></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="EOR_ID" Caption="EOR No."></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="OR_BY_USERNAME" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="HAS_MISC" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="HAS_EXP" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="ICARD_NO" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewCommandColumn Caption=" ">
                    <CustomButtons>
                        <dx:GridViewCommandColumnCustomButton Text="&#xf02f; PRINT OR" Styles-FocusRectStyle-Font-Size="Large">
                        </dx:GridViewCommandColumnCustomButton>
                    </CustomButtons>
                </dx:GridViewCommandColumn>

                <dx:GridViewDataDateColumn FieldName="OR_DATE" Visible="false"></dx:GridViewDataDateColumn>
            </Columns>
        </dx:ASPxGridView>
    </div>

    <dx:ASPxPopupControl ClientInstanceName="ppcprintload" runat="server" ShowOnPageLoad="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="&#xf02f; Loading" Modal="true" Width="450px" Height="150px">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <div style="padding-left: 20px">
                    <dx:ASPxLabel runat="server" Text="Please wait for the print preview." Font-Size="XX-Large"></dx:ASPxLabel>
                </div>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <asp:SqlDataSource ID="sqlmainlist" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT A.ID, A.REF_NO, A.OPS_ID, A.OR_ID, A.EOR_ID, D.PAYOR_FULLNAME AS FULLNAME, A.ICARD_NO, D.OPS_BY_FULLNAME AS OPS_BY_USERNAME, D.OR_BY_FULLNAME AS OR_BY_USERNAME, F.HAS_MISC, G.HAS_EXP, D.OR_DATE FROM APPS A INNER JOIN ARIS_DETAILS D ON A.ID = D.APP_ID INNER JOIN ARIS_REGISTRATIONS E ON A.PROFILE_ID = E.ID INNER JOIN (SELECT APP_ID, SUM(CASE WHEN ITMFEE_ID != '88888' THEN 1 ELSE 0 END) AS HAS_MISC FROM APP_FEES WHERE STATUS = 'PAID' GROUP BY APP_ID) F ON A.ID = F.APP_ID INNER JOIN (SELECT APP_ID, SUM(CASE WHEN ITMFEE_ID = '88888' THEN 1 ELSE 0 END) AS HAS_EXP FROM APP_FEES WHERE STATUS = 'PAID' GROUP BY APP_ID) G ON A.ID = G.APP_ID WHERE A.STATUS = '9' AND A.OFFLOC_ID = :OFFLOC_ID">
        <SelectParameters>
            <asp:SessionParameter Name="OFFLOC_ID" SessionField="USER_LOC_CODE" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>

