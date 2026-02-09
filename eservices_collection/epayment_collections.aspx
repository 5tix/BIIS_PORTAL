<%@ Page Title="Cash Collection" Language="C#" MasterPageFile="~/MasterRoot.Master" CodeBehind="epayment_collections.aspx.cs" Inherits="BIIS_PORTAL.eservices_collection.epayment_collections" Async="true" %>
<%@ Register Src="~/eservices_collection/epayment_collections_uc/VisaWaiverMiscellanousContentControl.ascx" TagPrefix="uc" TagName="VisaWaiverMiscellanousContentControl" %>
<%@ Register Src="~/eservices_collection/epayment_collections_uc/VisaWaiverExpressContentControl.ascx" TagPrefix="uc" TagName="VisaWaiverExpressContentControl" %>
<%@ Register Src="~/eservices_collection/epayment_collections_uc/EccBMiscellaneousContentControl.ascx" TagPrefix="uc" TagName="EccBMiscellaneousContentControl" %>
<%@ Register Src="~/eservices_collection/epayment_collections_uc/EccBExpressContentControl.ascx" TagPrefix="uc" TagName="EccBExpressContentControl" %>
<%@ Register Src="~/eservices_collection/epayment_collections_uc/WegMiscellaneousContentControl.ascx" TagPrefix="uc" TagName="WegMiscContentControl" %>
<%@ Register Src="~/eservices_collection/epayment_collections_uc/WegExpressContentControl.ascx" TagPrefix="uc" TagName="WegExpressContentControl" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript" src="<%= ResolveUrl("~/assets/js/moment.min.js") %>"></script>
    <style>
        .dxflRequired_MaterialCompact {
            color: red !important;
        }
    </style>
    <script>
        function btnPrintOrOnClick(s, e) {
            if (ASPxClientEdit.ValidateGroup('vgFilter')) {
                if (pcTransactionTypes.GetActiveTabIndex() == 0) {
                    if (pcVisaWaiverPaymentType.GetActiveTabIndex() == 0) {
                        window.open(`download_or.aspx?reference_no=${gvVisaWaiverMiscCollections.GetRowKey(gvVisaWaiverMiscCollections.GetFocusedRowIndex())}&app_name=visa_waiver_online`, '_blank');
                    } else if (pcVisaWaiverPaymentType.GetActiveTabIndex() == 1) {
                        window.open(`download_or.aspx?reference_no=${gvVisaWaiverExpressCollections.GetRowKey(gvVisaWaiverExpressCollections.GetFocusedRowIndex())}&app_name=visa_waiver_online`, '_blank');
                    }
                } else if (pcTransactionTypes.GetActiveTabIndex() == 1) {
                    if (pcEccBPaymentType.GetActiveTabIndex() == 0) {
                        window.open(`download_or.aspx?reference_no=${gvEccBMiscCollections.GetRowKey(gvEccBMiscCollections.GetFocusedRowIndex())}&app_name=ecc_b_online`, '_blank');
                    } else if (pcEccBPaymentType.GetActiveTabIndex() == 1) {
                        window.open(`download_or.aspx?reference_no=${gvEccBExpressCollections.GetRowKey(gvEccBExpressCollections.GetFocusedRowIndex())}&app_name=ecc_b_online`, '_blank');
                    }
                }
            }
        }

        function btnSearchOnClick(s, e) {
            if (ASPxClientEdit.ValidateGroup('vgFilter')) {
                cpCollections.PerformCallback('search');
            }
        }

        function btnPrintReportOnClick(s, e) {
            if (ASPxClientEdit.ValidateGroup('vgFilter')) {
                let app_name, type;
                if (pcTransactionTypes.GetActiveTabIndex() == 0) {
                    if (pcVisaWaiverPaymentType.GetActiveTabIndex() == 0) {
                        app_name = 'visa_waiver_online';
                        type = 'misc';
                       
                    } else {
                        app_name = 'visa_waiver_online';
                        type = 'express';
                    }
                    
                } else if (pcTransactionTypes.GetActiveTabIndex() == 1) {
                    if (pcEccBPaymentType.GetActiveTabIndex() == 0) {
                        app_name = 'ecc_b_online';
                        type = 'misc';
                    } else {
                        app_name = 'ecc_b_online';
                        type = 'express';
                    }
                } else if (pcTransactionTypes.GetActiveTabIndex() == 2) {
                    if (pcWegPaymentType.GetActiveTabIndex() == 0) {
                        app_name = 'weg_online';
                        type = 'misc';
                    } else {
                        app_name = 'weg_online';
                        type = 'express';
                    }
                }

                window.open(`download_ecollection_report.aspx?app_name=${app_name}&type=${type}&created_from=${moment(deDateFrom.GetValue()).format("YYYYMMDD")}&created_to=${moment(deDateTo.GetValue()).format("YYYYMMDD")}`, '_blank');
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
                <h4>E-PAYMENT COLLECTIONS</h4>
            </div>
        </div>
    </div>
    <hr />
    <div class="row">
        <div class="col s12">
            <dx:ASPxCallbackPanel runat="server" ID="cpCollections" ClientInstanceName="cpCollections" Width="100%" OnCallback="cpCollections_OnCallback">
                <PanelCollection>
                    <dx:PanelContent runat="server">
                        <dx:ASPxFormLayout Font-Bold="true" runat="server" Width="100%" CssClass="center-block">
                            <SettingsItemCaptions Location="Top" />
                            <Items>
                                <dx:LayoutGroup ShowCaption="False" ColCount="12" GroupBoxStyle-Border-BorderStyle="None">
                                    <Items>
                                        <dx:LayoutItem Caption="Date From" ColumnSpan="6">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer>
                                                    <dx:ASPxDateEdit ID="deDateFrom" ClientInstanceName="deDateFrom" DisplayFormatString="MMMM dd yyyy hh:mm tt" EditFormatString="MMMM dd yyyy hh:mm tt" NullText="MMMM dd yyyy hh:mm tt" runat="server" Width="100%">
                                                        <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                        <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                        <ValidationSettings ValidationGroup="vgFilter" Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                                            <RequiredField IsRequired="true" ErrorText="Required" />
                                                            <ErrorFrameStyle Wrap="True" />
                                                        </ValidationSettings>
                                                    </dx:ASPxDateEdit>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Date To" ColumnSpan="6">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer>
                                                    <dx:ASPxDateEdit ID="deDateTo" ClientInstanceName="deDateTo" DateRangeSettings-StartDateEditID="date_from" runat="server" DisplayFormatString="MMMM dd yyyy hh:mm tt" EditFormatString="MMMM dd yyyy hh:mm tt" NullText="MMMM dd yyyy hh:mm tt" Width="100%">
                                                        <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                        <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                        <ValidationSettings ValidationGroup="vgFilter" Display="Dynamic" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidateOnLeave="true">
                                                            <RequiredField IsRequired="true" ErrorText="Required" />
                                                            <ErrorFrameStyle Wrap="True" />
                                                        </ValidationSettings>
                                                    </dx:ASPxDateEdit>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutGroup ColumnSpan="12" ColumnCount="12" HorizontalAlign="Right" GroupBoxDecoration="None">
                                            <Items>
                                                <dx:LayoutItem ShowCaption="False">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxButton runat="server" ID="btnPrintOr" ClientInstanceName="btnPrintOr" AutoPostBack="False" Text="Print OR" UseSubmitBehavior="False" Height="50px" Width="150px" CssClass="btn pink darken-1 waves-effect waves-light">
                                                                <Image IconID="actions_print_16x16devav" />
                                                                <ClientSideEvents Click="btnPrintOrOnClick" />
                                                            </dx:ASPxButton>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                                <dx:LayoutItem ShowCaption="False">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxButton runat="server" ID="btnPrintReport" ClientInstanceName="btnPrintReport" AutoPostBack="False" Text="Print Report" UseSubmitBehavior="False" Height="50px" Width="150px" CssClass="btn blue darken-1 waves-effect waves-light">
                                                                <Image IconID="actions_print_16x16devav" />
                                                                <ClientSideEvents Click="btnPrintReportOnClick" />
                                                            </dx:ASPxButton>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                                <dx:LayoutItem ShowCaption="False">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxButton runat="server" ID="btnSearch" ClientInstanceName="btnSearch" AutoPostBack="False" Text="Search" Height="50px" UseSubmitBehavior="False" Width="150px">
                                                                <Image IconID="actions_search_16x16devav"></Image>
                                                                <ClientSideEvents Click="btnSearchOnClick" />
                                                            </dx:ASPxButton>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                            </Items>
                                        </dx:LayoutGroup>

                                    </Items>
                                </dx:LayoutGroup>
                            </Items>
                        </dx:ASPxFormLayout>
                        <dx:ASPxPageControl runat="server" ID="pcTransactionTypes" ClientInstanceName="pcTransactionTypes" Width="100%" OnActiveTabChanged="pcTransactionTypes_OnActiveTabChanged" AutoPostBack="True">
                            <TabPages>
                                <dx:TabPage Text="VISA WAIVER (ONLINE)" Name="VisaWaiver">
                                    <ContentCollection>
                                        <dx:ContentControl runat="server">
                                            <dx:ASPxPageControl runat="server" ID="pcVisaWaiverPaymentType" ClientInstanceName="pcVisaWaiverPaymentType" Width="100%">
                                                <TabPages>
                                                    <dx:TabPage Text="Misc" Name="VisaWaiverMisc">
                                                        <ContentCollection>
                                                            <dx:ContentControl runat="server">
                                                                <uc:VisaWaiverMiscellanousContentControl runat="server" ID="VisaWaiverMiscellanousContentControl1" />
                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                    <dx:TabPage Text="Express" Name="VisaWaiverExpress">
                                                        <ContentCollection>
                                                            <dx:ContentControl runat="server">
                                                                <uc:VisaWaiverExpressContentControl runat="server" ID="VisaWaiverExpressContentControl1" />
                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                </TabPages>
                                            </dx:ASPxPageControl>
                                        </dx:ContentControl>
                                    </ContentCollection>
                                </dx:TabPage>
                                <dx:TabPage Text="ECC B (ONLINE)" Name="EccB">
                                    <ContentCollection>
                                        <dx:ContentControl runat="server">
                                            <dx:ASPxPageControl runat="server" ID="pcEccBPaymentType" ClientInstanceName="pcEccBPaymentType" Width="100%">
                                                <TabPages>
                                                    <dx:TabPage Text="Misc" Name="EccBMisc">
                                                        <ContentCollection>
                                                            <dx:ContentControl runat="server">
                                                                <uc:EccBMiscellaneousContentControl runat="server" ID="EccBMiscellaneousContentControl1" />
                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                    <dx:TabPage Text="Express" Name="EccBExpress">
                                                        <ContentCollection>
                                                            <dx:ContentControl runat="server">
                                                                <uc:EccBExpressContentControl runat="server" ID="EccBExpressContentControl1" />
                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                </TabPages>
                                            </dx:ASPxPageControl>
                                        </dx:ContentControl>
                                    </ContentCollection>
                                </dx:TabPage>
                                <dx:TabPage Text="WAIVER OF EXCLUSION GROUND (W.E.G.)" Name="Weg">
                                    <ContentCollection>
                                        <dx:ContentControl runat="server">
                                            <dx:ASPxPageControl runat="server" ID="pcWegPaymentType" ClientInstanceName="pcWegPaymentType" Width="100%">
                                                <TabPages>
                                                    <dx:TabPage Text="Misc" Name="EccBMisc">
                                                        <ContentCollection>
                                                            <dx:ContentControl runat="server">
                                                                <uc:WegMiscContentControl runat="server" ID="WegMiscContentControl1" />
                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                    <dx:TabPage Text="Express" Name="EccBExpress">
                                                        <ContentCollection>
                                                            <dx:ContentControl runat="server">
                                                                <uc:WegExpressContentControl runat="server" ID="WegExpressContentControl1" />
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
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>
        </div>
    </div>
    <asp:SqlDataSource runat="server" ID="dsPaymentChannel" ConnectionString='<%$ ConnectionStrings:BI_OAS %>' ProviderName='<%$ ConnectionStrings:BI_OAS.ProviderName %>' SelectCommand="SELECT * FROM PAYMENT_CHANNEL WHERE DELETED_AT IS NULL" />
</asp:Content>
