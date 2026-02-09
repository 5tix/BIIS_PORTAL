<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="tvs-stats.aspx.cs" Inherits="BIIS_PORTAL.tvsstats.tvs_stats" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container">
        <div class="col s12 row">
            <div class="pull-left">
                <div class="col">
                    <dx:ASPxButton runat="server" CssClass="btn" ID="btndate" ClientInstanceName="btndate" Text="&#xf133; SELECT DATE" AutoPostBack="false">
                        <ClientSideEvents Click="function(s, e){ popupdatefilter.Show(); }" />
                    </dx:ASPxButton>

                </div>
            </div>
        </div>
        <div class="col s12">
            <dx:ASPxCallbackPanel runat="server" ID="cbptvsmain" ClientInstanceName="cbptvsmain" OnCallback="cbptvsmain_Callback">
                <PanelCollection>
                    <dx:PanelContent>
                        <dx:ASPxPageControl runat="server" ID="pagermain" ClientInstanceName="pagermain" Width="100%">
                            <TabPages>
                                <dx:TabPage Text="Overall Summary">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <div class="pull-right">
                                                <div class="col">
                                                    <dx:ASPxButton runat="server" CssClass="btn" ID="btnprint" ClientInstanceName="btnprint" Text="&#xf02f; PRINT" AutoPostBack="false">
                                                        <ClientSideEvents Click="function(s, e){ popupprint.Show(); cbp_print.PerformCallback(); }" />
                                                    </dx:ASPxButton>
                                                </div>
                                            </div>
                                            <dx:ASPxFormLayout runat="server" Width="100%">
                                                <Items>
                                                    <dx:LayoutGroup Caption="TOTAL COLLECTION" ColCount="4">
                                                        <SettingsItemCaptions Location="Top" />
                                                        <Items>
                                                            <dx:LayoutItem Caption="MISCELLANEOUS" Width="25%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxLabel runat="server" ID="txtextensionmisc" ClientInstanceName="txtextensionmisc" Text="-"></dx:ASPxLabel>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem Caption="EXPRESS" Width="25%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxLabel runat="server" ID="txtextensionexpr" ClientInstanceName="txtextensionexpr" Text="-"></dx:ASPxLabel>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem Caption="LSVVE" Width="25%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxLabel runat="server" ID="txtextensionlsvve" ClientInstanceName="txtextensionlsvve" Text="-"></dx:ASPxLabel>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem Caption="VISA WAIVER" Width="25%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxLabel runat="server" ID="txtextensionlwaiver" ClientInstanceName="txtextensionlwaiver" Text="-"></dx:ASPxLabel>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                        </Items>
                                                    </dx:LayoutGroup>
                                                    <dx:LayoutGroup Caption="FINES AND PENALTIES" ColCount="4">
                                                        <SettingsItemCaptions Location="Top" />
                                                        <Items>
                                                            <dx:LayoutItem Caption="ADMINISTRATIVE FINE" Width="25%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxLabel runat="server" ID="txtextensionadminfine" ClientInstanceName="txtextensionadminfine" Text="-"></dx:ASPxLabel>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem Caption="ANNUAL REPORT FINE" Width="25%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxLabel runat="server" ID="txtextensionannualfine" ClientInstanceName="txtextensionannualfine" Text="-"></dx:ASPxLabel>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem Caption="MONTHLY EXTENSION FINE" Width="25%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxLabel runat="server" ID="txtextensionmonthlyfine" ClientInstanceName="txtextensionmonthlyfine" Text="-"></dx:ASPxLabel>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem Caption="VISA WAIVER FINE" Width="25%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxLabel runat="server" ID="txtextensionvisafine" ClientInstanceName="txtextensionvisafine" Text="-"></dx:ASPxLabel>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                                            <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                                            <dx:EmptyLayoutItem></dx:EmptyLayoutItem>
                                                            <dx:LayoutItem Caption="GRAND TOTAL">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxLabel runat="server" ID="txtextensiontotalfine" ClientInstanceName="txtextensiontotalfine" Text="-"></dx:ASPxLabel>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                        </Items>
                                                    </dx:LayoutGroup>
                                                    <dx:LayoutGroup Caption="STATISTICAL DATA" ColCount="2">
                                                        <SettingsItemCaptions Location="Top" />
                                                        <Items>
                                                            <dx:LayoutItem Caption="PAID TVS TRANSACTIONS" Width="50%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxLabel runat="server" ID="txtextensionpaidcount" ClientInstanceName="txtextensionpaidcount" Text="-"></dx:ASPxLabel>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem Caption="PAID TVS EXTENSION ACR ICARD PAYMENT" Width="50%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxLabel runat="server" ID="txtextensionpaidacr" ClientInstanceName="txtextensionpaidacr" Text="-"></dx:ASPxLabel>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                        </Items>
                                                    </dx:LayoutGroup>
                                                    <dx:LayoutGroup Caption="NUMBER OF STICKERS USED" ColCount="2">
                                                        <SettingsItemCaptions Location="Top" />
                                                        <Items>
                                                            <dx:LayoutItem Caption="NUMBER OF APPROVED STICKERS" Width="50%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxLabel runat="server" ID="txtstickerapproved" ClientInstanceName="txtstickerapproved" Text="-"></dx:ASPxLabel>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem Caption="NUMBER OF CANCELLED STICKERS" Width="50%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxLabel runat="server" ID="txtstickercancelled" ClientInstanceName="txtstickercancelled" Text="-"></dx:ASPxLabel>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                        </Items>
                                                    </dx:LayoutGroup>
                                                </Items>
                                            </dx:ASPxFormLayout>
                                        </dx:ContentControl>
                                    </ContentCollection>
                                </dx:TabPage>
                                <dx:TabPage Text="Implementor Summary">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <dx:ASPxPageControl runat="server" ID="pagerassementor" ClientInstanceName="pagerassementor" Width="100%" >
                                                <TabPages>
                                                    <dx:TabPage Text=" All Sticker Output">
                                                        <ContentCollection>
                                                            <dx:ContentControl>
                                                                <dx:ASPxGridView runat="server" ID="gridimplementora" ClientInstanceName="gridimplementora" OnDataBinding="grid_DataBinding">
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar ItemAlign="Left">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem Command="ExportToXls" />
                                                                                <dx:GridViewToolbarItem Command="ExportToXlsx" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                                                                    <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                                                                    <SettingsLoadingPanel Mode="Disabled" />
                                                                    <SettingsDataSecurity AllowInsert="False"></SettingsDataSecurity>
                                                                    <SettingsPager ShowEmptyDataRows="true"></SettingsPager>
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="FULLNAME" VisibleIndex="1">
                                                                            <Settings AllowHeaderFilter="True" />
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="VISA_STATUS" VisibleIndex="2" Caption="USED/CANCELLED">
                                                                            <Settings AllowHeaderFilter="True" />
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="TOTALCOUNT" VisibleIndex="3" Caption="COUNT"></dx:GridViewDataTextColumn>
                                                                    </Columns>
                                                                </dx:ASPxGridView>
                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                    <dx:TabPage Text="All MR Applications">
                                                        <ContentCollection>
                                                            <dx:ContentControl>
                                                                 <dx:ASPxGridView runat="server" ID="gridimplementorb" ClientInstanceName="gridimplementora" OnDataBinding="grid_DataBinding">
                                                                    <Toolbars>
                                                                        <dx:GridViewToolbar ItemAlign="Left">
                                                                            <Items>
                                                                                <dx:GridViewToolbarItem Command="ExportToXls" />
                                                                                <dx:GridViewToolbarItem Command="ExportToXlsx" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                                                                    <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                                                                    <SettingsLoadingPanel Mode="Disabled" />
                                                                    <SettingsDataSecurity AllowInsert="False"></SettingsDataSecurity>
                                                                    <SettingsPager ShowEmptyDataRows="true"></SettingsPager>
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="FULLNAME" VisibleIndex="1">
                                                                            <Settings AllowHeaderFilter="True" />
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="TOTALCOUNT" VisibleIndex="3" Caption="COUNT"></dx:GridViewDataTextColumn>
                                                                    </Columns>
                                                                </dx:ASPxGridView>
                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                </TabPages>
                                            </dx:ASPxPageControl>
                                            <asp:SqlDataSource ID="sqlimplementora" EnableCaching="true" runat="server" ConnectionString='<%$ ConnectionStrings:BI_TVS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_TVS_OracleDataAccessClient.ProviderName %>'
                                                SelectCommand="SELECT B.FULLNAME, (CASE WHEN A.VISA_STATUS = 0 THEN 'USED' ELSE 'CANCELLED' END) AS VISA_STATUS, COUNT(0) AS TOTALCOUNT FROM VISA_STICKER_DETAILS A, USER_MSTR B WHERE A.IMPLEMENTED_BY=B.USER_ID AND A.VISA_STATUS IN ('0','2') AND FULLNAME != 'VISA EXTENSION USER 1' AND A.IMPLEMENTED_DATE BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) GROUP BY B.FULLNAME, A.VISA_STATUS ORDER BY FULLNAME ASC">
                                                <SelectParameters>
                                                    <asp:SessionParameter SessionField="tvsstatsDATE1" Name="DATE1" Type="DateTime" />
                                                    <asp:SessionParameter SessionField="tvsstatsDATE2" Name="DATE2" Type="DateTime" />
                                                </SelectParameters>
                                            </asp:SqlDataSource>

                                            <asp:SqlDataSource ID="sqlimplementorb" EnableCaching="true" runat="server" ConnectionString='<%$ ConnectionStrings:BI_TVS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_TVS_OracleDataAccessClient.ProviderName %>'
                                                SelectCommand="SELECT B.FULLNAME, COUNT(0) AS TOTALCOUNT FROM VISA_STICKER_DETAILS A, USER_MSTR B, ASSESS_ITEMS C WHERE A.IMPLEMENTED_BY=B.USER_ID AND A.APPLIC_ID = C.APPLIC_ID AND A.VISA_STATUS = '0' AND B.USER_ID != '2007000166' AND C.ITEM_ID = '20017' AND A.IMPLEMENTED_DATE BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) GROUP BY B.FULLNAME ORDER BY FULLNAME ASC">
                                                <SelectParameters>
                                                    <asp:SessionParameter SessionField="tvsstatsDATE1" Name="DATE1" Type="DateTime" />
                                                    <asp:SessionParameter SessionField="tvsstatsDATE2" Name="DATE2" Type="DateTime" />
                                                </SelectParameters>
                                            </asp:SqlDataSource>

                                        </dx:ContentControl>
                                    </ContentCollection>
                                </dx:TabPage>
                                <dx:TabPage Text="Assessor Summary">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <dx:ASPxGridView runat="server" ID="gridassessor" ClientInstanceName="gridassessor" Width="100%"  OnDataBinding="grid_DataBinding">
                                                <Toolbars>
                                                    <dx:GridViewToolbar ItemAlign="Left">
                                                        <Items>
                                                            <dx:GridViewToolbarItem Command="ExportToXls" />
                                                            <dx:GridViewToolbarItem Command="ExportToXlsx" />
                                                        </Items>
                                                    </dx:GridViewToolbar>
                                                </Toolbars>
                                                <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
                                                <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                                                <SettingsLoadingPanel Mode="Disabled" />
                                                <SettingsDataSecurity AllowInsert="False"></SettingsDataSecurity>
                                                <SettingsPager ShowEmptyDataRows="true"></SettingsPager>
                                                <Columns>
                                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" VisibleIndex="1">
                                                        <Settings AllowHeaderFilter="True" />
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="MOPSSTAT" VisibleIndex="2" Caption="ASSESSMENT">
                                                        <Settings AllowHeaderFilter="True" />
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="TOTALCOUNT" VisibleIndex="3" Caption="COUNT"></dx:GridViewDataTextColumn>
                                                </Columns>
                                            </dx:ASPxGridView>
                                            <asp:SqlDataSource ID="sqlassessor" EnableCaching="true" runat="server" ConnectionString='<%$ ConnectionStrings:BI_TVS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_TVS_OracleDataAccessClient.ProviderName %>'
                                                SelectCommand="SELECT B.FULLNAME, A.MOPSSTAT, COUNT(1) AS TOTALCOUNT FROM OPSMISC A, USER_MSTR B WHERE A.ASSESSOR=B.USER_ID AND A.MOPSSTAT IN ('OR ISSUED','CANCELLED') AND A.MOPSDATE BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) GROUP BY B.FULLNAME, A.MOPSSTAT ORDER BY FULLNAME ASC">
                                                <SelectParameters>
                                                    <asp:SessionParameter SessionField="tvsstatsDATE1" Name="DATE1" Type="DateTime" />
                                                    <asp:SessionParameter SessionField="tvsstatsDATE2" Name="DATE2" Type="DateTime" />
                                                </SelectParameters>
                                            </asp:SqlDataSource>
                                        </dx:ContentControl>
                                    </ContentCollection>
                                </dx:TabPage>
                            </TabPages>
                        </dx:ASPxPageControl>

                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>
        </div>

        <dx:ASPxPopupControl runat="server" ID="popupdatefilter" ClientInstanceName="popupdatefilter" ShowOnPageLoad="true" PopupVerticalAlign="WindowCenter" PopupHorizontalAlign="WindowCenter" HeaderText="&#xf133; SELECT DATE" Width="500px">
            <ContentCollection>
                <dx:PopupControlContentControl>
                    <div class="row">
                        <div class="col s6">
                            <dx:ASPxDateEdit runat="server" ID="datefilter1" Caption="Start Date" Width="100%">
                                <CaptionSettings Position="top" />
                            </dx:ASPxDateEdit>
                        </div>
                        <div class="col s6">
                            <dx:ASPxDateEdit runat="server" ID="datefilter2" Caption="End Date" Width="100%">
                                <CaptionSettings Position="top" />
                                <DateRangeSettings StartDateEditID="datefilter1" />
                            </dx:ASPxDateEdit>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col pull right">
                            <dx:ASPxButton runat="server" CssClass="btn" ID="btnselect" ClientInstanceName="btnselect" Text="&#xf274; SELECT" AutoPostBack="false">
                                <ClientSideEvents Click="function(){ popupdatefilter.Hide(); cbptvsmain.PerformCallback(); }" />
                            </dx:ASPxButton>
                        </div>
                    </div>
                </dx:PopupControlContentControl>
            </ContentCollection>
        </dx:ASPxPopupControl>

        <dx:ASPxPopupControl runat="server" ID="popupprint" ClientInstanceName="popupprint" ShowOnPageLoad="false" PopupVerticalAlign="WindowCenter" PopupHorizontalAlign="WindowCenter" HeaderText="&#xf133; PRINT" Width="500px" Height="180px">
            <ContentCollection>
                <dx:PopupControlContentControl>
                    <dx:ASPxCallbackPanel runat="server" ID="cbp_print" ClientInstanceName="cbp_print" Height="50px">
                        <SettingsLoadingPanel Enabled="false" />
                        <PanelCollection>
                            <dx:PanelContent>
                                <dx:ASPxSplitter runat="server" Height="100%">
                                    <Panes>
                                        <dx:SplitterPane ContentUrl="print/tvs-stats-printing.aspx">
                                        </dx:SplitterPane>
                                    </Panes>
                                </dx:ASPxSplitter>
                            </dx:PanelContent>
                        </PanelCollection>
                    </dx:ASPxCallbackPanel>
                </dx:PopupControlContentControl>
            </ContentCollection>
        </dx:ASPxPopupControl>
    </div>
</asp:Content>
