<%@ Page Title="Documentary Stamp | Collection Report" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="doc_stamp_collections.aspx.cs" Inherits="BIIS_PORTAL.cash.doc_stamp_collections" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style>
        .margin-5-x-px {
            margin: 0 5px !important;
        }
    </style>
    <script type="text/javascript" src="<%= ResolveUrl("~/assets/js/moment.min.js") %>"></script>
    <script>
        function btnSearchOnClick(s, e) {
            if (ASPxClientEdit.ValidateGroup('vgSearch')) {
                gvCollections.Refresh();
            }
        }

        function btnPrintReportOnClick(s, e) {
            if (ASPxClientEdit.ValidateGroup('vgSearch')) {
                window.open(`document_viewer.aspx?date=${moment(deDate.GetValue()).format("YYYYMMDD")}&teller=${cmbTeller.GetValue()}`, '_blank');
            }
        }


    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <div class="center-align">
                <img id="imgLogo" src="<%= ResolveUrl("~/assets/images/bi_logo_embossed.png") %>" alt="BI Logo" />
                <h4>BUREAU OF IMMIGRATION</h4>
                <h4>REPUBLIC OF THE PHILIPPINES</h4>
                <h4>DOCUMENTARY STAMP COLLECTIONS REPORT</h4>
            </div>
        </div>
    </div>
    <hr />
    <div class="row">
        <div class="col s12">
            <div class="card">
                <dx:ASPxCallbackPanel runat="server" ID="cpCollections" ClientInstanceName="cpCollections" Width="100%">
                    <PanelCollection>
                        <dx:PanelContent runat="server">
                            <dx:ASPxFormLayout Font-Bold="true" runat="server" Width="100%" ColumnCount="12" SettingsAdaptivity-GridSettings-StretchLastItem="True">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700">
                                </SettingsAdaptivity>
                                <SettingsItemCaptions Location="Top" />
                                <Items>
                                    <dx:LayoutGroup ShowCaption="False" ColumnSpan="6" ColumnCount="12">
                                        <Items>
                                            <dx:LayoutItem Caption="Date" ColumnSpan="12">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxDateEdit ID="deDate" ClientInstanceName="deDate" DisplayFormatString="MMMM dd yyyy" EditFormatString="MMMM dd yyyy" NullText="MMMM dd yyyy" runat="server" Width="100%">
                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                            <ValidationSettings ValidationGroup="vgSearch" Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                                                <RequiredField IsRequired="true" ErrorText="Required" />
                                                                <ErrorFrameStyle Wrap="True" />
                                                            </ValidationSettings>
                                                        </dx:ASPxDateEdit>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>

                                            <dx:LayoutItem Caption="Cashier/Teller Name (optional)" ColumnSpan="12">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxComboBox runat="server" ID="cmbTeller" ValueType="System.String" ClientInstanceName="cmbTeller" NullText="Cashier/Teller Name" AllowNull="True" AllowEllipsisInText="True" Width="100%" NullTextDisplayMode="UnfocusedAndFocused" ValueField="USER_ID" TextField="USER_NAM" DataSourceID="dsUserTeller">
                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                            <ValidationSettings Display="Dynamic" ValidationGroup="vgSearch" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                                                <ErrorFrameStyle Wrap="True" />
                                                            </ValidationSettings>
                                                        </dx:ASPxComboBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>

                                            <dx:LayoutItem ShowCaption="False" ColumnSpan="12" HorizontalAlign="Right">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxButton runat="server" ID="btnPrintReport" ClientInstanceName="btnPrintReport" AutoPostBack="False" Text="Print Report" UseSubmitBehavior="False" Height="50px" Width="150px" CssClass="btn blue darken-1 waves-effect waves-light margin-5-x-px">
                                                            <Image IconID="actions_print_16x16devav" />
                                                            <ClientSideEvents Click="btnPrintReportOnClick" />
                                                        </dx:ASPxButton>

                                                        <dx:ASPxButton runat="server" ID="btnSearch" ClientInstanceName="btnSearch" AutoPostBack="False" Text="Search" Height="50px" UseSubmitBehavior="False" Width="150px">
                                                            <Image IconID="actions_search_16x16devav"></Image>
                                                            <ClientSideEvents Click="btnSearchOnClick" />
                                                        </dx:ASPxButton>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                    <dx:LayoutItem ShowCaption="False" ColumnSpan="12">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxGridView runat="server" ID="gvCollections" ClientInstanceName="gvCollections" Width="100%" KeyFieldName="REF_NO" OnCustomColumnDisplayText="gvCollections_OnCustomColumnDisplayText">
                                                    <Styles>
                                                        <AlternatingRow Enabled="True" />
                                                        <Header Font-Bold="true" HorizontalAlign="Center" VerticalAlign="Middle"></Header>
                                                        <Cell HorizontalAlign="Center" VerticalAlign="Middle"></Cell>
                                                        <LoadingPanel BackColor="Transparent" CssClass="z-depth-0" Border-BorderWidth="0" />
                                                    </Styles>
                                                    <Settings ShowFooter="True" />
                                                    <SettingsBehavior AllowFocusedRow="True" AllowSelectByRowClick="True" />
                                                    <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                    </SettingsPager>
                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" AllowOnlyOneAdaptiveDetailExpanded="True" />
                                                    <SettingsPopup>
                                                        <HeaderFilter Height="200">
                                                            <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchAtWindowInnerWidth="768" MinHeight="300" />
                                                        </HeaderFilter>
                                                    </SettingsPopup>
                                                    <Images>
                                                        <LoadingPanel Height="120px" Url="../../assets/images/rolling.svg" />
                                                    </Images>
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn Caption="NO.">
                                                            <PropertiesTextEdit NullText="N/A" NullDisplayText="N/A" />
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="OrMisc.MORDATE" Caption="DATE">
                                                            <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy" />
                                                        </dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataTextColumn Caption="OR NO." FieldName="OrMisc.MORNO" SortOrder="Ascending" SortIndex="0">
                                                            <PropertiesTextEdit NullText="N/A" NullDisplayText="N/A" />
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn Caption="PAYOR" FieldName="AppProfileMstr.PayorName">
                                                            <PropertiesTextEdit NullText="N/A" NullDisplayText="N/A" />
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn Caption="CASHIER/TELLER NAME" FieldName="OrMisc.UserTab1.USER_NAM">
                                                            <PropertiesTextEdit NullText="N/A" NullDisplayText="N/A" />
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataSpinEditColumn Caption="AMOUNT COLLECTED" FieldName="AssessItems.ITEM_FEE">
                                                            <PropertiesSpinEdit DisplayFormatString="{0:N}" />
                                                        </dx:GridViewDataSpinEditColumn>
                                                    </Columns>
                                                    <TotalSummary>
                                                        <dx:ASPxSummaryItem FieldName="AssessItems.ITEM_FEE" SummaryType="Sum" ValueDisplayFormat="{0:N}"></dx:ASPxSummaryItem>
                                                    </TotalSummary>
                                                </dx:ASPxGridView>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>
                            </dx:ASPxFormLayout>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </div>
        </div>
    </div>
    <asp:SqlDataSource runat="server" ID="dsUserTeller" ConnectionString='<%$ ConnectionStrings:BIVAIS_DBA_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BIVAIS_DBA_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT USER_ID, USER_NAM FROM USERTAB1 WHERE USER_ID IS NOT NULL ORDER BY USER_ID" />
</asp:Content>
