<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="applic_details.aspx.cs" Inherits="BIIS_PORTAL.annualreport.applic_details" %>


<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style type="text/css">
        .profile_img {
            width: 180px;
            height: 180px;
            object-fit: cover;
            margin: 10px auto;
            border: 10px solid #eee;
            border-radius: 50%;
        }
    </style>
    <script type="text/javascript">
        var iscallback = false;
        function updatestatus() {
            if (!iscallback) {
                cbpupdatestatus.PerformCallback();
                iscallback = true;
            }
        }

        function showpopup() {
            if (hfispaid.Get("ispaid") == "0") {
                ppcconfirm.Show();
            } else {
                showprintpreview();
            }
        }

        function showprint() {
            iscallback = false;
            ppcconfirm.Hide();
            if (hfappdata.Get("success") == "0") {
                alert("Payment already processed for this subject.");
            } else if (hfappdata.Get("success") == "1") {
                showprintpreview();
            } else if (hfappdata.Get("success") == "2") {
                alert("Payment already processed for this subject.");
            }
        }

        function showprintpreview() {

            ppcprintload.Show();
            var val0 = "reports/print_or.aspx";
            var val1 = "?a=" + hfappdata.Get("applicid");
            var val2 = "&b=" + hfappdata.Get("orno");
            var val3 = "&c=" + hfappdata.Get("payor");
            var val4 = "&d=" + hfappdata.Get("total");
            var val5 = "&e=" + hfappdata.Get("opsno");
            var val6 = "&f=" + hfappdata.Get("assessor");
            var val7 = "&g=" + hfappdata.Get("eorno");
            var val8 = "&h=" + hfappdata.Get("hasexp");
            var val9 = "&i=" + hfappdata.Get("hasmisc");
            var val10 = "&j=" + hfappdata.Get("teller");

            let urlParams = val0.concat(val1, val2, val3, val4, val5, val6, val7, val8, val9, val10);
            document.getElementById("FrameToPrint").src = urlParams;
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <%--true or false--%>
    <dx:ASPxTextBox runat="server" id="insertdt" Text="true" ClientVisible="false"></dx:ASPxTextBox>
    <%-- callbacks --%>
    <dx:ASPxCallbackPanel runat="server" ID="cbpispaid" ClientInstanceName="cbpispaid" OnCallback="cbpispaid_Callback">
        <ClientSideEvents EndCallback="showpopup" />
        <PanelCollection>
            <dx:PanelContent>
                <dx:ASPxHiddenField runat="server" ClientInstanceName="hfispaid" ID="hfispaid"></dx:ASPxHiddenField>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>

    <dx:ASPxCallbackPanel runat="server" ID="cbpupdatestatus" ClientInstanceName="cbpupdatestatus" OnCallback="cbpupdatestatus_Callback">
        <ClientSideEvents EndCallback="showprint" />
        <PanelCollection>
            <dx:PanelContent>
                <dx:ASPxHiddenField runat="server" ID="hfappdata" ClientInstanceName="hfappdata"></dx:ASPxHiddenField>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>

    <%-- main codes --%>
    <div class="row container">
        <%-- search application --%>
        <div class="row">
            <div class="col s12">
                <div class="col s12">
                    <dx:ASPxLabel runat="server" ID="lblofficename" ClientInstanceName="lblofficename" Text="MAIN OFFICE" Font-Bold="true" Font-Size="XX-Large" ForeColor="#008b6b"></dx:ASPxLabel>
                </div>
                <div class="col s12">
                    <dx:ASPxLabel runat="server" ID="lbltellercode" ClientInstanceName="lbltellercode" Text="TELLER CODE: 030" Font-Bold="true" Font-Size="Large"></dx:ASPxLabel>
                </div>
                <hr />
                <br />
                <div class="col s12">
                    <dx:ASPxLabel runat="server" ID="lblapplicid" ClientInstanceName="lblapplicid" Font-Bold="true" Font-Size="XX-Large" ForeColor="#008b6b"></dx:ASPxLabel>
                </div>
                <div class="col s12">
                    <dx:ASPxLabel runat="server" ID="lblopsno" ClientInstanceName="lblopsno" Font-Bold="true" Font-Size="X-Large"></dx:ASPxLabel>
                </div>
                <div class="col s12">
                    <dx:ASPxLabel runat="server" ID="lblrefno" ClientInstanceName="lblrefno" Font-Bold="true" Font-Size="X-Large"></dx:ASPxLabel>
                </div>
            </div>
        </div>
        <%--<br />--%>
        <%-- application details --%>
        <div class="row">
            <div class="col s7">
                <dx:ASPxFormLayout runat="server" Width="100%">
                    <Items>
                        <%-- item details --%>
                        <dx:LayoutGroup Caption="Item Details">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="Large"></Caption>
                            </GroupBoxStyle>
                            <SettingsItemCaptions Location="Top" />
                            <Items>
                                <dx:LayoutItem Caption="FULLNAME" ShowCaption="False">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxGridView runat="server" ID="gvfees" ClientInstanceName="gvfees" DataSourceID="sqlitemdetails" Font-Size="Large">
                                                <Paddings Padding="19" />
                                                <Images>
                                                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                                </Images>
                                                <SettingsLoadingPanel ImagePosition="Top" Mode="ShowOnStatusBar" />
                                                <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                <SettingsBehavior AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" EnableRowHotTrack="true" AutoExpandAllGroups="true" />
                                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="12" ShowEmptyDataRows="true">
                                                    <PageSizeItemSettings Position="Right" Visible="false" ShowAllItem="true"></PageSizeItemSettings>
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
                                                    <Footer Font-Bold="true" Font-Size="XX-Large" ForeColor="Red" BackColor="White"></Footer>
                                                </Styles>
                                                <SettingsPager Mode="ShowPager">
                                                    <PageSizeItemSettings ShowAllItem="true"></PageSizeItemSettings>
                                                </SettingsPager>
                                                <Settings GroupFormat="{1}" ShowColumnHeaders="true" ShowFooter="true" />
                                                <TotalSummary>
                                                    <dx:ASPxSummaryItem Tag="TOTAL" FieldName="TOTAL" ShowInColumn="ITEM_FEE" SummaryType="Sum" DisplayFormat="Total = #,#.##" />
                                                </TotalSummary>
                                                <Columns>
                                                    <dx:GridViewDataTextColumn FieldName="NAME" Caption="Item Name"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="QTY" Caption="Quantity"></dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="ITEM_FEE" Caption="Item Fee"></dx:GridViewDataTextColumn>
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
            <div class="col s5">
                <dx:ASPxCallbackPanel runat="server" ID="cbpmain" ClientInstanceName="cbpmain">
                    <SettingsLoadingPanel Enabled="true" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout runat="server" ID="fldetails" ClientInstanceName="fldetails" Width="100%" ColumnCount="2">
                                <Items>
                                    <%-- personal details --%>
                                    <dx:LayoutGroup Caption="Applic Details">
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
                                            <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                            <dx:LayoutItem Caption="">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxButton runat="server" ID="btnupdate" ClientInstanceName="btnupdate" Text="&#xf02f; PRINT OR" Width="100%" Height="80px" Font-Size="Larger" AutoPostBack="false">
                                                            <ClientSideEvents Click="function(){ cbpispaid.PerformCallback(); }" />
                                                        </dx:ASPxButton>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                            <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                </Items>
                            </dx:ASPxFormLayout>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </div>
        </div>
    </div>

    <dx:ASPxPopupControl runat="server" ID="ppcconfirm" ClientInstanceName="ppcconfirm" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowOnPageLoad="false" HeaderText="Confirmation" Width="450px" Height="200px">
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
                        <dx:ASPxButton runat="server" Text="&#xf00d; Cancel" AutoPostBack="false" BackColor="Red">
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

    <dx:ASPxPopupControl ClientInstanceName="ppcprintload" runat="server" ShowOnPageLoad="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderText="&#xf02f; Loading" Modal="true" Width="450px" Height="150px">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <div style="padding-left: 20px">
                    <dx:ASPxLabel runat="server" Text="Please wait for the print preview." Font-Size="XX-Large"></dx:ASPxLabel>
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

    <%-- datasources --%>
    <asp:SqlDataSource ID="sqlitemdetails" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT C.NAME, B.QTY, B.ITEM_FEE, (B.QTY*B.ITEM_FEE) AS TOTAL FROM APPS A INNER JOIN APP_FEES B ON A.ID = B.APP_ID INNER JOIN ITM_FEES C ON B.ITMFEE_ID = C.ID WHERE A.ID = :APP_ID AND B.STATUS IS NULL">
        <SelectParameters>
            <asp:Parameter Name="APP_ID" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
