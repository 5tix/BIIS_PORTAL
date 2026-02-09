<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="dashboard.aspx.cs" Inherits="BIIS_PORTAL.annualreport.dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style>
        .totalNum {
            display: block;
            width: 100%;
            font-size: 80px;
            font-weight: bold;
            color: #194569;
        }

        .totalLoc {
            display: block;
            width: 100%;
            font-size: 20px;
            font-weight: bold;
            color: #333333;
            margin-bottom:5px;
        }

        .totalNum1 {
            display: block;
            width: 100%;
            font-size: 45px;
            font-weight: bold;
            color: #194569;
            text-align: center;
        }

        .totalLoc1 {
            display: block;
            width: 100%;
            font-size: 17px;
            font-weight: 600;
            color: #333333;
            text-align: center;
            margin-top: 5px;
            letter-spacing: 0.5px;
        }

        .totalLoc2 {
            font-size: 14px !important;
        }

        .row {
            margin-bottom: 0px !important;
        }

        .lnk1 {
            display: block;
            width: 100%;
            font-size: 16px;
            font-weight: normal;
            color: #507dc1 !important;
            text-align: center;
            text-transform: none !important;
            text-decoration: none;
        }

            .lnk1:hover {
                text-decoration: underline;
            }

        .card-content {
            background-color: #ffffff !important;
        }
    </style>
    <script type="text/javascript">
        function selectedLoc() {
            cbpGetDetails.PerformCallback();
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="container1" style="margin: 0px; padding: 10px 50px;">
        <div class="row">
            <label style="float: right; font-size: 30px; color: #194569;">PAGE IS UNDER CONSTRUCTION</label>
        </div>
        <div class="row" style="padding: 10px 10px;">
            <dx:ASPxComboBox runat="server" ID="cmbLocation" ClientInstanceName="cmbLocation" Caption="LOCATION" Width="50%" CaptionSettings-Position="Top" CaptionStyle-Font-Size="Medium" DataSourceID="LocationDBPortalSQL" TextField="LOCATION_NAME" ValueField="LOCATION_CODE" TextFormatString="{0} [{1}]">
                <ClientSideEvents SelectedIndexChanged="selectedLoc" />
                <Columns>
                    <dx:ListBoxColumn FieldName="LOCATION_CODE" Caption="Location Code" />
                    <dx:ListBoxColumn FieldName="LOCATION_NAME" Caption="Location Name" />
                </Columns>
            </dx:ASPxComboBox>
        </div>



        <asp:SqlDataSource runat="server" ID="LocationDBPortalSQL" ConnectionString='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_PORTAL_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "LOCATION_CODE", "LOCATION_NAME" FROM "LOCATION" ORDER BY "LOCATION_NAME"'></asp:SqlDataSource>

        <dx:ASPxCallbackPanel runat="server" ID="cbpGetDetails" ClientInstanceName="cbpGetDetails" OnCallback="cbpGetDetails_Callback">
            <PanelCollection>
                <dx:PanelContent>
                    <div class="container1" style="margin: 0px;">
                        <div class="col s12">

                            <div class="row">
                                <div class="col s12 m12 l6 xl6">
                                    <div class="card">
                                        <div class="card-content">
                                            <dx:ASPxLabel ID="lblTotalTrans" ClientInstanceName="lblTotalTrans" runat="server" CssClass="totalNum" Text="0"></dx:ASPxLabel>
                                            <label class="totalLoc">Released Annual Report Transactions</label>
                                            <dx:ASPxLabel ID="lblTotalTransLoc" ClientInstanceName="lblTotalTransLoc" runat="server" CssClass="totalLoc" Text="LOCATION NAME"></dx:ASPxLabel>
                                        </div>
                                    </div>
                                </div>
                                <div class="col s12 m12 l6 xl6">
                                    <%--<div class="card">
                                        <div class="card-content">

                                        </div>
                                    </div>--%>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col s12 m12 l3 xl3">
                                    <div class="card">
                                        <div class="card-content">
                                            <dx:ASPxLabel ID="lblTotalPersonal" ClientInstanceName="lblTotalPersonal" runat="server" CssClass="totalNum1" Text="0"></dx:ASPxLabel>
                                            <label class="totalLoc1">Personal</label>
                                        </div>
                                        <%--<div class="card-action">
                                        <a href="#" class="lnk1">List</a>
                                    </div>--%>
                                    </div>
                                </div>
                                <div class="col s12 m12 l3 xl3">
                                    <div class="card">
                                        <div class="card-content">
                                            <dx:ASPxLabel ID="lblTotalPersonalMR" ClientInstanceName="lblTotalPersonalMR" runat="server" CssClass="totalNum1" Text="0"></dx:ASPxLabel>
                                            <label class="totalLoc1">Personal w/ MR</label>
                                        </div>
                                        <%--<div class="card-action">
                                        <a href="#" class="lnk1">List</a>
                                    </div>--%>
                                    </div>
                                </div>
                                <div class="col s12 m12 l3 xl3">
                                    <div class="card">
                                        <div class="card-content">
                                            <dx:ASPxLabel ID="lblTotalExempted" ClientInstanceName="lblTotalExempted" runat="server" CssClass="totalNum1" Text="0"></dx:ASPxLabel>
                                            <label class="totalLoc1">Exempted</label>
                                        </div>
                                        <%--<div class="card-action">
                                        <a href="#" class="lnk1">List</a>
                                    </div>--%>
                                    </div>
                                </div>
                                <div class="col s12 m12 l3 xl3">
                                    <div class="card">
                                        <div class="card-content">
                                            <dx:ASPxLabel ID="lblTotalExemptedMR" ClientInstanceName="lblTotalExemptedMR" runat="server" CssClass="totalNum1" Text="0"></dx:ASPxLabel>
                                            <label class="totalLoc1">Exempted w/ MR</label>
                                        </div>
                                        <%--<div class="card-action">
                                        <a href="#" class="lnk1">List</a>
                                    </div>--%>
                                    </div>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col s12 m12 l3 xl3">
                                    <div class="card">
                                        <div class="card-content">
                                            <dx:ASPxLabel ID="lblTotalRep" ClientInstanceName="lblTotalRep" runat="server" CssClass="totalNum1" Text="0"></dx:ASPxLabel>
                                            <label class="totalLoc1">Representative</label>
                                            <label class="totalLoc1 totalLoc2" style="color: white !important;">.</label>
                                        </div>
                                        <%--<div class="card-action">
                                        <a href="#" class="lnk1">List</a>
                                    </div>--%>
                                    </div>
                                </div>
                                <div class="col s12 m12 l3 xl3">
                                    <div class="card">
                                        <div class="card-content">
                                            <dx:ASPxLabel ID="lblTotalRepMR" ClientInstanceName="lblTotalRepMR" runat="server" CssClass="totalNum1" Text="0"></dx:ASPxLabel>
                                            <label class="totalLoc1">Representative w/ MR</label>
                                            <label class="totalLoc1 totalLoc2" style="color: white !important;">.</label>
                                        </div>
                                        <%--<div class="card-action">
                                        <a href="#" class="lnk1">List</a>
                                    </div>--%>
                                    </div>
                                </div>
                                <div class="col s12 m12 l3 xl3">
                                    <div class="card">
                                        <div class="card-content">
                                            <dx:ASPxLabel ID="lblTotalRepMinor" ClientInstanceName="lblTotalRepMinor" runat="server" CssClass="totalNum1" Text="0"></dx:ASPxLabel>
                                            <label class="totalLoc1">Representative</label>
                                            <label class="totalLoc1 totalLoc2">Minor & Senior Citizen</label>
                                        </div>
                                        <%--<div class="card-action">
                                        <a href="#" class="lnk1">List</a>
                                    </div>--%>
                                    </div>
                                </div>
                                <div class="col s12 m12 l3 xl3">
                                    <div class="card">
                                        <div class="card-content">
                                            <dx:ASPxLabel ID="lblTotalRepMRMinor" ClientInstanceName="lblTotalRepMRMinor" runat="server" CssClass="totalNum1" Text="0"></dx:ASPxLabel>
                                            <label class="totalLoc1">Representative w/ MR</label>
                                            <label class="totalLoc1 totalLoc2">Minor & Senior Citizen</label>

                                        </div>
                                        <%--<div class="card-action">
                                        <a href="#" class="lnk1">List</a>
                                    </div>--%>
                                    </div>
                                </div>



                            </div>

                        </div>
                    </div>
                </dx:PanelContent>
            </PanelCollection>
        </dx:ASPxCallbackPanel>

    </div>
</asp:Content>
