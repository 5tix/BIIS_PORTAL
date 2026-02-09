<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="cashier.aspx.cs" Inherits="BIIS_PORTAL.annualreport.cashier" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link href="css/style.css" rel="stylesheet" />
    <style type="text/css">
        .dxgvControl_MaterialCompact .dxgvTable_MaterialCompact .dxgvFocusedRow_MaterialCompact a, .dxgvControl_MaterialCompact .dxgvTable_MaterialCompact .dxgvFocusedGroupRow_MaterialCompact a {
            color: #35B86B;
        }
    </style>
    <script type="text/javascript"> //grid view scripts
        function gridclick() {
            lpmain.Show();
            gvmainlist.GetRowValues(gvmainlist.GetFocusedRowIndex(), 'ID;REF_NO;OPS_ID;OPS_BY_USERNAME;PROFILE_ID;OL_TRANS_ID;ICARD_NO;PAYMENT_YEARS;HAS_EXP;HAS_MISC;IS_OTHER_OPS', OnGetRowValues);
        }

        function OnGetRowValues(values) {
            hfvalues.Set("iscallback", "true");
            hfvalues.Set("applicid", values[0]); //applic id
            hfvalues.Set("refno", values[1]); //reference no
            hfvalues.Set("opsno", values[2]); //ops no
            hfvalues.Set("opsby", values[3]); //ops by
            hfvalues.Set("profileid", values[4]); //profile id
            hfvalues.Set("oltransno", values[5]); //online transaction id
            hfvalues.Set("icardno", values[6]); //icard no
            hfvalues.Set("paymentyears", values[7]); //payment years
            hfvalues.Set("hasexpr", values[8]); //has express
            hfvalues.Set("hasmisc", values[9]); //has miscellaneous
            hfvalues.Set("isotherops", values[10]); //is other ops
            cbpgetvalues.PerformCallback();
        }

        function refreshgrid() {
            //gvmainlist.Refresh();
        }
    </script>
    <script type="text/javascript"> //applic view scripts
        var iscallback = false;
        function showpopup() {
            if (hfispaid.Get("ispaid") == "0") {
                ppcconfirm.Show();
            } else {
                showprintpreview();
            }
        }
        function updatestatus() {
            if (!iscallback) {
                lpmain.Show();
                ppcconfirm.Hide();
                cbpupdatestatus.PerformCallback();
                iscallback = true;
            }
        }
        function showprint() {
            iscallback = false;
            lpmain.Hide();
            if (hfappdata.Get("success") == "0") { //all data insert success
                showprintpreview();
            } else if (hfappdata.Get("success") == "1") { //insert to bi db fail
                lblerrormessage.SetText("Update failed. If the problem persists, please contact MISD.");
                ppcerrormessage.Show();
            } else if (hfappdata.Get("success") == "2") { //insert to dt api fail
                lblerrormessage.SetText("Update failed. Payment(s) for year(s) [" + hfappdata.Get("failyear") + "] already exists for this subject.");
                ppcerrormessage.Show();
            }
        }
        function showprintpreview() {
            ppcprintload.Show();
            if (cmbPrinter.GetValue() == '0') {
                var val0 = "reports/print_or.aspx";
            } else {
                var val0 = "reports/epson_print_or.aspx";
            }
            var val1 = "?applicid=" + hfappdata.Get("applicid");
            var val2 = "&orno=" + hfappdata.Get("orno");
            var val3 = "&payor=" + hfappdata.Get("payor");
            var val4 = "&total=" + hfappdata.Get("total");
            var val5 = "&opsno=" + hfappdata.Get("opsno");
            var val6 = "&assessor=" + hfappdata.Get("assessor");
            var val7 = "&eorno=" + hfappdata.Get("eorno");
            var val8 = "&hasexp=" + hfappdata.Get("hasexp");
            var val9 = "&hasmisc=" + hfappdata.Get("hasmisc");
            var val10 = "&teller=" + hfappdata.Get("teller");

            let urlParams = val0.concat(val1, val2, val3, val4, val5, val6, val7, val8, val9, val10);
            document.getElementById("FrameToPrint").src = urlParams;
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <%--page loading panel--%>
    <dx:ASPxLoadingPanel ID="lpmain" runat="server" ClientInstanceName="lpmain" Width="100px" Modal="True"></dx:ASPxLoadingPanel>
    <%--grid view extras--%>
    <dx:ASPxTimer runat="server" ID="trefresh" ClientInstanceName="trefresh" Interval="90000">
        <ClientSideEvents Tick="refreshgrid" />
    </dx:ASPxTimer>

    <%--applic view extras--%>
    <dx:ASPxTextBox runat="server" ID="insertdt" Text="true" ClientVisible="false"></dx:ASPxTextBox>
    <%--enable or disable insert to database--%>
    <dx:ASPxCallbackPanel runat="server" ID="cbpispaid" ClientInstanceName="cbpispaid" OnCallback="cbpispaid_Callback">
        <SettingsLoadingPanel Enabled="false" />
        <ClientSideEvents EndCallback="showpopup" />
        <PanelCollection>
            <dx:PanelContent>
                <dx:ASPxHiddenField runat="server" ClientInstanceName="hfispaid" ID="hfispaid"></dx:ASPxHiddenField>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
    <dx:ASPxCallbackPanel runat="server" ID="cbpupdatestatus" ClientInstanceName="cbpupdatestatus" OnCallback="cbpupdatestatus_Callback">
        <SettingsLoadingPanel Enabled="false" />
        <ClientSideEvents EndCallback="showprint" />
        <PanelCollection>
            <dx:PanelContent>
                <dx:ASPxHiddenField runat="server" ID="hfappdata" ClientInstanceName="hfappdata"></dx:ASPxHiddenField>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>

    <div class="row container">
        <div class="col s12 center">
            <dx:ASPxLabel runat="server" ID="lblofficename" ClientInstanceName="lblofficename" Text="MAIN OFFICE" Font-Bold="true" Font-Size="XX-Large"></dx:ASPxLabel>
        </div>
        <div class="col s12 center">
            <dx:ASPxLabel runat="server" ID="lbltellercode" ClientInstanceName="lbltellercode" Text="TELLER CODE: 030" Font-Bold="true" Font-Size="Large" ForeColor="#194569"></dx:ASPxLabel>
        </div>

        <hr />
        <dx:ASPxPageControl runat="server" ID="pcmain" ClientInstanceName="pcmain" Width="100%" ShowTabs="false">
            <TabPages>
                <dx:TabPage Name="cashier gridview">
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:ASPxCallback runat="server" ClientInstanceName="refreshGrid">
                                <ClientSideEvents CallbackComplete="function(){ gvmainlist.Refresh(); }" />
                            </dx:ASPxCallback>
                            <div class="col s12">
                                <br />
                                <br />
                                <dx:ASPxLabel runat="server" Text="Please Search Specific Reference Number" Font-Bold="true" Font-Size="Large" ForeColor="#194569"></dx:ASPxLabel>
                            </div>
                            <div class="col s12 center">
                                <div class="col s11">
                                    <dx:ASPxTextBox runat="server" ID="searchTB" ClientInstanceName="searchTB" Width="100%" Height="58px"></dx:ASPxTextBox>
                                </div>
                                <div class="col s1">
                                    <dx:ASPxButton runat="server" Text="&#xf002; Search" Height="58px" BackColor="#194569" AutoPostBack="false">
                                        <ClientSideEvents Click="function(){ refreshGrid.PerformCallback(); }" />
                                    </dx:ASPxButton>
                                </div>
                            </div>
                            <div class="col s12 center">
                            </div>

                            <dx:ASPxGridView runat="server" ID="gvmainlist" ClientInstanceName="gvmainlist" DataSourceID="sqlmainlist">
                                <ClientSideEvents CustomButtonClick="gridclick" />
                                <Paddings Padding="19" />
                                <Images>
                                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                </Images>
                                <SettingsLoadingPanel ImagePosition="Top" Mode="ShowOnStatusBar" />
                                <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                <SettingsBehavior AllowFocusedRow="true" EnableRowHotTrack="true" />
                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="1" ShowEmptyDataRows="true"></SettingsPager>
                                <SettingsSearchPanel CustomEditorID="txtSearch" />
                                <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                                <Styles>
                                    <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                                    <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                    <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                                </Styles>
                               <%--<Toolbars>
                                    <dx:GridViewToolbar Visible="true">
                                        <Items>
                                            <dx:GridViewToolbarItem>
                                                <Template>
                                                    <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search using Applic #, Reference #, or OPS #" Width="300px"></dx:ASPxButtonEdit>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>--%>
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="ID" Caption="Applic No." CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Name"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="DOB" Caption="Birthdate" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="REF_NO" Caption="Reference No." CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="OPS_ID" Caption="OPS No." CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>

                                    <dx:GridViewDataTextColumn FieldName="GENDER" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="REF_NO" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="OPS_BY_USERNAME" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="PROFILE_ID" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="OL_TRANS_ID" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="ICARD_NO" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="PAYMENT_YEARS" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="HAS_EXP" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="HAS_MISC" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="IS_OTHER_OPS" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewCommandColumn Caption=" ">
                                        <CustomButtons>
                                            <dx:GridViewCommandColumnCustomButton Text="&#xf044; Details" Styles-FocusRectStyle-Font-Size="Large">
                                            </dx:GridViewCommandColumnCustomButton>
                                        </CustomButtons>
                                    </dx:GridViewCommandColumn>
                                </Columns>
                            </dx:ASPxGridView>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:TabPage>
                <dx:TabPage Name="cashier details">
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:ASPxCallbackPanel runat="server" ID="cbpgetvalues" ClientInstanceName="cbpgetvalues">
                                <SettingsLoadingPanel Enabled="false" />
                                <ClientSideEvents EndCallback='function(){ gvfees.Refresh();  }' />
                                <PanelCollection>
                                    <dx:PanelContent>
                                        <dx:ASPxHiddenField runat="server" ID="hfvalues" ClientInstanceName="hfvalues"></dx:ASPxHiddenField>
                                        <div class="col s6" style="padding-top: 19px">
                                            <div class="row">
                                                <div class="col s12">
                                                    <div class="col s12">
                                                        <dx:ASPxLabel runat="server" Text="&#xf060;    Back" Font-Bold="false" Font-Size="X-Large" Cursor="pointer" ForeColor="#627085">
                                                            <ClientSideEvents Click='function(){ var indexTab = (pcmain.GetActiveTab()).index; pcmain.SetActiveTab(pcmain.GetTab(indexTab - 1)); btnupdate.SetEnabled(false); }' />
                                                        </dx:ASPxLabel>
                                                        <hr />
                                                    </div>
                                                    <div class="col s12" style="margin-left: 15px;">
                                                        <dx:ASPxLabel runat="server" ID="lblapplicid" ClientInstanceName="lblapplicid" Font-Bold="true" Font-Size="X-Large"></dx:ASPxLabel>
                                                    </div>
                                                    <div class="col s12" style="margin-left: 15px;">
                                                        <dx:ASPxLabel runat="server" ID="lblopsno" ClientInstanceName="lblopsno" Font-Bold="false" Font-Size="X-Large" ForeColor="#194569"></dx:ASPxLabel>
                                                    </div>
                                                    <div class="col s12" style="margin-left: 15px;">
                                                        <dx:ASPxLabel runat="server" ID="lblrefno" ClientInstanceName="lblrefno" Font-Bold="false" Font-Size="X-Large" ForeColor="#194569"></dx:ASPxLabel>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="row">
                                                <dx:ASPxFormLayout runat="server" ID="fldetails" ClientInstanceName="fldetails" Width="100%" ColumnCount="2">
                                                    <Items>
                                                        <%-- personal details --%>
                                                        <dx:LayoutGroup Caption=" " GroupBoxStyle-Border-BorderStyle="None">
                                                            <GroupBoxStyle>
                                                                <Caption Font-Bold="true" Font-Size="Large"></Caption>
                                                            </GroupBoxStyle>
                                                            <SettingsItemCaptions Location="Top" />
                                                            <Items>
                                                                <dx:LayoutItem Caption="NAME">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxTextBox runat="server" ID="tbfullname" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                <Border BorderWidth="0" />
                                                                                <BorderBottom BorderWidth="1" />
                                                                            </dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="BIRTHDATE">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxTextBox runat="server" ID="tbdob" ClientInstanceName="tbdob" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                <Border BorderWidth="0" />
                                                                                <BorderBottom BorderWidth="1" />
                                                                            </dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="SEX">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxTextBox runat="server" ID="tbsex" ClientInstanceName="tbdob" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                <Border BorderWidth="0" />
                                                                                <BorderBottom BorderWidth="1" />
                                                                            </dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="I-Card No.">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxTextBox runat="server" ID="tbicard" ClientInstanceName="tbicard" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                <Border BorderWidth="0" />
                                                                                <BorderBottom BorderWidth="1" />
                                                                            </dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Caption="Years to Pay">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxTextBox runat="server" ID="tbyears" ClientInstanceName="tbyears" Width="100%" Font-Bold="false" Font-Size="Large" ClientReadOnly="true">
                                                                                <Border BorderWidth="0" />
                                                                                <BorderBottom BorderWidth="1" />
                                                                            </dx:ASPxTextBox>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>
                                                    </Items>
                                                </dx:ASPxFormLayout>
                                            </div>
                                        </div>
                                        <div class="col s6">
                                            <div>
                                                <dx:ASPxGridView runat="server" ID="gvfees" ClientInstanceName="gvfees" DataSourceID="sqlitemdetails" Font-Size="Large">
                                                    <ClientSideEvents EndCallback="function(){ lpmain.Hide(); var indexTab = (pcmain.GetActiveTab()).index; pcmain.SetActiveTab(pcmain.GetTab(indexTab + 1)); btnupdate.SetEnabled(true); }" />
                                                    <Paddings Padding="19" />
                                                    <Settings ShowFooter="true" />
                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                    <SettingsPager Position="Bottom" AlwaysShowPager="false" Mode="ShowPager" PageSize="11" ShowEmptyDataRows="true"></SettingsPager>
                                                    <SettingsLoadingPanel Mode="Disabled" />
                                                    <Styles>
                                                        <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                                                        <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                                        <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                                                        <Footer ForeColor="Red" Font-Size="XX-Large" Font-Bold="true"></Footer>
                                                    </Styles>
                                                    <TotalSummary>
                                                        <dx:ASPxSummaryItem Tag="TOTAL" FieldName="TOTAL" ShowInColumn="ITEM_FEE" SummaryType="Sum" DisplayFormat="Total: #,#.##" />
                                                    </TotalSummary>
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn FieldName="NAME" Caption="Item Name"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="QTY" Caption="Quantity"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="ITEM_FEE" Caption="Item Fee"></dx:GridViewDataTextColumn>
                                                    </Columns>
                                                </dx:ASPxGridView>
                                            </div>
                                            <div style="padding-left: 19px; padding-right: 19px;">
                                                <dx:ASPxButton runat="server" ID="btnupdate" BackColor="#6ea6cb" ClientInstanceName="btnupdate" Text="&#xf02f; PRINT OR" Width="100%" Height="60px" Font-Size="Larger" ClientEnabled="false" AutoPostBack="false">
                                                    <ClientSideEvents Click="function(){ cbpispaid.PerformCallback(); }" />
                                                </dx:ASPxButton>
                                            </div>
                                            <div style="padding-left: 19px; padding-right: 19px;">
                                                <dx:ASPxComboBox runat="server" ID="cmbPrinter" ClientInstanceName="cmbPrinter" AllowNull="false" Caption="OR Layout" Width="100%" SelectedIndex="0" CaptionSettings-Position="Top">
                                                    <Items>
                                                        <dx:ListEditItem Text="LX" Value="0"/>
                                                        <dx:ListEditItem Text="EPSON" Value="1"/>
                                                    </Items>
                                                </dx:ASPxComboBox>
                                            </div>
                                        </div>
                                    </dx:PanelContent>
                                </PanelCollection>
                            </dx:ASPxCallbackPanel>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:TabPage>
            </TabPages>
        </dx:ASPxPageControl>
    </div>

    <dx:ASPxPopupControl runat="server" ID="ppcconfirm" ClientInstanceName="ppcconfirm" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowOnPageLoad="false" ShowCloseButton="false" HeaderText="&#xf059; Confirmation" Width="450px" Height="170px">
        <HeaderStyle Font-Bold="true" BackColor="#194569" ForeColor="White" />
        <ContentCollection>
            <dx:PopupControlContentControl>
                <div class="row">
                    <div class="col s12">
                        <dx:ASPxLabel runat="server" Text="Update Application Status and print OR?" Font-Size="Larger"></dx:ASPxLabel>
                    </div>
                </div>
                <br />
                <br />
                <br />
                <div class="row">
                    <div class="col s6">
                    </div>
                    <div class="col s3">
                        <dx:ASPxButton runat="server" Text="&#xf00d; Cancel" AutoPostBack="false" BackColor="#747474">
                            <ClientSideEvents Click="function(){ ppcconfirm.Hide(); }" />
                        </dx:ASPxButton>
                    </div>
                    <div class="col s3">
                        <dx:ASPxButton runat="server" Text="&#xf00c; Confirm" AutoPostBack="false">
                            <ClientSideEvents Click="updatestatus" />
                        </dx:ASPxButton>
                    </div>
                </div>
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

    <dx:ASPxPopupControl ClientInstanceName="ppcprintload" runat="server" ShowOnPageLoad="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="&#xf02f; Loading" Modal="true" Width="450px" Height="150px">
        <HeaderStyle Font-Bold="true" BackColor="#194569" ForeColor="White" />
        <ContentCollection>
            <dx:PopupControlContentControl>
                <div style="padding-left: 25px; padding-top:20px;">
                    <dx:ASPxLabel runat="server" Text="Please wait for the print preview." Font-Size="XX-Large"></dx:ASPxLabel>
                </div>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <dx:ASPxPopupControl ClientInstanceName="ppcerrormessage" runat="server" ShowOnPageLoad="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="&#xf057; System Error" Modal="true" Width="450px" Height="190px" ShowCloseButton="false">
        <HeaderStyle Font-Bold="true" BackColor="#c72e2e" ForeColor="White" />
        <ContentCollection>
            <dx:PopupControlContentControl>
                <div class="row">
                    <div class="col s12">
                        <dx:ASPxLabel runat="server" ClientInstanceName="lblerrormessage" Text="Update Application Status and print OR?" Font-Size="Larger"></dx:ASPxLabel>
                    </div>
                </div>
                <br />
                <br />
                <br />
                <div class="row">
                    <div class="col s9">
                    </div>
                    <div class="col s3">
                        <dx:ASPxButton runat="server" Text="Close" BackColor="#747474">
                            <ClientSideEvents Click="function(){ ppcerrormessage.Hide(); }" />
                        </dx:ASPxButton>
                    </div>
                </div>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

    <%-- datasources --%>
    <asp:SqlDataSource ID="sqlmainlist" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' SelectCommand="
  SELECT DISTINCT A.ID, A.REF_NO, A.OPS_ID, B.LASTNAME || ' ' || B.FIRSTNAME || ' ' || B.MIDDLENAME AS FULLNAME, B.DOB, B.SEX AS GENDER, A.ICARD_NO, D.OPS_BY_FULLNAME AS OPS_BY_USERNAME, A.REGISTRATION_ID AS PROFILE_ID, E.OL_TRANS_ID, D.PAYMENT_YEARS, F.HAS_MISC, G.HAS_EXP, D.IS_OTHER_OPS 
  FROM APPS A 
  INNER JOIN APP_PROFILES B ON A.PROFILE_ID = B.PROFILE_ID 
  INNER JOIN ARIS_DETAILS D ON A.ID = D.APP_ID 
  INNER JOIN ARIS_REGISTRATIONS E ON A.REGISTRATION_ID = E.ID 
  INNER JOIN (SELECT APP_ID, SUM(CASE WHEN ITMFEE_ID != '88888' THEN 1 ELSE 0 END) AS HAS_MISC FROM APP_FEES WHERE STATUS IS NULL GROUP BY APP_ID) F ON A.ID = F.APP_ID 
  INNER JOIN (SELECT APP_ID, SUM(CASE WHEN ITMFEE_ID = '88888' THEN 1 ELSE 0 END) AS HAS_EXP FROM APP_FEES WHERE STATUS IS NULL GROUP BY APP_ID) G ON A.ID = G.APP_ID 
  WHERE :SPARAM IN (A.OPS_ID, A.REF_NO) AND A.STATUS = '5' AND TRUNC(A.CREATED, 'yyyy') = TRUNC(SYSDATE, 'yyyy') AND A.OFFLOC_ID = :OFFLOC_ID">
        <SelectParameters>
            <asp:Parameter Name="SPARAM" Type="String" />
            <asp:Parameter Name="OFFLOC_ID" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="sqlitemdetails" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT C.NAME, B.QTY, B.ITEM_FEE, (B.QTY*B.ITEM_FEE) AS TOTAL FROM APPS A INNER JOIN APP_FEES B ON A.ID = B.APP_ID INNER JOIN ITM_FEES C ON B.ITMFEE_ID = C.ID WHERE A.ID = :APP_ID AND B.STATUS IS NULL">
        <SelectParameters>
            <asp:Parameter Name="APP_ID" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
