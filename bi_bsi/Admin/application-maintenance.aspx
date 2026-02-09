<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="application-maintenance.aspx.cs" Inherits="BIIS_PORTAL.bi_bsi.Admin.application_maintenance" Async="true" %>

<%@ Register Assembly="DevExpress.Web.Bootstrap.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.Bootstrap" TagPrefix="dx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link rel="stylesheet" href="<%= ResolveUrl("~/assets/fullcalendar/fullcalendar.min.css") %>" />
    <script type="text/javascript" src="<%= ResolveUrl("~/assets/fullcalendar/lib/moment.min.js") %>"></script>
    <script type="text/javascript" src="<%= ResolveUrl("~/assets/fullcalendar/fullcalendar.min.js") %>"></script>
    <script type="text/javascript" src="<%= ResolveUrl("~/assets/fullcalendar/gcal.min.js") %>"></script>
    <!--Import Google Icon Font-->
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet" />
    <!--Let browser know website is optimized for mobile-->
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <!--Import Google Icon Font-->
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet" />
    <!--Let browser know website is optimized for mobile-->
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons" />
    <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Roboto|Varela+Round" />
    <link rel="stylesheet" href="../Content/Css/application-maintenance.css" />
    <script type="text/javascript" src="../Content/Javascript/application-maintenance.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <style type="text/css">
     
    </style>
    <iframe id="FrameToPrint" name="PrintingFrame" style="position: absolute; display: none"></iframe>
    <h4 style="color: black; text-align: center">RA 9225 APPLICATION</h4>
    <h5 style="color: black; text-align: center">MAINTENANCE SYSTEM</h5>
    <div class="container">
        <div class="row">
            <div class="col s12">
                <dx:ASPxFormLayout runat="server" ID="ApplicationTopDetails" ClientVisible="true" UseDefaultPaddings="true">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="650" />
                    <Items>
                        <dx:LayoutGroup ShowCaption="False" ColCount="4" GroupBoxDecoration="None" UseDefaultPaddings="true">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="13" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Left" ColumnSpan="4">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="ASPxLabel5" ClientInstanceName="tbApplicationID" runat="server" Font-Size="X-Large" Font-Bold="true" Text="R.A 9225 MAINTENANCE" Theme="Moderno">
                                            </dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Center" ColumnSpan="4">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout1" CssClass="formLayout" ClientVisible="true" UseDefaultPaddings="false" Width="100%">
                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="650" />
                                                <Items>
                                                    <dx:LayoutGroup ShowCaption="False" ColCount="4" GroupBoxDecoration="None" UseDefaultPaddings="true">
                                                        <SettingsItemCaptions Location="Bottom" />
                                                        <GroupBoxStyle>
                                                            <Caption Font-Bold="true" Font-Size="13" />
                                                        </GroupBoxStyle>
                                                        <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                            <Breakpoints>
                                                                <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="1" Name="S" />
                                                                <dx:LayoutBreakpoint MaxWidth="768" ColumnCount="2" Name="M" />
                                                                <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="4" Name="L" />
                                                            </Breakpoints>
                                                        </GridSettings>
                                                        <Items>
                                                            <dx:LayoutItem ShowCaption="False">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <div class="card" style="border-radius: 0px 0px 5px 5px">
                                                                            <div class="card-header">
                                                                            </div>
                                                                            <div class="card-content">
                                                                                <span class="card-title" style="font-size: medium; font-weight: bold">&#xf110; Ongoing Evaluation</span>
                                                                                <span>View ongoing evaluations</span>
                                                                                <dx:ASPxButton ID="txtViewongoing" runat="server" CssClass="fa fa-coffee" Text=" View-Ongoing" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" RenderMode="Link" HorizontalAlign="Left" Paddings-PaddingTop="5px">
                                                                                    <ClientSideEvents Click="onViewongoing" />
                                                                                </dx:ASPxButton>
                                                                            </div>
                                                                        </div>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem ShowCaption="False">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <div class="card" style="border-radius: 0px 0px 5px 5px">
                                                                            <div class="card-header">
                                                                            </div>
                                                                            <div class="card-content">
                                                                                <span class="card-title" style="font-size: medium; font-weight: bold">&#xf0ad; System Settings</span>
                                                                                <span>Set-up setting need for R.A 9225</span>
                                                                                <dx:ASPxButton ID="txtSystemsettings" runat="server" CssClass="fa fa-cog" Text=" View-Settings" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" RenderMode="Link" HorizontalAlign="Left" Paddings-PaddingTop="5px">
                                                                                    <ClientSideEvents Click="onViewsettings" />
                                                                                </dx:ASPxButton>
                                                                            </div>
                                                                        </div>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem ShowCaption="False">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <div class="card" style="border-radius: 0px 0px 5px 5px">
                                                                            <div class="card-header">
                                                                            </div>
                                                                            <div class="card-content">
                                                                                <span class="card-title" style="font-size: medium; font-weight: bold">&#xf2be; Legal Officers</span>
                                                                                <span>View/Add Legal Officers</span>
                                                                                <dx:ASPxButton ID="txtAddlegalOfficer" runat="server" CssClass="fa fa-plus-circle" Text=" View-Legal Officers" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" RenderMode="Link" HorizontalAlign="Left" Paddings-PaddingTop="5px">
                                                                                    <ClientSideEvents Click="onViewlegalsettings" />
                                                                                </dx:ASPxButton>
                                                                            </div>
                                                                        </div>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem ShowCaption="False">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <div class="card" style="border-radius: 0px 0px 5px 5px">
                                                                            <div class="card-header">
                                                                            </div>
                                                                            <div class="card-content">
                                                                                <span class="card-title" style="font-size: medium; font-weight: bold">&#xf073; Appointments</span>
                                                                                <span>Re-Schedule Appointments</span>
                                                                                <dx:ASPxButton ID="txtStatistics" runat="server" Text="&#xf274; View-Appointments" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" RenderMode="Link" HorizontalAlign="Left" Paddings-PaddingTop="3px">
                                                                                    <ClientSideEvents Click="onViewstatistics" />
                                                                                </dx:ASPxButton>
                                                                            </div>
                                                                        </div>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                        </Items>
                                                    </dx:LayoutGroup>
                                                </Items>
                                            </dx:ASPxFormLayout>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout6" ClientVisible="true" UseDefaultPaddings="true" Width="100%">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="660" />
                    <Items>
                        <dx:LayoutGroup ShowCaption="False" GroupBoxDecoration="None" UseDefaultPaddings="true" ColumnCount="3">
                            <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                <Breakpoints>
                                    <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="1" Name="S" />
                                    <dx:LayoutBreakpoint MaxWidth="768" ColumnCount="2" Name="M" />
                                    <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="3" Name="L" />
                                </Breakpoints>
                            </GridSettings>
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="13" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout7" CssClass="formLayout" ClientVisible="true" UseDefaultPaddings="false" Width="100%">
                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="660" />
                                                <Items>
                                                    <dx:LayoutGroup ShowCaption="False" GroupBoxDecoration="None" UseDefaultPaddings="true">
                                                        <SettingsItemCaptions Location="Bottom" />
                                                        <GroupBoxStyle>
                                                            <Caption Font-Bold="true" Font-Size="13" />
                                                        </GroupBoxStyle>
                                                        <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                            <Breakpoints>
                                                                <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="1" Name="S" />
                                                                <dx:LayoutBreakpoint MaxWidth="768" ColumnCount="2" Name="M" />
                                                            </Breakpoints>
                                                        </GridSettings>
                                                        <Items>
                                                            <dx:LayoutItem ShowCaption="False">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <div class="card" style="border-radius: 5px">
                                                                            <div class="card-header-white" style="box-shadow: 0 2px 2px -2px gray;">
                                                                                <span class="card-title" style="font-size: larger; font-weight: bold; white-space: nowrap">&#xf17c; Application Overview</span>
                                                                                <span style="white-space: nowrap; padding-left: 10px">Count of application filed by the clients.</span>
                                                                            </div>

                                                                            <div class="card-content">
                                                                                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout15" CssClass="formLayout" ClientVisible="true" UseDefaultPaddings="false" Width="100%">
                                                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="300" />
                                                                                    <Items>
                                                                                        <dx:LayoutGroup ShowCaption="False" GroupBoxDecoration="None" UseDefaultPaddings="false" ColumnCount="2">
                                                                                            <SettingsItemCaptions Location="Bottom" />
                                                                                            <GroupBoxStyle>
                                                                                                <Caption Font-Bold="true" Font-Size="13" />
                                                                                            </GroupBoxStyle>
                                                                                            <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                                                                <Breakpoints>
                                                                                                    <dx:LayoutBreakpoint MaxWidth="300" ColumnCount="1" Name="S" />
                                                                                                    <dx:LayoutBreakpoint MaxWidth="768" ColumnCount="2" Name="M" />
                                                                                                </Breakpoints>
                                                                                            </GridSettings>
                                                                                            <Items>
                                                                                                <dx:LayoutItem ShowCaption="False">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <div class="card" style="border-radius: 3px">
                                                                                                                <div class="card-content">
                                                                                                                    <table class="templateTable responsive-table" style="border: none;">
                                                                                                                        <tr>
                                                                                                                            <td style="border: none; font-weight: normal">
                                                                                                                                <dx:ASPxButton ID="ASPxButton11" runat="server" Text="&#xf07b;  EVALUATION" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" RenderMode="Link" HorizontalAlign="Left">
                                                                                                                                    <ClientSideEvents Click="function(s,e ) {   window.open('application-evaluation.aspx', '_self');  }" />
                                                                                                                                </dx:ASPxButton>
                                                                                                                            </td>
                                                                                                                            <td style="border: none; text-align: right">
                                                                                                                                <span style="font-size: medium; font-weight: bold">
                                                                                                                                    <dx:ASPxLabel ID="ASPxLabel1" runat="server" Font-Size="Large" Font-Bold="true" Theme="Moderno">
                                                                                                                                    </dx:ASPxLabel>
                                                                                                                                </span>
                                                                                                                            </td>
                                                                                                                        </tr>
                                                                                                                    </table>

                                                                                                                </div>
                                                                                                            </div>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem ShowCaption="False">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <div class="card" style="border-radius: 3px">
                                                                                                                <div class="card-content">
                                                                                                                    <table class="templateTable responsive-table" style="border: none;">
                                                                                                                        <tr>
                                                                                                                            <td style="border: none; font-weight: normal">
                                                                                                                                <%--<span style="font-size: medium; font-weight: normal">&#xf07b; REVIEWING</span>--%>
                                                                                                                                <dx:ASPxButton ID="ASPxButton12" runat="server" Text="&#xf07b; REVIEWING" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" RenderMode="Link" HorizontalAlign="Left">
                                                                                                                                    <ClientSideEvents Click="function(s,e ) {   window.open('application-reviewing.aspx', '_self');  }" />
                                                                                                                                </dx:ASPxButton>
                                                                                                                            </td>
                                                                                                                            <td style="border: none; text-align: right">
                                                                                                                                <span style="font-size: medium; font-weight: bold">
                                                                                                                                    <dx:ASPxLabel ID="ASPxLabel2" runat="server" Font-Size="Large" Font-Bold="true" Theme="Moderno">
                                                                                                                                    </dx:ASPxLabel>
                                                                                                                                </span>
                                                                                                                            </td>
                                                                                                                        </tr>
                                                                                                                    </table>
                                                                                                                </div>
                                                                                                            </div>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem ShowCaption="False">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <div class="card" style="border-radius: 3px">
                                                                                                                <div class="card-content">
                                                                                                                    <table class="templateTable responsive-table" style="border: none;">
                                                                                                                        <tr>
                                                                                                                            <td style="border: none; font-weight: normal">
                                                                                                                                <%--<span style="font-size: medium; font-weight: normal">&#xf07b; RECOMMEND</span>--%>
                                                                                                                                <dx:ASPxButton ID="ASPxButton13" runat="server" Text="&#xf07b; RECOMMEND" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" RenderMode="Link" HorizontalAlign="Left">
                                                                                                                                    <ClientSideEvents Click="function(s,e ) {   window.open('application-recommending.aspx', '_self');  }" />
                                                                                                                                </dx:ASPxButton>
                                                                                                                            </td>
                                                                                                                            <td style="border: none; text-align: right">
                                                                                                                                <span style="font-size: medium; font-weight: bold">
                                                                                                                                    <dx:ASPxLabel ID="ASPxLabel3" runat="server" Font-Size="Large" Font-Bold="true" Theme="Moderno">
                                                                                                                                    </dx:ASPxLabel>
                                                                                                                                </span>
                                                                                                                            </td>
                                                                                                                        </tr>
                                                                                                                    </table>
                                                                                                                </div>
                                                                                                            </div>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem ShowCaption="False">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <div class="card" style="border-radius: 3px">
                                                                                                                <div class="card-content">
                                                                                                                    <table class="templateTable responsive-table" style="border: none;">
                                                                                                                        <tr>
                                                                                                                            <td style="border: none; font-weight: normal">
                                                                                                                                <%--<span style="font-size: medium; font-weight: normal">&#xf07b; APPROVAL</span>--%>
                                                                                                                                <dx:ASPxButton ID="ASPxButton14" runat="server" Text="&#xf07b; APPROVAL" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" RenderMode="Link" HorizontalAlign="Left" >
                                                                                                                                    <ClientSideEvents Click="function(s,e ) {   window.open('application-approval.aspx', '_self');  }" />
                                                                                                                                </dx:ASPxButton>
                                                                                                                            </td>
                                                                                                                            <td style="border: none; text-align: right">
                                                                                                                                <span style="font-size: medium; font-weight: bold">
                                                                                                                                    <dx:ASPxLabel ID="ASPxLabel4" runat="server" Font-Size="Large" Font-Bold="true" Theme="Moderno">
                                                                                                                                    </dx:ASPxLabel>
                                                                                                                                </span>
                                                                                                                            </td>
                                                                                                                        </tr>
                                                                                                                    </table>
                                                                                                                </div>
                                                                                                            </div>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                            </Items>
                                                                                        </dx:LayoutGroup>
                                                                                    </Items>
                                                                                </dx:ASPxFormLayout>
                                                                            </div>
                                                                        </div>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                        </Items>
                                                    </dx:LayoutGroup>
                                                </Items>
                                            </dx:ASPxFormLayout>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                    <CaptionStyle Font-Bold="True" Font-Size="11pt"></CaptionStyle>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout8" CssClass="formLayout" ClientVisible="true" UseDefaultPaddings="false" Width="100%">
                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="650" />
                                                <Items>
                                                    <dx:LayoutGroup ShowCaption="False" GroupBoxDecoration="None" UseDefaultPaddings="true">
                                                        <SettingsItemCaptions Location="Bottom" />
                                                        <GroupBoxStyle>
                                                            <Caption Font-Bold="true" Font-Size="13" />
                                                        </GroupBoxStyle>
                                                        <Items>
                                                            <dx:LayoutItem ShowCaption="False">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <div class="card" style="border-radius: 8px">
                                                                            <div class="card-header-white" style="box-shadow: 0 2px 2px -2px gray;">
                                                                                <span class="card-title" style="font-size: larger; font-weight: bold; white-space: nowrap; display: block">&#xf110; Application Action</span>
                                                                                <span style="white-space: nowrap; padding-left: 10px">Actions in realtime taken by the Admins
                                                                                </span>
                                                                            </div>
                                                                            <div class="card-header-white" style="box-shadow: 0 2px 2px -2px gray;">
                                                                                <div class="col m8 offset-m3 s12">
                                                                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout20" ClientInstanceName="SearchLoading" CssClass="formLayout" UseDefaultPaddings="true" Paddings-PaddingLeft="5px" Width="100%">
                                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                                                        <Items>
                                                                                            <dx:LayoutGroup ColumnCount="3" GroupBoxDecoration="None">
                                                                                                <GroupBoxStyle>
                                                                                                    <Caption Font-Bold="true" Font-Size="16" />
                                                                                                </GroupBoxStyle>
                                                                                                <Items>
                                                                                                    <dx:LayoutItem ShowCaption="False" Width="100%" ColumnSpan="2">
                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                <dx:ASPxTextBox runat="server" ID="txtSearchComment" ClientInstanceName="txtSearchComment" NullText=" &#xf002; Search Application" NullTextStyle-Font-Italic="true" CssClass="dxtxtRadius">
                                                                                                                    <ClientSideEvents KeyPress="function(s,e){ if (event.keyCode === 13) { commentRefresh.PerformCallback(txtSearchComment.GetText()); }}" />
                                                                                                                </dx:ASPxTextBox>
                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                    </dx:LayoutItem>
                                                                                                    <dx:LayoutItem ShowCaption="False" ColumnSpan="1" Name="LoadingCallback" ClientVisible="true" Paddings-PaddingTop="18px">
                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                <%--<i class="fa fa-circle-o-notch fa-spin fa-2x fa-fw"></i>--%>
                                                                                                                   <span style="font-size: 20px"><i class="fa fa-circle-o-notch fa-spin fa-fw"></i><span style="font-size: medium; font-weight: bold; display: inline-block;"></span></span>
                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                    </dx:LayoutItem>
                                                                                                </Items>
                                                                                            </dx:LayoutGroup>
                                                                                        </Items>
                                                                                    </dx:ASPxFormLayout>
                                                                                </div>
                                                                            </div>
                                                                            <div class="card-content">
                                                                                <div style="overflow: auto; max-height: 390px; width: 100%; overflow-x: auto">
                                                                                    <dx:ASPxCallbackPanel ID="commentRefresh" ClientInstanceName="commentRefresh" runat="server" OnCallback="commentRefresh_Callback">
                                                                                        <ClientSideEvents BeginCallback="function(s,e){ SearchLoading.GetItemByName('LoadingCallback').SetVisible(true); }" EndCallback="function(s,e){ SearchLoading.GetItemByName('LoadingCallback').SetVisible(false); }" />
                                                                                        <SettingsLoadingPanel Enabled="false" />
                                                                                        <PanelCollection>
                                                                                            <dx:PanelContent>
                                                                                                <asp:DataList ID="CommentList" Visible="true" runat="server" AutoGenerateColumns="false" ItemStyle-Wrap="true" OnDataBinding="CommentList_DataBinding">
                                                                                                    <ItemStyle Wrap="True"></ItemStyle>
                                                                                                    <ItemTemplate>
                                                                                                        <div style="padding: 0px;">
                                                                                                            <div class="col s12">
                                                                                                                <div class="card card-left-title" style="border-radius: 0px 8px 8px 0px">
                                                                                                                    <table class="templateTable " style="border: none; width: 100%;">
                                                                                                                        <tr>
                                                                                                                            <td style="border: none;">&#xf2bc;<span style="border: none; padding: 5px 5px; font-weight: bold; text-align: left"><%# Eval("REFERENCE_NO") %></span>
                                                                                                                            </td>
                                                                                                                        </tr>
                                                                                                                        <tr>
                                                                                                                            <td style="border: none; font-weight: normal">&#xf06a; <%# Eval("ACT_TAKEN") %>
                                                                                                                            </td>
                                                                                                                        </tr>
                                                                                                                        <tr>
                                                                                                                            <td style="border: none; padding: 5px 5px; font-weight: normal">&#xf1f9; <%# Eval("FULLNAME") %>
                                                                                                                            </td>
                                                                                                                            <td style="border: none; padding: 5px 5px; text-align: right">&#xf073; <%# Eval("ACTION_DATE")%>
                                                                                                                            </td>
                                                                                                                        </tr>
                                                                                                                    </table>
                                                                                                                </div>
                                                                                                            </div>
                                                                                                        </div>
                                                                                                    </ItemTemplate>
                                                                                                </asp:DataList>
                                                                                            </dx:PanelContent>
                                                                                        </PanelCollection>
                                                                                    </dx:ASPxCallbackPanel>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                        </Items>
                                                    </dx:LayoutGroup>
                                                </Items>
                                            </dx:ASPxFormLayout>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                    <CaptionStyle Font-Bold="True" Font-Size="11pt"></CaptionStyle>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
            </div>
        </div>
    </div>
    <%-- VIEW-ONGOING --%>
    <dx:ASPxPopupControl ID="EmailLogsPopup" runat="server" CloseAction="OuterMouseClick" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="Center" PopupVerticalAlign="Above" ClientInstanceName="EmailLogsPopup"
        HeaderText="&#xf110; Ongoing Evaluation" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#7986CD" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BackColor="#eeeeee">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="900px" />
        <ClientSideEvents PopUp="ViewGridOngoingPopup" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout3" ClientInstanceName="ViewongoingFormLayout" CssClass="formLayout" UseDefaultPaddings="false" Paddings-PaddingLeft="20px">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="false" Paddings-PaddingTop="10">
                            <Paddings PaddingTop="10px"></Paddings>

                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxCallbackPanel ID="ViewGridCallback" ClientInstanceName="ViewGridCallback" runat="server" OnCallback="ViewGridCallback_Callback">
                                                <SettingsLoadingPanel Enabled="false" />
                                                 <ClientSideEvents BeginCallback="function(s,e){ ViewongoingFormLayout.GetItemByName('ViewongoingLoading').SetVisible(true); }" EndCallback="function(s,e){ ViewongoingFormLayout.GetItemByName('ViewongoingLoading').SetVisible(false); }" />
                                                <PanelCollection>
                                                    <dx:PanelContent>
                                                        <dx:ASPxGridView ID="ASPxGridView1" ClientInstanceName="EmailGridView" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" ViewStateMode="Enabled" EnableTheming="true" Theme="Moderno">
                                                            <ClientSideEvents CustomButtonClick="onOverrideClick" />
                                                            <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />
                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" AllowFocusedRow="true" />
                                                            <Settings ColumnMinWidth="90" />
                                                            <SettingsCommandButton>
                                                                <CancelButton Text=" Cancel">
                                                                    <Styles>
                                                                        <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                                    </Styles>
                                                                </CancelButton>
                                                                <UpdateButton Text=" Save">
                                                                    <Styles>
                                                                        <Style CssClass="fa fa-save pull-right"></Style>
                                                                    </Styles>
                                                                </UpdateButton>
                                                            </SettingsCommandButton>

                                                            <SettingsPopup>
                                                                <HeaderFilter Height="350" Width="250" />
                                                            </SettingsPopup>

                                                            <SettingsSearchPanel CustomEditorID="txtSearchAlias" Delay="1000" />
                                                            <Columns>
                                                                <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="0" Visible="false">
                                                                    <EditFormSettings Visible="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="APP_ID" Caption="APPLICATION ID" VisibleIndex="1" Visible="false">
                                                                    <EditFormSettings Visible="false" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="TRANSACTION_CODE" Caption="TRANSACTION ID" VisibleIndex="1" Visible="true">
                                                                    <EditFormSettings Visible="false" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="BY_NAME" Caption="BEING EVALUATED BY" VisibleIndex="2" Visible="true">
                                                                    <EditFormSettings Visible="false" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataDateColumn FieldName="TIME_LOCK" Caption="TIME STARTED" VisibleIndex="3">
                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    <PropertiesDateEdit DisplayFormatString="hh:mm tt"></PropertiesDateEdit>
                                                                </dx:GridViewDataDateColumn>
                                                                <dx:GridViewDataTextColumn FieldName="TIME_ELAPSED" Caption="TIME ELAPSED" VisibleIndex="4">
                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewCommandColumn Caption="ACTION" VisibleIndex="5">
                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                    <CustomButtons>
                                                                        <dx:GridViewCommandColumnCustomButton ID="Updateinfo" Text="&#xf085; OVERRIDE" Visibility="AllDataRows" Styles-Style-Font-Underline="false">
                                                                        </dx:GridViewCommandColumnCustomButton>
                                                                    </CustomButtons>
                                                                </dx:GridViewCommandColumn>
                                                            </Columns>
                                                            <Styles>
                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                            </Styles>
                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                            </SettingsPager>
                                                        </dx:ASPxGridView>
                                                    </dx:PanelContent>
                                                </PanelCollection>
                                            </dx:ASPxCallbackPanel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                        <dx:LayoutItem ShowCaption="False" Name="ViewongoingLoading" ClientVisible="false" Paddings-PaddingBottom="20px">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer>
                                    <span style="font-size: 20px"><i class="fa fa-gear fa-spin fa-fw"></i><span style="font-size: medium; font-weight: bold; display: inline-block;">Loading...</span></span>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                    </Items>

                    <Paddings PaddingLeft="20px"></Paddings>
                </dx:ASPxFormLayout>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>



    <%-- VIEW SETTINGS --%>
    <dx:ASPxPopupControl ID="SettingsPopup" runat="server" CloseAction="OuterMouseClick" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="Center" PopupVerticalAlign="Above" ClientInstanceName="SettingsPopup"
        HeaderText="&#xf039; System Settings" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#7986CD" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BackColor="#eeeeee">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="100%" MaxWidth="1000px" />
        <ClientSideEvents PopUp="onViewSettingsPopup" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="ViewSettingsCallback" ClientInstanceName="ViewSettingsCallback" runat="server" OnCallback="ASPxCallbackPanel1_Callback">
                    <SettingsLoadingPanel Enabled="false" />
                    <ClientSideEvents BeginCallback="function(s,e) {LoadingPanel.SetText('Fetching Information'); LoadingPanel.Show();}" EndCallback="function(s,e) {LoadingPanel.Hide();}" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout2" CssClass="formLayout" UseDefaultPaddings="false" Paddings-PaddingLeft="20px">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                <Items>
                                    <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="false" Paddings-PaddingTop="10">
                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="16" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem ShowCaption="False">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxPageControl ID="CancelationGridPage" ClientInstanceName="CancelationGridPage" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" ActiveTabStyle-BorderBottom-BorderColor="#35B86B" ActiveTabStyle-Border-BorderWidth="2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true" EnableTabScrolling="true">
                                                            <TabPages>
                                                                <dx:TabPage Text="&#xf017; EVALUATION TIME" TabStyle-Border-BorderWidth="1" TabStyle-Border-BorderColor="#e2e2e2">
                                                                    <ContentCollection>
                                                                        <dx:ContentControl>
                                                                            <dx:ASPxCallbackPanel ID="EvaluationTimeCallback" ClientInstanceName="EvaluationTimeCallback" runat="server" Width="100%" Height="100%" OnCallback="EvaluationTimeCallback_Callback">
                                                                                <SettingsLoadingPanel Enabled="false" />
                                                                                <ClientSideEvents BeginCallback="EvaluationTimeBeginCallback" EndCallback="EvaluationTimeEndCallback" />
                                                                                <PanelCollection>
                                                                                    <dx:PanelContent>
                                                                                        <dx:ASPxFormLayout ColumnCount="1" runat="server" ID="ASPxFormLayout10" CssClass="formLayout" Width="100%" Height="100%">
                                                                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                                                            <Items>
                                                                                                <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" HorizontalAlign="Center">
                                                                                                    <GroupBoxStyle>
                                                                                                        <Caption Font-Bold="true" Font-Size="16" />
                                                                                                    </GroupBoxStyle>
                                                                                                    <Items>
                                                                                                        <dx:LayoutItem Caption="EVALUATION TIME" CaptionSettings-Location="Top" CaptionSettings-HorizontalAlign="Center" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" ColumnSpan="1">
                                                                                                            <LayoutItemNestedControlCollection>
                                                                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                                                                    <dx:ASPxSpinEdit runat="server" ID="ASPxSpinEdit1" ClientInstanceName="seAddevaluateTime" AllowUserInput="true" Number="30" Width="100%" MinValue="30" MaxValue="1000" Increment="1" NumberType="Integer">
                                                                                                                    </dx:ASPxSpinEdit>
                                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                                            </LayoutItemNestedControlCollection>
                                                                                                        </dx:LayoutItem>
                                                                                                        <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center" Width="100%">
                                                                                                            <LayoutItemNestedControlCollection>
                                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                                    <table>
                                                                                                                        <tr>
                                                                                                                            <td style="padding-right: 00px; padding-top: 0px">
                                                                                                                                <dx:ASPxButton ID="txttimeSet" ClientInstanceName="txttimeSet" runat="server" Text="&#xf067; SET TIME" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" BackColor="#0052CC" CssClass="waves-effect waves-light">
                                                                                                                                    <ClientSideEvents Click="onTimeSet" />
                                                                                                                                </dx:ASPxButton>
                                                                                                                            </td>
                                                                                                                        </tr>
                                                                                                                    </table>
                                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                                            </LayoutItemNestedControlCollection>
                                                                                                        </dx:LayoutItem>
                                                                                                        <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center" Width="100%">
                                                                                                            <LayoutItemNestedControlCollection>
                                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                                    <dx:ASPxLabel ID="ASPxLabel6" runat="server" ClientVisible="true" Text="*Default evaluation time is 30 minutes*" ForeColor="Red" Font-Bold="true" Visible="true">
                                                                                                                    </dx:ASPxLabel>
                                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                                            </LayoutItemNestedControlCollection>
                                                                                                        </dx:LayoutItem>
                                                                                                        <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center" Width="100%">
                                                                                                            <LayoutItemNestedControlCollection>
                                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                                    <dx:ASPxLabel ID="ASPxLabel7" runat="server" ClientVisible="true" Text="*Time is set in minutes*" ForeColor="Red" Font-Bold="true" Visible="true">
                                                                                                                    </dx:ASPxLabel>
                                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                                            </LayoutItemNestedControlCollection>
                                                                                                        </dx:LayoutItem>
                                                                                                    </Items>
                                                                                                </dx:LayoutGroup>
                                                                                            </Items>
                                                                                        </dx:ASPxFormLayout>
                                                                                    </dx:PanelContent>
                                                                                </PanelCollection>
                                                                            </dx:ASPxCallbackPanel>
                                                                        </dx:ContentControl>
                                                                    </ContentCollection>
                                                                </dx:TabPage>
                                                                <dx:TabPage Text="&#xf271; APPOINTMENT SLOTS" TabStyle-Border-BorderWidth="1" TabStyle-Border-BorderColor="#e2e2e2">
                                                                    <ContentCollection>
                                                                        <dx:ContentControl>
                                                                            <dx:ASPxCallbackPanel ID="addAppointmentCallback" ClientInstanceName="addAppointmentCallback" runat="server" Width="100%" Height="100%" OnCallback="addAppointmentCallback_Callback">
                                                                                <SettingsLoadingPanel Enabled="false" />
                                                                                <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Performing Action....');LoadingPanel.Show();}" EndCallback="onAppointmentAddEndCallBack" />
                                                                                <PanelCollection>
                                                                                    <dx:PanelContent>
                                                                                        <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout9" CssClass="formLayout" Width="100%" Height="100%" UseDefaultPaddings="false">
                                                                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                                                            <Items>
                                                                                                <dx:LayoutGroup ColCount="3" GroupBoxDecoration="None" UseDefaultPaddings="true">
                                                                                                    <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                                                                        <Breakpoints>
                                                                                                            <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="1" Name="S" />
                                                                                                            <dx:LayoutBreakpoint MaxWidth="768" ColumnCount="2" Name="M" />
                                                                                                            <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="3" Name="L" />
                                                                                                        </Breakpoints>
                                                                                                    </GridSettings>
                                                                                                    <GroupBoxStyle>
                                                                                                        <Caption Font-Bold="true" Font-Size="16" />
                                                                                                    </GroupBoxStyle>
                                                                                                    <Items>
                                                                                                        <dx:LayoutItem Caption="Office" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                            <LayoutItemNestedControlCollection>
                                                                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                                                                    <dx:ASPxComboBox runat="server" Width="100%" DropDownStyle="DropDownList" ID="cmbAddAppointmentOffice" ClientInstanceName="cmbAddAppointmentOffice" ValueField="OFFICE_ID" TextField="OFFICE_NAME" ValueType="System.String">
                                                                                                                        <Items>
                                                                                                                            <dx:ListEditItem Text="Main Office" Value="0" />
                                                                                                                        </Items>
                                                                                                                        <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddAppointment" Display="Dynamic">
                                                                                                                            <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                                                        </ValidationSettings>
                                                                                                                    </dx:ASPxComboBox>
                                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                                            </LayoutItemNestedControlCollection>
                                                                                                        </dx:LayoutItem>
                                                                                                        <dx:LayoutItem Caption="Service" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                            <LayoutItemNestedControlCollection>
                                                                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                                                                    <dx:ASPxComboBox runat="server" Width="100%" DropDownStyle="DropDownList" ID="cmbAddAppointmentService" ClientInstanceName="cmbAddAppointmentService" ValueField="SERVICE_ID" TextField="SERVICE_NAME" ValueType="System.String">
                                                                                                                        <Items>
                                                                                                                            <dx:ListEditItem Text="PETITION FOR REACQUISITION/RETENTION OF PHILIPPINE CITIZENSHIP " Value="0" />
                                                                                                                        </Items>
                                                                                                                        <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddAppointment" Display="None">
                                                                                                                            <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                                                        </ValidationSettings>
                                                                                                                    </dx:ASPxComboBox>
                                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                                            </LayoutItemNestedControlCollection>
                                                                                                        </dx:LayoutItem>
                                                                                                    </Items>
                                                                                                </dx:LayoutGroup>

                                                                                                <dx:LayoutGroup Caption="Appointment Date" ColCount="3" GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                                                                                                    <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                                                                        <Breakpoints>
                                                                                                            <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="1" Name="S" />
                                                                                                            <dx:LayoutBreakpoint MaxWidth="768" ColumnCount="2" Name="M" />
                                                                                                            <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="3" Name="L" />
                                                                                                        </Breakpoints>
                                                                                                    </GridSettings>
                                                                                                    <GroupBoxStyle>
                                                                                                        <Caption Font-Bold="true" Font-Size="16" />
                                                                                                    </GroupBoxStyle>
                                                                                                    <Items>
                                                                                                        <dx:LayoutItem Caption="Date From:" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                            <LayoutItemNestedControlCollection>
                                                                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                                                                    <dx:ASPxDateEdit runat="server" ID="deAddAppointmentFrom" ClientInstanceName="deAddAppointmentFrom" Width="100%" DisplayFormatString="dddd, MMMM dd, yyyy">
                                                                                                                        <CalendarProperties>
                                                                                                                            <FastNavProperties DisplayMode="Inline" />
                                                                                                                        </CalendarProperties>
                                                                                                                        <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddAppointment" Display="Dynamic">
                                                                                                                            <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                                                        </ValidationSettings>
                                                                                                                    </dx:ASPxDateEdit>
                                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                                            </LayoutItemNestedControlCollection>
                                                                                                        </dx:LayoutItem>
                                                                                                        <dx:LayoutItem Caption="Date To:" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                            <LayoutItemNestedControlCollection>
                                                                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                                                                    <dx:ASPxDateEdit runat="server" ID="deAddAppointmentTo" ClientInstanceName="deAddAppointmentTo" Width="100%" DisplayFormatString="dddd, MMMM dd, yyyy">
                                                                                                                        <CalendarProperties>
                                                                                                                            <FastNavProperties DisplayMode="Inline" />
                                                                                                                        </CalendarProperties>
                                                                                                                        <DateRangeSettings StartDateEditID="deAddAppointmentFrom"></DateRangeSettings>
                                                                                                                        <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddAppointment" Display="Dynamic">
                                                                                                                            <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                                                        </ValidationSettings>
                                                                                                                    </dx:ASPxDateEdit>
                                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                                            </LayoutItemNestedControlCollection>
                                                                                                        </dx:LayoutItem>
                                                                                                        <dx:LayoutItem Caption="Time" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                            <LayoutItemNestedControlCollection>
                                                                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                                                                    <dx:ASPxTimeEdit runat="server" ID="teAddAppointmentTime" ClientInstanceName="teAddAppointmentTime" Width="100%">
                                                                                                                        <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddAppointment" Display="Dynamic">
                                                                                                                            <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                                                        </ValidationSettings>
                                                                                                                    </dx:ASPxTimeEdit>
                                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                                            </LayoutItemNestedControlCollection>
                                                                                                        </dx:LayoutItem>
                                                                                                        <dx:LayoutItem Caption="Slot" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                            <LayoutItemNestedControlCollection>
                                                                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                                                                    <dx:ASPxSpinEdit runat="server" ID="seAddAppointmentSlots" ClientInstanceName="seAddAppointmentSlots" Width="100%" MinValue="1" MaxValue="1000" Increment="1" NumberType="Integer">
                                                                                                                        <ValidationSettings SetFocusOnError="true" ErrorDisplayMode="Text" ErrorTextPosition="Bottom" ValidationGroup="vgAddAppointment" Display="Dynamic">
                                                                                                                            <RequiredField IsRequired="true" ErrorText="Required" />
                                                                                                                        </ValidationSettings>
                                                                                                                    </dx:ASPxSpinEdit>
                                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                                            </LayoutItemNestedControlCollection>
                                                                                                        </dx:LayoutItem>
                                                                                                        <dx:LayoutItem ShowCaption="False" HorizontalAlign="left" Width="100%" Paddings-PaddingTop="15px">
                                                                                                            <LayoutItemNestedControlCollection>
                                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                                    <dx:ASPxLabel ID="lblError" ClientInstanceName="lblError" runat="server" ClientVisible="true" Text="" ForeColor="Red" Font-Bold="true" Visible="false">
                                                                                                                    </dx:ASPxLabel>
                                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                                            </LayoutItemNestedControlCollection>
                                                                                                        </dx:LayoutItem>
                                                                                                    </Items>
                                                                                                </dx:LayoutGroup>
                                                                                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="left" Width="50%" Paddings-PaddingLeft="10px">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <table>
                                                                                                                <tr>
                                                                                                                    <td style="padding-right: 00px; padding-top: 0px">
                                                                                                                        <dx:ASPxButton ID="ASPxButton8" ClientInstanceName="txtComplete" runat="server" Text="View Slots" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93" Font-Names="Roboto !important">
                                                                                                                            <ClientSideEvents Click="onViewSlotsClick" />
                                                                                                                        </dx:ASPxButton>
                                                                                                                    </td>
                                                                                                                </tr>
                                                                                                            </table>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="50%" Paddings-PaddingRight="10px">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <table>
                                                                                                                <tr>
                                                                                                                    <td style="padding-right: 00px; padding-top: 0px">
                                                                                                                        <dx:ASPxButton ID="txtComplete" runat="server" Text="Commit Changes" ClientInstanceName="txtComplete" AutoPostBack="false" CssClass="submitButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                                                                                            <ClientSideEvents Click="onSubmitClick" />
                                                                                                                        </dx:ASPxButton>
                                                                                                                    </td>
                                                                                                                </tr>
                                                                                                            </table>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                            </Items>
                                                                                        </dx:ASPxFormLayout>
                                                                                    </dx:PanelContent>
                                                                                </PanelCollection>
                                                                            </dx:ASPxCallbackPanel>
                                                                        </dx:ContentControl>
                                                                    </ContentCollection>
                                                                </dx:TabPage>
                                                                <dx:TabPage Text="&#xf05e; DISAPPROVE APPLICATIONS" TabStyle-Border-BorderWidth="1" TabStyle-Border-BorderColor="#e2e2e2">
                                                                    <ContentCollection>
                                                                        <dx:ContentControl>
                                                                            <dx:ASPxCallbackPanel ID="DisapproveCallback" ClientInstanceName="DisapproveCallback" runat="server" OnCallback="DisapproveCallback_Callback">
                                                                                <SettingsLoadingPanel Enabled="false" />
                                                                                <ClientSideEvents BeginCallback="function(s,e) {LoadingPanel.SetText('Fetching Information'); LoadingPanel.Show();}" EndCallback="function(s,e) {LoadingPanel.Hide();}" />
                                                                                <PanelCollection>
                                                                                    <dx:PanelContent>
                                                                                        <dx:ASPxGridView ID="disApprovedGridView" ClientInstanceName="disApprovedGridView" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" ViewStateMode="Enabled" EnableTheming="true" Theme="Moderno" OnDataBinding="disApprovedGridView_DataBinding">
                                                                                            <ClientSideEvents CustomButtonClick="onDetailsClick" />
                                                                                            <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />
                                                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" AllowFocusedRow="true" />
                                                                                            <Settings ColumnMinWidth="90" />
                                                                                            <SettingsCommandButton>
                                                                                                <CancelButton Text=" Cancel">
                                                                                                    <Styles>
                                                                                                        <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                                                                    </Styles>
                                                                                                </CancelButton>
                                                                                                <UpdateButton Text=" Save">
                                                                                                    <Styles>
                                                                                                        <Style CssClass="fa fa-save pull-right"></Style>
                                                                                                    </Styles>
                                                                                                </UpdateButton>
                                                                                            </SettingsCommandButton>

                                                                                            <SettingsPopup>
                                                                                                <HeaderFilter Height="350" Width="250" />
                                                                                            </SettingsPopup>

                                                                                            <SettingsSearchPanel CustomEditorID="txtSearchAlias" Delay="1000" />
                                                                                            <Columns>
                                                                                                <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="TRANSACTION_CODE" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0">
                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="REFERENCE ID" VisibleIndex="1">
                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" Caption="APPLICATION TYPE" VisibleIndex="1">
                                                                                                    <SettingsHeaderFilter Mode="CheckedList" />
                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                    <Settings AllowEllipsisInText="Default" />
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="APPLICATION FILED" VisibleIndex="3">
                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                    <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy"></PropertiesDateEdit>
                                                                                                </dx:GridViewDataDateColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="STATUS_DESC" Caption="APPLICATION STATUS" VisibleIndex="2">
                                                                                                    <SettingsHeaderFilter Mode="CheckedList" />
                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="SERVICE_ID" Caption="SERVICE ID" VisibleIndex="4" Visible="false">
                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="DATE_CREATED" Caption="DATE CREATED" VisibleIndex="5" Visible="false">
                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="SIG_ACTION" Visible="false">
                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                                                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                                                    <CustomButtons>
                                                                                                        <dx:GridViewCommandColumnCustomButton ID="DETAILS" Text="AMEND" Visibility="AllDataRows">
                                                                                                        </dx:GridViewCommandColumnCustomButton>
                                                                                                    </CustomButtons>
                                                                                                </dx:GridViewCommandColumn>
                                                                                            </Columns>
                                                                                            <Styles>
                                                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                            </Styles>
                                                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                            </SettingsPager>
                                                                                            <Toolbars>
                                                                                                <dx:GridViewToolbar Visible="true">
                                                                                                    <Items>
                                                                                                        <dx:GridViewToolbarItem>
                                                                                                            <Template>
                                                                                                                <dx:ASPxButtonEdit ID="txtSearchAlias" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                                </dx:ASPxButtonEdit>
                                                                                                            </Template>
                                                                                                        </dx:GridViewToolbarItem>
                                                                                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                                    </Items>
                                                                                                </dx:GridViewToolbar>
                                                                                            </Toolbars>
                                                                                        </dx:ASPxGridView>
                                                                                    </dx:PanelContent>
                                                                                </PanelCollection>
                                                                            </dx:ASPxCallbackPanel>
                                                                        </dx:ContentControl>
                                                                    </ContentCollection>
                                                                </dx:TabPage>
                                                                <dx:TabPage Text="&#xf044; INFORMATION EDIT" TabStyle-Border-BorderWidth="1" TabStyle-Border-BorderColor="#e2e2e2">
                                                                    <ContentCollection>
                                                                        <dx:ContentControl>




                                                                            <dx:ASPxGridView ID="EditInformationGrid" ClientInstanceName="EditInformationGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" ViewStateMode="Enabled" EnableTheming="true" Theme="Moderno" OnDataBinding="EditInformationGrid_DataBinding">
                                                                                <ClientSideEvents CustomButtonClick="onDetailsClick" />
                                                                                <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />
                                                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" AllowFocusedRow="true" />
                                                                                <Settings ColumnMinWidth="90" />
                                                                                <SettingsCommandButton>
                                                                                    <CancelButton Text=" Cancel">
                                                                                        <Styles>
                                                                                            <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                                                        </Styles>
                                                                                    </CancelButton>
                                                                                    <UpdateButton Text=" Save">
                                                                                        <Styles>
                                                                                            <Style CssClass="fa fa-save pull-right"></Style>
                                                                                        </Styles>
                                                                                    </UpdateButton>
                                                                                </SettingsCommandButton>
                                                                                <SettingsPopup>
                                                                                    <HeaderFilter Height="350" Width="250" />
                                                                                </SettingsPopup>
                                                                                <SettingsSearchPanel CustomEditorID="txtSearchEmail" Delay="1000" />
                                                                                <Columns>
                                                                                    <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="DOCKET_NO" Caption="DOCKET NUMBER" VisibleIndex="1" Visible="false">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="1">
                                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="REFERENCE ID" VisibleIndex="2" Visible="false">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" Caption="APPLICATION TYPE" VisibleIndex="3">
                                                                                        <CellStyle HorizontalAlign="LEFT"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="STATUS_DESC" Caption="APPLICATION STATUS" VisibleIndex="4">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="SERVICE_ID" Caption="SERVICE ID" VisibleIndex="5" Visible="false">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                                                                                        <HeaderStyle HorizontalAlign="Center" />
                                                                                        <CustomButtons>
                                                                                            <dx:GridViewCommandColumnCustomButton ID="EDITINFO" Text="DETAILS" Visibility="AllDataRows">
                                                                                            </dx:GridViewCommandColumnCustomButton>
                                                                                        </CustomButtons>
                                                                                    </dx:GridViewCommandColumn>
                                                                                </Columns>
                                                                                <Styles>
                                                                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                </Styles>
                                                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                </SettingsPager>
                                                                                <Toolbars>
                                                                                    <dx:GridViewToolbar Visible="true">
                                                                                        <Items>
                                                                                            <dx:GridViewToolbarItem>
                                                                                                <Template>
                                                                                                    <dx:ASPxButtonEdit ID="txtSearchEmail" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                    </dx:ASPxButtonEdit>
                                                                                                </Template>
                                                                                            </dx:GridViewToolbarItem>
                                                                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                        </Items>
                                                                                    </dx:GridViewToolbar>
                                                                                </Toolbars>
                                                                            </dx:ASPxGridView>
                                                                        </dx:ContentControl>
                                                                    </ContentCollection>
                                                                </dx:TabPage>
                                                                <dx:TabPage Text="&#xf003; MANAGE MAIL PROVIDER" TabStyle-Border-BorderWidth="1" TabStyle-Border-BorderColor="#e2e2e2">
                                                                    <ContentCollection>
                                                                        <dx:ContentControl>
                                                                            <dx:ASPxCallbackPanel ID="EmailProviderCallback" ClientInstanceName="EmailProviderCallback" runat="server" OnCallback="EmailProviderCallback_Callback">
                                                                                <SettingsLoadingPanel Enabled="false" />
                                                                                <ClientSideEvents BeginCallback="function(s,e) {LoadingPanel.SetText('Fetching Information'); LoadingPanel.Show();}" EndCallback="function(s,e) {  LoadingPanel.Hide(); EmailProviderGrid.Refresh; }" />
                                                                                <PanelCollection>
                                                                                    <dx:PanelContent>
                                                                                        <dx:ASPxGridView ID="EmailProviderGrid" ClientInstanceName="EmailProviderGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" ViewStateMode="Enabled" EnableTheming="true" Theme="Moderno" OnDataBinding="EmailProviderGrid_DataBinding" OnHtmlDataCellPrepared="EmailProviderGrid_HtmlDataCellPrepared">
                                                                                            <ClientSideEvents CustomButtonClick="onDetailsClick" />
                                                                                            <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />
                                                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" AllowFocusedRow="true" />
                                                                                            <Settings ColumnMinWidth="90" />
                                                                                            <SettingsCommandButton>
                                                                                                <CancelButton Text=" Cancel">
                                                                                                    <Styles>
                                                                                                        <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                                                                    </Styles>
                                                                                                </CancelButton>
                                                                                                <UpdateButton Text=" Save">
                                                                                                    <Styles>
                                                                                                        <Style CssClass="fa fa-save pull-right"></Style>
                                                                                                    </Styles>
                                                                                                </UpdateButton>
                                                                                            </SettingsCommandButton>
                                                                                            <SettingsPopup>
                                                                                                <HeaderFilter Height="350" Width="250" />
                                                                                            </SettingsPopup>
                                                                                            <SettingsSearchPanel CustomEditorID="txtSearchEmail" Delay="1000" />
                                                                                            <Columns>
                                                                                                <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="PROVIDER" Visible="true" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="EMAIL" Visible="false" VisibleIndex="2">
                                                                                                    <EditFormSettings Visible="True" />
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="PASSWORD" Visible="false" VisibleIndex="3">
                                                                                                    <EditFormSettings Visible="True" />
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="SMTP" Visible="false" VisibleIndex="4">
                                                                                                    <EditFormSettings Visible="True" />
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="PORT" Visible="false" VisibleIndex="5">
                                                                                                    <EditFormSettings Visible="True" />
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="STATUS" VisibleIndex="6">
                                                                                                    <EditFormSettings Visible="False" />
                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="EMAIL_SENT" Caption="Mail Sent" VisibleIndex="7" Visible="false">
                                                                                                    <EditFormSettings Visible="False" />
                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="BY_USER" Visible="false" VisibleIndex="8"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="BY_USERID" Visible="false" VisibleIndex="9"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataDateColumn FieldName="BY_DATE" Visible="false" VisibleIndex="10"></dx:GridViewDataDateColumn>
                                                                                                <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="11">
                                                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                                                    <CustomButtons>
                                                                                                        <dx:GridViewCommandColumnCustomButton ID="activate" Text="ACTIVATE" Visibility="AllDataRows">
                                                                                                        </dx:GridViewCommandColumnCustomButton>
                                                                                                    </CustomButtons>
                                                                                                </dx:GridViewCommandColumn>
                                                                                            </Columns>
                                                                                            <Styles>
                                                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                            </Styles>
                                                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                            </SettingsPager>
                                                                                            <Toolbars>
                                                                                                <dx:GridViewToolbar Visible="true">
                                                                                                    <Items>
                                                                                                        <dx:GridViewToolbarItem>
                                                                                                            <Template>
                                                                                                                <dx:ASPxButtonEdit ID="txtSearchEmail" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                                </dx:ASPxButtonEdit>
                                                                                                            </Template>
                                                                                                        </dx:GridViewToolbarItem>
                                                                                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                                        <%--                                                           <dx:GridViewToolbarItem Command="New" Text="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                                                        <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />--%>
                                                                                                    </Items>
                                                                                                </dx:GridViewToolbar>
                                                                                            </Toolbars>
                                                                                        </dx:ASPxGridView>
                                                                                    </dx:PanelContent>
                                                                                </PanelCollection>
                                                                            </dx:ASPxCallbackPanel>
                                                                        </dx:ContentControl>
                                                                    </ContentCollection>
                                                                </dx:TabPage>


                                                            </TabPages>
                                                        </dx:ASPxPageControl>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                </Items>
                            </dx:ASPxFormLayout>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
    <%-- ADDING OF LEGAL OFFICERS --%>
    <dx:ASPxPopupControl ID="LegalOfficersPopup" runat="server" CloseAction="OuterMouseClick" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="Center" PopupVerticalAlign="Above" ClientInstanceName="LegalOfficersPopup"
        HeaderText="&#xf039; Legal Officers" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#7986CD" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BackColor="#eeeeee">

        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="900px" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout4" CssClass="formLayout" UseDefaultPaddings="false" Paddings-PaddingLeft="20px">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="false" Paddings-PaddingTop="10">
                            <Paddings PaddingTop="10px"></Paddings>

                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxGridView ID="LegalGridView" ClientInstanceName="LegalGridView" runat="server" AutoGenerateColumns="false" Width="100%" ViewStateMode="Enabled" EnableTheming="true" Theme="Moderno" KeyFieldName="ID" DataSourceID="SQLOfficers" OnRowInserting="LegalGridView_RowInserting">
                                                <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />
                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                <Settings ColumnMinWidth="90" />
                                                <SettingsCommandButton>
                                                    <CancelButton Text=" Cancel">
                                                        <Styles>
                                                            <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                        </Styles>
                                                    </CancelButton>
                                                    <DeleteButton Text="Remove">
                                                        <Styles>
                                                            <Style CssClass="red-text" Font-Size="Medium"></Style>
                                                        </Styles>
                                                    </DeleteButton>
                                                    <EditButton Text="&#xf044;">
                                                        <Styles>
                                                            <Style Font-Size="Large"></Style>
                                                        </Styles>
                                                    </EditButton>
                                                    <UpdateButton Text=" Add">
                                                        <Styles>
                                                            <Style CssClass="fa fa-plus pull-right"></Style>
                                                        </Styles>
                                                    </UpdateButton>
                                                </SettingsCommandButton>

                                                <SettingsPopup>
                                                    <HeaderFilter Height="350" Width="250" />
                                                </SettingsPopup>

                                                <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                                                <Columns>
                                                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0">
                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        <EditFormSettings Visible="False" />
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="NAME" Caption="LEGAL OFFICER" VisibleIndex="1" PropertiesTextEdit-ValidationSettings-RequiredField-IsRequired="true" Width="70%">
                                                        <PropertiesTextEdit>
                                                            <ValidationSettings>
                                                                <RequiredField IsRequired="True"></RequiredField>
                                                            </ValidationSettings>
                                                        </PropertiesTextEdit>

                                                        <CellStyle HorizontalAlign="Justify"></CellStyle>
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewCommandColumn ShowDeleteButton="True" ShowInCustomizationForm="True" Width="20%" Caption="ACTION" VisibleIndex="10"></dx:GridViewCommandColumn>
                                                </Columns>
                                                <Styles>
                                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                </Styles>
                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                </SettingsPager>
                                                <Toolbars>
                                                    <dx:GridViewToolbar Visible="true">
                                                        <Items>
                                                            <dx:GridViewToolbarItem>
                                                                <Template>
                                                                    <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                    </dx:ASPxButtonEdit>
                                                                </Template>
                                                            </dx:GridViewToolbarItem>
                                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                            <dx:GridViewToolbarItem Command="New" Text="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                            <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                        </Items>
                                                    </dx:GridViewToolbar>
                                                </Toolbars>
                                            </dx:ASPxGridView>
                                            <asp:SqlDataSource runat="server" ID="SQLOfficers" ConnectionString='<%$ ConnectionStrings:BI_BSI_DB %>'
                                                DeleteCommand='DELETE FROM "LEGAL_OFFICERS" WHERE "ID" = :ID'
                                                SelectCommand='SELECT * FROM "LEGAL_OFFICERS"'
                                                InsertCommand='INSERT INTO "LEGAL_OFFICERS" ("NAME") VALUES (:NAME)'
                                                ProviderName='<%$ ConnectionStrings:BI_BSI_DB.ProviderName %>'
                                                UpdateCommand='UPDATE "LEGAL_OFFICERS" SET "NAME" = :NAME WHERE "ID" = :ID'>
                                                <DeleteParameters>
                                                    <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                                </DeleteParameters>
                                                <InsertParameters>
                                                    <asp:Parameter Name="NAME" Type="String"></asp:Parameter>
                                                </InsertParameters>
                                                <UpdateParameters>
                                                    <asp:Parameter Name="NAME" Type="String"></asp:Parameter>
                                                    <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                                </UpdateParameters>
                                            </asp:SqlDataSource>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                    <Paddings PaddingLeft="20px"></Paddings>
                </dx:ASPxFormLayout>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
    <%-- STATISTICS --%>
    <dx:ASPxPopupControl ID="StatisticsPopup" runat="server" CloseAction="OuterMouseClick" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="Center" PopupVerticalAlign="Above" ClientInstanceName="StatisticsPopup"
        HeaderText="&#xf039; Appointments" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#7986CD" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BackColor="#eeeeee">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="100%" MaxWidth="1000px" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="appointmentsCallBack" ClientInstanceName="appointmentsCallBack" runat="server" OnCallback="appointmentsCallBack_Callback">
                    <SettingsLoadingPanel Enabled="false" />
                    <ClientSideEvents BeginCallback="function(s,e){ LoadingPanel.SetText('Fethching Appointments.....'); LoadingPanel.Show();}" EndCallback="function(s,e){LoadingPanel.Hide();}" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout5" CssClass="formLayout" UseDefaultPaddings="false" Paddings-PaddingLeft="20px">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                <Items>
                                    <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="false" Paddings-PaddingTop="10">
                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="16" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem ShowCaption="False">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxPageControl ID="ApprovalPageControl" ClientInstanceName="ApprovalPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true" EnableTabScrolling="true">
                                                            <TabPages>
                                                                <dx:TabPage Text="&#xf14a; EVALUATION APPLICATIONS" TabStyle-Border-BorderWidth="1" TabStyle-Border-BorderColor="#e2e2e2">
                                                                    <ContentCollection>
                                                                        <dx:ContentControl>
                                                                            <dx:ASPxGridView ID="evaluationAppointmentGridView" ClientInstanceName="evaluationAppointmentGridView" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" ViewStateMode="Enabled" EnableTheming="true" Theme="Moderno" OnDataBinding="evaluationAppointmentGridView_DataBinding">
                                                                                <ClientSideEvents CustomButtonClick="onDetailsClick" />
                                                                                <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />
                                                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" AllowFocusedRow="true" />
                                                                                <Settings ColumnMinWidth="90" />
                                                                                <SettingsCommandButton>
                                                                                    <CancelButton Text=" Cancel">
                                                                                        <Styles>
                                                                                            <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                                                        </Styles>
                                                                                    </CancelButton>
                                                                                    <UpdateButton Text=" Save">
                                                                                        <Styles>
                                                                                            <Style CssClass="fa fa-save pull-right"></Style>
                                                                                        </Styles>
                                                                                    </UpdateButton>
                                                                                </SettingsCommandButton>

                                                                                <SettingsPopup>
                                                                                    <HeaderFilter Height="350" Width="250" />
                                                                                </SettingsPopup>
                                                                                <SettingsSearchPanel CustomEditorID="txtSearchevalution" Delay="1000" />
                                                                                <Columns>
                                                                                    <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="REFERENCE ID" VisibleIndex="1">
                                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" Caption="APPLICATION TYPE" VisibleIndex="1">
                                                                                        <SettingsHeaderFilter Mode="CheckedList" />
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                        <Settings AllowEllipsisInText="Default" />
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="STATUS_DESC" Caption="APPLICATION STATUS" VisibleIndex="2">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataDateColumn FieldName="APPOINTMENT_DATE" Caption="APPOINTMENT DATE" VisibleIndex="3">
                                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                        <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                                                                                    </dx:GridViewDataDateColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="SERVICE_ID" Caption="SERVICE ID" VisibleIndex="4" Visible="false">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                                                                                        <HeaderStyle HorizontalAlign="Center" />
                                                                                        <CustomButtons>
                                                                                            <dx:GridViewCommandColumnCustomButton ID="EvaluationEdit" Text="EDIT" Visibility="AllDataRows">
                                                                                            </dx:GridViewCommandColumnCustomButton>
                                                                                        </CustomButtons>
                                                                                    </dx:GridViewCommandColumn>
                                                                                </Columns>
                                                                                <Styles>
                                                                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                </Styles>
                                                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                </SettingsPager>
                                                                                <Toolbars>
                                                                                    <dx:GridViewToolbar Visible="true">
                                                                                        <Items>
                                                                                            <dx:GridViewToolbarItem>
                                                                                                <Template>
                                                                                                    <dx:ASPxButtonEdit ID="txtSearchevalution" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                    </dx:ASPxButtonEdit>
                                                                                                </Template>
                                                                                            </dx:GridViewToolbarItem>
                                                                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                        </Items>
                                                                                    </dx:GridViewToolbar>
                                                                                </Toolbars>
                                                                            </dx:ASPxGridView>
                                                                        </dx:ContentControl>
                                                                    </ContentCollection>
                                                                </dx:TabPage>
                                                                <dx:TabPage Text="&#xf0f3; RELEASING APPLICATIONS" TabStyle-Border-BorderWidth="1" TabStyle-Border-BorderColor="#e2e2e2">
                                                                    <ContentCollection>
                                                                        <dx:ContentControl>
                                                                            <dx:ASPxGridView ID="ReleasingAppoinment" ClientInstanceName="ReleasingAppoinment" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" ViewStateMode="Enabled" EnableTheming="true" Theme="Moderno" OnDataBinding="ReleasingAppoinment_DataBinding">
                                                                                <ClientSideEvents CustomButtonClick="onDetailsClick" />
                                                                                <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />
                                                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" AllowEllipsisInText="false" />
                                                                                <Settings ColumnMinWidth="90" />
                                                                                <SettingsCommandButton>
                                                                                    <CancelButton Text=" Cancel">
                                                                                        <Styles>
                                                                                            <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                                                        </Styles>
                                                                                    </CancelButton>
                                                                                    <UpdateButton Text=" Save">
                                                                                        <Styles>
                                                                                            <Style CssClass="fa fa-save pull-right"></Style>
                                                                                        </Styles>
                                                                                    </UpdateButton>
                                                                                </SettingsCommandButton>

                                                                                <SettingsPopup>
                                                                                    <HeaderFilter Height="350" Width="250" />
                                                                                </SettingsPopup>

                                                                                <SettingsSearchPanel CustomEditorID="txtSearchreleasing" Delay="1000" />
                                                                                <Columns>
                                                                                    <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="REFERENCE ID" VisibleIndex="1">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" Caption="APPLICATION TYPE" VisibleIndex="1">
                                                                                        <SettingsHeaderFilter Mode="CheckedList" />
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                        <Settings AllowEllipsisInText="Default" />
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="STATUS_DESC" Caption="APPLICATION STATUS" VisibleIndex="2">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataDateColumn FieldName="APPOINTMENT_DATE" Caption="APPOINTMENT DATE" VisibleIndex="3">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                        <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                                                                                    </dx:GridViewDataDateColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="SERVICE_ID" Caption="SERVICE ID" VisibleIndex="4" Visible="false">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                                                                                        <HeaderStyle HorizontalAlign="Center" />
                                                                                        <CustomButtons>
                                                                                            <dx:GridViewCommandColumnCustomButton ID="ReleasingEdit" Text="EDIT" Visibility="AllDataRows">
                                                                                            </dx:GridViewCommandColumnCustomButton>
                                                                                        </CustomButtons>
                                                                                    </dx:GridViewCommandColumn>
                                                                                </Columns>
                                                                                <Styles>
                                                                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                </Styles>
                                                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                </SettingsPager>
                                                                                <Toolbars>
                                                                                    <dx:GridViewToolbar Visible="true">
                                                                                        <Items>
                                                                                            <dx:GridViewToolbarItem>
                                                                                                <Template>
                                                                                                    <dx:ASPxButtonEdit ID="txtSearchreleasing" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                    </dx:ASPxButtonEdit>
                                                                                                </Template>
                                                                                            </dx:GridViewToolbarItem>
                                                                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                        </Items>
                                                                                    </dx:GridViewToolbar>
                                                                                </Toolbars>
                                                                            </dx:ASPxGridView>
                                                                        </dx:ContentControl>
                                                                    </ContentCollection>
                                                                </dx:TabPage>
                                                                <dx:TabPage Text="&#xf0d6; OPS PRINT/RESENDING" TabStyle-Border-BorderWidth="1" TabStyle-Border-BorderColor="#e2e2e2">
                                                                    <ContentCollection>
                                                                        <dx:ContentControl>
                                                                            <dx:ASPxGridView ID="ASPxGridView2" ClientInstanceName="OPSReprinting" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" ViewStateMode="Enabled" EnableTheming="true" Theme="Moderno" OnDataBinding="ASPxGridView2_DataBinding">
                                                                                <ClientSideEvents CustomButtonClick="onDetailsClick" />
                                                                                <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />
                                                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                <Settings ColumnMinWidth="90" />
                                                                                <SettingsCommandButton>
                                                                                    <CancelButton Text=" Cancel">
                                                                                        <Styles>
                                                                                            <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                                                        </Styles>
                                                                                    </CancelButton>
                                                                                    <UpdateButton Text=" Save">
                                                                                        <Styles>
                                                                                            <Style CssClass="fa fa-save pull-right"></Style>
                                                                                        </Styles>
                                                                                    </UpdateButton>
                                                                                </SettingsCommandButton>

                                                                                <SettingsPopup>
                                                                                    <HeaderFilter Height="350" Width="250" />
                                                                                </SettingsPopup>

                                                                                <SettingsSearchPanel CustomEditorID="txtSearchOPS" Delay="1000" />
                                                                                <Columns>
                                                                                    <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="DOCKET_NO" Caption="DOCKET NUMBER" VisibleIndex="1">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="REFERENCE ID" VisibleIndex="1">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="3">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" Caption="APPLICATION TYPE" VisibleIndex="4">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="STATUS_DESC" Caption="APPLICATION STATUS" VisibleIndex="5">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewDataTextColumn FieldName="SERVICE_ID" Caption="SERVICE ID" VisibleIndex="4" Visible="false">
                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                    </dx:GridViewDataTextColumn>
                                                                                    <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                                                                                        <HeaderStyle HorizontalAlign="Center" />
                                                                                        <CustomButtons>
                                                                                            <dx:GridViewCommandColumnCustomButton ID="OPSReprint" Text="Details" Visibility="AllDataRows">
                                                                                            </dx:GridViewCommandColumnCustomButton>
                                                                                        </CustomButtons>
                                                                                    </dx:GridViewCommandColumn>
                                                                                </Columns>
                                                                                <Styles>
                                                                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                </Styles>
                                                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                </SettingsPager>
                                                                                <Toolbars>
                                                                                    <dx:GridViewToolbar Visible="true">
                                                                                        <Items>
                                                                                            <dx:GridViewToolbarItem>
                                                                                                <Template>
                                                                                                    <dx:ASPxButtonEdit ID="txtSearchOPS" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                    </dx:ASPxButtonEdit>
                                                                                                </Template>
                                                                                            </dx:GridViewToolbarItem>
                                                                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                        </Items>
                                                                                    </dx:GridViewToolbar>
                                                                                </Toolbars>
                                                                            </dx:ASPxGridView>
                                                                        </dx:ContentControl>
                                                                    </ContentCollection>
                                                                </dx:TabPage>
                                                                <dx:TabPage Text="&#xf01b; UPDATE APPLICATION PAYMENT" TabStyle-Border-BorderWidth="1" TabStyle-Border-BorderColor="#e2e2e2">
                                                                    <ContentCollection>
                                                                        <dx:ContentControl>
                                                                            <dx:ASPxFormLayout ColumnCount="1" runat="server" ID="ASPxFormLayout23" CssClass="formLayout" Width="100%" Height="100%">
                                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                                                <Items>
                                                                                    <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" HorizontalAlign="Center">
                                                                                        <GroupBoxStyle>
                                                                                            <Caption Font-Bold="true" Font-Size="16" />
                                                                                        </GroupBoxStyle>
                                                                                        <Items>
                                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center" Width="100%">
                                                                                                <LayoutItemNestedControlCollection>
                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                        <table>
                                                                                                            <tr>
                                                                                                                <td style="padding-right: 00px; padding-top: 0px">
                                                                                                                    <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="txttimeSet" runat="server" Text="&#xf067; UPDATE APPLICATIONS" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" BackColor="#0052CC" CssClass="waves-effect waves-light">
                                                                                                                        <ClientSideEvents Click="onUpdateApplicationClick" />
                                                                                                                    </dx:ASPxButton>
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                </LayoutItemNestedControlCollection>
                                                                                            </dx:LayoutItem>
                                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center" Width="100%">
                                                                                                <LayoutItemNestedControlCollection>
                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                        <dx:ASPxLabel ID="ASPxLabel19" runat="server" ClientVisible="true" Text="*Update Paid Applications*" ForeColor="Red" Font-Bold="true" Visible="true">
                                                                                                        </dx:ASPxLabel>

                                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                                </LayoutItemNestedControlCollection>
                                                                                            </dx:LayoutItem>
                                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center" Width="100%">
                                                                                                <LayoutItemNestedControlCollection>
                                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                                        <dx:ASPxLabel ID="ASPxLabel21" runat="server" ClientVisible="true" Text="*Monitor Application Payment*" ForeColor="Red" Font-Bold="true" Visible="true">
                                                                                                        </dx:ASPxLabel>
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
                                                            </TabPages>
                                                        </dx:ASPxPageControl>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                </Items>
                            </dx:ASPxFormLayout>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
    <%-- RELEASING POPUP --%>
    <dx:ASPxPopupControl ID="releasingPopup" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="releasingPopup"
        HeaderText="&#xf039; Local Appointment" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#7986CD" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BackColor="#eeeeee">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MinHeight="600px" MaxWidth="1200px" />
        <ClientSideEvents PopUp="CalendarRelease" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="releasingCallback" ClientInstanceName="releasingCallback" runat="server" Width="100%" Height="100%" OnCallback="releasingCallback_Callback">
                    <SettingsLoadingPanel Enabled="false" />
                    <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Saving Information....');LoadingPanel.Show();}" EndCallback="onReleasingEndCallback" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <asp:HiddenField ID="releasingID" ClientIDMode="Static" runat="server" />
                            <asp:HiddenField ID="releasingAppointmentDate" ClientIDMode="Static" runat="server" />
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
                <dx:ASPxPageControl ID="ASPxPageControl2" ClientInstanceName="SchedulingPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                    <TabPages>
                        <dx:TabPage Text="Main">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout11" CssClass="formLayout" Width="100%">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                        <Items>
                                            <dx:LayoutGroup ColCount="3" GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                                                <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                    <Breakpoints>
                                                        <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="1" Name="S" />
                                                        <dx:LayoutBreakpoint MaxWidth="768" ColumnCount="1" Name="M" />
                                                        <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="3" Name="L" />
                                                    </Breakpoints>
                                                </GridSettings>
                                                <GroupBoxStyle>
                                                    <Caption Font-Bold="true" Font-Size="16" />
                                                </GroupBoxStyle>
                                                <Items>
                                                    <dx:LayoutItem ShowCaption="False" ColumnSpan="2">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <div id="releasingCalendar">
                                                                </div>
                                                                <dx:ASPxLabel ID="ASPxLabel8" Text="Select the DATE with available slots" runat="server" Font-Size="1em" Font-Bold="true" ForeColor="Red" Font-Names="Roboto !important"></dx:ASPxLabel>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False" ColumnSpan="1">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <div class="card">
                                                                    <div class="card-header">
                                                                        <span class="card-title"></span>
                                                                    </div>
                                                                    <div class="card-content">
                                                                        <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout12" ClientInstanceName="ScheduleInformation" CssClass="formLayout" UseDefaultPaddings="false" ClientVisible="true" Width="100%" Height="100%">
                                                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                                            <Items>
                                                                                <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                                                                                    <Paddings PaddingTop="10px"></Paddings>

                                                                                    <GroupBoxStyle>
                                                                                        <Caption Font-Bold="true" Font-Size="16" />
                                                                                    </GroupBoxStyle>
                                                                                    <Items>
                                                                                        <dx:LayoutItem ShowCaption="False" HorizontalAlign="left" VerticalAlign="Middle" BorderBottom-BorderWidth="1" BorderBottom-BorderStyle="Solid" BorderBottom-BorderColor="#dfdfdf">
                                                                                            <LayoutItemNestedControlCollection>
                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                    <dx:ASPxLabel ID="ASPxLabel23" Wrap="true" runat="server" Text="Application Information" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                    <dx:ASPxLabel ID="ASPxLabel24" Wrap="True" runat="server" Text="Details for the application appointment." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>

                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                            </LayoutItemNestedControlCollection>

                                                                                            <BorderBottom BorderColor="#DFDFDF" BorderStyle="Solid" BorderWidth="1px"></BorderBottom>
                                                                                        </dx:LayoutItem>
                                                                                    </Items>
                                                                                </dx:LayoutGroup>
                                                                                <dx:LayoutGroup Caption="SCHEDULE Information" ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="true">
                                                                                    <SettingsItemCaptions Location="Top" />
                                                                                    <GroupBoxStyle>
                                                                                        <Caption Font-Bold="true" Font-Size="16" />
                                                                                    </GroupBoxStyle>
                                                                                    <Items>
                                                                                        <dx:LayoutItem Caption="Office " CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                            <LayoutItemNestedControlCollection>
                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                    <dx:ASPxLabel ID="ASPxLabel9" ClientInstanceName="releasingOffice" runat="server" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                            </LayoutItemNestedControlCollection>
                                                                                        </dx:LayoutItem>
                                                                                        <dx:LayoutItem Caption="Preferred Appointment Date " CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                            <LayoutItemNestedControlCollection>
                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                    <dx:ASPxLabel ID="ASPxLabel10" ClientInstanceName="releasingPreSched" runat="server" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                            </LayoutItemNestedControlCollection>
                                                                                        </dx:LayoutItem>
                                                                                        <dx:LayoutItem Caption="Old Appointment Date " CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                            <LayoutItemNestedControlCollection>
                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                    <dx:ASPxLabel ID="ASPxLabel11" ClientInstanceName="releasingOldSched" runat="server" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                            </LayoutItemNestedControlCollection>
                                                                                        </dx:LayoutItem>
                                                                                        <dx:LayoutItem Caption="Appointment Time " CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                            <LayoutItemNestedControlCollection>
                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                    <dx:ASPxLabel ID="ASPxLabel12" ClientInstanceName="releasingTime" runat="server" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                            </LayoutItemNestedControlCollection>
                                                                                        </dx:LayoutItem>
                                                                                    </Items>
                                                                                </dx:LayoutGroup>
                                                                            </Items>
                                                                        </dx:ASPxFormLayout>
                                                                    </div>
                                                                </div>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                </Items>
                                            </dx:LayoutGroup>
                                            <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="true">
                                                <GroupBoxStyle>
                                                    <Caption Font-Bold="true" Font-Size="16" />
                                                </GroupBoxStyle>
                                                <Items>
                                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <table>
                                                                    <tr>
                                                                        <td style="padding-right: 10px">
                                                                            <dx:ASPxButton ID="ASPxButton5" ClientInstanceName="finalBack" runat="server" Text="Back" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Right" Border-BorderWidth="1" Border-BorderColor="White" ForeColor="#42526e" BackColor="White" HoverStyle-BackColor="#eeeeee" HoverStyle-Font-Underline="true">
                                                                                <ClientSideEvents Click="function(s,e) {releasingPopup.Hide();}" />
                                                                                <HoverStyle BackColor="#EEEEEE" Font-Underline="True"></HoverStyle>
                                                                                <Border BorderColor="White" BorderWidth="1px"></Border>
                                                                            </dx:ASPxButton>
                                                                        </td>

                                                                        <td>
                                                                            <dx:ASPxButton ID="ASPxButton6" ClientInstanceName="btnSubmitApplication" CssClass="submitButton" runat="server" Text="UPDATE APPLICATION" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                                                <ClientSideEvents Click="onReleasingUpdate" />
                                                                                <Border BorderColor="#007BFF" BorderWidth="1px"></Border>
                                                                            </dx:ASPxButton>
                                                                        </td>
                                                                    </tr>
                                                                </table>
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
                    </TabPages>
                </dx:ASPxPageControl>

            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
    <%-- E-SERVICES POPUP --%>
    <dx:ASPxPopupControl ID="schedPopup" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="schedPopup"
        HeaderText="&#xf039; E-Services Appointment" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#7986CD" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BackColor="#eeeeee">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MinHeight="600px" MaxWidth="1200px" />
        <ClientSideEvents PopUp="CalendarInit" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="schedCalendarCallback" ClientInstanceName="schedCalendarCallback" runat="server" Width="100%" Height="100%" OnCallback="schedCalendarCallback_Callback">
                    <SettingsLoadingPanel Enabled="false" />
                    <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Saving Information....');LoadingPanel.Show();}" EndCallback="onSchedCalendarEndCallback" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <asp:HiddenField ID="HAppointmentDate" ClientIDMode="Static" runat="server" />
                            <asp:HiddenField ID="AppointmentID" ClientIDMode="Static" runat="server" />
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
                <dx:ASPxPageControl ID="ASPxPageControl1" ClientInstanceName="SchedulingPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                    <TabPages>
                        <dx:TabPage Text="Main">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout13" CssClass="formLayout" Width="100%" Height="100%">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                        <Items>
                                            <dx:LayoutGroup ColCount="3" GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                                                <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                    <Breakpoints>
                                                        <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="1" Name="S" />
                                                        <dx:LayoutBreakpoint MaxWidth="768" ColumnCount="1" Name="M" />
                                                        <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="3" Name="L" />
                                                    </Breakpoints>
                                                </GridSettings>
                                                <GroupBoxStyle>
                                                    <Caption Font-Bold="true" Font-Size="16" />
                                                </GroupBoxStyle>
                                                <Items>
                                                    <dx:LayoutItem ShowCaption="False" ColumnSpan="2">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <div id="calendar">
                                                                </div>
                                                                <dx:ASPxLabel ID="ASPxLabel22" Text="Select the DATE with available slots" runat="server" Font-Size="1em" Font-Bold="true" ForeColor="Red" Font-Names="Roboto !important"></dx:ASPxLabel>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False" ColumnSpan="1">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <div class="card">
                                                                    <div class="card-header">
                                                                        <span class="card-title"></span>
                                                                    </div>

                                                                    <div class="card-content">
                                                                        <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout14" ClientInstanceName="ScheduleInformation" CssClass="formLayout" UseDefaultPaddings="false" ClientVisible="true" Width="100%" Height="100%">
                                                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                                            <Items>
                                                                                <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                                                                                    <Paddings PaddingTop="10px"></Paddings>

                                                                                    <GroupBoxStyle>
                                                                                        <Caption Font-Bold="true" Font-Size="16" />
                                                                                    </GroupBoxStyle>
                                                                                    <Items>
                                                                                        <dx:LayoutItem ShowCaption="False" HorizontalAlign="left" VerticalAlign="Middle" BorderBottom-BorderWidth="1" BorderBottom-BorderStyle="Solid" BorderBottom-BorderColor="#dfdfdf">
                                                                                            <LayoutItemNestedControlCollection>
                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                    <dx:ASPxLabel ID="ASPxLabel51" Wrap="true" runat="server" Text="Application Information" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                    <dx:ASPxLabel ID="ASPxLabel52" Wrap="True" runat="server" Text="Details for the application appointment." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>

                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                            </LayoutItemNestedControlCollection>

                                                                                            <BorderBottom BorderColor="#DFDFDF" BorderStyle="Solid" BorderWidth="1px"></BorderBottom>
                                                                                        </dx:LayoutItem>
                                                                                    </Items>
                                                                                </dx:LayoutGroup>
                                                                                <dx:LayoutGroup Caption="SCHEDULE Information" ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="true">
                                                                                    <SettingsItemCaptions Location="Top" />
                                                                                    <GroupBoxStyle>
                                                                                        <Caption Font-Bold="true" Font-Size="16" />
                                                                                    </GroupBoxStyle>
                                                                                    <Items>
                                                                                        <dx:LayoutItem Caption="Office " CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                            <LayoutItemNestedControlCollection>
                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                    <dx:ASPxLabel ID="ASPxLabel13" ClientInstanceName="SchedOffice" runat="server" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                            </LayoutItemNestedControlCollection>
                                                                                        </dx:LayoutItem>
                                                                                        <dx:LayoutItem Caption="Preferred Appointment Date " CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                            <LayoutItemNestedControlCollection>
                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                    <dx:ASPxLabel ID="ASPxLabel14" ClientInstanceName="PreSchedDate" runat="server" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                            </LayoutItemNestedControlCollection>
                                                                                        </dx:LayoutItem>
                                                                                        <dx:LayoutItem Caption="Old Appointment Date " CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                            <LayoutItemNestedControlCollection>
                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                    <dx:ASPxLabel ID="ASPxLabel15" ClientInstanceName="SchedDate" runat="server" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                            </LayoutItemNestedControlCollection>
                                                                                        </dx:LayoutItem>
                                                                                        <dx:LayoutItem Caption="Appointment Time " CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                            <LayoutItemNestedControlCollection>
                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                    <dx:ASPxLabel ID="ASPxLabel16" ClientInstanceName="SchedTime" runat="server" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                            </LayoutItemNestedControlCollection>
                                                                                        </dx:LayoutItem>
                                                                                    </Items>
                                                                                </dx:LayoutGroup>
                                                                            </Items>
                                                                        </dx:ASPxFormLayout>
                                                                    </div>
                                                                </div>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                </Items>
                                            </dx:LayoutGroup>
                                            <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="true">
                                                <GroupBoxStyle>
                                                    <Caption Font-Bold="true" Font-Size="16" />
                                                </GroupBoxStyle>
                                                <Items>
                                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <table>
                                                                    <tr>
                                                                        <td style="padding-right: 10px">
                                                                            <dx:ASPxButton ID="ASPxButton20" ClientInstanceName="finalBack" runat="server" Text="Back" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Right" Border-BorderWidth="1" Border-BorderColor="White" ForeColor="#42526e" BackColor="White" HoverStyle-BackColor="#eeeeee" HoverStyle-Font-Underline="true">
                                                                                <ClientSideEvents Click="function(s,e) {schedPopup.Hide();}" />
                                                                                <HoverStyle BackColor="#EEEEEE" Font-Underline="True"></HoverStyle>
                                                                                <Border BorderColor="White" BorderWidth="1px"></Border>
                                                                            </dx:ASPxButton>
                                                                        </td>

                                                                        <td>
                                                                            <dx:ASPxButton ID="ASPxButton21" ClientInstanceName="btnSubmitApplication" CssClass="submitButton" runat="server" Text="UPDATE APPLICATION" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                                                <ClientSideEvents Click="onUpdateClick" />
                                                                                <Border BorderColor="#007BFF" BorderWidth="1px"></Border>
                                                                            </dx:ASPxButton>
                                                                        </td>
                                                                    </tr>
                                                                </table>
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
                    </TabPages>
                </dx:ASPxPageControl>

            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>


    <%-- POPUP NO SLOT --%>
    <dx:ASPxPopupControl ID="ASPxPopupControl2" runat="server" CloseAction="OuterMouseClick" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="PickSlot" ShowFooter="true"
        ShowCloseButton="true"
        HeaderText="&#xf0c9; Application Action" ShowHeader="false" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#007BFF" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BorderTop-BorderColor="White" Border-BorderColor="White" Border-BorderWidth="2">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="450px" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout34" CssClass="formLayout" Width="100%" Height="100%">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingLeft="10px" VerticalAlign="Middle" HorizontalAlign="Center">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="center-align">
                                                <i class="fa fa-warning" style="color: red; font-size: 32px"></i>
                                                <dx:ASPxLabel ID="ASPxLabel58" runat="server" Text="Please select a valid date to proceed." Font-Bold="false" Font-Size="X-Large" ForeColor="GrayText" Font-Names="Roboto !important"></dx:ASPxLabel>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
            </dx:PopupControlContentControl>
        </ContentCollection>
        <FooterContentTemplate>
            <dx:ASPxFormLayout runat="server" ID="footerFormLayout" Width="100%" CssClass="clearPaddings">
                <Styles LayoutItem-CssClass="clearPaddings" LayoutGroup-CssClass="clearPaddings" />
                <Items>
                    <dx:LayoutGroup GroupBoxDecoration="None">
                        <Paddings Padding="0" />
                        <Items>
                            <dx:LayoutItem ShowCaption="False" VerticalAlign="Top" HorizontalAlign="Right">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="buttonsContainer">
                                            <table>
                                                <tr>
                                                    <td>
                                                        <dx:ASPxButton ID="popupOK" runat="server" Text="okay" AutoPostBack="false" CssClass="submitButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                            <ClientSideEvents Click="function(s,e){PickSlot.Hide();}" />
                                                        </dx:ASPxButton>
                                                    </td>
                                                </tr>
                                            </table>
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                </Items>
            </dx:ASPxFormLayout>
        </FooterContentTemplate>
    </dx:ASPxPopupControl>



    <%-- OPS POPUP --%>
    <dx:ASPxPopupControl ID="OPSResendingPopup" runat="server" CloseAction="OuterMouseClick" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="Center" PopupVerticalAlign="Above" ClientInstanceName="OPSResendingPopup"
        HeaderText="&#xf039; Order of Payment Slip" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#7986CD" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BackColor="#eeeeee">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="100%" MaxWidth="1000px" />
        <ClientSideEvents PopUp="onOrderClick" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="OPSResendCallback" ClientInstanceName="OPSResendCallback" runat="server" OnCallback="OPSResendCallback_Callback">
                    <SettingsLoadingPanel Enabled="false" />
                    <ClientSideEvents BeginCallback="function(s,e){ LoadingPanel.SetText('Fethching Information.....'); LoadingPanel.Show();}" EndCallback="OPSResendEndCallback" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <asp:HiddenField ID="successcallback" ClientIDMode="Static" runat="server" />
                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout16" CssClass="formLayout" UseDefaultPaddings="false" Paddings-PaddingLeft="20px">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                <Items>
                                    <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="16" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem ShowCaption="False">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxGridView ID="SchedOPSGrid" ClientInstanceName="SchedOPSGrid" runat="server" KeyFieldName="ID" AutoGenerateColumns="false" OnDataBinding="SchedOPSGrid_DataBinding" OnCustomUnboundColumnData="SchedOPSGrid_CustomUnboundColumnData" OnDataBound="SchedOPSGrid_DataBound">
                                                            <SettingsLoadingPanel ShowImage="false" Mode="ShowOnStatusBar" />
                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                            <Settings ColumnMinWidth="90" />
                                                            <SettingsCommandButton>
                                                                <CancelButton Text=" Cancel">
                                                                    <Styles>
                                                                        <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                                    </Styles>
                                                                </CancelButton>
                                                                <UpdateButton Text=" Save">
                                                                    <Styles>
                                                                        <Style CssClass="fa fa-save pull-right"></Style>
                                                                    </Styles>
                                                                </UpdateButton>
                                                                <DeleteButton Text="&#xf00d;" Image-ToolTip="Remove from list">
                                                                    <Styles>
                                                                        <Style CssClass="red-text" Font-Size="Large"></Style>
                                                                    </Styles>
                                                                </DeleteButton>
                                                                <EditButton Text="&#xf044;" Image-ToolTip="Edit Quantity">
                                                                    <Styles>
                                                                        <Style CssClass="blue-text" Font-Size="Large"></Style>
                                                                    </Styles>
                                                                </EditButton>

                                                            </SettingsCommandButton>

                                                            <SettingsPopup>
                                                                <HeaderFilter Height="350" Width="250" />
                                                            </SettingsPopup>

                                                            <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />

                                                            <Styles>
                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                            </Styles>
                                                            <SettingsPager Position="Bottom" AlwaysShowPager="false" Mode="ShowAllRecords" PageSize="20">
                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                            </SettingsPager>
                                                            <SettingsEditing Mode="EditForm" EditFormColumnCount="4"></SettingsEditing>
                                                            <Columns>
                                                                <dx:GridViewBandColumn Caption="ORDER OF PAYMENT SLIP" HeaderStyle-Font-Size="Medium">
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" VisibleIndex="1" Visible="false" EditFormSettings-Visible="False"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="ITEM_DESC" Caption="DESCRIPTION" VisibleIndex="2" EditFormSettings-Visible="True" EditFormSettings-CaptionLocation="Top">
                                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="FEE" Caption="ITEM FEE" VisibleIndex="3" Visible="true" EditFormSettings-Visible="False">
                                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="QTY" VisibleIndex="4" Caption="QTY" EditFormSettings-Visible="True" EditFormSettings-CaptionLocation="Top">
                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="Total" UnboundType="Integer" Visible="true" VisibleIndex="5">
                                                                            <FooterCellStyle ForeColor="Black" />
                                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                        </dx:GridViewDataTextColumn>
                                                                    </Columns>
                                                                </dx:GridViewBandColumn>
                                                            </Columns>

                                                            <Settings ShowFooter="true" />
                                                            <TotalSummary>
                                                                <dx:ASPxSummaryItem FieldName="Total" SummaryType="Sum" DisplayFormat="TOTAL = #,###.##" />
                                                            </TotalSummary>
                                                        </dx:ASPxGridView>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <table>
                                                            <tr>
                                                                <td style="padding-right: 20px; padding-top: 0px">
                                                                    <dx:ASPxButton ID="ASPxButton4" ClientInstanceName="txtComplete" runat="server" Text="&#xf02f; RE-PRINT OPS" CssClass="submitButton" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                                        <ClientSideEvents Click="onReprintClick" />
                                                                    </dx:ASPxButton>
                                                                </td>
                                                                <td style="padding-right: 00px; padding-top: 0px">
                                                                    <dx:ASPxButton ID="ASPxButton7" ClientInstanceName="txtComplete" runat="server" Text="&#xf1d8; RE-SEND OPS" CssClass="submitButton" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                                        <ClientSideEvents Click="onResendClick" />
                                                                    </dx:ASPxButton>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                </Items>
                            </dx:ASPxFormLayout>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
    <%-- POPUP EMAIL --%>
    <dx:ASPxPopupControl ID="popupMessageControl" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="popupMessageControl" ShowFooter="true"
        ShowCloseButton="true"
        HeaderText="&#xf071; Email" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#7986CD" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BackColor="#eeeeee">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="450px" />
        <ClientSideEvents PopUp="popupMsg" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="OPSEmailSending" ClientInstanceName="OPSEmailSending" runat="server" OnCallback="OPSEmailSending_Callback">
                    <SettingsLoadingPanel Enabled="false" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout17" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                <Items>
                                    <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true">
                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="16" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem Caption="Client Email" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxTextBox runat="server" ID="txtEmail" ClientInstanceName="txtEmail" Text="" NullText="Email" NullTextStyle-Font-Italic="true" ClientReadOnly="false">
                                                        </dx:ASPxTextBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                </Items>
                            </dx:ASPxFormLayout>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
        <FooterContentTemplate>
            <dx:ASPxFormLayout runat="server" ID="footerFormLayout" Width="100%" CssClass="clearPaddings">
                <Styles LayoutItem-CssClass="clearPaddings" LayoutGroup-CssClass="clearPaddings" />
                <Items>
                    <dx:LayoutGroup GroupBoxDecoration="None">
                        <Paddings Padding="0" />
                        <Items>
                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" VerticalAlign="Top">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxButton ID="popupOK" ClientInstanceName="popupOK" runat="server" Text="SEND" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                            <ClientSideEvents Click="onEmailSubmitClick" />
                                        </dx:ASPxButton>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                </Items>
            </dx:ASPxFormLayout>
        </FooterContentTemplate>
    </dx:ASPxPopupControl>
    <%-- SLOTS VIEW POPUP --%>
    <dx:ASPxPopupControl ID="viewSlotspopup" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="viewSlotspopup"
        HeaderText="&#xf039; Local Appointments" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#7986CD" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BackColor="#eeeeee">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MinHeight="400px" MaxWidth="1000px" />
        <ClientSideEvents PopUp="ViewCalendarpopup" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout18" CssClass="formLayout" Width="100%">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup ColCount="3" GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10" Paddings-PaddingLeft="20px">
                            <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                <Breakpoints>
                                    <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="1" Name="S" />
                                    <dx:LayoutBreakpoint MaxWidth="768" ColumnCount="1" Name="M" />
                                    <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="3" Name="L" />
                                </Breakpoints>
                            </GridSettings>
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" ColumnSpan="3">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div id="ViewCalendar">
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>




    <dx:ASPxLoadingPanel ID="LoadingPanel" runat="server" ClientInstanceName="LoadingPanel" Modal="true" Width="10%" LoadingDivStyle-Opacity="50" ImagePosition="Left" ImageSpacing="10px" />
    <dx:ASPxTimer ID="ASPxTimer1" runat="server" Interval="6000">
        <ClientSideEvents Tick="StillOnline" />
    </dx:ASPxTimer>



    <%-- EDIT INFORMATION POPUP --%>
    <dx:ASPxPopupControl ID="viewInformation" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="viewInformation"
        HeaderText="&#xf039; Application Information" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#7986CD" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BackColor="#eeeeee">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MinHeight="400px" MaxWidth="1200px" />
        <ClientSideEvents PopUp="loadInformation" />
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxCallbackPanel ID="DocumentPrintCallbackPanel" ClientInstanceName="DocumentPrintCallbackPanel" runat="server" Width="100%" OnCallback="DocumentPrintCallbackPanel_Callback">
                    <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Gathering Information.....'); LoadingPanel.Show();}" EndCallback="DocumentPrinEndCallBack" />
                    <SettingsLoadingPanel Enabled="false" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout19" Paddings-PaddingLeft="15px">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                <Items>
                                    <dx:LayoutGroup ShowCaption="False" ColCount="3" GroupBoxDecoration="None" UseDefaultPaddings="true">
                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="13" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem Caption="CLIENT DETAILS" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" ColumnSpan="1">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxComboBox runat="server" ID="exportName" ClientInstanceName="exportName" Width="100%" ValueField="ID" TextField="FULLNAME" TextFormatString="{0} [ {1} ]" AllowMouseWheel="false" EnableCallbackMode="true" OnDataBinding="exportName_DataBinding">
                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                            <Columns>
                                                                <dx:ListBoxColumn FieldName="FULLNAME" Caption="NAME"></dx:ListBoxColumn>
                                                                <dx:ListBoxColumn FieldName="PETITION" Caption="PETITION"></dx:ListBoxColumn>
                                                            </Columns>
                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                            <ClientSideEvents SelectedIndexChanged="function(s,e){ Callbackdatabinding.PerformCallback(exportName.GetValue()); }" />
                                                            <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                                                            <SettingsLoadingPanel ImagePosition="Top" />
                                                        </dx:ASPxComboBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                </Items>
                            </dx:ASPxFormLayout>
                            <%-- TAB PAGE --%>
                            <%-- 1 --%>
                            <dx:ASPxCallback runat="server" ID="saveInformationCallback" ClientInstanceName="saveInformationCallback" OnCallback="saveInformationCallback_Callback">
                                <ClientSideEvents BeginCallback="function(s,e){ LoadingPanel.SetText('Saving Information.....'); LoadingPanel.Show();}" EndCallback="function(s,e){ LoadingPanel.Hide(); }" />
                            </dx:ASPxCallback>
                            <%-- 2 --%>
                            <dx:ASPxCallbackPanel ID="Callbackdatabinding" ClientInstanceName="Callbackdatabinding" runat="server" OnCallback="Callbackdatabinding_Callback">
                                <SettingsLoadingPanel Enabled="false" />
                                <ClientSideEvents BeginCallback="function(s,e){ LoadingPanel.SetText('Fetching Information.....'); LoadingPanel.Show();}" EndCallback="function(s,e){ LoadingPanel.Hide(); }" />
                                <PanelCollection>
                                    <dx:PanelContent>
                                        <dx:ASPxPageControl ID="ASPxPageControl3" ClientInstanceName="PersonalInformationPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-Border-BorderStyle="Solid" ActiveTabStyle-BackColor="White" ActiveTabStyle-Border-BorderColor="White" ActiveTabStyle-BorderBottom-BorderColor="#7986CD" TabStyle-HoverStyle-BackColor="#f8f9fa" ActiveTabStyle-Border-BorderWidth="2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true" EnableTabScrolling="true" Paddings-PaddingLeft="40px">
                                            <TabPages>
                                                <dx:TabPage Text="Personal Information" Name="PInformation">
                                                    <ContentCollection>
                                                        <dx:ContentControl>

                                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout25" CssClass="formLayout" Width="100%" Height="100%">
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                                <Items>
                                                                    <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10" ColumnCount="2">
                                                                        <Paddings PaddingTop="10px"></Paddings>

                                                                        <GroupBoxStyle>
                                                                            <Caption Font-Bold="true" Font-Size="16" />
                                                                        </GroupBoxStyle>
                                                                        <Items>
                                                                            <dx:LayoutItem ShowCaption="False" Width="50%" VerticalAlign="Middle" HorizontalAlign="Left" Paddings-PaddingLeft="19px">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel30" Wrap="True" runat="server" Text="&#xf1e9; You can only customize the details encoded by the Client." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>

                                                                                <Paddings PaddingLeft="19px"></Paddings>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="50%">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <div class="buttonsContainer">
                                                                                            <table>
                                                                                                <tr>
                                                                                                    <td style="padding-right: 8px;">
                                                                                                        <dx:ASPxButton ID="ASPxButton16" runat="server" Text="Refresh &#xf021;" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                                                            <HoverStyle BackColor="#858A93"></HoverStyle>
                                                                                                            <Border BorderWidth="0px"></Border>
                                                                                                            <BorderLeft BorderColor="White"></BorderLeft>
                                                                                                        </dx:ASPxButton>
                                                                                                    </td>
                                                                                                    <td style="padding-right: 8px;">
                                                                                                        <dx:ASPxButton ID="ASPxButton17" ClientInstanceName="DependentEditButton" runat="server" Text="Edit &#xf040;" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                                                            <ClientSideEvents Click="onEditInformationClick" />

                                                                                                            <HoverStyle BackColor="#858A93"></HoverStyle>
                                                                                                            <Border BorderWidth="0px"></Border>
                                                                                                            <BorderLeft BorderColor="White"></BorderLeft>
                                                                                                        </dx:ASPxButton>
                                                                                                    </td>
                                                                                                    <td style="padding-right: 10px;">
                                                                                                        <dx:ASPxButton ID="ASPxButton18" ClientInstanceName="DependentScrollControl" runat="server" Text="Next &#xf0a9;" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                                                            <ClientSideEvents Click="nextEditInformation" />
                                                                                                            <HoverStyle BackColor="#858A93"></HoverStyle>
                                                                                                            <Border BorderWidth="0px"></Border>
                                                                                                            <BorderLeft BorderColor="White"></BorderLeft>
                                                                                                        </dx:ASPxButton>
                                                                                                    </td>
                                                                                                </tr>
                                                                                            </table>
                                                                                        </div>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                        </Items>
                                                                    </dx:LayoutGroup>
                                                                </Items>
                                                            </dx:ASPxFormLayout>
                                                            <dx:ASPxPageControl ID="PrincipalInformationControl" ClientInstanceName="PrincipalInformationControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                                                                <TabPages>
                                                                    <dx:TabPage Text="Main">
                                                                        <ContentCollection>
                                                                            <dx:ContentControl>
                                                                                <dx:ASPxFormLayout runat="server" ID="PersonalInformationGrid" OnDataBinding="PersonalInformationGrid_DataBinding">
                                                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                                                    <Items>
                                                                                        <dx:LayoutGroup ShowCaption="False" ColCount="3" GroupBoxDecoration="None" UseDefaultPaddings="false">
                                                                                            <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                                                                <Breakpoints>
                                                                                                    <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="1" Name="S" />
                                                                                                    <dx:LayoutBreakpoint MaxWidth="600" ColumnCount="2" Name="M" />
                                                                                                    <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="3" Name="L" />
                                                                                                </Breakpoints>
                                                                                            </GridSettings>
                                                                                            <GroupBoxStyle>
                                                                                                <Caption Font-Bold="true" Font-Size="13" />
                                                                                            </GroupBoxStyle>
                                                                                            <Items>
                                                                                                <dx:LayoutItem FieldName="ID" Caption="ID" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" ClientVisible="false">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="principalTxt" ClientInstanceName="printpalTxt" Text="" NullText="LastName" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="LAST_NAME" Caption="Last name" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#1f2d3d" CaptionStyle-Font-Names="Roboto,sans-serif">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtlastname" ClientInstanceName="txtlastname" Text="" NullText="LastName" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="FIRST_NAME" Caption="First name" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#1f2d3d" CaptionStyle-Font-Names="Roboto,sans-serif">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtfirstname" ClientInstanceName="txtfirstname" Text="" NullText="Firstname" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="MIDDLE_NAME" Caption="Middle name" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#1f2d3d" CaptionStyle-Font-Names="Roboto,sans-serif">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtmiddlename" ClientInstanceName="txtmiddlename" Text="" NullText="Middlename" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem Caption="Alias" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#1f2d3d" CaptionStyle-Font-Names="Roboto,sans-serif">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxButtonEdit runat="server" ID="txtSearchBox" ClientInstanceName="txtSearchBox" NullTextDisplayMode="UnfocusedAndFocused" NullText="Click to show Alias" NullTextStyle-Font-Italic="true" Width="100%" AutoPostBack="false" ClientReadOnly="true">
                                                                                                                <Buttons>
                                                                                                                    <dx:EditButton Text="&#xf044; CLICK ME" />
                                                                                                                </Buttons>
                                                                                                                <ClientSideEvents ButtonClick="function(s, e) { Search(); }" />
                                                                                                            </dx:ASPxButtonEdit>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="DOB" Caption="Birth date" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#1f2d3d" CaptionStyle-Font-Names="Roboto,sans-serif">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxDateEdit ID="txtbirthdate" ClientInstanceName="txtbirthdate" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="BirthDate" NullTextStyle-Font-Italic="true" ClientEnabled="false" DisabledStyle-ForeColor="Black">
                                                                                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                            </dx:ASPxDateEdit>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="GENDER" Caption="Sex" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#1f2d3d" CaptionStyle-Font-Names="Roboto,sans-serif">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxComboBox runat="server" ID="btngender" ClientInstanceName="btngender" Width="100%" DataSourceID="sexSQL" ValueField="ID" TextField="GENDER" EnableCallbackMode="true" AllowMouseWheel="false" NullText="Gender" NullTextStyle-Font-Italic="true" ClientEnabled="false" DisabledStyle-ForeColor="Black">
                                                                                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                <SettingsLoadingPanel ImagePosition="Top" />
                                                                                                            </dx:ASPxComboBox>
                                                                                                            <asp:SqlDataSource runat="server" ID="sexSQL" ConnectionString='<%$ ConnectionStrings:BI_BSI_DB %>' ProviderName='<%$ ConnectionStrings:BI_BSI_DB.ProviderName %>' SelectCommand='SELECT * FROM "GENDER"'></asp:SqlDataSource>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="EMAIL_ADDRESS" Caption="Email" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#1f2d3d" CaptionStyle-Font-Names="Roboto,sans-serif">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="ASPxTextBox1" Text="" ClientInstanceName="txtEmail" NullText="Email" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="MOBILE_NO" Caption="Mobile number" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#1f2d3d" CaptionStyle-Font-Names="Roboto,sans-serif">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtmobile" Text="" ClientInstanceName="txtmobile" NullText="Mobile Number" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="ADDRESS" Caption="Address" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#1f2d3d" CaptionStyle-Font-Names="Roboto,sans-serif">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtaddress" ClientInstanceName="txtaddress" Text="" NullText="Address" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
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
                                                                    <dx:TabPage Text="Sub">
                                                                        <ContentCollection>
                                                                            <dx:ContentControl>
                                                                                <dx:ASPxFormLayout runat="server" ID="PersonalInformationGridshit" OnDataBinding="PersonalInformationGridshit_DataBinding">
                                                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                                                    <Items>
                                                                                        <dx:LayoutGroup ShowCaption="False" ColCount="3" GroupBoxDecoration="None" UseDefaultPaddings="false">
                                                                                            <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                                                                <Breakpoints>
                                                                                                    <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="1" Name="S" />
                                                                                                    <dx:LayoutBreakpoint MaxWidth="600" ColumnCount="2" Name="M" />
                                                                                                    <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="3" Name="L" />
                                                                                                </Breakpoints>
                                                                                            </GridSettings>
                                                                                            <GroupBoxStyle>
                                                                                                <Caption Font-Bold="true" Font-Size="13" />
                                                                                            </GroupBoxStyle>
                                                                                            <Items>
                                                                                                <dx:LayoutItem FieldName="BIRTH_PLACE" Caption="Birth place" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#1f2d3d" CaptionStyle-Font-Names="Roboto,sans-serif">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtBirthplace" ClientInstanceName="txtBirthplace" Text="" NullText="Birth Place" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="FATHER_NAME" Caption="Father`s name" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#1f2d3d" CaptionStyle-Font-Names="Roboto,sans-serif">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtFathersName" ClientInstanceName="txtFathersName" Text="" NullText="Father's Name" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="MOTHER_NAME" Caption="Mother`s name" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#1f2d3d" CaptionStyle-Font-Names="Roboto,sans-serif">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtMothersName" ClientInstanceName="txtMothersName" Text="" NullText="Mother's Name" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="PASSPORT_NO" Caption="Passport number" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#1f2d3d" CaptionStyle-Font-Names="Roboto,sans-serif">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtPassportNo" ClientInstanceName="txtPassportNo" Text="" NullText="Passport Number" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="PASSPORT_ISSUANCE_DATE" Caption="Issuance date" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#1f2d3d" CaptionStyle-Font-Names="Roboto,sans-serif">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxDateEdit ID="txtIssunceDate" ClientInstanceName="txtIssunceDate" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="Issuance Date" NullTextStyle-Font-Italic="true" DisabledStyle-ForeColor="Black" ClientEnabled="false">
                                                                                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                            </dx:ASPxDateEdit>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="COUNTRY_NAME" Caption="Issuance place" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#1f2d3d" CaptionStyle-Font-Names="Roboto,sans-serif">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxComboBox runat="server" ID="ASPxComboBox1" ClientInstanceName="ASPxComboBox1" Width="100%" DataSourceID="countrySQL" ValueField="COUNTRY_ID" ValueType="System.String" TextField="COUNTRY_NAME" EnableCallbackMode="true" AllowMouseWheel="false" NullText="Issuance Place" NullTextStyle-Font-Italic="true" DisabledStyle-ForeColor="Black" ClientEnabled="false">
                                                                                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                <SettingsLoadingPanel ImagePosition="Top" />
                                                                                                            </dx:ASPxComboBox>
                                                                                                            <asp:SqlDataSource runat="server" ID="countrySQL" ConnectionString='<%$ ConnectionStrings:BI_BSI_DB %>' ProviderName='<%$ ConnectionStrings:BI_BSI_DB.ProviderName %>' SelectCommand='SELECT "COUNTRY_NAME", "COUNTRY_ID" FROM "COUNTRIES"'></asp:SqlDataSource>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="DOCKET_NO" Caption="Petition number" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#1f2d3d" CaptionStyle-Font-Names="Roboto,sans-serif">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtPetitionNo" ClientInstanceName="txtPetitionNo" Text="" NullText="Petition Number" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="CRR_NO" Caption="Crr number" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#1f2d3d" CaptionStyle-Font-Names="Roboto,sans-serif">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="txtcrrno" ClientInstanceName="txtcrrno" Text="" NullText="CRR Number" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                            </dx:ASPxTextBox>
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
                                                                </TabPages>
                                                            </dx:ASPxPageControl>
                                                        </dx:ContentControl>
                                                    </ContentCollection>
                                                </dx:TabPage>
                                                <dx:TabPage Text="Document Information" Name="PInformation" TabStyle-Paddings-PaddingLeft="10px">
                                                    <ContentCollection>
                                                        <dx:ContentControl>

                                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout26" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                                <Items>
                                                                    <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10" ColumnCount="2">
                                                                        <Paddings PaddingTop="10px"></Paddings>

                                                                        <GroupBoxStyle>
                                                                            <Caption Font-Bold="true" Font-Size="16" />
                                                                        </GroupBoxStyle>
                                                                        <Items>
                                                                            <dx:LayoutItem ShowCaption="False" Width="50%" VerticalAlign="Middle" HorizontalAlign="Left">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel31" Wrap="True" runat="server" Text="&#xf1e9; You can only customize the image used for the IPCR." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="50%">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <div class="buttonsContainer">
                                                                                            <table>
                                                                                                <tr>
                                                                                                    <td style="padding-right: 8px;">
                                                                                                        <dx:ASPxButton ID="ASPxButton15" runat="server" Text="Refresh &#xf021;" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                                                            <HoverStyle BackColor="#858A93"></HoverStyle>
                                                                                                            <Border BorderWidth="0px"></Border>
                                                                                                            <BorderLeft BorderColor="White"></BorderLeft>
                                                                                                        </dx:ASPxButton>
                                                                                                    </td>
                                                                                                    <td style="padding-right: 10px;">
                                                                                                        <dx:ASPxButton ID="ASPxButton19" runat="server" Text="Edit &#xf040;" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                                                            <ClientSideEvents Click="function(s,e) { filePictureEdit.Show(); }" />
                                                                                                            <HoverStyle BackColor="#858A93"></HoverStyle>
                                                                                                            <Border BorderWidth="0px"></Border>
                                                                                                            <BorderLeft BorderColor="White"></BorderLeft>
                                                                                                        </dx:ASPxButton>
                                                                                                    </td>
                                                                                                </tr>
                                                                                            </table>
                                                                                        </div>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                        </Items>
                                                                    </dx:LayoutGroup>
                                                                </Items>
                                                                <Paddings PaddingLeft="20px"></Paddings>
                                                            </dx:ASPxFormLayout>
                                                            <dx:ASPxPageControl ID="DependentDocomentInformationPageControl" ClientInstanceName="DependentDocomentInformationPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-Border-BorderStyle="Solid" ActiveTabStyle-BackColor="White" ActiveTabStyle-Border-BorderColor="White" ActiveTabStyle-BorderBottom-BorderColor="#7986CD" TabStyle-HoverStyle-BackColor="#f8f9fa" ActiveTabStyle-Border-BorderWidth="2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true" EnableTabScrolling="true" Paddings-PaddingLeft="40px">
                                                                <TabPages>
                                                                    <dx:TabPage Text="I-Card information" TabStyle-Paddings-PaddingLeft="10px">
                                                                        <TabStyle>
                                                                            <Paddings PaddingLeft="10px"></Paddings>
                                                                        </TabStyle>
                                                                        <ContentCollection>
                                                                            <dx:ContentControl>

                                                                                <dx:ASPxGridView ID="iCardInformationDependent" ClientInstanceName="iCardInformationDependent" runat="server" AutoGenerateColumns="False" Width="100%">

                                                                                    <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="false" />
                                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                    <Settings ColumnMinWidth="90" />
                                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                    <SettingsPopup>
                                                                                        <HeaderFilter Height="350" Width="250" />
                                                                                    </SettingsPopup>
                                                                                    <SettingsSearchPanel CustomEditorID="txticardSearch" Delay="1000" />
                                                                                    <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                                                    <Columns>
                                                                                        <dx:GridViewDataTextColumn FieldName="FIRSTNAME" Caption="FIRST NAME" VisibleIndex="0">
                                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                        </dx:GridViewDataTextColumn>
                                                                                        <dx:GridViewDataTextColumn FieldName="MIDDLENAME" Caption="MIDDLE NAME" VisibleIndex="1">
                                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                        </dx:GridViewDataTextColumn>
                                                                                        <dx:GridViewDataTextColumn FieldName="LASTNAME" Caption="LAST NAME" VisibleIndex="2">
                                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                        </dx:GridViewDataTextColumn>
                                                                                        <dx:GridViewDataDateColumn FieldName="BIRTHDATE" Caption="BIRTHDATE" VisibleIndex="3">
                                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                            <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy"></PropertiesDateEdit>
                                                                                        </dx:GridViewDataDateColumn>
                                                                                        <dx:GridViewDataTextColumn FieldName="ACRNUMBER" Caption="I-CARD NUMBER" VisibleIndex="3">
                                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                        </dx:GridViewDataTextColumn>
                                                                                    </Columns>
                                                                                    <Toolbars>
                                                                                        <dx:GridViewToolbar Visible="false">
                                                                                            <Items>
                                                                                                <dx:GridViewToolbarItem>
                                                                                                    <Template>
                                                                                                        <dx:ASPxButtonEdit ID="txticardSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                        </dx:ASPxButtonEdit>
                                                                                                    </Template>
                                                                                                </dx:GridViewToolbarItem>
                                                                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                            </Items>
                                                                                        </dx:GridViewToolbar>
                                                                                    </Toolbars>
                                                                                    <Styles>
                                                                                        <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="Solid" Border-BorderColor="#dfdfdf" Border-BorderWidth="1" BackColor="#f8f9fa" ForeColor="Black"></Header>
                                                                                        <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid">
                                                                                            <BorderBottom BorderStyle="Solid"></BorderBottom>
                                                                                        </Cell>
                                                                                        <FocusedRow BackColor="#f8f9fa" ForeColor="Black"></FocusedRow>
                                                                                        <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                                                    </Styles>
                                                                                </dx:ASPxGridView>

                                                                            </dx:ContentControl>
                                                                        </ContentCollection>
                                                                    </dx:TabPage>
                                                                    <dx:TabPage Text="Dependent Document">
                                                                        <ContentCollection>
                                                                            <dx:ContentControl>
                                                                                <dx:ASPxGridView ID="UpdateDependentDocument" ClientInstanceName="UpdateDependentDocument" runat="server" KeyFieldName="ID" AutoGenerateColumns="false" Width="100%" SettingsCommandButton-ApplyFilterButton-Styles-FocusRectStyle-BackColor="#fafbfc">

                                                                                    <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="false" />
                                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                    </SettingsPager>
                                                                                    <Settings ColumnMinWidth="90" />
                                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />

                                                                                    <SettingsCommandButton>
                                                                                        <ApplyFilterButton>
                                                                                            <Styles>
                                                                                                <FocusRectStyle BackColor="#FAFBFC"></FocusRectStyle>
                                                                                            </Styles>
                                                                                        </ApplyFilterButton>
                                                                                    </SettingsCommandButton>

                                                                                    <SettingsPopup>
                                                                                        <HeaderFilter Height="350" Width="250" />
                                                                                    </SettingsPopup>
                                                                                    <SettingsSearchPanel CustomEditorID="txtfileSearchDependent" Delay="1000" />
                                                                                    <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                                                    <Columns>
                                                                                        <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false" VisibleIndex="0">
                                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                        </dx:GridViewDataTextColumn>
                                                                                        <dx:GridViewDataTextColumn FieldName="REQUIREMENT_NAME" Caption="REQUIREMENT TYPE" VisibleIndex="1">
                                                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                        </dx:GridViewDataTextColumn>
                                                                                        <dx:GridViewCommandColumn Caption="ACTION" VisibleIndex="2" Width="30%">
                                                                                            <HeaderStyle HorizontalAlign="Center" />
                                                                                            <CustomButtons>
                                                                                                <dx:GridViewCommandColumnCustomButton ID="DependentPreview" Text="Preview" Visibility="AllDataRows">
                                                                                                    <Styles Style-ForeColor="#35B86B">
                                                                                                        <Style ForeColor="#35B86B"></Style>
                                                                                                    </Styles>
                                                                                                </dx:GridViewCommandColumnCustomButton>
                                                                                                <dx:GridViewCommandColumnCustomButton ID="DependentDownload" Text="Download" Visibility="AllDataRows">
                                                                                                    <Styles Style-ForeColor="#35B86B">
                                                                                                        <Style ForeColor="#35B86B"></Style>
                                                                                                    </Styles>
                                                                                                </dx:GridViewCommandColumnCustomButton>
                                                                                            </CustomButtons>
                                                                                        </dx:GridViewCommandColumn>
                                                                                    </Columns>
                                                                                    <Toolbars>
                                                                                        <dx:GridViewToolbar Visible="false">
                                                                                            <Items>
                                                                                                <dx:GridViewToolbarItem>
                                                                                                    <Template>
                                                                                                        <dx:ASPxButtonEdit ID="txtfileSearchDependent" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                        </dx:ASPxButtonEdit>
                                                                                                    </Template>
                                                                                                </dx:GridViewToolbarItem>
                                                                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                            </Items>
                                                                                        </dx:GridViewToolbar>
                                                                                    </Toolbars>
                                                                                    <Styles>
                                                                                        <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="Solid" Border-BorderColor="#dfdfdf" Border-BorderWidth="1" BackColor="#f8f9fa" ForeColor="Black"></Header>
                                                                                        <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid">
                                                                                            <BorderBottom BorderStyle="Solid"></BorderBottom>
                                                                                        </Cell>
                                                                                        <FocusedRow BackColor="#f8f9fa" ForeColor="Black"></FocusedRow>
                                                                                        <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                                                    </Styles>
                                                                                </dx:ASPxGridView>

                                                                            </dx:ContentControl>
                                                                        </ContentCollection>
                                                                    </dx:TabPage>
                                                                    <dx:TabPage Text="Complied Document" Name="DependentCompliedDocument">
                                                                        <ContentCollection>
                                                                            <dx:ContentControl>
                                                                                <dx:ASPxGridView ID="CompliedGridDependent" ClientInstanceName="CompliedGridDependent" runat="server" KeyFieldName="ID" AutoGenerateColumns="False" Width="100%">

                                                                                    <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="false" />
                                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                    </SettingsPager>
                                                                                    <Settings ColumnMinWidth="90" />
                                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                    <SettingsPopup>
                                                                                        <HeaderFilter Height="350" Width="250" />
                                                                                    </SettingsPopup>
                                                                                    <SettingsSearchPanel CustomEditorID="txtfileSearch" Delay="1000" />
                                                                                    <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                                                    <Columns>
                                                                                        <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false" VisibleIndex="0">
                                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                        </dx:GridViewDataTextColumn>
                                                                                        <dx:GridViewDataTextColumn FieldName="REQUIREMENT_NAME" Caption="REQUIREMENT TYPE" VisibleIndex="1">
                                                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                        </dx:GridViewDataTextColumn>
                                                                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="DATE COMPLIED" VisibleIndex="2">
                                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                            <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy"></PropertiesDateEdit>
                                                                                        </dx:GridViewDataDateColumn>
                                                                                        <dx:GridViewCommandColumn Caption="ACTION" VisibleIndex="2" Width="30%">
                                                                                            <HeaderStyle HorizontalAlign="Center" />
                                                                                            <CustomButtons>
                                                                                                <dx:GridViewCommandColumnCustomButton ID="CompliedDependentPreview" Text="Preview" Visibility="AllDataRows">
                                                                                                    <Styles Style-ForeColor="#35B86B">
                                                                                                        <Style ForeColor="#35B86B"></Style>
                                                                                                    </Styles>
                                                                                                </dx:GridViewCommandColumnCustomButton>
                                                                                                <dx:GridViewCommandColumnCustomButton ID="CompliedDependentDownload" Text="Download" Visibility="AllDataRows">
                                                                                                    <Styles Style-ForeColor="#35B86B">
                                                                                                        <Style ForeColor="#35B86B"></Style>
                                                                                                    </Styles>
                                                                                                </dx:GridViewCommandColumnCustomButton>
                                                                                            </CustomButtons>
                                                                                        </dx:GridViewCommandColumn>
                                                                                    </Columns>
                                                                                    <Toolbars>
                                                                                        <dx:GridViewToolbar Visible="false">
                                                                                            <Items>
                                                                                                <dx:GridViewToolbarItem>
                                                                                                    <Template>
                                                                                                        <dx:ASPxButtonEdit ID="txtfileSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                        </dx:ASPxButtonEdit>
                                                                                                    </Template>
                                                                                                </dx:GridViewToolbarItem>
                                                                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                            </Items>
                                                                                        </dx:GridViewToolbar>
                                                                                    </Toolbars>
                                                                                    <Styles>
                                                                                        <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="Solid" Border-BorderColor="#dfdfdf" Border-BorderWidth="1" BackColor="#f8f9fa" ForeColor="Black"></Header>
                                                                                        <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid">
                                                                                            <BorderBottom BorderStyle="Solid"></BorderBottom>
                                                                                        </Cell>
                                                                                        <FocusedRow BackColor="#f8f9fa" ForeColor="Black"></FocusedRow>
                                                                                        <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                                                    </Styles>
                                                                                </dx:ASPxGridView>
                                                                            </dx:ContentControl>
                                                                        </ContentCollection>
                                                                    </dx:TabPage>
                                                                </TabPages>

                                                                <ActiveTabStyle Border-BorderColor="White" Border-BorderStyle="Solid" Border-BorderWidth="2px" BackColor="White" Font-Bold="True">
                                                                    <BorderBottom BorderColor="#7986CD"></BorderBottom>
                                                                </ActiveTabStyle>

                                                                <TabStyle>
                                                                    <HoverStyle BackColor="#F8F9FA"></HoverStyle>
                                                                </TabStyle>
                                                            </dx:ASPxPageControl>
                                                        </dx:ContentControl>
                                                    </ContentCollection>
                                                </dx:TabPage>
                                            </TabPages>
                                        </dx:ASPxPageControl>
                                        <dx:ASPxFormLayout runat="server" ID="DependentSearchLoading" ClientInstanceName="DependentSearchLoading" Width="100%">
                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                            <Items>
                                                <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="true">
                                                    <GroupBoxStyle>
                                                        <Caption Font-Bold="true" Font-Size="16" />
                                                    </GroupBoxStyle>
                                                    <Items>
                                                        <dx:LayoutItem ShowCaption="False" Name="EditingCallbackDependent" ClientVisible="false" HorizontalAlign="Left" VerticalAlign="Bottom">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer>
                                                                    <span style="font-size: 20px"><i class="fa fa-circle-o-notch fa-spin fa-fw"></i><span style="font-size: medium; font-weight: bold; display: inline-block;">Editing...</span></span>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem ShowCaption="False" Name="DependentLoadingCallback" ClientVisible="false" HorizontalAlign="Left" VerticalAlign="Bottom">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer>
                                                                    <span style="font-size: 20px"><i class="fa fa-gear fa-spin fa-fw"></i><span style="font-size: medium; font-weight: bold; display: inline-block;">Loading...</span></span>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                    </Items>
                                                </dx:LayoutGroup>
                                            </Items>
                                        </dx:ASPxFormLayout>
                                    </dx:PanelContent>
                                </PanelCollection>
                            </dx:ASPxCallbackPanel>


                            <dx:ASPxFormLayout runat="server" ID="GridInformation" Width="100%" ClientVisible="false">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                <Items>
                                    <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="true">
                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="16" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%" Paddings-PaddingRight="15px">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <table>
                                                            <tr>
                                                                <td style="padding-right: 0px; padding-top: 0px">
                                                                    <dx:ASPxButton ID="ASPxButton9" ClientInstanceName="txtnextInformation" runat="server" Text="&#xf0a9; NEXT INFORMATION" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false">
                                                                        <ClientSideEvents Click="nextEditInformation" />
                                                                    </dx:ASPxButton>
                                                                </td>
                                                                <td style="padding-left: 10px; padding-top: 0px">
                                                                    <dx:ASPxButton ID="ASPxButton10" ClientInstanceName="txteditInformation" runat="server" Text="EDIT INFORMATION" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="false">
                                                                        <ClientSideEvents Click="onEditInformationClick" />
                                                                        <Image IconID="dashboards_editextractsource_svg_white_16x16"></Image>
                                                                    </dx:ASPxButton>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                </Items>
                            </dx:ASPxFormLayout>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>



    <%-- POPUP --%>
    <dx:ASPxPopupControl ID="MessageControl" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="MessageControl" ShowFooter="true"
        ShowCloseButton="true"
        HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" ShowHeader="false" BorderTop-BorderColor="#0052CC" BorderTop-BorderWidth="5">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="450px" />
        <ClientSideEvents PopUp="MessageControlpopup" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout21" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" Width="20%" Paddings-PaddingTop="10px">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <i class="fa fa-warning blue-color" style="color: red"></i>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" Width="80%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="ASPxLabel18" Wrap="True" runat="server" Text="Are you sure?" Font-Bold="true" Font-Size="X-Large"></dx:ASPxLabel>
                                            <dx:ASPxLabel ID="ASPxLabel17" ClientInstanceName="popupMessage" Wrap="True" runat="server" Text="------" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
            </dx:PopupControlContentControl>
        </ContentCollection>
        <FooterTemplate>
            <dx:ASPxFormLayout runat="server" ID="footerFormLayout" Width="100%" CssClass="clearPaddings">
                <Styles LayoutItem-CssClass="clearPaddings" LayoutGroup-CssClass="clearPaddings" />
                <Items>
                    <dx:LayoutGroup GroupBoxDecoration="None">
                        <Paddings Padding="0" />
                        <Items>
                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <table>
                                            <tr>
                                                <td style="padding-right: 0px; padding-top: 0px">
                                                    <dx:ASPxButton ID="txtCancel" ClientInstanceName="txtCancel" runat="server" Text="No" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" BackColor="White" ForeColor="#0052CC" Border-BorderWidth="1" Border-BorderColor="#0052CC" CssClass="waves-effect">
                                                        <ClientSideEvents Click="function(s,e){MessageControl.Hide();}" />
                                                    </dx:ASPxButton>
                                                </td>
                                                <td style="padding-left: 10px; padding-top: 12px">
                                                    <dx:ASPxButton ID="popupOK" ClientInstanceName="popupOK" runat="server" Text="Yes" AutoPostBack="false" CssClass="submitButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" BackColor="#0052CC" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#0052CC">
                                                        <ClientSideEvents Click="onConfirmAction" />
                                                    </dx:ASPxButton>
                                                </td>
                                            </tr>
                                        </table>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                </Items>
            </dx:ASPxFormLayout>
        </FooterTemplate>
    </dx:ASPxPopupControl>

    <%-- ALLAIS --%>
    <dx:ASPxPopupControl ID="AliasPopup" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="AliasPopup"
        ShowFooter="false"
        ShowCloseButton="true"
        FooterText="RA 9225 System | Bureau of Immigration"
        Font-Names="Roboto !important"
        FooterStyle-Font-Names="Roboto !important"
        HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" ShowHeader="false" BorderTop-BorderColor="#007BFF" BorderTop-BorderWidth="5" FooterStyle-BackColor="#eeeeee" FooterStyle-Paddings-PaddingTop="5px">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="700px" />
        <ClientSideEvents PopUp="OnAliasPopup" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="AliasPopupCallback" ClientInstanceName="AliasPopupCallback" runat="server" Width="100%" OnCallback="AliasPopupCallback_Callback">
                    <SettingsLoadingPanel Enabled="false" />
                    <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Fetching Information....');LoadingPanel.Hide();}" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <span class="card-title grey-text text-darken-4" onclick="CloseAlias()" style="padding: 0px,0px,0px,0px; display: inline; font-size: 1.2em; cursor: pointer"><i class="material-icons right">&#xf00d;</i></span>
                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout22" CssClass="formLayout" Paddings-PaddingLeft="20px">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                <Items>
                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="left" VerticalAlign="Middle">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxLabel ID="ASPxLabel61" Wrap="true" runat="server" Text="Principal Alias" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                                <dx:ASPxLabel ID="ASPxLabel62" Wrap="True" runat="server" Text="The order of the alias are determined based on the first to last input." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="false" Paddings-PaddingTop="10">
                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="16" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem ShowCaption="False">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxGridView ID="AliasGrid" ClientInstanceName="AliasGrid" runat="server" AutoGenerateColumns="false" Width="100%" DataSourceID="AliasSQL" KeyFieldName="ID" OnRowInserting="AliasGrid_RowInserting" OnBeforePerformDataSelect="AliasGrid_BeforePerformDataSelect" OnInitNewRow="AliasGrid_InitNewRow">
                                                            <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />
                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                            <Settings ColumnMinWidth="90" />
                                                            <SettingsCommandButton>
                                                                <CancelButton Text=" Cancel">
                                                                    <Styles>
                                                                        <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                                    </Styles>
                                                                </CancelButton>
                                                                <UpdateButton Text=" Save">
                                                                    <Styles>
                                                                        <Style CssClass="fa fa-save pull-right"></Style>
                                                                    </Styles>
                                                                </UpdateButton>
                                                                <DeleteButton Text="Remove &#xf00d;">
                                                                    <Styles>
                                                                        <Style CssClass="red-text" Font-Size="Medium" HoverStyle-Font-Underline="true"></Style>
                                                                    </Styles>
                                                                </DeleteButton>
                                                            </SettingsCommandButton>

                                                            <SettingsPopup>
                                                                <HeaderFilter Height="350" Width="250" />
                                                            </SettingsPopup>

                                                            <SettingsSearchPanel CustomEditorID="txtSearchAlias1" Delay="1000" />
                                                            <Columns>
                                                                <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="0" Visible="false">
                                                                    <EditFormSettings Visible="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="APP_ID" VisibleIndex="1" Visible="false">
                                                                    <EditFormSettings Visible="false" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="ALIAS" Caption="ALIAS" VisibleIndex="2" PropertiesTextEdit-ValidationSettings-RequiredField-IsRequired="true"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="DATE_CREATED" VisibleIndex="3" Visible="false">
                                                                    <EditFormSettings Visible="False" />
                                                                </dx:GridViewDataTextColumn>
                                                            </Columns>
                                                            <Columns>
                                                                <dx:GridViewCommandColumn Caption="ACTION" VisibleIndex="10" ShowDeleteButton="True" Width="20%">
                                                                </dx:GridViewCommandColumn>
                                                            </Columns>
                                                            <Styles>
                                                                <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="Solid" Border-BorderColor="#dfdfdf" Border-BorderWidth="1" BackColor="#f8f9fa" ForeColor="Black"></Header>
                                                                <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid">
                                                                    <BorderBottom BorderStyle="Solid"></BorderBottom>
                                                                </Cell>
                                                                <FocusedRow BackColor="#f8f9fa" ForeColor="Black"></FocusedRow>
                                                                <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                            </Styles>
                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5" Visible="false">
                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                            </SettingsPager>
                                                            <Toolbars>
                                                                <dx:GridViewToolbar Visible="true">
                                                                    <Items>
                                                                        <dx:GridViewToolbarItem>
                                                                            <Template>
                                                                                <dx:ASPxButtonEdit ID="txtSearchAlias1" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                </dx:ASPxButtonEdit>
                                                                            </Template>
                                                                        </dx:GridViewToolbarItem>
                                                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                        <dx:GridViewToolbarItem Command="New" Text="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                        <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                    </Items>
                                                                </dx:GridViewToolbar>
                                                            </Toolbars>
                                                        </dx:ASPxGridView>
                                                        <asp:SqlDataSource runat="server" ID="AliasSQL"
                                                            ConnectionString='<%$ ConnectionStrings:BI_BSI_DB %>'
                                                            ProviderName='<%$ ConnectionStrings:BI_BSI_DB.ProviderName %>'
                                                            SelectCommand='SELECT * FROM "ALIAS" WHERE ("APP_ID" = :APP_ID)'
                                                            InsertCommand='INSERT INTO "ALIAS" ("APP_ID","ALIAS") VALUES (:APP_ID,:ALIAS)'
                                                            UpdateCommand='UPDATE "ALIAS" SET "ALIAS" = :ALIAS WHERE "ID" = :ID'
                                                            DeleteCommand='DELETE FROM "ALIAS" WHERE (ID = :ID)'>
                                                            <SelectParameters>
                                                                <asp:SessionParameter SessionField="APP_ID" Name="APP_ID" Type="String"></asp:SessionParameter>
                                                            </SelectParameters>
                                                            <InsertParameters>
                                                                <asp:Parameter Name="APP_ID" Type="String"></asp:Parameter>
                                                                <asp:Parameter Name="ALIAS" Type="String"></asp:Parameter>
                                                            </InsertParameters>
                                                            <UpdateParameters>
                                                                <asp:Parameter Name="ALIAS" Type="String"></asp:Parameter>
                                                                <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                                            </UpdateParameters>
                                                            <DeleteParameters>
                                                                <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                                            </DeleteParameters>
                                                        </asp:SqlDataSource>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                </Items>
                            </dx:ASPxFormLayout>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>



    <%-- OVERRIDE APPLICATIONS FILES --%>



    <%-- UPDATE PAYMENT POPUP --%>
    <dx:ASPxPopupControl ID="applicationPaymentUpdate" runat="server" Width="400px" Height="400px"
        ShowPinButton="True" ShowRefreshButton="True" ShowCollapseButton="True" ShowMaximizeButton="True"
        ClientInstanceName="applicationPaymentUpdate"
        PopupVerticalAlign="WindowCenter" PopupHorizontalAlign="WindowCenter"
        AllowDragging="True" AllowResize="false" CloseAction="CloseButton"
        HeaderText="&#xf110; Payment Update Window" HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#0969da" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true"
        ScrollBars="None" ShowFooter="true" FooterText="Bureau Of Immigration | Payment Update System">
        <SettingsLoadingPanel Enabled="false" />
        <ClientSideEvents PopUp="UpdateApplicationPayment" CloseUp="UpdateApplicationPaymentReset" EndCallback="UpdateApplicationPaymentReset" />
        <ContentStyle Paddings-Padding="0">
        </ContentStyle>
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxFormLayout ColumnCount="1" runat="server" ID="ASPxFormLayout24" CssClass="formLayout" Width="100%" Height="100%">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" HorizontalAlign="Center">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <table>
                                                <tr>
                                                    <td style="padding-left: 5px; padding-top: 0px">
                                                        <img src="../../assets/images/animated-work-image-0037.gif" />
                                                    </td>
                                                </tr>
                                            </table>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Center" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="ASPxLabel20" runat="server" ClientVisible="true" Text="*Updating Application Payment*" ForeColor="Red" Font-Bold="true" Visible="true">
                                            </dx:ASPxLabel>

                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" HorizontalAlign="Left">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Left" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div style="overflow: auto; max-height: 390px; width: 100%; overflow-x: auto">
                                                <dx:ASPxCallbackPanel ID="PaymentCallback" ClientInstanceName="PaymentCallback" runat="server" OnCallback="PaymentCallback_Callback">
                                                    <ClientSideEvents BeginCallback="function(s,e){ SearchLoading.GetItemByName('LoadingCallback').SetVisible(true); }" EndCallback="function(s,e){ SearchLoading.GetItemByName('LoadingCallback').SetVisible(false); }" />
                                                    <SettingsLoadingPanel Enabled="false" />
                                                    <PanelCollection>
                                                        <dx:PanelContent>
                                                            <asp:DataList ID="UpdateDataList" Visible="true" runat="server" AutoGenerateColumns="false" ItemStyle-Wrap="true" OnDataBinding="UpdateDataList_DataBinding">
                                                                <ItemStyle Wrap="True"></ItemStyle>
                                                                <ItemTemplate>
                                                                    <div style="padding: 0px;">
                                                                        <div class="col s12">
                                                                            <div style="border-radius: 0px 8px 8px 0px">
                                                                                <table class="templateTable " style="border: none; width: 100%;">
                                                                                    <td style="border: none; font-weight: normal">Recently Updated Applications: <span style="color: blue"><%# Eval("REFERENCE_NO") %> </span>
                                                                                    </td>
                                                                                </table>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </ItemTemplate>
                                                            </asp:DataList>
                                                        </dx:PanelContent>
                                                    </PanelCollection>
                                                </dx:ASPxCallbackPanel>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>



    <%-- CERT FILE INFORMATION --%>
    <dx:ASPxPopupControl ID="filePictureEdit" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="false" ShowFooter="true"
        PopupHorizontalAlign="Center" PopupVerticalAlign="Above" ClientInstanceName="filePictureEdit"
        HeaderText="&#xf1c5; Picture Information" HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#7986CD" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BackColor="#eeeeee">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="800px" />
        <ClientSideEvents PopUp="function(s,e) { editimageCallback.PerformCallback(); }" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="editimageCallback" ClientInstanceName="editimageCallback" runat="server" OnCallback="editimageCallback_Callback">
                    <ClientSideEvents BeginCallback="function(s,e){ SearchLoading1.GetItemByName('LoadingCallback1').SetVisible(true); }" EndCallback="function(s,e){ SearchLoading1.GetItemByName('LoadingCallback1').SetVisible(false); }" />
                    <SettingsLoadingPanel Enabled="false" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout runat="server" ClientInstanceName="SearchLoading1" ID="ASPxFormLayout27" Width="100%" Paddings-PaddingLeft="10px">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                <Items>
                                    <dx:LayoutGroup ColCount="3" GroupBoxDecoration="None" UseDefaultPaddings="false" Paddings-PaddingTop="10">
                                        <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                            <Breakpoints>
                                                <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="1" Name="S" />
                                                <dx:LayoutBreakpoint MaxWidth="768" ColumnCount="1" Name="M" />
                                                <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="3" Name="L" />
                                            </Breakpoints>
                                        </GridSettings>

                                        <Paddings PaddingTop="10px"></Paddings>

                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="16" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem ShowCaption="False" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxLabel ID="ASPxLabel27" runat="server" Text="Latest Image for IPCR" ForeColor="#525252" Font-Size="1.01em" Font-Bold="false" Font-Names="Roboto, FontAwesome !important"></dx:ASPxLabel>
                                                        <dx:ASPxBinaryImage ID="BinaryImage" ClientInstanceName="ClientBinaryImage" Width="200" Height="200" ShowLoadingImage="true" runat="server" ClientReadOnly="true">
                                                            <EditingSettings Enabled="true">
                                                                <UploadSettings>
                                                                    <UploadValidationSettings MaxFileSize="4194304"></UploadValidationSettings>
                                                                </UploadSettings>
                                                            </EditingSettings>
                                                        </dx:ASPxBinaryImage>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>

                                                <CaptionSettings Location="Top"></CaptionSettings>

                                                <CaptionStyle Font-Bold="True" Font-Size="Medium"></CaptionStyle>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem ShowCaption="False" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" ColumnSpan="2">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxLabel ID="ASPxLabel26" runat="server" Text="Image/Picture Uploaded" ForeColor="#525252" Font-Size="1.01em" Font-Bold="false" Font-Names="Roboto, FontAwesome !important"></dx:ASPxLabel>
                                                        <dx:ASPxGridView ID="UpdateImageGridview" ClientInstanceName="UpdateImageGridview" runat="server" AutoGenerateColumns="False" Width="100%" OnDataBinding="UpdateImageGridview_DataBinding">
                                                            <ClientSideEvents CustomButtonClick="onActionButtonClick" />

                                                            <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="false" />
                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5" Visible="false">
                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                            </SettingsPager>
                                                            <Settings ColumnMinWidth="90" />
                                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                            <SettingsPopup>
                                                                <HeaderFilter Height="350" Width="250" />
                                                            </SettingsPopup>
                                                            <SettingsSearchPanel CustomEditorID="txtSearch2" Delay="1000" />
                                                            <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                            <Columns>
                                                                <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false" VisibleIndex="0">
                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="REQUIREMENT_NAME" Caption="REQUIREMENT TYPE" VisibleIndex="1">
                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="DATE COMPLIED" VisibleIndex="2">
                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                    <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy"></PropertiesDateEdit>
                                                                </dx:GridViewDataDateColumn>
                                                                <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="3">
                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                    <CustomButtons>
                                                                        <dx:GridViewCommandColumnCustomButton ID="ImageUpdatePreview" Text="Preview" Visibility="AllDataRows">
                                                                            <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true">
                                                                                <Style ForeColor="#35B86B"></Style>
                                                                            </Styles>
                                                                        </dx:GridViewCommandColumnCustomButton>
                                                                        <dx:GridViewCommandColumnCustomButton ID="ImageUpdateDownload" Text="Download" Visibility="AllDataRows">
                                                                            <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true">
                                                                                <Style ForeColor="#35B86B"></Style>
                                                                            </Styles>
                                                                        </dx:GridViewCommandColumnCustomButton>
                                                                    </CustomButtons>
                                                                </dx:GridViewCommandColumn>
                                                            </Columns>
                                                            <Styles>
                                                                <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="Solid" Border-BorderColor="#dfdfdf" Border-BorderWidth="1" BackColor="#f8f9fa" ForeColor="Black"></Header>
                                                                <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid">
                                                                    <BorderBottom BorderStyle="Solid"></BorderBottom>
                                                                </Cell>
                                                                <FocusedRow BackColor="#f8f9fa" ForeColor="Black"></FocusedRow>
                                                                <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                            </Styles>
                                                        </dx:ASPxGridView>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>

                                                <CaptionSettings Location="Top"></CaptionSettings>

                                                <CaptionStyle Font-Bold="True" Font-Size="Medium"></CaptionStyle>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                    <dx:LayoutItem ShowCaption="False" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <dx:ASPxUploadControl ID="editImageUploadControl" runat="server" AutoStartUpload="true" OnFileUploadComplete="editImageUploadControl_FileUploadComplete"
                                                    Paddings-PaddingTop="8px" Paddings-PaddingBottom="8px"
                                                    ShowProgressPanel="true">
                                                    <ClientSideEvents FileUploadComplete="ImageUploadFileComplete" FilesUploadStart="ImageUploadStart" />
                                                    <ValidationSettings
                                                        AllowedFileExtensions=".png,.jpg,.jpeg" NotAllowedFileExtensionErrorText="Please upload only IMAGE file.">
                                                    </ValidationSettings>
                                                    <AdvancedModeSettings EnableMultiSelect="false" EnableFileList="false" EnableDragAndDrop="True" />
                                                    <Paddings PaddingTop="8px" PaddingBottom="8px"></Paddings>
                                                </dx:ASPxUploadControl>
                                                <dx:ASPxLabel ID="editUploadtxt" runat="server" ClientInstanceName="UploadtxtVisible" ForeColor="Red" Font-Size=".91em" Font-Bold="true" Font-Names="Roboto !important" ClientVisible="false"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>

                                        <CaptionSettings Location="Top"></CaptionSettings>

                                        <CaptionStyle Font-Bold="True" Font-Size="Medium"></CaptionStyle>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ShowCaption="False" Name="LoadingCallback1" ClientVisible="false">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <span style="font-size: 20px"><i class="fa fa-gear fa-spin fa-fw"></i><span style="font-size: medium; font-weight: bold; display: inline-block;">Loading...</span></span>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>

                                <Paddings PaddingLeft="10px"></Paddings>
                            </dx:ASPxFormLayout>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>

        <FooterStyle BackColor="#EEEEEE"></FooterStyle>

        <HeaderStyle Wrap="True" BackColor="#7986CD" Font-Names="Roboto Regular" ForeColor="White">
            <Paddings PaddingTop="5px" PaddingBottom="5px"></Paddings>
        </HeaderStyle>
        <FooterTemplate>
            <dx:ASPxFormLayout runat="server" ID="footerFormLayout" Width="100%" CssClass="clearPaddings">
                <Styles LayoutItem-CssClass="clearPaddings" LayoutGroup-CssClass="clearPaddings" />
                <Items>
                    <dx:LayoutGroup GroupBoxDecoration="None">
                        <Paddings Padding="0" />
                        <Items>
                            <dx:LayoutItem ShowCaption="False" Paddings-PaddingRight="8px">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="buttonsContainer">
                                            <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="txtDecline" CssClass="submitButton" runat="server" Text="UPDATE IMAGE" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                <ClientSideEvents Click="onImageUpdateSubmit" />

                                            </dx:ASPxButton>
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                </Items>
            </dx:ASPxFormLayout>
        </FooterTemplate>
    </dx:ASPxPopupControl>


    <%-- FILE POPUP --%>
    <%--    <dx:ASPxPopupControl runat="server" ID="DocumentPreview" ClientInstanceName="DocumentPreview" PopupHorizontalAlign="WindowCenter"
        PopupVerticalAlign="WindowCenter" ScrollBars="None" CloseAnimationType="Fade" Modal="true" AutoUpdatePosition="True"
        HeaderStyle-HorizontalAlign="Center" HeaderText="Document Preview" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#7986CD" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" FooterStyle-BackColor="#eeeeee" Height="750px" Width="800px">
    </dx:ASPxPopupControl>--%>


    <dx:ASPxPopupControl ID="DocumentPreview" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="true" ShowFooter="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="DocumentPreview"
        HeaderText="Document Information" HeaderStyle-HorizontalAlign="Center" HeaderStyle-Wrap="True" ScrollBars="None" HeaderStyle-BackColor="#7986CD" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BackColor="#eeeeee" Height="750px" Width="800px">
    </dx:ASPxPopupControl>






    <%--        <script type="text/javascript">
        //ESERVICES CALENDAR
        $('#calendar').fullCalendar({
            themeSystem: 'bootstrap4',
            header: {
                left: '',
                center: 'title',
                right: 'today prev,next'
            },
            aspectRatio: 2,
            selectable: true,
            editable: false,
            now: new Date(),
            eventSources: [
                {
                    events: function (start, end, timezone, callback) {
                        var events = [];
                        $.ajax({
                            type: "POST",
                            url: "application-appointment.aspx/GetAppointments",
                            async: true,
                            dataType: "json",
                            contentType: "application/json; charset=utf-8",
                            data: "{ ServiceID: '" + ServiceID + "'}",
                            success: function (response) {
                                $.each(JSON.parse(response.d),
                                    function (i, data) {
                                        if (data.SLOTS >= 1) {
                                            events.push({
                                                id: data.APPOINTMENT_ID,
                                                title: `${data.SLOTS} ${(data.SLOTS > 1) ? "Slots" : "Slot"}`,
                                                start: new Date(data.APPOINTMENT_DATE_STR),
                                                clickable: true
                                            });
                                        } else {
                                            events.push({
                                                id: data.APPOINTMENT_ID,
                                                title: "No slots available!",
                                                start: new Date(data.APPOINTMENT_DATE_STR),
                                                color: "red",
                                                clickable: false
                                            });
                                        }
                                    });
                                callback(events);
                            },
                            error: function (jqXHR, status, err) {
                                callback(events);
                            }
                        });
                    }
                }
            ],
            timeFormat: 'h(:mm) A',
            eventRender: function (eventObj, $el) {
                if (eventObj.url) {
                    $el.removeAttr('href');
                }
                $el.css('margin-top', '0.2em');
                $el.css('margin-bottom', '0.2em');
                $el.css('box-shadow', '3px 3px #636363');
                $el.css('text-align', 'center');
                $el.css('cursor', 'pointer');
                $el.css('height', '3em');
                $el.find('.fc-time').append('<br/>');
            },
            eventClick: function (calEvent, jsEvent, view) {
                if (!calEvent.clickable)
                    return;
                var appointmentDate = new Date(calEvent.start);
                var appointmentID = calEvent.id;
                $("#HAppointmentDate").val(moment(appointmentDate).format("DD/MM/YYYY hh:mm:ss A"));
                $("#AppointmentID").val(appointmentID);
                SchedOffice.SetText("Main Office");
                PreSchedDate.SetText(moment(appointmentDate).format("dddd, MMMM D YYYY"));
                SchedTime.SetText(moment(appointmentDate).format("h:mm A"));
                AppointmentSched = moment(appointmentDate).format("dddd, MMMM D YYYY hh:mm:ss A");
                var TravelDate = new Date(appointmentDate).toLocaleDateString();
            }
        })
    </script>--%>

    <script type="text/javascript">
        const MainOffice = '7a76b81f-973b-4066-8186-1c37c5c09e94';
        const IndividualAccountType = 'A4CF2D4D4AD948D6B6833CE7E1D9A0CC';
        $('#calendar').fullCalendar({
            themeSystem: 'bootstrap4',
            header: {
                left: '',
                center: 'title',
                right: 'today prev,next'
            },
            aspectRatio: 2,
            selectable: true,
            editable: false,
            now: new Date(),
            eventSources: [
                {
                    events: function (start, end, timezone, callback) {
                        var events = [];
                        $.ajax({
                            type: "GET",
                            url: '/api/appointment/GetAllAppointmentsByOfficeIdServiceIdAndAccountTypeId',
                            data: { officeId: MainOffice, serviceId: ServiceID, accountTypeId: IndividualAccountType },
                            dataType: "json",
                            contentType: "application/json",
                            success: function (response) {
                                $.each(response,
                                    function (i, data) {
                                        if (data.SLOTS >= 1) {
                                            events.push({
                                                id: data.APPOINTMENT_ID,
                                                title: `${data.SLOTS} ${(data.SLOTS > 1) ? "Slots" : "Slot"}`,
                                                start: new Date(data.APPOINTMENT_DATE_STR),
                                                clickable: true
                                            });
                                        } else {
                                            events.push({
                                                id: data.APPOINTMENT_ID,
                                                title: "No slots available!",
                                                start: new Date(data.APPOINTMENT_DATE_STR),
                                                color: "red",
                                                clickable: false
                                            });
                                        }
                                    });
                                callback(events);
                            },
                            error: function (jqXHR, status, err) {
                                callback(events);
                            }
                        });
                    }
                }
            ],
            timeFormat: 'h(:mm) A',
            eventRender: function (eventObj, $el) {
                if (eventObj.url) {
                    $el.removeAttr('href');
                }
                $el.css('margin-top', '0.2em');
                $el.css('margin-bottom', '0.2em');
                $el.css('box-shadow', '3px 3px #636363');
                $el.css('text-align', 'center');
                $el.css('cursor', 'pointer');
                $el.css('height', '3em');
                $el.find('.fc-time').append('<br/>');
            },
            eventClick: function (calEvent, jsEvent, view) {
                if (!calEvent.clickable)
                    return;
                var appointmentDate = new Date(calEvent.start);
                var appointmentID = calEvent.id;
                $("#HAppointmentDate").val(moment(appointmentDate).format("DD/MM/YYYY hh:mm:ss A"));
                $("#AppointmentID").val(appointmentID);
                SchedOffice.SetText("Main Office");
                PreSchedDate.SetText(moment(appointmentDate).format("dddd, MMMM D YYYY"));
                SchedTime.SetText(moment(appointmentDate).format("h:mm A"));
                AppointmentSched = moment(appointmentDate).format("dddd, MMMM D YYYY hh:mm:ss A");
                var TravelDate = new Date(appointmentDate).toLocaleDateString();
            }
        })
    </script>

    <script type="text/javascript">
        //LOCAL CALENDAR
        $('#releasingCalendar').fullCalendar({
            themeSystem: 'bootstrap4',
            header: {
                left: '',
                center: 'title',
                right: 'today prev,next'
            },
            aspectRatio: 2,
            selectable: true,
            editable: false,
            now: new Date(),
            eventSources: [
                {
                    events: function (start, end, timezone, callback) {
                        var events = [];
                        $.ajax({
                            type: "POST",
                            url: url,
                            async: true,
                            dataType: "json",
                            contentType: "application/json; charset=utf-8",
                            success: function (response) {
                                $.each(JSON.parse(response.d),
                                    function (i, data) {
                                        if (data.SLOTS >= 1) {
                                            events.push({
                                                id: data.ID,
                                                title: `${data.SLOTS} ${(data.SLOTS > 1) ? "Slots" : "Slot"}`,
                                                start: new Date(data.APPOINTMENT_DATE_STR),
                                                clickable: true
                                            });
                                        } else {
                                            events.push({
                                                id: data.ID,
                                                title: "No slots available!",
                                                start: new Date(data.APPOINTMENT_DATE_STR),
                                                color: "red",
                                                clickable: false
                                            });
                                        }
                                    });
                                callback(events);
                            },
                            error: function (jqXHR, status, err) {
                                callback(events);
                            }
                        });
                    }
                }
            ],
            timeFormat: 'h(:mm) A',
            eventRender: function (eventObj, $el) {
                if (eventObj.url) {
                    $el.removeAttr('href');
                }
                $el.css('margin-top', '0.2em');
                $el.css('margin-bottom', '0.2em');
                $el.css('box-shadow', '3px 3px #636363');
                $el.css('text-align', 'center');
                $el.css('cursor', 'pointer');
                $el.css('height', '3em');
                $el.find('.fc-time').append('<br/>');
            },
            eventClick: function (calEvent, jsEvent, view) {
                if (!calEvent.clickable)
                    return;
                var appointmentDate = new Date(calEvent.start);
                var appointmentID = calEvent.id;
                $("#releasingID").val(appointmentID);
                releasingOffice.SetText("Main Office");
                releasingPreSched.SetText(moment(appointmentDate).format("dddd, MMMM D YYYY"));
                releasingTime.SetText(moment(appointmentDate).format("h:mm A"));
                AppointmentSched = moment(appointmentDate).format("dddd, MMMM D YYYY hh:mm:ss A");
                var TravelDate = new Date(appointmentDate).toLocaleDateString();
            }
        })
    </script>

    <script type="text/javascript">
        //VIEW CALENDAR
        $('#ViewCalendar').fullCalendar({
            themeSystem: 'bootstrap4',
            header: {
                left: '',
                center: 'title',
                right: 'today prev,next'
            },
            aspectRatio: 2,
            selectable: true,
            editable: false,
            now: new Date(),
            eventSources: [
                {
                    events: function (start, end, timezone, callback) {
                        var events = [];
                        $.ajax({
                            type: "POST",
                            url: url,
                            async: true,
                            dataType: "json",
                            contentType: "application/json; charset=utf-8",
                            success: function (response) {
                                $.each(JSON.parse(response.d),
                                    function (i, data) {
                                        if (data.SLOTS >= 1) {
                                            events.push({
                                                id: data.ID,
                                                title: `${data.SLOTS} ${(data.SLOTS > 1) ? "Slots" : "Slot"}`,
                                                start: new Date(data.APPOINTMENT_DATE_STR),
                                                clickable: true
                                            });
                                        } else {
                                            events.push({
                                                id: data.ID,
                                                title: "No slots available!",
                                                start: new Date(data.APPOINTMENT_DATE_STR),
                                                color: "red",
                                                clickable: false
                                            });
                                        }
                                    });
                                callback(events);
                            },
                            error: function (jqXHR, status, err) {
                                callback(events);
                            }
                        });
                    }
                }
            ],
            timeFormat: 'h(:mm) A',
            eventRender: function (eventObj, $el) {
                if (eventObj.url) {
                    $el.removeAttr('href');
                }
                $el.css('margin-top', '0.2em');
                $el.css('margin-bottom', '0.2em');
                $el.css('box-shadow', '3px 3px #636363');
                $el.css('text-align', 'center');
                $el.css('cursor', 'pointer');
                $el.css('height', '3em');
                $el.find('.fc-time').append('<br/>');
            },
            eventClick: function (calEvent, jsEvent, view) {
                if (!calEvent.clickable)
                    return;
            }
        })
    </script>
    <dx:ASPxLoadingPanel ID="ElementLoadingPanel" runat="server" ClientInstanceName="ElementLoadingPanel" Modal="true" Width="80px" Height="25px">
    </dx:ASPxLoadingPanel>


</asp:Content>
