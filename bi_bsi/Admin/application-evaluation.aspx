<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="application-evaluation.aspx.cs" Inherits="BIIS_PORTAL.bi_bsi.Admin.profile_evaluation" Async="true" %>

<%@ Register Assembly="DevExpress.Web.ASPxScheduler.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.ASPxScheduler" TagPrefix="dxwschs" %>
<%@ Register TagPrefix="uc" TagName="PdfViewer" Src="~/bi_bsi/IHandler/PdfViewer.ascx" %>


<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link rel="stylesheet" href="<%= ResolveUrl("~/assets/fullcalendar/fullcalendar.min.css") %>" />
    <script type="text/javascript" src="<%= ResolveUrl("~/assets/fullcalendar/lib/moment.min.js") %>"></script>
    <script type="text/javascript" src="<%= ResolveUrl("~/assets/fullcalendar/fullcalendar.min.js") %>"></script>
    <script type="text/javascript" src="<%= ResolveUrl("~/assets/fullcalendar/gcal.min.js") %>"></script>

    <!--Import Google Icon Font-->
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet" />
    <!--Let browser know website is optimized for mobile-->
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons" />
    <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Roboto|Varela+Round" />
    <link rel="stylesheet" href="../Content/Css/application-evaluation.css" />
    <script type="text/javascript" src="../Content/Javascript/application-evaluation.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <iframe id="FrameToPrint" name="PrintingFrame" style="position: absolute; display: none"></iframe>
    <dx:ASPxPageControl ID="ApprovalPageControl" ClientInstanceName="ApprovalPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true" Paddings-Padding="0">
        <TabPages>
            <dx:TabPage Text="Main">
                <ContentCollection>
                    <dx:ContentControl>
                        <dx:ASPxPageControl ID="ApprovalGridPage" ClientInstanceName="ApprovalGridPage" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true" Paddings-Padding="0">
                            <TabPages>
                                <dx:TabPage Text="Main">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <div class="1">
                                                <div class="row">
                                                    <div class="col xl11 offset-xl1 s12 m12">
                                                        <div class="col s12 m12 xl11">
                                                            <h3 style="color: black; text-align: center; font-size: 36px">RA 9225 APPLICATION</h3>
                                                            <h5 style="color: black; text-align: center; color: #194569">EVALUATION SYSTEM</h5>
                                                            <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnDataBinding="MainGrid_DataBinding" Font-Names="Varela Round!important">
                                                                <ClientSideEvents CustomButtonClick="onDetailsClick" ToolbarItemClick="onComplianceClick" />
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

                                                                <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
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
                                                                    <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" Caption="APPLICATION TYPE" VisibleIndex="2">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="APPLICATION FILED" VisibleIndex="3">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                        <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy"></PropertiesDateEdit>
                                                                    </dx:GridViewDataDateColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="STATUS_DESC" Caption="APPLICATION STATUS" VisibleIndex="4">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="SERVICE_ID" Caption="SERVICE ID" VisibleIndex="4" Visible="false">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="SIG_ACTION" Visible="false">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                                                                        <HeaderStyle HorizontalAlign="Center" />
                                                                        <CustomButtons>
                                                                            <dx:GridViewCommandColumnCustomButton ID="DETAILS" Text="DETAILS" Visibility="AllDataRows">
                                                                                <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true"></Styles>
                                                                            </dx:GridViewCommandColumnCustomButton>
                                                                        </CustomButtons>
                                                                    </dx:GridViewCommandColumn>
                                                                </Columns>
                                                                <Styles>
                                                                    <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" Border-BorderColor="#7986CD" Border-BorderWidth="0" BackColor="#7986CD" ForeColor="White"></Header>
                                                                    <Cell Border-BorderStyle="Solid" BorderBottom-BorderStyle="Solid"></Cell>
                                                                    <FocusedRow BackColor="#fafbfc" ForeColor="Black"></FocusedRow>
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
                                                                            <dx:GridViewToolbarItem BeginGroup="true" Name="COMPLIANCE" Text="FOR COMPLIANCE" DisplayMode="ImageWithText">
                                                                                <Image IconID="richedit_documentproperties_svg_16x16"></Image>
                                                                            </dx:GridViewToolbarItem>
                                                                            <dx:GridViewToolbarItem BeginGroup="true" Name="CANCELATION" Text="FOR CANCELLATION" DisplayMode="ImageWithText">
                                                                                <Image IconID="richedit_documentproperties_svg_16x16"></Image>
                                                                            </dx:GridViewToolbarItem>
                                                                        </Items>
                                                                    </dx:GridViewToolbar>
                                                                </Toolbars>
                                                            </dx:ASPxGridView>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </dx:ContentControl>
                                    </ContentCollection>
                                </dx:TabPage>
                                <dx:TabPage Text="Sub">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <div class="1">
                                                <div class="row">
                                                    <div class="col xl11 offset-xl1 s12 m12">
                                                        <div class="col s12 m12 xl11">
                                                            <h4 style="color: black; text-align: center">RA 9225 APPLICATION</h4>
                                                            <h5 style="color: black; text-align: center">COMPLIANCE SYSTEM</h5>
                                                            <div class="pull-right" style="padding-right: 0px; padding-top: 0px;">
                                                                <div class="col">
                                                                    <dx:ASPxLabel runat="server" Text="&#xf0c8;" ForeColor="#00a700"></dx:ASPxLabel>
                                                                    <dx:ASPxLabel runat="server" Text="-Updated Application"></dx:ASPxLabel>
                                                                </div>
                                                                <div class="col">
                                                                    <dx:ASPxLabel runat="server" Text="&#xf0c8;" ForeColor="#c1c1c1"></dx:ASPxLabel>
                                                                    <dx:ASPxLabel runat="server" Text="-Unqualified Application"></dx:ASPxLabel>
                                                                </div>
                                                            </div>
                                                            <dx:ASPxGridView ID="ComplianceGrid" ClientInstanceName="ComplianceGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnHtmlRowPrepared="ComplianceGrid_HtmlRowPrepared" OnDataBinding="ComplianceGrid_DataBinding">
                                                                <ClientSideEvents CustomButtonClick="onDetailsClick" ToolbarItemClick="onComplianceClick" />
                                                                <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />
                                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="false" />
                                                                <Settings ColumnMinWidth="90" ShowHeaderFilterButton="true" />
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
                                                                    <HeaderFilter Height="200">
                                                                        <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchAtWindowInnerWidth="768" MinHeight="300" />
                                                                    </HeaderFilter>
                                                                </SettingsPopup>

                                                                <SettingsSearchPanel CustomEditorID="txtSearch1" Delay="1000" />
                                                                <Columns>
                                                                    <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="REFERENCE ID" VisibleIndex="0">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="1">
                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" Caption="APPLICATION TYPE" VisibleIndex="1" Settings-AllowEllipsisInText="False">
                                                                        <SettingsHeaderFilter Mode="CheckedList" />
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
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
                                                                            <dx:GridViewCommandColumnCustomButton ID="COMDETAILS" Text="DETAILS" Visibility="AllDataRows">
                                                                            </dx:GridViewCommandColumnCustomButton>
                                                                        </CustomButtons>
                                                                    </dx:GridViewCommandColumn>
                                                                </Columns>
                                                                <Styles>
                                                                    <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" Border-BorderColor="#7986CD" Border-BorderWidth="0" BackColor="#7986CD" ForeColor="White"></Header>
                                                                    <Cell Border-BorderStyle="Solid" BorderBottom-BorderStyle="Solid"></Cell>
                                                                </Styles>
                                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                </SettingsPager>
                                                                <Toolbars>
                                                                    <dx:GridViewToolbar Visible="true">
                                                                        <Items>
                                                                            <dx:GridViewToolbarItem>
                                                                                <Template>
                                                                                    <dx:ASPxButtonEdit ID="txtSearch1" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                    </dx:ASPxButtonEdit>
                                                                                </Template>
                                                                            </dx:GridViewToolbarItem>
                                                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                            <dx:GridViewToolbarItem BeginGroup="true" Name="EVALUATION" Text="FOR EVALUATION" DisplayMode="ImageWithText">
                                                                                <Image IconID="richedit_documentproperties_svg_16x16"></Image>
                                                                            </dx:GridViewToolbarItem>
                                                                            <dx:GridViewToolbarItem BeginGroup="true" Name="CANCEL" Text="FOR CANCELLATION" DisplayMode="ImageWithText">
                                                                                <Image IconID="richedit_documentproperties_svg_16x16"></Image>
                                                                            </dx:GridViewToolbarItem>
                                                                        </Items>
                                                                    </dx:GridViewToolbar>
                                                                </Toolbars>
                                                            </dx:ASPxGridView>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </dx:ContentControl>
                                    </ContentCollection>
                                </dx:TabPage>
                                <dx:TabPage Text="Cancelation">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <div class="1">
                                                <div class="row">
                                                    <div class="col xl11 offset-xl1 s12 m12">
                                                        <div class="col s12 m12 xl11">
                                                            <h4 style="color: black; text-align: center">RA 9225 APPLICATION</h4>
                                                            <h5 style="color: black; text-align: center">CANCELLATION SYSTEM</h5>
                                                            <dx:ASPxGridView ID="CancelationGrid" ClientInstanceName="CancelationGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnDataBinding="CancelationGrid_DataBinding">
                                                                <ClientSideEvents CustomButtonClick="onDetailsClick" ToolbarItemClick="onComplianceClick" />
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
                                                                <SettingsSearchPanel CustomEditorID="txtSearch2" Delay="1000" />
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
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="APPLICATION FILED" VisibleIndex="2">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                        <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy"></PropertiesDateEdit>
                                                                    </dx:GridViewDataDateColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="STATUS_DESC" Caption="APPLICATION STATUS" VisibleIndex="3">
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
                                                                            <dx:GridViewCommandColumnCustomButton ID="CANDETAILS" Text="DETAILS" Visibility="AllDataRows">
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
                                                                                    <dx:ASPxButtonEdit ID="txtSearch2" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                    </dx:ASPxButtonEdit>
                                                                                </Template>
                                                                            </dx:GridViewToolbarItem>
                                                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                            <dx:GridViewToolbarItem BeginGroup="true" Name="EVAL" Text="FOR EVALUATION" DisplayMode="ImageWithText">
                                                                                <Image IconID="richedit_documentproperties_svg_16x16"></Image>
                                                                            </dx:GridViewToolbarItem>
                                                                            <dx:GridViewToolbarItem BeginGroup="true" Name="COMP" Text="FOR COMPLIANCE" DisplayMode="ImageWithText">
                                                                                <Image IconID="richedit_documentproperties_svg_16x16"></Image>
                                                                            </dx:GridViewToolbarItem>
                                                                        </Items>
                                                                    </dx:GridViewToolbar>
                                                                </Toolbars>
                                                            </dx:ASPxGridView>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </dx:ContentControl>
                                    </ContentCollection>
                                </dx:TabPage>
                            </TabPages>
                        </dx:ASPxPageControl>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Text="Sub">
                <ContentCollection>
                    <dx:ContentControl>
                        <div class="1">
                            <div class="row">
                                <div class="col xl10 offset-xl1 m10 offset-m1 s11 offset-s1">
                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout25" ClientInstanceName="PersonalLayout" Paddings-Padding="0px">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                        <Items>
                                            <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="false">
                                                <GroupBoxStyle>
                                                    <Caption Font-Bold="true" Font-Size="16" />
                                                </GroupBoxStyle>
                                                <Items>
                                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Left" Width="50%" VerticalAlign="Bottom">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxButton ID="ASPxButton23" runat="server" Text="&#xf0a8; Back" Font-Bold="true" Font-Size="Larger" CssClass="topButton-left" AutoPostBack="false" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Left" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="White" HoverStyle-BackColor="#858a93">
                                                                    <ClientSideEvents Click="onBackClick" />
                                                                </dx:ASPxButton>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="50%" VerticalAlign="Bottom">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <table>
                                                                    <tr>
                                                                        <td style="padding-right: 8px;">
                                                                            <dx:ASPxButton ID="ASPxButton24" runat="server" ClientInstanceName="PriorityButton" Text="&#xf006;" ToolTip="Priority" Font-Bold="true" AutoPostBack="false" CssClass="topButton-right" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                                <ClientSideEvents Click="PriorityChange" />
                                                                            </dx:ASPxButton>
                                                                        </td>
                                                                        <td style="padding-right: 8px;">
                                                                            <dx:ASPxButton ID="ASPxButton2" runat="server" Text="&#xf002;" ToolTip="Details" Font-Bold="true" AutoPostBack="false" CssClass="topButton-right" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                                <ClientSideEvents Click="function () { ppcdrvss.Show(); }" />
                                                                            </dx:ASPxButton>
                                                                        </td>
                                                                        <td style="padding-right: 8px;">
                                                                            <dx:ASPxButton ID="ASPxButton26" runat="server" Text="&#xf0c9;" ToolTip="Details" Font-Bold="true" AutoPostBack="false" CssClass="topButton-right" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                                <ClientSideEvents Click="ApplicationDetailsClick" />
                                                                            </dx:ASPxButton>
                                                                        </td>
                                                                        <td>
                                                                            <dx:ASPxButton ID="ASPxButton25" runat="server" Text="Logs &#xf097;" Font-Bold="true" ToolTip="Logs" AutoPostBack="false" CssClass="topButton-right" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                                <ClientSideEvents Click="onRecentView" />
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
                                </div>

                                <div class="col xl11 offset-xl1 m11 offset-m1 s12">
                                    <dx:ASPxCallbackPanel ID="ApplicationInformationCallback" ClientInstanceName="ApplicationInformationCallback" runat="server" OnCallback="ApplicationInformationCallback_Callback">
                                        <SettingsLoadingPanel Enabled="false" />
                                        <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.Show();}" EndCallback="ApplicationInformationEndCallback" />
                                        <PanelCollection>
                                            <dx:PanelContent>
                                                <asp:HiddenField ID="successcallback" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="dependentCallback" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="HAppointmentDate" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="AppointmentID" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="PreferedDate" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="timeOurCallback" ClientIDMode="Static" runat="server" />

                                                <asp:HiddenField ID="Evalhidden" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="Revhidden" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="Rechidden" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="Apphidden" ClientIDMode="Static" runat="server" />
                                                <dx:ASPxCallback ID="ApproveApplicationCallback" ClientInstanceName="ApproveApplicationCallback" runat="server" OnCallback="ApproveApplicationCallback_Callback">
                                                    <ClientSideEvents CallbackComplete="onCallbackComplete" BeginCallback="onCallbackBegin" />
                                                </dx:ASPxCallback>
                                                <%-- TOP --%>
                                                <div class="col s11 m11 xl11">
                                                    <dx:ASPxRoundPanel ID="TopLayout" ClientInstanceName="TopLayout" runat="server" Width="100%" Height="50px" AllowCollapsingByHeaderClick="true" Font-Size="13" Font-Bold="true" ShowCollapseButton="true" ShowHeader="false" BackColor="#eff2f7" Border-BorderColor="Transparent" Border-BorderWidth="0px" ClientVisible="false">
                                                        <PanelCollection>
                                                            <dx:PanelContent>
                                                                <dx:ASPxFormLayout runat="server" ID="ApplicationTopDetails" ClientInstanceName="ApplicationTopDetails" CssClass="formLayout" ClientVisible="true" Height="50%">
                                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="650" />
                                                                    <Items>
                                                                        <dx:LayoutGroup ShowCaption="False" ColCount="3" GroupBoxDecoration="None" UseDefaultPaddings="false">
                                                                            <SettingsItemCaptions Location="Bottom" HorizontalAlign="Center" />
                                                                            <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                                                <Breakpoints>
                                                                                    <dx:LayoutBreakpoint MaxWidth="300" ColumnCount="1" Name="S" />
                                                                                    <dx:LayoutBreakpoint MaxWidth="800" ColumnCount="2" Name="M" />
                                                                                    <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="3" Name="L" />
                                                                                </Breakpoints>
                                                                            </GridSettings>
                                                                            <GroupBoxStyle>
                                                                                <Caption Font-Bold="true" Font-Size="13" />
                                                                            </GroupBoxStyle>
                                                                            <Items>
                                                                                <dx:LayoutItem FieldName="TRANSACTION_CODE" Caption="APPLICATION ID" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Center" Height="50%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxLabel ID="ASPxLabel5" ClientInstanceName="tbApplicationID" runat="server" Font-Size="Large" Font-Bold="true">
                                                                                            </dx:ASPxLabel>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>
                                                                                <dx:LayoutItem FieldName="REFERENCE_NO" Caption="REFERENCE ID" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Center" Height="50%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxLabel ID="ASPxLabel6" ClientInstanceName="tbRefNo" runat="server" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>
                                                                                <dx:LayoutItem FieldName="EVALUATED_BY" Caption="EVALUATED BY:" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Center" Height="50%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxLabel ID="ASPxLabel8" ClientInstanceName="tbApprove" runat="server" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>
                                                                            </Items>
                                                                        </dx:LayoutGroup>
                                                                    </Items>
                                                                </dx:ASPxFormLayout>
                                                            </dx:PanelContent>
                                                        </PanelCollection>
                                                    </dx:ASPxRoundPanel>
                                                </div>

                                                <%-- RIGHT --%>

                                                <div class="col s12 m11 l3 xl3">
                                                    <div class="card lighten-5 z-depth-1" style="border-radius: 5px">
                                                        <div class="card-header">
                                                            <span class="card-title"></span>
                                                        </div>

                                                        <div class="card-content">
                                                            <dx:ASPxFormLayout runat="server" ID="PersonalLayout" ClientInstanceName="PersonalLayout">
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="590" />
                                                                <Items>
                                                                    <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                                                                        <GroupBoxStyle>
                                                                            <Caption Font-Bold="true" Font-Size="16" />
                                                                        </GroupBoxStyle>
                                                                        <Items>
                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="left" VerticalAlign="Middle" BorderBottom-BorderWidth="1" BorderBottom-BorderStyle="Solid" BorderBottom-BorderColor="#dfdfdf">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel2" Wrap="true" runat="server" Text="Application Information" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                                                                        <dx:ASPxLabel ID="ASPxLabel57" Wrap="True" runat="server" Text="Details for the initial application." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                        </Items>
                                                                    </dx:LayoutGroup>
                                                                    <dx:LayoutGroup ShowCaption="False" ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="true">
                                                                        <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                                            <Breakpoints>
                                                                                <dx:LayoutBreakpoint MaxWidth="300" ColumnCount="1" Name="S" />
                                                                                <dx:LayoutBreakpoint MaxWidth="590" ColumnCount="1" Name="M" />
                                                                            </Breakpoints>
                                                                        </GridSettings>
                                                                        <SettingsItemCaptions Location="Top" />
                                                                        <GroupBoxStyle>
                                                                            <Caption Font-Bold="true" Font-Size="16" />
                                                                        </GroupBoxStyle>
                                                                        <Items>
                                                                            <dx:LayoutItem FieldName="ID" Caption="ID" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" ClientVisible="false">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox1" ClientInstanceName="printpalTxt" Text="" NullText="LastName" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                        </dx:ASPxTextBox>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem Caption="Last Updated" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel15" ClientInstanceName="lbllastUpdated" runat="server" Text="-----" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="SERVICE_NAME" Caption="Application Type" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="lblLastName" runat="server" Font-Size="Medium" Font-Bold="false" CssClass="flow-text truncate" Wrap="True"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="REMARKS" Caption="Remarks" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel3" runat="server" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="DOCKET_NO" Caption="File Docket Number" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel11" runat="server" Text="-----" Font-Size="Medium" Font-Bold="false"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="APPOINTMENT_DATE" Caption="Appointment Date" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel24" ClientInstanceName="lblAppointmentFormat" runat="server" Text="-----" Font-Size="Medium" Font-Bold="false"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="STATUS_DESC" Caption="Status" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel4" ClientInstanceName="txtStatus" runat="server" Font-Size="Medium" Font-Bold="true" ForeColor="Red"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                        </Items>
                                                                    </dx:LayoutGroup>
                                                                </Items>
                                                            </dx:ASPxFormLayout>
                                                            <div class="card-content" id="reminder1" style="padding: 0px,0px,0px,0px; display: none;">
                                                                <p class="activator btn" style="cursor: pointer; display: inline-block; background-color: #eeeeee; font-size: 13px">Reminder <span style="color: red">&#xf0f3;</span></p>
                                                            </div>
                                                        </div>

                                                        <div class="card-reveal grey lighten-5 z-depth-1">
                                                            <span class="card-title grey-text text-darken-4" id="reminder" style="padding: 0px,0px,0px,0px; display: none; font-size: 1.2em">Application Reminder<i class="material-icons right">&#xf00d;</i></span>
                                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout8">
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="590" />
                                                                <Items>
                                                                    <dx:LayoutGroup ShowCaption="False" ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="true">
                                                                        <SettingsItemCaptions Location="Top" />
                                                                        <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                                            <Breakpoints>
                                                                                <dx:LayoutBreakpoint MaxWidth="300" ColumnCount="1" Name="S" />
                                                                                <dx:LayoutBreakpoint MaxWidth="590" ColumnCount="1" Name="M" />
                                                                            </Breakpoints>
                                                                        </GridSettings>
                                                                        <Items>
                                                                            <dx:LayoutItem FieldName="APP_NOTE" ShowCaption="False" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Left">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel1" runat="server" Font-Size="Medium" Font-Bold="false" Font-Names="Roboto !important"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                        </Items>
                                                                    </dx:LayoutGroup>
                                                                </Items>
                                                            </dx:ASPxFormLayout>
                                                        </div>
                                                    </div>
                                                </div>







                                                <div class="col s12 m11 l8 xl8">
                                                    <dx:ASPxCallback ID="saveInformationCallback" ClientInstanceName="saveInformationCallback" runat="server" OnCallback="saveInformationCallback_Callback">
                                                    </dx:ASPxCallback>
                                                    <div class="card" style="border-radius: 5px">
                                                        <div class="card-header">
                                                            <span class="card-title"></span>
                                                        </div>
                                                        <div class="card-content">
                                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout19" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                                <Items>
                                                                    <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10" ColumnSpan="1">
                                                                        <GroupBoxStyle>
                                                                            <Caption Font-Bold="true" Font-Size="16" />
                                                                        </GroupBoxStyle>
                                                                        <Items>
                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Left" Width="7%" VerticalAlign="Middle">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <img src="../../assets/images/Jira.png" width="40" height="40" />
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Left" Width="93%" Paddings-PaddingRight="120px" VerticalAlign="Middle">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel40" Wrap="true" runat="server" Text="Principal Information" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>


                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Left" Paddings-PaddingRight="30px" ColumnSpan="1">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel35" Wrap="True" runat="server" Text="The details shown are the informations encoded by the Principal/Dependent in the Online System" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                        <dx:ASPxLabel ID="ASPxLabel36" Wrap="True" runat="server" Text="You can customize the details in the Administration section." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                        </Items>
                                                                    </dx:LayoutGroup>
                                                                </Items>
                                                            </dx:ASPxFormLayout>
                                                            <dx:ASPxPageControl ID="ASPxPageControl2" ClientInstanceName="PersonalInformationPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-Border-BorderStyle="Solid" ActiveTabStyle-BackColor="White" ActiveTabStyle-Border-BorderColor="White" ActiveTabStyle-BorderBottom-BorderColor="#7986CD" TabStyle-HoverStyle-BackColor="#f8f9fa" ActiveTabStyle-Border-BorderWidth="2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true" EnableTabScrolling="true">
                                                                <TabPages>
                                                                    <dx:TabPage Text="Personal Information" Name="PInformation" TabStyle-Paddings-PaddingLeft="10px">
                                                                        <ContentCollection>
                                                                            <dx:ContentControl>
                                                                                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout23" CssClass="formLayout" Width="100%" Height="100%">
                                                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                                                    <Items>
                                                                                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10" ColumnCount="2">
                                                                                            <GroupBoxStyle>
                                                                                                <Caption Font-Bold="true" Font-Size="16" />
                                                                                            </GroupBoxStyle>
                                                                                            <Items>
                                                                                                <dx:LayoutItem ShowCaption="False" Width="50%" VerticalAlign="Middle" HorizontalAlign="Left" Paddings-PaddingLeft="19px">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxLabel ID="ASPxLabel37" Wrap="True" runat="server" Text="&#xf1e9; You can only customize the details encoded by the Client." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="50%">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <div class="buttonsContainer">
                                                                                                                <table class="responsive-table">
                                                                                                                    <tr>
                                                                                                                        <td style="padding-right: 8px;">
                                                                                                                            <dx:ASPxButton ID="ASPxButton13" runat="server" Text="Refresh &#xf021;" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                                                                            </dx:ASPxButton>
                                                                                                                        </td>
                                                                                                                        <td style="padding-right: 8px;">
                                                                                                                            <dx:ASPxButton ID="ASPxButton19" ClientInstanceName="PrincipalEditButton" runat="server" Text="Edit &#xf040;" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                                                                                <ClientSideEvents Click="PrincipalEditInformation" />
                                                                                                                            </dx:ASPxButton>
                                                                                                                        </td>
                                                                                                                        <td style="padding-right: 10px;">
                                                                                                                            <dx:ASPxButton ID="ASPxButton20" ClientInstanceName="Principalnextinformation" runat="server" Text="Next &#xf0a9;" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                                                                                <ClientSideEvents Click="onNextInformationClick" />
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
                                                                                                    <dx:ASPxFormLayout runat="server" ID="PersonalInformationGrid">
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
                                                                                                                    <dx:LayoutItem FieldName="LAST_NAME" Caption="Last name" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="txtlastname" ClientInstanceName="txtlastname" Text="" NullText="LastName" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem FieldName="FIRST_NAME" Caption="First name" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="txtfirstname" ClientInstanceName="txtfirstname" Text="" NullText="Firstname" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem FieldName="MIDDLE_NAME" Caption="Middle name" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="txtmiddlename" ClientInstanceName="txtmiddlename" Text="" NullText="Middlename" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem Caption="Alias" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxButtonEdit runat="server" ID="txtSearchBox" ClientInstanceName="txtSearchBox" NullTextDisplayMode="UnfocusedAndFocused" NullText="Click to show Alias" NullTextStyle-Font-Italic="true" Width="100%" AutoPostBack="false" ClientReadOnly="true">
                                                                                                                                    <Buttons>
                                                                                                                                        <dx:EditButton Text="&#xf044; CLICK ME" />
                                                                                                                                    </Buttons>
                                                                                                                                    <ClientSideEvents ButtonClick="function(s, e) { Search(); }" />
                                                                                                                                    <ClientSideEvents KeyPress="function(s,e){ if (event.keyCode === 13) { Search(); } }" />
                                                                                                                                </dx:ASPxButtonEdit>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem FieldName="DOB" Caption="Birth date" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxDateEdit ID="txtbirthdate" ClientInstanceName="txtbirthdate" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="BirthDate" NullTextStyle-Font-Italic="true" ClientEnabled="false" DisabledStyle-ForeColor="Black">
                                                                                                                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                                    <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                                                </dx:ASPxDateEdit>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem FieldName="GENDER" Caption="Sex" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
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
                                                                                                                    <dx:LayoutItem FieldName="EMAIL_ADDRESS" Caption="Email" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="txtemail" Text="" ClientInstanceName="txtEmail" NullText="Email" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem FieldName="MOBILE_NO" Caption="Mobile number" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="txtmobile" Text="" ClientInstanceName="txtmobile" NullText="Mobile Number" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem FieldName="ADDRESS" Caption="Address" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="txtaddress" ClientInstanceName="txtaddress" Text="" NullText="Address" NullTextStyle-Font-Italic="true" ClientReadOnly="true" Font-Names="Varela Round">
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
                                                                                                    <dx:ASPxFormLayout runat="server" ID="PersonalInformationGridshit">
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
                                                                                                                    <dx:LayoutItem FieldName="BIRTH_PLACE" Caption="Birth place" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="txtBirthplace" ClientInstanceName="txtBirthplace" Text="" NullText="Birth Place" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem FieldName="FATHER_NAME" Caption="Father`s name" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="txtFathersName" ClientInstanceName="txtFathersName" Text="" NullText="Father's Name" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem FieldName="MOTHER_NAME" Caption="Mother`s name" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="txtMothersName" ClientInstanceName="txtMothersName" Text="" NullText="Mother's Name" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem FieldName="PASSPORT_NO" Caption="Passport number" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="txtPassportNo" ClientInstanceName="txtPassportNo" Text="" NullText="Passport Number" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem FieldName="PASSPORT_ISSUANCE_DATE" Caption="Issuance date" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxDateEdit ID="txtIssunceDate" ClientInstanceName="txtIssunceDate" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="Issuance Date" NullTextStyle-Font-Italic="true" DisabledStyle-ForeColor="Black" ClientEnabled="false">
                                                                                                                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                                    <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                                                </dx:ASPxDateEdit>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem FieldName="COUNTRY_NAME" Caption="Issuance place" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxComboBox runat="server" ID="ASPxComboBox1" ClientInstanceName="ASPxComboBox1" Width="100%" DataSourceID="countrySQL" ValueField="COUNTRY_ID" ValueType="System.String" TextField="COUNTRY_NAME" EnableCallbackMode="true" AllowMouseWheel="false" NullText="Issuance Place" NullTextStyle-Font-Italic="true" DisabledStyle-ForeColor="Black" ClientEnabled="false">
                                                                                                                                    <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                                                                                </dx:ASPxComboBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem FieldName="DOCKET_NO" Caption="Petition number" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="txtPetitionNo" ClientInstanceName="txtPetitionNo" Text="" NullText="Petition Number" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem FieldName="CRR_NO" Caption="Crr number" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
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
                                                                    <dx:TabPage Text="Document Information" Name="PDInformation" TabStyle-Paddings-PaddingLeft="10px">
                                                                        <ContentCollection>
                                                                            <dx:ContentControl>
                                                                                <%-- GRID --%>
                                                                                <dx:ASPxCallback ID="xmlConvertCallback" ClientInstanceName="xmlConvertCallback" runat="server" OnCallback="xmlConvertCallback_Callback">
                                                                                </dx:ASPxCallback>
                                                                                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout24" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
                                                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                                                    <Items>
                                                                                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10" ColumnCount="2">
                                                                                            <GroupBoxStyle>
                                                                                                <Caption Font-Bold="true" Font-Size="16" />
                                                                                            </GroupBoxStyle>
                                                                                            <Items>
                                                                                                <dx:LayoutItem ShowCaption="False" Width="50%" VerticalAlign="Middle" HorizontalAlign="Left">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxLabel ID="ASPxLabel38" Wrap="True" runat="server" Text="&#xf1e9; You can only customize the image used for the IPCR." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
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
                                                                                                                            <dx:ASPxButton ID="ASPxButton21" runat="server" Text="Refresh &#xf021;" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                                                                            </dx:ASPxButton>
                                                                                                                        </td>
                                                                                                                        <td style="padding-right: 10px;">
                                                                                                                            <dx:ASPxButton ID="ASPxButton22" runat="server" Text="Edit &#xf040;" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                                                                                <ClientSideEvents Click="onOverridePicture" />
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

                                                                                <dx:ASPxPageControl ID="PrincipalPageControl" ClientInstanceName="PrincipalPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-Border-BorderStyle="Solid" ActiveTabStyle-BackColor="White" ActiveTabStyle-Border-BorderColor="White" ActiveTabStyle-BorderBottom-BorderColor="#7986CD" TabStyle-HoverStyle-BackColor="#f8f9fa" ActiveTabStyle-Border-BorderWidth="2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true" EnableTabScrolling="true">
                                                                                    <TabPages>
                                                                                        <dx:TabPage Text="I-Card Profile" Name="IcardDocument" TabStyle-Paddings-PaddingLeft="10px">
                                                                                            <ContentCollection>
                                                                                                <dx:ContentControl>
                                                                                                    <dx:ASPxGridView ID="iCardInformation" ClientInstanceName="iCardInformation" runat="server" AutoGenerateColumns="False" Width="100%" OnDataBinding="iCardInformation_DataBinding">
                                                                                                        <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                                                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                                        <Settings ColumnMinWidth="90" />
                                                                                                        <SettingsPopup>
                                                                                                            <HeaderFilter Height="350" Width="250" />
                                                                                                        </SettingsPopup>
                                                                                                        <SettingsSearchPanel CustomEditorID="txtSearch2" Delay="1000" />
                                                                                                        <Styles>
                                                                                                            <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="Solid" Border-BorderColor="#dfdfdf" Border-BorderWidth="1" BackColor="#f8f9fa" ForeColor="Black"></Header>
                                                                                                            <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                                                                                            <FocusedRow BackColor="#f8f9fa" ForeColor="Black"></FocusedRow>
                                                                                                            <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                                                                        </Styles>
                                                                                                        <Toolbars>
                                                                                                            <dx:GridViewToolbar Visible="false">
                                                                                                                <Items>
                                                                                                                    <dx:GridViewToolbarItem>
                                                                                                                        <Template>
                                                                                                                            <dx:ASPxButtonEdit ID="txtSearch2" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                                            </dx:ASPxButtonEdit>
                                                                                                                        </Template>
                                                                                                                    </dx:GridViewToolbarItem>
                                                                                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                                                </Items>
                                                                                                            </dx:GridViewToolbar>
                                                                                                        </Toolbars>
                                                                                                        <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="false" />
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
                                                                                                    </dx:ASPxGridView>
                                                                                                </dx:ContentControl>
                                                                                            </ContentCollection>
                                                                                        </dx:TabPage>
                                                                                        <dx:TabPage Text="Principal Documents" Name="PrincipalDocument">
                                                                                            <ContentCollection>
                                                                                                <dx:ContentControl>
                                                                                                    <dx:ASPxGridView ID="PrincipalDocuments" ClientInstanceName="PrincipalDocuments" runat="server" AutoGenerateColumns="False" OnDataBinding="PrincipalDocuments_DataBinding" Width="100%">
                                                                                                        <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                                                                        <ClientSideEvents CustomButtonClick="onActionButtonClick" />
                                                                                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                                        <Settings ColumnMinWidth="90" />
                                                                                                        <SettingsPopup>
                                                                                                            <HeaderFilter Height="350" Width="250" />
                                                                                                        </SettingsPopup>
                                                                                                        <SettingsSearchPanel CustomEditorID="txtfileSearch" Delay="1000" />

                                                                                                        <Styles>
                                                                                                            <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="Solid" Border-BorderColor="#dfdfdf" Border-BorderWidth="1" BackColor="#f8f9fa" ForeColor="Black"></Header>
                                                                                                            <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                                                                                            <FocusedRow BackColor="#f8f9fa" ForeColor="Black"></FocusedRow>
                                                                                                            <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                                                                        </Styles>
                                                                                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                                        </SettingsPager>
                                                                                                        <Toolbars>
                                                                                                            <dx:GridViewToolbar Visible="false">
                                                                                                                <Items>
                                                                                                                    <dx:GridViewToolbarItem>
                                                                                                                        <Template>
                                                                                                                            <dx:ASPxButtonEdit ID="txtSearchedit" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                                            </dx:ASPxButtonEdit>
                                                                                                                        </Template>
                                                                                                                    </dx:GridViewToolbarItem>
                                                                                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                                                </Items>
                                                                                                            </dx:GridViewToolbar>
                                                                                                        </Toolbars>
                                                                                                        <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="false" />
                                                                                                        <Columns>
                                                                                                            <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false" VisibleIndex="0">
                                                                                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                            </dx:GridViewDataTextColumn>
                                                                                                            <dx:GridViewDataTextColumn FieldName="REQUIREMENT_NAME" Caption="REQUIREMENT TYPE" VisibleIndex="1">
                                                                                                                <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                            </dx:GridViewDataTextColumn>
                                                                                                            <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="2" Width="30%">
                                                                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                                                                <CustomButtons>
                                                                                                                    <dx:GridViewCommandColumnCustomButton ID="Preview" Text="Preview" Visibility="AllDataRows">
                                                                                                                        <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true"></Styles>

                                                                                                                    </dx:GridViewCommandColumnCustomButton>
                                                                                                                    <dx:GridViewCommandColumnCustomButton ID="Download" Text="Download" Visibility="AllDataRows">
                                                                                                                        <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true"></Styles>

                                                                                                                    </dx:GridViewCommandColumnCustomButton>
                                                                                                                </CustomButtons>
                                                                                                            </dx:GridViewCommandColumn>
                                                                                                        </Columns>
                                                                                                    </dx:ASPxGridView>

                                                                                                </dx:ContentControl>
                                                                                            </ContentCollection>
                                                                                        </dx:TabPage>
                                                                                        <dx:TabPage Text="Complied Documents" Name="CompliedDocuments" ClientVisible="true">
                                                                                            <ContentCollection>
                                                                                                <dx:ContentControl>
                                                                                                    <dx:ASPxGridView ID="CompliedGrid" ClientInstanceName="CompliedGrid" runat="server" AutoGenerateColumns="False" OnDataBinding="CompliedGrid_DataBinding" Width="100%">
                                                                                                        <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                                                                        <ClientSideEvents CustomButtonClick="onActionButtonClick" />
                                                                                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                                        <Settings ColumnMinWidth="90" />
                                                                                                        <SettingsPopup>
                                                                                                            <HeaderFilter Height="350" Width="250" />
                                                                                                        </SettingsPopup>
                                                                                                        <SettingsSearchPanel CustomEditorID="txtfileSearch" Delay="1000" />

                                                                                                        <Styles>
                                                                                                            <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="Solid" Border-BorderColor="#dfdfdf" Border-BorderWidth="1" BackColor="#f8f9fa" ForeColor="Black"></Header>
                                                                                                            <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                                                                                            <FocusedRow BackColor="#f8f9fa" ForeColor="Black"></FocusedRow>
                                                                                                            <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                                                                        </Styles>
                                                                                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                                        </SettingsPager>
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
                                                                                                        <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="false" />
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
                                                                                                            <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="2" Width="30%">
                                                                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                                                                <CustomButtons>
                                                                                                                    <dx:GridViewCommandColumnCustomButton ID="CompliedPreview" Text="Preview" Visibility="AllDataRows">
                                                                                                                        <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true"></Styles>

                                                                                                                    </dx:GridViewCommandColumnCustomButton>
                                                                                                                    <dx:GridViewCommandColumnCustomButton ID="CompliedDownload" Text="Download" Visibility="AllDataRows">
                                                                                                                        <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true"></Styles>

                                                                                                                    </dx:GridViewCommandColumnCustomButton>
                                                                                                                </CustomButtons>
                                                                                                            </dx:GridViewCommandColumn>
                                                                                                        </Columns>
                                                                                                    </dx:ASPxGridView>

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
                                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout26" ClientInstanceName="PrincipalSearchLoading" Width="100%">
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

                                                        </div>
                                                    </div>



                                                    <%-- DEPENDENT --%>
                                                    <div id="dependentDiv" class="card" style="padding: 0px,0px,0px,0px; display: block; border-radius: 5px">
                                                        <div class="card-header">
                                                            <span class="card-title"></span>
                                                        </div>
                                                        <div class="card-content">
                                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout31" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                                <Items>
                                                                    <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10" ColumnSpan="1">
                                                                        <GroupBoxStyle>
                                                                            <Caption Font-Bold="true" Font-Size="16" />
                                                                        </GroupBoxStyle>
                                                                        <Items>
                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Left" Width="7%" VerticalAlign="Middle">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <img src="../../assets/images/Sandbox.png" width="40" height="40" />
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Left" Width="93%" Paddings-PaddingRight="120px" VerticalAlign="Middle">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel48" Wrap="true" runat="server" Text="Dependent Information" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>


                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Left" Paddings-PaddingRight="30px" ColumnSpan="1">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel49" Wrap="True" runat="server" Text="The details shown are the informations encoded by the Principal/Dependent in the Online System" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                        <dx:ASPxLabel ID="ASPxLabel50" Wrap="True" runat="server" Text="Click on the -Review- to view/evaluate the dependent information." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                        </Items>
                                                                    </dx:LayoutGroup>
                                                                </Items>
                                                            </dx:ASPxFormLayout>

                                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout1" Width="100%">
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                                <Items>
                                                                    <dx:LayoutGroup Caption="" GroupBoxDecoration="None">
                                                                        <GroupBoxStyle>
                                                                            <Caption Font-Bold="true" Font-Size="13" />
                                                                        </GroupBoxStyle>
                                                                        <Items>
                                                                            <dx:LayoutItem ShowCaption="False" Width="100%">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxGridView ID="DependentProfile" ClientInstanceName="DependentProfile" runat="server" AutoGenerateColumns="False" Width="100%" KeyFieldName="ID" OnDataBinding="DependentProfile_DataBinding" EnableTheming="true">
                                                                                            <ClientSideEvents CustomButtonClick="OnDependentDetailsClick" />
                                                                                            <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                            <Settings ColumnMinWidth="90" />
                                                                                            <SettingsPopup>
                                                                                                <HeaderFilter Height="350" Width="250" />
                                                                                            </SettingsPopup>
                                                                                            <SettingsSearchPanel CustomEditorID="txtSearch3" Delay="1000" />
                                                                                            <Styles>
                                                                                                <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="Solid" Border-BorderColor="#dfdfdf" Border-BorderWidth="1" BackColor="#f8f9fa" ForeColor="Black"></Header>
                                                                                                <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                                                                                <FocusedRow BackColor="#f8f9fa" ForeColor="Black"></FocusedRow>
                                                                                                <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                                                            </Styles>
                                                                                            <Toolbars>
                                                                                                <dx:GridViewToolbar Visible="false">
                                                                                                    <Items>
                                                                                                        <dx:GridViewToolbarItem>
                                                                                                            <Template>
                                                                                                                <dx:ASPxButtonEdit ID="txtSearch3" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                                </dx:ASPxButtonEdit>
                                                                                                            </Template>
                                                                                                        </dx:GridViewToolbarItem>
                                                                                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                                    </Items>
                                                                                                </dx:GridViewToolbar>
                                                                                            </Toolbars>
                                                                                            <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="true" />
                                                                                            <Columns>
                                                                                                <dx:GridViewDataTextColumn FieldName="ID" Visible="false">
                                                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="PRINCIPAL_ID" Visible="false"></dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="DEPENDENT FULLNAME" VisibleIndex="0">
                                                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="FIRST_NAME" Caption="DEPENDENT FULLNAME" VisibleIndex="0" Visible="false">
                                                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="MIDDLE_NAME" Caption="DEPENDENT FULLNAME" VisibleIndex="0" Visible="false">
                                                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataTextColumn FieldName="LAST_NAME" Caption="DEPENDENT FULLNAME" VisibleIndex="0" Visible="false">
                                                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
                                                                                                <dx:GridViewDataDateColumn FieldName="DOB" Caption="DEPENDENT FULLNAME" VisibleIndex="0" Visible="false">
                                                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                </dx:GridViewDataDateColumn>
                                                                                                <dx:GridViewDataDateColumn FieldName="GENDER" Caption="DEPENDENT FULLNAME" VisibleIndex="0" Visible="false">
                                                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                </dx:GridViewDataDateColumn>
                                                                                                <dx:GridViewDataComboBoxColumn FieldName="STATUS" Caption="STATUS" VisibleIndex="1" Visible="true" Width="20%">
                                                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                    <PropertiesComboBox DataSourceID="SqlDataSource3" ValueField="ID" TextField="STATUS_DESC">
                                                                                                    </PropertiesComboBox>
                                                                                                </dx:GridViewDataComboBoxColumn>
                                                                                                <dx:GridViewCommandColumn Caption="ACTION" VisibleIndex="5" Width="20%">
                                                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                                                    <CustomButtons>
                                                                                                        <dx:GridViewCommandColumnCustomButton ID="DependentDetails" Text="Review &#xf0a9;" Visibility="AllDataRows">
                                                                                                            <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true"></Styles>
                                                                                                        </dx:GridViewCommandColumnCustomButton>
                                                                                                    </CustomButtons>
                                                                                                </dx:GridViewCommandColumn>
                                                                                            </Columns>
                                                                                        </dx:ASPxGridView>
                                                                                        <asp:SqlDataSource runat="server" ID="SqlDataSource3" ConnectionString='<%$ ConnectionStrings:BI_BSI_DB %>' ProviderName='<%$ ConnectionStrings:BI_BSI_DB.ProviderName %>' SelectCommand='SELECT "ID", "STATUS_DESC" FROM "APPLICATION_STATUS"'></asp:SqlDataSource>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                        </Items>
                                                                    </dx:LayoutGroup>
                                                                </Items>
                                                            </dx:ASPxFormLayout>
                                                        </div>
                                                    </div>
                                                    <%-- BUTTON --%>

                                                    <div class="card" id="applicationAction" style="display: block; border-radius: 8px">
                                                        <div class="card-left-title">
                                                            <span class="card-title" style="margin-left: 5px !important; padding-top: 5px !important; font-size: 17px">APPLICATION ACTION</span>
                                                        </div>
                                                        <div class="card-content">
                                                            <dx:ASPxFormLayout runat="server" ID="ApplicationForm" ClientInstanceName="ApplicationForm" Width="100%" UseDefaultPaddings="false">
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                                <Items>
                                                                    <dx:LayoutGroup Caption="" ColumnCount="3" GroupBoxDecoration="None" Paddings-Padding="0">
                                                                        <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="800">
                                                                            <Breakpoints>
                                                                                <dx:LayoutBreakpoint MaxWidth="600" ColumnCount="1" Name="S" />
                                                                                <dx:LayoutBreakpoint MaxWidth="700" ColumnCount="2" Name="M" />
                                                                                <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="3" Name="L" />
                                                                            </Breakpoints>
                                                                        </GridSettings>
                                                                        <GroupBoxStyle>
                                                                            <Caption Font-Bold="true" Font-Size="13" CssClass="groupCaption" />
                                                                        </GroupBoxStyle>
                                                                        <Items>
                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Left">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <table class="responsive-table">
                                                                                            <tr>
                                                                                                <td style="padding-right: 10px; padding-top: 0px">
                                                                                                    <dx:ASPxButton ID="ASPxButton8" ClientInstanceName="txtDeny" runat="server" Text="FOR RECOGNITION" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="Red" Font-Names="Roboto !important">
                                                                                                        <ClientSideEvents Click="onDenyClick" />
                                                                                                    </dx:ASPxButton>
                                                                                                </td>
                                                                                                <td>
                                                                                                    <dx:ASPxButton ID="ASPxButton11" ClientInstanceName="txtViewcert" runat="server" Text="CERTIFICATE" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93" Font-Names="Roboto !important">
                                                                                                        <ClientSideEvents Click="OnPreviewClick" />
                                                                                                    </dx:ASPxButton>
                                                                                                </td>
                                                                                            </tr>
                                                                                        </table>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <table class="responsive-table">
                                                                                            <tr>
                                                                                                <td style="padding-right: 10px; padding-top: 0px">
                                                                                                    <dx:ASPxButton ID="txtDecline" ClientInstanceName="txtDecline" runat="server" Text="COMPLIANCE APPLICATION" AutoPostBack="false" CssClass="submitButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                                                                        <ClientSideEvents Click="OnDeclineClick" />
                                                                                                    </dx:ASPxButton>
                                                                                                </td>
                                                                                                <td>
                                                                                                    <dx:ASPxButton ID="txtComplete" ClientInstanceName="txtComplete" runat="server" Text="APPROVE APPLICATION" AutoPostBack="false" CssClass="submitButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                                                                        <ClientSideEvents Click="OnEvaluateClick" />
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
                                                        </div>
                                                    </div>
                                                </div>
                                            </dx:PanelContent>
                                        </PanelCollection>
                                    </dx:ASPxCallbackPanel>
                                </div>
                            </div>
                        </div>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
        </TabPages>
    </dx:ASPxPageControl>



    <dx:ASPxLoadingPanel ID="LoadingPanel" runat="server" ClientInstanceName="LoadingPanel" Modal="true" Width="10%" LoadingDivStyle-Opacity="50" ImagePosition="Left" ImageSpacing="10px" />

    <%--<dx:ASPxLoadingPanel ID="LoadingPanel" runat="server" ClientInstanceName="LoadingPanel" Modal="false" Width="100%" Height="100%" LoadingDivStyle-Opacity="100"  ImagePosition="Top" ImageSpacing="10px" ShowImage="true" Image-Url="~/assets/images/Ripple.svg" Text="" />--%>





    <%-- CANCELATION COMPLIANCE --%>
    <dx:ASPxPopupControl ID="CancelationCompliance" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="Center" PopupVerticalAlign="Above" ClientInstanceName="CancelationCompliance" ShowFooter="true"
        HeaderText="&#xf039; Reason for application disapproval" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="700px" />
        <ClientSideEvents PopUp="onCancelationComPopup" Closing="onCancelationComClose" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout13" CssClass="formLayout" Paddings-PaddingLeft="20px">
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
                                            <dx:ASPxTextBox runat="server" ID="ASPxTextBox4" ClientInstanceName="txtCancelEmail" Text="" NullText="Client Email" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                <NullTextStyle Font-Italic="True"></NullTextStyle>
                                            </dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxMemo runat="server" ID="ASPxMemo2" Rows="10"
                                                Text="" NullText="Email Content" ClientInstanceName="txtCancelContent" NullTextStyle-Font-Italic="true" NullTextDisplayMode="UnfocusedAndFocused">
                                                <NullTextStyle Font-Italic="True"></NullTextStyle>
                                            </dx:ASPxMemo>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" Width="50%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxUploadControl ID="ASPxUploadControl3" runat="server" AutoStartUpload="true" UploadMode="Auto" AdvancedModeSettings-EnableMultiSelect="false" OnFileUploadComplete="ASPxUploadControl1_FileUploadComplete">
                                                <ClientSideEvents FileUploadComplete="OnFileUploadComplete" />
                                                <ValidationSettings
                                                    AllowedFileExtensions=".png,.jpg,.jpeg,.pdf,.doc" NotAllowedFileExtensionErrorText="Please upload only PDF/IMAGE/DOC file.">
                                                </ValidationSettings>
                                                <AdvancedModeSettings EnableMultiSelect="false" EnableFileList="True" EnableDragAndDrop="True" />
                                            </dx:ASPxUploadControl>
                                            <dx:ASPxLabel ID="ASPxLabel10" runat="server" ClientInstanceName="lblFileName" ForeColor="Red"></dx:ASPxLabel>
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

        <HeaderStyle Wrap="True" BackColor="#17A2B8" Font-Names="Roboto Regular" ForeColor="White"></HeaderStyle>
        <FooterTemplate>
            <dx:ASPxFormLayout runat="server" ID="footerFormLayout" Width="100%" CssClass="clearPaddings">
                <Styles LayoutItem-CssClass="clearPaddings" LayoutGroup-CssClass="clearPaddings" />
                <Items>
                    <dx:LayoutGroup GroupBoxDecoration="None">
                        <Paddings Padding="0" />
                        <Items>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="buttonsContainer">




                                            <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="tblCancel" runat="server" CssClass="cancelButton" Text="Cancel" Width="100" AutoPostBack="false">
                                                <Image IconID="outlookinspired_cancel_svg_white_16x16"></Image>
                                                <ClientSideEvents Click="function(s,e){CancelationCompliance.Hide();}" />
                                            </dx:ASPxButton>
                                            <dx:ASPxButton ID="bSubmit" ClientInstanceName="btnSendEmail" runat="server" CssClass="submitButton" Text="SEND EMAIL" Width="100" AutoPostBack="false">
                                                <Image IconID="diagramicons_check_svg_white_16x16"></Image>
                                                <ClientSideEvents Click="onSendCancelationCompliance" />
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

    <%-- CANCELATION POPUP--%>
    <dx:ASPxPopupControl ID="CancelationPopup" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="Center" PopupVerticalAlign="Above" ClientInstanceName="CancelationPopup" ShowFooter="true"
        HeaderText="CANCELATION INFORMATION" HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="700px" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout12" Paddings-PaddingLeft="20px">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="false">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxPageControl ID="CancelationGridPage" ClientInstanceName="CancelationGridPage" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true">
                                                <TabPages>
                                                    <dx:TabPage Text="CANCELATION REASON" TabStyle-Border-BorderWidth="1" TabStyle-Border-BorderColor="#e2e2e2">
                                                        <TabStyle Border-BorderColor="#E2E2E2" Border-BorderWidth="1px"></TabStyle>
                                                        <ContentCollection>
                                                            <dx:ContentControl>
                                                                <dx:ASPxGridView ID="CancelationGridview" ClientInstanceName="CancelationGridview" runat="server" AutoGenerateColumns="False" OnBeforePerformDataSelect="CancelationGridview_BeforePerformDataSelect" DataSourceID="cancelationSQL">
                                                                    <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                                    <ClientSideEvents CustomButtonClick="onActionButtonClick" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsPopup>
                                                                        <HeaderFilter Height="350" Width="250" />
                                                                    </SettingsPopup>
                                                                    <SettingsSearchPanel CustomEditorID="txtfileSearch" Delay="1000" />
                                                                    <Styles>
                                                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                        <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                        <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                                    </Styles>
                                                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                    </SettingsPager>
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
                                                                    <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false" VisibleIndex="0">
                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="FILE_NAME" Caption="FILE NAME" VisibleIndex="1">
                                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="DATE UPLOADED" VisibleIndex="2">
                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                            <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy"></PropertiesDateEdit>
                                                                        </dx:GridViewDataDateColumn>
                                                                        <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="2" Width="30%">
                                                                            <HeaderStyle HorizontalAlign="Center" />
                                                                            <CustomButtons>
                                                                                <dx:GridViewCommandColumnCustomButton ID="CancelationPreview" Text="Preview" Visibility="AllDataRows">
                                                                                </dx:GridViewCommandColumnCustomButton>
                                                                                <dx:GridViewCommandColumnCustomButton ID="CancelationDownload" Text="Download" Visibility="AllDataRows">
                                                                                </dx:GridViewCommandColumnCustomButton>
                                                                            </CustomButtons>
                                                                        </dx:GridViewCommandColumn>
                                                                    </Columns>
                                                                </dx:ASPxGridView>
                                                                <asp:SqlDataSource runat="server" ID="cancelationSQL" ConnectionString='<%$ ConnectionStrings:BI_BSI_DB %>' ProviderName='<%$ ConnectionStrings:BI_BSI_DB.ProviderName %>' SelectCommand='SELECT * FROM "APPLICATION_CANCELLATION" WHERE ("APPLICATION_ID" = :APPLICATION_ID) ORDER BY "DATE_CREATED" DESC'>
                                                                    <SelectParameters>
                                                                        <asp:SessionParameter SessionField="APP_ID" Name="APPLICATION_ID" Type="String"></asp:SessionParameter>
                                                                    </SelectParameters>
                                                                </asp:SqlDataSource>
                                                            </dx:ContentControl>
                                                        </ContentCollection>
                                                    </dx:TabPage>
                                                </TabPages>

                                                <ActiveTabStyle BackColor="#E2E2E2" Font-Bold="True"></ActiveTabStyle>
                                            </dx:ASPxPageControl>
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

        <HeaderStyle Wrap="True" BackColor="#17A2B8" Font-Names="Roboto Regular" ForeColor="White">
            <Paddings PaddingTop="5px" PaddingBottom="5px"></Paddings>
        </HeaderStyle>
        <FooterTemplate>
            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout12" CssClass="formLayout" UseDefaultPaddings="false">
                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                <Items>
                    <dx:LayoutGroup Caption="" ColCount="3" GroupBoxDecoration="None" Paddings-Padding="0">
                        <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                            <Breakpoints>
                                <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="1" Name="S" />
                                <dx:LayoutBreakpoint MaxWidth="600" ColumnCount="2" Name="M" />
                                <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="3" Name="L" />
                            </Breakpoints>
                        </GridSettings>
                        <GroupBoxStyle>
                            <Caption Font-Bold="true" Font-Size="13" CssClass="groupCaption" />
                        </GroupBoxStyle>
                        <Items>
                            <dx:LayoutItem ShowCaption="False" Width="50%" HorizontalAlign="Left" Paddings-PaddingLeft="20px">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <table>
                                            <tr>
                                                <td>
                                                    <dx:ASPxButton ID="btnCompliance" ClientInstanceName="btnCompliance" CssClass="submitButton" runat="server" Text="COMPLIANCE" Width="100" AutoPostBack="false">
                                                        <Image IconID="outlookinspired_cancel_svg_white_16x16"></Image>
                                                        <ClientSideEvents Click="onCancelComplianceClick" />
                                                    </dx:ASPxButton>
                                                </td>
                                            </tr>
                                        </table>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem ShowCaption="False" Width="50%" HorizontalAlign="Right" Paddings-PaddingRight="20px">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <table>
                                            <tr>
                                                <td>
                                                    <dx:ASPxButton ID="btnCancelation" runat="server" CssClass="submitButton" Text="APPROVE CANCELATION" Width="100" AutoPostBack="false">
                                                        <Image IconID="actions_up_svg_white_16x16"></Image>
                                                        <ClientSideEvents Click="approveCancelationClick" />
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


    <%-- VIEW-ONGOING --%>
    <dx:ASPxPopupControl ID="EmailLogsPopup" runat="server" CloseAction="OuterMouseClick" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="EmailLogsPopup"
        ShowFooter="true"
        ShowCloseButton="true"
        FooterStyle-Paddings-PaddingTop="5px"
        FooterText="Bureau of Immigration © 2022 | Version 1.0.0"
        FooterStyle-HorizontalAlign="Center"
        FooterStyle-Font-Names="Roboto !important" FooterStyle-ForeColor="Black"
        FooterStyle-BackColor="White" FooterStyle-Border-BorderColor="White"
        HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" ShowHeader="false" BorderTop-BorderColor="#007BFF" BorderTop-BorderWidth="5">
        <ClientSideEvents PopUp="ViewGridOngoingPopup" />
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="900px" />
        <HeaderStyle Wrap="True" BackColor="#17A2B8" Font-Names="Roboto Regular" ForeColor="White">
            <Paddings PaddingTop="5px" PaddingBottom="5px"></Paddings>
        </HeaderStyle>
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout28" CssClass="formLayout" Paddings-PaddingLeft="20px">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                            <Paddings PaddingTop="10px"></Paddings>

                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Left" Width="10%" VerticalAlign="Middle" ClientVisible="true">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <img src="../../assets/images/Jira.png" width="40" height="40" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="left" Width="90%" VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="ASPxLabel46" Wrap="true" runat="server" Text="Application Information" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Left" Paddings-PaddingRight="30px" ColumnSpan="1">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="ASPxLabel47" Wrap="True" runat="server" Text="View all the information regarding those who viewed the Application." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>

                                    <Paddings PaddingRight="30px"></Paddings>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>

                    <Paddings PaddingLeft="20px"></Paddings>
                </dx:ASPxFormLayout>
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout14" ClientInstanceName="ViewGridFormlayout" CssClass="formLayout" UseDefaultPaddings="false" Paddings-PaddingLeft="20px">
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
                                                <ClientSideEvents BeginCallback="function(s,e) {ViewGridFormlayout.GetItemByName('LoadingCallback').SetVisible(true);}" EndCallback="function(s,e) {ViewGridFormlayout.GetItemByName('LoadingCallback').SetVisible(false);}" />
                                                <PanelCollection>
                                                    <dx:PanelContent>
                                                        <dx:ASPxGridView ID="ASPxGridView1" ClientInstanceName="ViewingGridView" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" ViewStateMode="Enabled" EnableTheming="true" Theme="iOS" OnDataBinding="ASPxGridView1_DataBinding">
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
                                                                <dx:GridViewDataTextColumn FieldName="BY_NAME" Caption="VIEWED BY" VisibleIndex="2" Visible="true">
                                                                    <EditFormSettings Visible="false" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataDateColumn FieldName="BY_DATE" Caption="VIEW TIME" VisibleIndex="3">
                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                                                                </dx:GridViewDataDateColumn>
                                                            </Columns>
                                                            <Styles>
                                                                <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" Border-BorderColor="#007BFF" Border-BorderWidth="0" BackColor="#f8f9fa" ForeColor="Black"></Header>
                                                                <FocusedRow BackColor="#f8f9fa" ForeColor="Black"></FocusedRow>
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
                                <dx:LayoutItem ShowCaption="False" Name="LoadingCallback" ClientVisible="false">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <span style="font-size: 20px"><i class="fa fa-gear fa-spin fa-fw"></i><span style="font-size: medium; font-weight: bold; display: inline-block;">Loading...</span></span>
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

        <BorderTop BorderColor="#007BFF" BorderWidth="5px"></BorderTop>
    </dx:ASPxPopupControl>



    <%-- ViewLogs --%>
    <dx:ASPxCallback ID="RecentViewCallback" ClientInstanceName="RecentViewCallback" runat="server" OnCallback="RecentViewCallback_Callback">
    </dx:ASPxCallback>
    <%-- FILE POPUP --%>
    <dx:ASPxPopupControl runat="server" ID="DocumentPreview" ClientInstanceName="DocumentPreview" PopupHorizontalAlign="WindowCenter"
        PopupVerticalAlign="WindowCenter" ScrollBars="None" CloseAnimationType="Fade" Modal="true" AutoUpdatePosition="True"
        HeaderText="Document Preview" HeaderStyle-HorizontalAlign="Center" EnableViewState="false" PopupAnimationType="None" AllowDragging="true" Height="650px" Width="800px" ShowFooter="true"
        FooterStyle-Paddings-PaddingTop="5px"
        FooterText="Bureau of Immigration © 2022 | Version 1.0.0"
        FooterStyle-HorizontalAlign="Center"
        FooterStyle-Font-Names="Roboto !important" FooterStyle-ForeColor="Black"
        FooterStyle-BackColor="White" FooterStyle-Border-BorderColor="White"
        BorderTop-BorderColor="#007BFF" BorderTop-BorderWidth="5">
    </dx:ASPxPopupControl>

    <%-- OPS --%>
    <dx:ASPxPopupControl runat="server" ID="PrintOPSReciept" ClientInstanceName="PrintOPSReciept" PopupHorizontalAlign="NotSet"
        PopupVerticalAlign="WindowCenter" ScrollBars="None" CloseAnimationType="Fade" Modal="false" AutoUpdatePosition="True"
        HeaderText="Document Preview" HeaderStyle-HorizontalAlign="Center" EnableViewState="false" PopupAnimationType="None" AllowDragging="true" Height="0px" Width="0px">
    </dx:ASPxPopupControl>
    <%-- DECLINE POPUP --%>
    <dx:ASPxPopupControl ID="DeclinePopup" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="Center" PopupVerticalAlign="Above" ClientInstanceName="DeclinePopup" ShowFooter="true"
        HeaderText="&#xf039; Reason for application compliance" FooterStyle-BackColor="#eeeeee" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#7986CD" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="700px" />
        <ClientSideEvents PopUp="onDeclinePopup" Closing="onDeclinePopupClose" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="EmailpopupCallback" ClientInstanceName="EmailpopupCallback" runat="server" Width="100%" OnCallback="EmailpopupCallback_Callback">
                    <SettingsLoadingPanel Enabled="false" />
                    <ClientSideEvents BeginCallback="function(s,e){ ComplianceLoadingPanel.GetItemByName('ComplianceLoadingCallback').SetVisible(true); }" EndCallback="onEmailCallBackEnd" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout runat="server" ID="formLayout" CssClass="formLayout" Paddings-PaddingLeft="20px">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                <Items>
                                    <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="false" Paddings-PaddingTop="10" Paddings-PaddingBottom="10px">
                                        <Paddings PaddingTop="10px" PaddingBottom="10px"></Paddings>

                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="16" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem ShowCaption="False">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxTextBox runat="server" ID="txtClientEmail" ClientInstanceName="txtClientEmail" Text="" NullText="Client Email" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                            <NullTextStyle Font-Italic="True"></NullTextStyle>
                                                        </dx:ASPxTextBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem ShowCaption="False" Width="100%">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxMemo runat="server" ID="txtEmailContent" Rows="10"
                                                            Text="" NullText="Email Content" ClientInstanceName="txtEmailContent" NullTextStyle-Font-Italic="true" NullTextDisplayMode="UnfocusedAndFocused">
                                                            <NullTextStyle Font-Italic="True"></NullTextStyle>
                                                        </dx:ASPxMemo>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem ShowCaption="False" Width="50%">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxUploadControl ID="ASPxUploadControl1" runat="server" AutoStartUpload="true" UploadMode="Auto" AdvancedModeSettings-EnableMultiSelect="false" OnFileUploadComplete="ASPxUploadControl1_FileUploadComplete" Paddings-PaddingBottom="8px">
                                                            <ClientSideEvents FileUploadComplete="OnFileUploadComplete" />
                                                            <ValidationSettings
                                                                AllowedFileExtensions=".png,.jpg,.jpeg,.pdf,.doc" NotAllowedFileExtensionErrorText="Please upload only PDF/IMAGE/DOC file.">
                                                            </ValidationSettings>
                                                            <AdvancedModeSettings EnableMultiSelect="false" EnableFileList="True" EnableDragAndDrop="True" />

                                                            <Paddings PaddingBottom="8px"></Paddings>
                                                        </dx:ASPxUploadControl>
                                                        <dx:ASPxLabel ID="ASPxLabel55" runat="server" ClientInstanceName="lblFileName" ForeColor="Red" Font-Size=".91em" Font-Bold="true" Font-Names="Roboto !important"></dx:ASPxLabel>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                </Items>
                                <Paddings PaddingLeft="20px"></Paddings>
                            </dx:ASPxFormLayout>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout15" ClientInstanceName="ComplianceLoadingPanel" Width="100%">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                    <Items>
                        <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="true">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" Name="ComplianceLoadingCallback" ClientVisible="false" HorizontalAlign="Left" VerticalAlign="Bottom">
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
            </dx:PopupControlContentControl>
        </ContentCollection>
        <FooterStyle BackColor="#EEEEEE"></FooterStyle>
        <HeaderStyle Wrap="True" BackColor="#7986CD" Font-Names="Roboto !important" ForeColor="White"></HeaderStyle>
        <FooterContentTemplate>
            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout33" Width="100%">
                <Items>
                    <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="false">
                        <Paddings Padding="0" />
                        <Items>
                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" ColumnSpan="1">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="buttonsContainer">
                                            <table>
                                                <tr>
                                                    <td style="padding-right: 8px">
                                                        <dx:ASPxButton ID="ASPxButton12" ClientInstanceName="tblCancel" runat="server" Text="Cancel" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Right" Border-BorderWidth="1" Border-BorderColor="#eeeeee" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                            <ClientSideEvents Click="function(s,e){DeclinePopup.Hide();}" />
                                                        </dx:ASPxButton>
                                                    </td>
                                                    <td>
                                                        <dx:ASPxButton ID="ASPxButton10" ClientInstanceName="btnSendEmail" runat="server" Text="SEND EMAIL" AutoPostBack="false" CssClass="submitButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                            <ClientSideEvents Click="onEmailpopupsendClick" />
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





    <%-- ALIAS POPUP --%>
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
        <HeaderStyle Wrap="True" BackColor="#17A2B8" Font-Names="Roboto Regular" ForeColor="White">
            <Paddings PaddingTop="5px" PaddingBottom="5px"></Paddings>
        </HeaderStyle>
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="AliasPopupCallback" ClientInstanceName="AliasPopupCallback" runat="server" Width="100%" OnCallback="AliasPopupCallback_Callback">
                    <SettingsLoadingPanel Enabled="false" />
                    <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Fetching Information....');LoadingPanel.Hide();}" EndCallback="onAliasPopupend" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <span class="card-title grey-text text-darken-4" onclick="CloseAlias()" style="padding: 0px,0px,0px,0px; display: inline; font-size: 1.2em; cursor: pointer"><i class="material-icons right">&#xf00d;</i></span>
                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout9" CssClass="formLayout" Paddings-PaddingLeft="20px">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                <Items>
                                    <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true">
                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="16" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="left" VerticalAlign="Middle">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxLabel ID="ASPxLabel61" Wrap="true" runat="server" Text="Principal Alias" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                                        <dx:ASPxLabel ID="ASPxLabel62" Wrap="True" runat="server" Text="The order of the alias are determined based on the first to last input." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                    <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="false">
                                        <Paddings PaddingTop="10px"></Paddings>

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
                                                                        <Style CssClass="red-text" Font-Size="Medium"></Style>
                                                                    </Styles>
                                                                </DeleteButton>
                                                            </SettingsCommandButton>

                                                            <SettingsPopup>
                                                                <HeaderFilter Height="350" Width="250" />
                                                            </SettingsPopup>

                                                            <SettingsSearchPanel CustomEditorID="txtSearchAlias" Delay="1000" />
                                                            <Columns>
                                                                <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="0" Visible="false">
                                                                    <EditFormSettings Visible="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="APP_ID" VisibleIndex="1" Visible="false">
                                                                    <EditFormSettings Visible="false" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="ALIAS" Caption="ALIAS" VisibleIndex="2" PropertiesTextEdit-ValidationSettings-RequiredField-IsRequired="true">
                                                                    <PropertiesTextEdit>
                                                                        <ValidationSettings>
                                                                            <RequiredField IsRequired="True"></RequiredField>
                                                                        </ValidationSettings>
                                                                    </PropertiesTextEdit>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="DATE_CREATED" VisibleIndex="3" Visible="false">
                                                                    <EditFormSettings Visible="False" />
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewCommandColumn Caption="ACTION" VisibleIndex="10" ShowDeleteButton="True" Width="20%">
                                                                    <CellStyle ForeColor="#35B86B"></CellStyle>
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
                                                                                <dx:ASPxButtonEdit ID="txtSearchAlias" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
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

    <%-- TIME LOCK --%>
    <dx:ASPxPopupControl ID="TimeLockPopup" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="TimeLockPopup" ShowFooter="true"
        ShowCloseButton="true"
        HeaderText="Application Action" ShowHeader="true" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#007BFF" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="450px" />
        <ClientSideEvents PopUp="TimeLockPopupEvent" CloseButtonClick="TimeLockPopupClose" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="TimeLockCallbackInformation" ClientInstanceName="TimeLockCallbackInformation" runat="server" OnCallback="TimeLockCallbackInformation_Callback">
                    <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Fetching evaluator data...'); LoadingPanel.Show();}" EndCallback="onTimelockInformationEnd" />
                    <SettingsLoadingPanel Enabled="false" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxCallbackPanel ID="TimeLockCallbackPanel" ClientInstanceName="TimeLockCallbackPanel" runat="server" Width="100%" OnCallback="TimeLockCallbackPanel_Callback">
                                <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Saving Data.....'); LoadingPanel.Show();}" EndCallback="onTimeLockEndCallback" />
                                <SettingsLoadingPanel Enabled="false" />
                                <PanelCollection>
                                    <dx:PanelContent>
                                        <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout10" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                            <Items>
                                                <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                                                    <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                    </GridSettings>

                                                    <Paddings PaddingTop="10px"></Paddings>

                                                    <GroupBoxStyle>
                                                        <Caption Font-Bold="true" Font-Size="16" />
                                                    </GroupBoxStyle>
                                                    <Items>
                                                        <dx:LayoutItem ShowCaption="False" Width="20%" VerticalAlign="Middle">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer>
                                                                    <%--<i class='fa fa-id-badge blue-color'></i>--%>
                                                                    <img src="../../assets/images/Trust and Security.svg" width="50" height="50" />
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem ShowCaption="False" Width="80%" VerticalAlign="Middle">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer>
                                                                    <dx:ASPxLabel ID="lblEvaluate" runat="server" Text="BEING EVALUATED BY:" Font-Bold="true" Font-Size="Large"></dx:ASPxLabel>
                                                                    <dx:ASPxLabel ID="lblEvaluator" ClientInstanceName="lblEvaluator" runat="server" Text="WAITING FOR EVALUATOR" Font-Bold="false" Font-Size="Medium" ForeColor="GrayText" Font-Names="Roboto !important"></dx:ASPxLabel>
                                                                    <dx:ASPxLabel ID="lvlEvaluatorName" ClientInstanceName="lvlEvaluatorName" runat="server" Text="" Font-Bold="true" Font-Size="Large" ClientVisible="false"></dx:ASPxLabel>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                    </Items>
                                                </dx:LayoutGroup>
                                            </Items>

                                            <Paddings PaddingLeft="20px"></Paddings>
                                        </dx:ASPxFormLayout>
                                    </dx:PanelContent>
                                </PanelCollection>
                            </dx:ASPxCallbackPanel>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
        <HeaderStyle Wrap="True" BackColor="#007BFF" Font-Names="Roboto !important" ForeColor="White"></HeaderStyle>
        <FooterContentTemplate>
            <dx:ASPxFormLayout runat="server" ID="footerFormLayout" Width="100%" CssClass="clearPaddings">
                <Styles LayoutItem-CssClass="clearPaddings" LayoutGroup-CssClass="clearPaddings" />
                <Items>
                    <dx:LayoutGroup GroupBoxDecoration="None">
                        <Paddings Padding="0" />
                        <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                            <Breakpoints>
                                <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="2" Name="S" />
                                <dx:LayoutBreakpoint MaxWidth="768" ColumnCount="2" Name="M" />
                                <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="2" Name="L" />
                            </Breakpoints>
                        </GridSettings>
                        <Items>
                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="left" ColumnSpan="1" Width="90%">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="buttonsContainer">
                                            <table>
                                                <tr>
                                                    <td>
                                                        <dx:ASPxButton ID="RecentView" ClientInstanceName="RecentView" runat="server" Text="&#xf02e; Recent" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Right" Border-BorderWidth="1" Border-BorderColor="White" ForeColor="#42526e" BackColor="White" HoverStyle-BackColor="#eeeeee" HoverStyle-Font-Underline="false">
                                                            <ClientSideEvents Click="onRecentView" />
                                                        </dx:ASPxButton>
                                                    </td>
                                                </tr>
                                            </table>
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" ColumnSpan="1">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="buttonsContainer">
                                            <table>
                                                <tr>
                                                    <td style="padding-right: 20px;">
                                                        <dx:ASPxButton ID="TimeLockView" ClientInstanceName="TimeLockView" CssClass="cancelButton" runat="server" Text="VIEW" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" BackColor="White" ForeColor="#0052CC" Border-BorderWidth="1" Border-BorderColor="#0052CC">
                                                            <ClientSideEvents Click="onViewClickTimeLock" />
                                                        </dx:ASPxButton>
                                                    </td>
                                                    <td>
                                                        <dx:ASPxButton ID="TimeLockSubmit" ClientInstanceName="TimeLockSubmit" runat="server" Text="EVALUATE" AutoPostBack="false" CssClass="submitButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                            <ClientSideEvents Click="onEvaluateClickTimeLock" />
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
    <%-- DISAPPROVE POPUP --%>
    <dx:ASPxPopupControl ID="DisapprovalPopup" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="false" ShowFooter="true"
        PopupHorizontalAlign="Center" PopupVerticalAlign="Above" ClientInstanceName="DisapprovalPopup"
        HeaderText="&#xf039; Reason for application disapproval" FooterStyle-BackColor="#eeeeee" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#7986CD" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="700px" />
        <ClientSideEvents PopUp="onDisApprovalPopup" Closing="onDisApprovalPopupClose" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="ASPxCallbackPanel1" ClientInstanceName="EmailDisapprovalpopup" runat="server" Width="100%">
                    <SettingsLoadingPanel Enabled="false" />
                    <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Fetching Mail....');LoadingPanel.Show();}" EndCallback="onEmailCallBackEnd" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout11" CssClass="formLayout" Paddings-PaddingLeft="20px">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                <Items>
                                    <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="false" Paddings-PaddingTop="10px" Paddings-PaddingBottom="10px">
                                        <Paddings PaddingTop="10px" PaddingBottom="10px"></Paddings>

                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="16" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem ShowCaption="False">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox3" ClientInstanceName="txtDisapprovalEmail" Text="" NullText="Client Email" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                            <NullTextStyle Font-Italic="True"></NullTextStyle>
                                                        </dx:ASPxTextBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem ShowCaption="False" Width="100%">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxMemo runat="server" ID="ASPxMemo1" Rows="10"
                                                            Text="" NullText="Email Content" ClientInstanceName="txtDisapprovalContent" NullTextStyle-Font-Italic="true" NullTextDisplayMode="UnfocusedAndFocused">
                                                            <NullTextStyle Font-Italic="True"></NullTextStyle>
                                                        </dx:ASPxMemo>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem ShowCaption="False" Width="50%">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxUploadControl ID="ASPxUploadControl2" runat="server" AutoStartUpload="true" UploadMode="Auto" AdvancedModeSettings-EnableMultiSelect="false" OnFileUploadComplete="ASPxUploadControl1_FileUploadComplete" Paddings-PaddingBottom="8px">
                                                            <ClientSideEvents FileUploadComplete="OnFileUploadComplete" />
                                                            <ValidationSettings
                                                                AllowedFileExtensions=".png,.jpg,.jpeg,.pdf,.doc" NotAllowedFileExtensionErrorText="Please upload only PDF/IMAGE/DOC file.">
                                                            </ValidationSettings>
                                                            <AdvancedModeSettings EnableMultiSelect="false" EnableFileList="True" EnableDragAndDrop="True" />

                                                            <Paddings PaddingBottom="8px"></Paddings>
                                                        </dx:ASPxUploadControl>
                                                        <dx:ASPxLabel ID="ASPxLabel9" runat="server" ClientInstanceName="lblFileName" ForeColor="Red" Font-Size=".91em" Font-Bold="true" Font-Names="Roboto !important"></dx:ASPxLabel>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                </Items>

                                <Paddings PaddingLeft="20px"></Paddings>
                            </dx:ASPxFormLayout>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>

        <FooterStyle BackColor="#EEEEEE"></FooterStyle>

        <HeaderStyle Wrap="True" BackColor="#7986CD" Font-Names="Roboto !important" ForeColor="White"></HeaderStyle>
        <FooterContentTemplate>
            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout33" Width="100%">
                <Items>
                    <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="false">
                        <Paddings Padding="0" />
                        <Items>
                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" ColumnSpan="1">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="buttonsContainer">
                                            <table>
                                                <tr>
                                                    <td style="padding-right: 8px">
                                                        <dx:ASPxButton ID="ASPxButton12" runat="server" Text="Cancel" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Right" Border-BorderWidth="1" Border-BorderColor="#eeeeee" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                            <ClientSideEvents Click="function(s,e){ DisapprovalPopup.Hide(); }" />
                                                        </dx:ASPxButton>
                                                    </td>
                                                    <td>
                                                        <dx:ASPxButton ID="ASPxButton10" runat="server" Text="SUBMIT" AutoPostBack="false" CssClass="submitButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                            <ClientSideEvents Click="onDisapprovalClick" />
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
    <%--CALENDAR SCHEDULER --%>
    <dx:ASPxPopupControl ID="schedPopup" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="schedPopup" ShowFooter="false"
        HeaderText="&#xf0c9; Approval Details" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#7986CD" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BackColor="#eeeeee">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="1200px" />
        <ClientSideEvents PopUp="CalendarInit" CloseUp="CalendarRefresh" />

        <FooterStyle BackColor="#EEEEEE"></FooterStyle>

        <HeaderStyle Wrap="True" BackColor="#7986CD" Font-Names="Roboto !important" ForeColor="White"></HeaderStyle>
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="schedCalendarCallback" ClientInstanceName="schedCalendarCallback" runat="server" Width="100%" Height="100%" OnCallback="schedCalendarCallback_Callback">
                    <SettingsLoadingPanel Enabled="false" />
                    <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Fetching Email....');LoadingPanel.Hide();}" EndCallback="onSchedCalendarEndCallback" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxPageControl ID="ASPxPageControl1" ClientInstanceName="SchedulingPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                                <TabPages>
                                    <dx:TabPage Text="Main">
                                        <ContentCollection>
                                            <dx:ContentControl>

                                                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout2" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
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

                                                            <Paddings PaddingTop="10px"></Paddings>

                                                            <GroupBoxStyle>
                                                                <Caption Font-Bold="true" Font-Size="16" />
                                                            </GroupBoxStyle>
                                                            <Items>
                                                                <dx:LayoutItem ShowCaption="False" ColumnSpan="2">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <div id="calendar" style="padding-bottom: 8px;">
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
                                                                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout3" ClientInstanceName="ScheduleInformation" CssClass="formLayout" UseDefaultPaddings="false" ClientVisible="true" Width="100%" Height="100%">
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
                                                                                                                <dx:ASPxLabel ID="ASPxLabel12" ClientInstanceName="SchedOffice" runat="server" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                        </LayoutItemNestedControlCollection>

                                                                                                        <CaptionSettings Location="Top"></CaptionSettings>

                                                                                                        <CaptionStyle Font-Bold="True" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                                    </dx:LayoutItem>


                                                                                                    <dx:LayoutItem Caption="Preferred Appointment Date " CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                <dx:ASPxLabel ID="ASPxLabel14" ClientInstanceName="PreSchedDate" runat="server" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                        </LayoutItemNestedControlCollection>

                                                                                                        <CaptionSettings Location="Top"></CaptionSettings>

                                                                                                        <CaptionStyle Font-Bold="True" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                                    </dx:LayoutItem>
                                                                                                    <dx:LayoutItem Caption="Appointment Date " CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                <dx:ASPxLabel ID="ASPxLabel13" ClientInstanceName="SchedDate" runat="server" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                        <CaptionSettings Location="Top"></CaptionSettings>

                                                                                                        <CaptionStyle Font-Bold="True" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                                    </dx:LayoutItem>
                                                                                                    <dx:LayoutItem Caption="Appointment Time " CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                <dx:ASPxLabel ID="ASPxLabel16" ClientInstanceName="SchedTime" runat="server" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                        <CaptionSettings Location="Top"></CaptionSettings>

                                                                                                        <CaptionStyle Font-Bold="True" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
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
                                                                                        <dx:ASPxButton ID="ASPxButton12" runat="server" Text="Cancel" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Right" Border-BorderWidth="1" Border-BorderColor="White" ForeColor="#42526e" BackColor="White" HoverStyle-BackColor="#eeeeee" HoverStyle-Font-Underline="true">
                                                                                            <ClientSideEvents Click="onCalendarCancel" />

                                                                                            <HoverStyle BackColor="#EEEEEE" Font-Underline="True"></HoverStyle>

                                                                                            <Border BorderColor="White" BorderWidth="1px"></Border>
                                                                                        </dx:ASPxButton>
                                                                                    </td>

                                                                                    <td>
                                                                                        <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="btnSchedNext" runat="server" Text="Next" CssClass="submitButton" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                                                            <ClientSideEvents Click="onScheduleNextClick" />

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

                                                    <Paddings PaddingLeft="20px"></Paddings>
                                                </dx:ASPxFormLayout>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>
                                    <dx:TabPage Text="Sub">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout4" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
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
                                                                <dx:LayoutItem ShowCaption="False" ColumnSpan="1">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <div class="card">
                                                                                <div class="card-header">
                                                                                    <span class="card-title"></span>
                                                                                </div>

                                                                                <div class="card-content">
                                                                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout5" ClientInstanceName="ScheduleInformation" CssClass="formLayout" UseDefaultPaddings="false" ClientVisible="true" Width="100%" Height="100%">
                                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="768" />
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
                                                                                                                <dx:ASPxLabel ID="ASPxLabel53" Wrap="true" runat="server" Text="Application Information" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                                <dx:ASPxLabel ID="ASPxLabel54" Wrap="True" runat="server" Text="Details for the application appointment." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>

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
                                                                                                                <dx:ASPxLabel ID="ASPxLabel18" Text="Main Office" runat="server" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                        </LayoutItemNestedControlCollection>

                                                                                                        <CaptionSettings Location="Top"></CaptionSettings>

                                                                                                        <CaptionStyle Font-Bold="True" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                                    </dx:LayoutItem>
                                                                                                    <dx:LayoutItem Caption="Preferred Appointment Date " CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                <dx:ASPxLabel ID="ASPxLabel19" ClientInstanceName="Preftxt" runat="server" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                        </LayoutItemNestedControlCollection>

                                                                                                        <CaptionSettings Location="Top"></CaptionSettings>

                                                                                                        <CaptionStyle Font-Bold="True" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                                    </dx:LayoutItem>
                                                                                                    <dx:LayoutItem Caption="Appointment Date " CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                <dx:ASPxLabel ID="ASPxLabel20" runat="server" ClientInstanceName="Sched1" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                        </LayoutItemNestedControlCollection>

                                                                                                        <CaptionSettings Location="Top"></CaptionSettings>

                                                                                                        <CaptionStyle Font-Bold="True" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                                    </dx:LayoutItem>
                                                                                                    <dx:LayoutItem Caption="Appointment Time " CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                <dx:ASPxLabel ID="ASPxLabel21" runat="server" ClientInstanceName="Sched2" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                        </LayoutItemNestedControlCollection>

                                                                                                        <CaptionSettings Location="Top"></CaptionSettings>

                                                                                                        <CaptionStyle Font-Bold="True" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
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
                                                                <dx:LayoutItem ShowCaption="False" ColumnSpan="2">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxCallbackPanel ID="SchedOPSGridCallback" ClientInstanceName="SchedOPSGridCallback" runat="server" Paddings-PaddingLeft="0" Paddings-PaddingRight="0" OnCallback="SchedOPSGridCallback_Callback">
                                                                                <SettingsLoadingPanel Enabled="false" />
                                                                                <ClientSideEvents EndCallback="SchedOPSEndCallback" />

                                                                                <Paddings PaddingLeft="0px" PaddingRight="0px"></Paddings>
                                                                                <PanelCollection>
                                                                                    <dx:PanelContent>
                                                                                        <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout6" ClientInstanceName="ASPxFormLayout6" Width="100%" UseDefaultPaddings="false" Paddings-PaddingLeft="0" Paddings-PaddingRight="0">
                                                                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="768" />
                                                                                            <Items>
                                                                                                <dx:LayoutGroup Caption="ORDER OF PAYMENT SLIP" ColCount="1" GroupBoxDecoration="None" Paddings-Padding="0">
                                                                                                    <Paddings Padding="0px"></Paddings>

                                                                                                    <GroupBoxStyle>
                                                                                                        <Caption Font-Bold="true" Font-Size="13" CssClass="groupCaption" />
                                                                                                    </GroupBoxStyle>
                                                                                                    <Items>
                                                                                                        <dx:LayoutItem ShowCaption="False" CaptionStyle-Font-Size="Medium" CaptionStyle-Font-Bold="true">
                                                                                                            <LayoutItemNestedControlCollection>
                                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                                    <dx:ASPxGridView ID="SchedOPSGrid" ClientInstanceName="SchedOPSGrid" runat="server" KeyFieldName="ID" AutoGenerateColumns="false" OnDataBinding="SchedOPSGrid_DataBinding" OnCustomUnboundColumnData="SchedOPSGrid_CustomUnboundColumnData" OnDataBound="SchedOPSGrid_DataBound">
                                                                                                                        <SettingsLoadingPanel ShowImage="false" Mode="Disabled" />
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
                                                                                                                                <Image ToolTip="Remove from list"></Image>

                                                                                                                                <Styles>
                                                                                                                                    <Style CssClass="red-text" Font-Size="Large"></Style>
                                                                                                                                </Styles>
                                                                                                                            </DeleteButton>
                                                                                                                            <EditButton Text="&#xf044;" Image-ToolTip="Edit Quantity">
                                                                                                                                <Image ToolTip="Edit Quantity"></Image>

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
                                                                                                                            <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="Solid" Border-BorderColor="#dfdfdf" Border-BorderWidth="1" BackColor="#f8f9fa" ForeColor="Black"></Header>
                                                                                                                            <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid">
                                                                                                                                <BorderBottom BorderStyle="Solid"></BorderBottom>
                                                                                                                            </Cell>
                                                                                                                            <FocusedRow BackColor="#f8f9fa" ForeColor="Black"></FocusedRow>
                                                                                                                            <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                                                                                        </Styles>
                                                                                                                        <SettingsPager Position="Bottom" AlwaysShowPager="false" Mode="ShowAllRecords" PageSize="20">
                                                                                                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                                                        </SettingsPager>
                                                                                                                        <SettingsEditing Mode="EditForm" EditFormColumnCount="4"></SettingsEditing>
                                                                                                                        <Columns>
                                                                                                                            <dx:GridViewBandColumn Caption="ORDER OF PAYMENT SLIP" HeaderStyle-Font-Size="Medium">
                                                                                                                                <HeaderStyle Font-Size="Medium"></HeaderStyle>
                                                                                                                                <Columns>
                                                                                                                                    <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" VisibleIndex="1" Visible="false" EditFormSettings-Visible="False">
                                                                                                                                        <EditFormSettings Visible="False"></EditFormSettings>
                                                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                                                    <dx:GridViewDataTextColumn FieldName="ITEM_DESC" Caption="DESCRIPTION" VisibleIndex="2" EditFormSettings-Visible="True" EditFormSettings-CaptionLocation="Top">
                                                                                                                                        <EditFormSettings Visible="True" CaptionLocation="Top"></EditFormSettings>

                                                                                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                                                    <dx:GridViewDataTextColumn FieldName="FEE" Caption="ITEM FEE" VisibleIndex="3" Visible="true" EditFormSettings-Visible="False">
                                                                                                                                        <EditFormSettings Visible="False"></EditFormSettings>

                                                                                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                                                    <dx:GridViewDataTextColumn FieldName="QTY" VisibleIndex="4" Caption="QTY" EditFormSettings-Visible="True" EditFormSettings-CaptionLocation="Top">
                                                                                                                                        <EditFormSettings Visible="True" CaptionLocation="Top"></EditFormSettings>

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

                                                                                                            <CaptionStyle Font-Bold="True" Font-Size="Medium"></CaptionStyle>
                                                                                                        </dx:LayoutItem>
                                                                                                    </Items>
                                                                                                </dx:LayoutGroup>
                                                                                            </Items>

                                                                                            <Paddings PaddingLeft="0px" PaddingRight="0px"></Paddings>
                                                                                        </dx:ASPxFormLayout>
                                                                                    </dx:PanelContent>
                                                                                </PanelCollection>
                                                                            </dx:ASPxCallbackPanel>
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
                                                                                            <ClientSideEvents Click="onSchedBackClick" />
                                                                                            <HoverStyle BackColor="#EEEEEE" Font-Underline="True"></HoverStyle>
                                                                                            <Border BorderColor="White" BorderWidth="1px"></Border>
                                                                                        </dx:ASPxButton>
                                                                                    </td>
                                                                                    <td>
                                                                                        <dx:ASPxButton ID="ASPxButton6" ClientInstanceName="btnSubmitApplication" CssClass="submitButton" runat="server" Text="SUBMIT APPLICATION" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                                                            <ClientSideEvents Click="onSubmitApplicationClick" />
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

                                                        <dx:LayoutGroup ColCount="3" RowSpan="3" GroupBoxDecoration="None" UseDefaultPaddings="false" VerticalAlign="Bottom">
                                                            <GroupBoxStyle>
                                                                <Caption Font-Bold="true" Font-Size="16" />
                                                            </GroupBoxStyle>
                                                            <Items>
                                                                <dx:LayoutItem Name="layoutEvaluated" ShowCaption="False" HorizontalAlign="Center" RowSpan="3" ColumnSpan="3">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxRoundPanel ID="trainingcourse" ClientInstanceName="controlEvaluated" runat="server" Width="100%" AllowCollapsingByHeaderClick="true" Font-Size="13" Font-Bold="true" ShowCollapseButton="true" ShowHeader="false" BackColor="#ebebf2" ClientVisible="false">
                                                                                <PanelCollection>
                                                                                    <dx:PanelContent>
                                                                                        <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout7" CssClass="formLayout">
                                                                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                                                                                            <Items>
                                                                                                <dx:LayoutItem ShowCaption="False">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <div class="center-align">
                                                                                                                <i class="fa fa-check-circle" style="color: red; font-size: 32px"></i>
                                                                                                                <dx:ASPxLabel ID="ASPxLabel7" ClientInstanceName="lblEvaluated" Text="APPLICATION EVALUATED" runat="server" Font-Size="Larger" Font-Bold="true" ClientVisible="true" Font-Names="Roboto !important"></dx:ASPxLabel>
                                                                                                            </div>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                </dx:LayoutItem>
                                                                                            </Items>
                                                                                        </dx:ASPxFormLayout>
                                                                                    </dx:PanelContent>
                                                                                </PanelCollection>
                                                                            </dx:ASPxRoundPanel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                            </Items>
                                                        </dx:LayoutGroup>
                                                    </Items>
                                                    <Paddings PaddingLeft="20px"></Paddings>
                                                </dx:ASPxFormLayout>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>
                                </TabPages>
                                <ActiveTabStyle BackColor="#E2E2E2" Font-Bold="True"></ActiveTabStyle>
                            </dx:ASPxPageControl>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
    <%-- TIMER --%>
    <dx:ASPxTimer ID="ASPxTimer1" runat="server" Interval="300000" ClientInstanceName="AutoRefresh">
        <ClientSideEvents Tick="RefreshGrid"></ClientSideEvents>
    </dx:ASPxTimer>

    <%-- POPUP MESSAGE --%>
    <dx:ASPxPopupControl ID="MessageControl" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="MessageControl" ShowFooter="true"
        ShowCloseButton="true"
        HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" ShowHeader="false" BorderTop-BorderColor="#007BFF" BorderTop-BorderWidth="5" FooterStyle-BackColor="White">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="450px" />
        <ClientSideEvents PopUp="MessageControlpopup" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout21" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                            <Paddings PaddingTop="10px"></Paddings>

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

                                    <Paddings PaddingTop="10px"></Paddings>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" Width="80%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="ASPxLabel23" Wrap="True" runat="server" Text="Are you sure?" Font-Bold="true" Font-Size="X-Large"></dx:ASPxLabel>
                                            <dx:ASPxLabel ID="ASPxLabel25" ClientInstanceName="popupMessage" Wrap="True" runat="server" Text="------" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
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

        <FooterStyle BackColor="White"></FooterStyle>

        <HeaderStyle Wrap="True" BackColor="#17A2B8" Font-Names="Roboto Regular" ForeColor="White">
            <Paddings PaddingTop="5px" PaddingBottom="5px"></Paddings>
        </HeaderStyle>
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
                                                    <dx:ASPxButton ID="txtCancel" ClientInstanceName="txtCancel" runat="server" Text="No" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" BackColor="White" ForeColor="#0052CC" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                        <ClientSideEvents Click="function(s,e){MessageControl.Hide();}" />
                                                    </dx:ASPxButton>
                                                </td>
                                                <td style="padding-left: 10px; padding-top: 12px">
                                                    <dx:ASPxButton ID="popupOK" ClientInstanceName="popupOK" runat="server" Text="Yes" AutoPostBack="false" CssClass="submitButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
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

        <BorderTop BorderColor="#007BFF" BorderWidth="5px"></BorderTop>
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
                    <ClientSideEvents BeginCallback="function(s,e){ SearchLoading.GetItemByName('LoadingCallback').SetVisible(true); }" EndCallback="function(s,e){ SearchLoading.GetItemByName('LoadingCallback').SetVisible(false); }" />
                    <SettingsLoadingPanel Enabled="false" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout runat="server" ClientInstanceName="SearchLoading" ID="ASPxFormLayout16" Width="100%" Paddings-PaddingLeft="10px">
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
                                                            <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="false" />
                                                            <ClientSideEvents CustomButtonClick="onActionButtonClick" />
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
                                                                            <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true"></Styles>
                                                                        </dx:GridViewCommandColumnCustomButton>
                                                                        <dx:GridViewCommandColumnCustomButton ID="ImageUpdateDownload" Text="Download" Visibility="AllDataRows">
                                                                            <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true"></Styles>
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
                                    <dx:LayoutItem ShowCaption="False" Name="LoadingCallback" ClientVisible="false">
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





    <%-- DEPENDENT INFORMATION --%>
    <dx:ASPxPopupControl ID="dependentInformation" runat="server" CloseAction="CloseButton" CloseOnEscape="true" ShowFooter="true" ShowHeader="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="dependentInformation"
        HeaderText="&#xf039; Dependent Information" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#7986CD" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BackColor="#eeeeee">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MinHeight="600px" MaxHeight="100%" MaxWidth="1200px" />
        <ClientSideEvents PopUp="ondependentInformationPopup" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallback ID="UpdateDependentStatusCallback" ClientInstanceName="UpdateDependentStatusCallback" runat="server" OnCallback="UpdateDependentStatusCallback_Callback">
                    <ClientSideEvents EndCallback="function(s,e) { DependentStatusUpdateCallback.PerformCallback(); DependentProfile.Refresh(); }" />
                </dx:ASPxCallback>
                <dx:ASPxCallback ID="UpdateDependentInformationCallback" ClientInstanceName="UpdateDependentInformationCallback" runat="server" OnCallback="UpdateDependentInformationCallback_Callback">
                </dx:ASPxCallback>

                <dx:ASPxCallbackPanel ID="dependentInformationCallback" ClientInstanceName="dependentInformationCallback" runat="server" OnCallback="dependentInformationCallback_Callback">
                    <ClientSideEvents BeginCallback="function(s,e){ DependentSearchLoading.GetItemByName('DependentLoadingCallback').SetVisible(true); }" EndCallback="function(s,e){ DependentSearchLoading.GetItemByName('DependentLoadingCallback').SetVisible(false); }" />
                    <SettingsLoadingPanel Enabled="false" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout20" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                <Items>
                                    <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                                        <Paddings PaddingTop="10px"></Paddings>

                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="16" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem ShowCaption="False" Width="10%" Paddings-PaddingTop="10px" HorizontalAlign="Left" VerticalAlign="Middle">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <img src="../../assets/images/Jira.png" width="70" height="70" />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>

                                                <Paddings PaddingTop="10px"></Paddings>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem ShowCaption="False" Width="90%" VerticalAlign="Middle" HorizontalAlign="Left" Paddings-PaddingRight="30px">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxLabel ID="ASPxLabel28" Wrap="True" runat="server" Text="The details shown are the informations encoded by the Principal/Dependent in the Online System" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                        <dx:ASPxLabel ID="ASPxLabel29" Wrap="True" runat="server" Text="You can customize the details in the Administration section." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>

                                                <Paddings PaddingRight="30px"></Paddings>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                </Items>

                                <Paddings PaddingLeft="20px"></Paddings>
                            </dx:ASPxFormLayout>
                            <dx:ASPxPageControl ID="DependentInformationPageControl" ClientInstanceName="DependentInformationPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-Border-BorderStyle="Solid" ActiveTabStyle-BackColor="White" ActiveTabStyle-Border-BorderColor="White" ActiveTabStyle-BorderBottom-BorderColor="#7986CD" TabStyle-HoverStyle-BackColor="#f8f9fa" ActiveTabStyle-Border-BorderWidth="2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true" EnableTabScrolling="true">
                                <TabPages>
                                    <dx:TabPage Text="Personal Information" Name="DPInformation" TabStyle-Paddings-PaddingLeft="10px">
                                        <TabStyle>
                                            <Paddings PaddingLeft="10px"></Paddings>
                                        </TabStyle>
                                        <ContentCollection>
                                            <dx:ContentControl>

                                                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout17" CssClass="formLayout" Width="100%" Height="100%">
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
                                                                                                <ClientSideEvents Click="onEditClickDependent" />

                                                                                                <HoverStyle BackColor="#858A93"></HoverStyle>

                                                                                                <Border BorderWidth="0px"></Border>

                                                                                                <BorderLeft BorderColor="White"></BorderLeft>
                                                                                            </dx:ASPxButton>
                                                                                        </td>
                                                                                        <td style="padding-right: 10px;">
                                                                                            <dx:ASPxButton ID="ASPxButton18" ClientInstanceName="DependentScrollControl" runat="server" Text="Next &#xf0a9;" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                                                <ClientSideEvents Click="onDepenedentNextClick" />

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


                                                <dx:ASPxPageControl ID="DependentScroll" ClientInstanceName="DependentScroll" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="White" ActiveTabStyle-BorderBottom-BorderColor="#7986CD" ActiveTabStyle-Border-BorderWidth="2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                                                    <TabPages>
                                                        <dx:TabPage Text="Personal Information">
                                                            <ContentCollection>
                                                                <dx:ContentControl>

                                                                    <dx:ASPxFormLayout runat="server" ID="DependentPersonalInformation" Width="100%" Paddings-PaddingLeft="10px">
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                                        <Items>
                                                                            <dx:LayoutGroup ColCount="3" GroupBoxDecoration="None" UseDefaultPaddings="false">
                                                                                <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                                                    <Breakpoints>
                                                                                        <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="1" Name="S" />
                                                                                        <dx:LayoutBreakpoint MaxWidth="768" ColumnCount="1" Name="M" />
                                                                                        <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="3" Name="L" />
                                                                                    </Breakpoints>
                                                                                </GridSettings>
                                                                                <GroupBoxStyle>
                                                                                    <Caption Font-Bold="true" />
                                                                                </GroupBoxStyle>
                                                                                <Items>
                                                                                    <dx:LayoutItem FieldName="LAST_NAME" Caption="Last name" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxTextBox runat="server" ID="ASPxTextBox5" ClientInstanceName="txtlastname" NullText="LastName" NullTextStyle-Font-Italic="true">
                                                                                                    <NullTextStyle Font-Italic="True"></NullTextStyle>
                                                                                                </dx:ASPxTextBox>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>

                                                                                        <CaptionSettings Location="Top"></CaptionSettings>

                                                                                        <CaptionStyle Font-Bold="False" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="FIRST_NAME" Caption="First name" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxTextBox runat="server" ID="ASPxTextBox6" ClientInstanceName="txtlastname" NullText="Firstname" NullTextStyle-Font-Italic="true">
                                                                                                    <NullTextStyle Font-Italic="True"></NullTextStyle>
                                                                                                </dx:ASPxTextBox>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>

                                                                                        <CaptionSettings Location="Top"></CaptionSettings>

                                                                                        <CaptionStyle Font-Bold="False" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="MIDDLE_NAME" Caption="Middle name" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxTextBox runat="server" ID="ASPxTextBox7" ClientInstanceName="txtlastname" NullText="Middlename" NullTextStyle-Font-Italic="true">
                                                                                                    <NullTextStyle Font-Italic="True"></NullTextStyle>
                                                                                                </dx:ASPxTextBox>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>

                                                                                        <CaptionSettings Location="Top"></CaptionSettings>

                                                                                        <CaptionStyle Font-Bold="False" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="DOB" Caption="Birth date" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxDateEdit ID="ASPxDateEdit2" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="dd/MM/yyyy" NullText="Birth Place" NullTextStyle-Font-Italic="true" UseMaskBehavior="true">
                                                                                                    <CalendarProperties>
                                                                                                        <FastNavProperties DisplayMode="Inline" />
                                                                                                    </CalendarProperties>
                                                                                                    <TimeSectionProperties>
                                                                                                        <TimeEditProperties EditFormatString="hh:mm tt" />
                                                                                                    </TimeSectionProperties>
                                                                                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>

                                                                                                    <NullTextStyle Font-Italic="True"></NullTextStyle>

                                                                                                    <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                </dx:ASPxDateEdit>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>

                                                                                        <CaptionSettings Location="Top"></CaptionSettings>

                                                                                        <CaptionStyle Font-Bold="False" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="GENDER" Caption="Sex" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxComboBox ID="DependentGender" ClientInstanceName="DependentGender" ValueType="System.String" runat="server" NullText="Gender" NullTextStyle-Font-Italic="true">
                                                                                                    <Items>
                                                                                                        <dx:ListEditItem Value="MALE" Text="MALE" />
                                                                                                        <dx:ListEditItem Value="FEMALE" Text="FEMALE" />
                                                                                                    </Items>

                                                                                                    <NullTextStyle Font-Italic="True"></NullTextStyle>
                                                                                                </dx:ASPxComboBox>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>

                                                                                        <CaptionSettings Location="Top"></CaptionSettings>

                                                                                        <CaptionStyle Font-Bold="False" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="CIVIL_STATUS" Caption="Civil Status" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxComboBox ID="DependentCivilStatus" ValueType="System.String" ClientInstanceName="DependentCivilStatus" runat="server" NullText="Civil status" NullTextStyle-Font-Italic="true">
                                                                                                    <Items>
                                                                                                        <dx:ListEditItem Value="ANNULLED" Text="ANNULLED" />
                                                                                                        <dx:ListEditItem Value="MARRIED" Text="MARRIED" />
                                                                                                        <dx:ListEditItem Value="OTHERS" Text="OTHERS" />
                                                                                                        <dx:ListEditItem Value="SEPARATED" Text="SEPARATED" />
                                                                                                        <dx:ListEditItem Value="SINGLE" Text="SINGLE" />
                                                                                                        <dx:ListEditItem Value="WIDOWED" Text="WIDOWED" />
                                                                                                    </Items>

                                                                                                    <NullTextStyle Font-Italic="True"></NullTextStyle>
                                                                                                </dx:ASPxComboBox>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>

                                                                                        <CaptionSettings Location="Top"></CaptionSettings>

                                                                                        <CaptionStyle Font-Bold="False" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="CITIZENSHIP_ID" Caption="Citizenship" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxComboBox runat="server" ID="ASPxComboBox3" ClientInstanceName="ASPxComboBox1" Width="100%" DataSourceID="SqlDataSource2" ValueField="COUNTRY_ID" ValueType="System.String" TextField="SHORT_NAME" EnableCallbackMode="true" AllowMouseWheel="false" NullText="Issuance Place" NullTextStyle-Font-Italic="true" DisabledStyle-ForeColor="Black" ClientEnabled="true">

                                                                                                    <NullTextStyle Font-Italic="True"></NullTextStyle>

                                                                                                    <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                    <SettingsLoadingPanel ImagePosition="Top" />

                                                                                                    <DisabledStyle ForeColor="Black"></DisabledStyle>
                                                                                                </dx:ASPxComboBox>
                                                                                                <asp:SqlDataSource runat="server" ID="SqlDataSource2" ConnectionString='<%$ ConnectionStrings:BI_BSI_DB %>' ProviderName='<%$ ConnectionStrings:BI_BSI_DB.ProviderName %>' SelectCommand='SELECT "COUNTRY_ID", "SHORT_NAME" FROM "COUNTRIES" WHERE ("SHORT_NAME" IS NOT NULL) ORDER BY "SHORT_NAME" ASC'></asp:SqlDataSource>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>

                                                                                        <CaptionSettings Location="Top"></CaptionSettings>

                                                                                        <CaptionStyle Font-Bold="False" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="BIRTH_PLACE" Caption="Birth Place" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxTextBox runat="server" ID="ASPxTextBox10" Width="100%" NullText="Birth place" NullTextStyle-Font-Italic="true">
                                                                                                    <NullTextStyle Font-Italic="True"></NullTextStyle>
                                                                                                </dx:ASPxTextBox>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>

                                                                                        <CaptionSettings Location="Top"></CaptionSettings>

                                                                                        <CaptionStyle Font-Bold="False" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem FieldName="RESIDENTIAL_ADDRESS" Caption="Address" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxTextBox runat="server" ID="ASPxTextBox11" Width="100%" NullText="Address" NullTextStyle-Font-Italic="true">
                                                                                                    <NullTextStyle Font-Italic="True"></NullTextStyle>
                                                                                                </dx:ASPxTextBox>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>

                                                                                        <CaptionSettings Location="Top"></CaptionSettings>

                                                                                        <CaptionStyle Font-Bold="False" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                    </dx:LayoutItem>
                                                                                </Items>
                                                                            </dx:LayoutGroup>
                                                                        </Items>

                                                                        <Paddings PaddingLeft="10px"></Paddings>
                                                                    </dx:ASPxFormLayout>
                                                                </dx:ContentControl>
                                                            </ContentCollection>
                                                        </dx:TabPage>
                                                        <dx:TabPage Text="Document Information">
                                                            <ContentCollection>
                                                                <dx:ContentControl>
                                                                    <dx:ASPxCallbackPanel ID="DependentStatusUpdateCallback" ClientInstanceName="DependentStatusUpdateCallback" runat="server" OnCallback="DependentStatusUpdateCallback_Callback">
                                                                        <SettingsLoadingPanel Enabled="false" />
                                                                        <ClientSideEvents BeginCallback="function(s,e){ DependentSearchLoading.GetItemByName('DependentLoadingCallback').SetVisible(true); }" EndCallback="function(s,e){ DependentSearchLoading.GetItemByName('DependentLoadingCallback').SetVisible(false); }" />
                                                                        <PanelCollection>
                                                                            <dx:PanelContent>
                                                                                <dx:ASPxFormLayout runat="server" ID="DependentStatusInformation" ClientInstanceName="DependentStatusInformation" Width="100%" Paddings-PaddingLeft="10px">
                                                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                                                    <Items>
                                                                                        <dx:LayoutGroup ColCount="3" GroupBoxDecoration="None" UseDefaultPaddings="false">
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
                                                                                                <dx:LayoutItem FieldName="PASSPORT_NO" Caption="Passport number" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="ASPxTextBox12" ClientInstanceName="txtlastname" NullText="Passport number" NullTextStyle-Font-Italic="true">
                                                                                                                <NullTextStyle Font-Italic="True"></NullTextStyle>
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>

                                                                                                    <CaptionSettings Location="Top"></CaptionSettings>

                                                                                                    <CaptionStyle Font-Bold="False" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="PASSPORT_ISSUANCE_DATE" Caption="Passport issuance date" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxDateEdit ID="ASPxDateEdit1" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="dd/MM/yyyy" NullText="Birth Place" NullTextStyle-Font-Italic="true" UseMaskBehavior="true">
                                                                                                                <CalendarProperties>
                                                                                                                    <FastNavProperties DisplayMode="Inline" />
                                                                                                                </CalendarProperties>
                                                                                                                <TimeSectionProperties>
                                                                                                                    <TimeEditProperties EditFormatString="hh:mm tt" />
                                                                                                                </TimeSectionProperties>
                                                                                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>

                                                                                                                <NullTextStyle Font-Italic="True"></NullTextStyle>

                                                                                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                            </dx:ASPxDateEdit>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>

                                                                                                    <CaptionSettings Location="Top"></CaptionSettings>

                                                                                                    <CaptionStyle Font-Bold="False" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="PASSPORT_ISSUANCE_PLACE" Caption="Passport issuance place" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxComboBox runat="server" ID="ASPxComboBox2" ClientInstanceName="ASPxComboBox1" Width="100%" DataSourceID="SqlDataSource1" ValueField="COUNTRY_ID" ValueType="System.String" TextField="COUNTRY_NAME" EnableCallbackMode="true" AllowMouseWheel="false" NullText="Issuance Place" NullTextStyle-Font-Italic="true" DisabledStyle-ForeColor="Black" ClientEnabled="true">

                                                                                                                <NullTextStyle Font-Italic="True"></NullTextStyle>

                                                                                                                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                <SettingsLoadingPanel ImagePosition="Top" />

                                                                                                                <DisabledStyle ForeColor="Black"></DisabledStyle>
                                                                                                            </dx:ASPxComboBox>
                                                                                                            <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:BI_BSI_DB %>' ProviderName='<%$ ConnectionStrings:BI_BSI_DB.ProviderName %>' SelectCommand='SELECT "COUNTRY_ID", "COUNTRY_NAME" FROM "COUNTRIES" WHERE ("COUNTRY_NAME" IS NOT NULL) ORDER BY "COUNTRY_NAME" ASC'></asp:SqlDataSource>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>

                                                                                                    <CaptionSettings Location="Top"></CaptionSettings>

                                                                                                    <CaptionStyle Font-Bold="False" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="FATHER_NAME" Caption="Father name" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="ASPxTextBox15" Width="100%" NullText="Father name" NullTextStyle-Font-Italic="true">
                                                                                                                <NullTextStyle Font-Italic="True"></NullTextStyle>
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>

                                                                                                    <CaptionSettings Location="Top"></CaptionSettings>

                                                                                                    <CaptionStyle Font-Bold="False" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="MOTHER_NAME" Caption="Mother name" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="ASPxTextBox16" Width="100%" NullText="Mother name" NullTextStyle-Font-Italic="true">
                                                                                                                <NullTextStyle Font-Italic="True"></NullTextStyle>
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>

                                                                                                    <CaptionSettings Location="Top"></CaptionSettings>

                                                                                                    <CaptionStyle Font-Bold="False" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                                </dx:LayoutItem>
                                                                                                <dx:LayoutItem FieldName="STATUS_DESC" Caption="Application status" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <dx:ASPxTextBox runat="server" ID="ASPxTextBox2" Width="100%" NullText="Application Status" NullTextStyle-Font-Italic="true" ClientReadOnly="true" ForeColor="Red">
                                                                                                                <NullTextStyle Font-Italic="True"></NullTextStyle>
                                                                                                            </dx:ASPxTextBox>
                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                    </LayoutItemNestedControlCollection>

                                                                                                    <CaptionSettings Location="Top"></CaptionSettings>

                                                                                                    <CaptionStyle Font-Bold="False" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                                </dx:LayoutItem>
                                                                                            </Items>
                                                                                        </dx:LayoutGroup>
                                                                                    </Items>

                                                                                    <Paddings PaddingLeft="10px"></Paddings>
                                                                                </dx:ASPxFormLayout>
                                                                            </dx:PanelContent>
                                                                        </PanelCollection>
                                                                    </dx:ASPxCallbackPanel>
                                                                </dx:ContentControl>
                                                            </ContentCollection>
                                                        </dx:TabPage>
                                                    </TabPages>

                                                    <ActiveTabStyle Border-BorderWidth="2px" BackColor="White" Font-Bold="True">
                                                        <BorderBottom BorderColor="#7986CD"></BorderBottom>
                                                    </ActiveTabStyle>
                                                </dx:ASPxPageControl>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>
                                    <dx:TabPage Text="Document Information" Name="DPDInformation">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout22" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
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
                                                                                            <dx:ASPxButton ID="ASPxButton14" runat="server" Text="Edit &#xf040;" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                                                <ClientSideEvents Click="onDependentImageUpdateClick" />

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
                                                <dx:ASPxPageControl ID="DependentDocomentInformationPageControl" ClientInstanceName="DependentDocomentInformationPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-Border-BorderStyle="Solid" ActiveTabStyle-BackColor="White" ActiveTabStyle-Border-BorderColor="White" ActiveTabStyle-BorderBottom-BorderColor="#7986CD" TabStyle-HoverStyle-BackColor="#f8f9fa" ActiveTabStyle-Border-BorderWidth="2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true" EnableTabScrolling="true">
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
                                                                    <dx:ASPxGridView ID="UpdateDependentDocument" ClientInstanceName="UpdateDependentDocument" runat="server" KeyFieldName="ID" AutoGenerateColumns="false" Width="100%" OnDataBinding="UpdateDependentDocument_DataBinding" SettingsCommandButton-ApplyFilterButton-Styles-FocusRectStyle-BackColor="#fafbfc">
                                                                        <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="false" />
                                                                        <ClientSideEvents CustomButtonClick="OnDependentActionClick" />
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
                                                                                        <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true">
                                                                                            <Style ForeColor="#35B86B"></Style>
                                                                                        </Styles>
                                                                                    </dx:GridViewCommandColumnCustomButton>
                                                                                    <dx:GridViewCommandColumnCustomButton ID="DependentDownload" Text="Download" Visibility="AllDataRows">
                                                                                        <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true">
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
                                                                    <dx:ASPxGridView ID="CompliedGridDependent" ClientInstanceName="CompliedGridDependent" runat="server" KeyFieldName="ID" AutoGenerateColumns="False" Width="100%" OnDataBinding="CompliedGridDependent_DataBinding">
                                                                        <%--<Styles>
                                                                            <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" Border-BorderColor="#007BFF" Border-BorderWidth="0" BackColor="#007BFF" ForeColor="White"></Header>
                                                                            <Cell Border-BorderStyle="Solid" BorderBottom-BorderStyle="Solid"></Cell>
                                                                            <FocusedRow BackColor="#fafbfc" ForeColor="Black"></FocusedRow>
                                                                        </Styles>--%>
                                                                        <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="false" />
                                                                        <ClientSideEvents CustomButtonClick="OnDependentActionClick" />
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
                                                                                        <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true">
                                                                                            <Style ForeColor="#35B86B"></Style>
                                                                                        </Styles>
                                                                                    </dx:GridViewCommandColumnCustomButton>
                                                                                    <dx:GridViewCommandColumnCustomButton ID="CompliedDependentDownload" Text="Download" Visibility="AllDataRows">
                                                                                        <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true">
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

                                <ActiveTabStyle Border-BorderColor="White" Border-BorderStyle="Solid" Border-BorderWidth="2px" BackColor="White" Font-Bold="True">
                                    <BorderBottom BorderColor="#7986CD"></BorderBottom>
                                </ActiveTabStyle>

                                <TabStyle>
                                    <HoverStyle BackColor="#F8F9FA"></HoverStyle>
                                </TabStyle>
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
                                            <dx:LayoutItem ShowCaption="False" Name="DependentLoadingCallback" ClientVisible="true" HorizontalAlign="Left" VerticalAlign="Bottom">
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
            </dx:PopupControlContentControl>
        </ContentCollection>

        <FooterStyle BackColor="#EEEEEE"></FooterStyle>

        <HeaderStyle Wrap="True" BackColor="#7986CD" Font-Names="Roboto !important" ForeColor="White"></HeaderStyle>
        <FooterContentTemplate>
            <dx:ASPxFormLayout runat="server" ID="footerFormLayout" Width="100%" ClientInstanceName="DependentFooterAction" ClientVisible="true">
                <Items>
                    <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="false" Paddings-PaddingRight="15px">
                        <Paddings Padding="0" />
                        <Items>
                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" ColumnSpan="1">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="buttonsContainer">
                                            <table>
                                                <tr>
                                                    <td style="padding-right: 8px;">
                                                        <dx:ASPxButton ID="ASPxButton12" runat="server" Text="Cancel" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Right" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                            <ClientSideEvents Click="function(s,e){ dependentInformation.Hide(); }" />
                                                        </dx:ASPxButton>
                                                    </td>
                                                    <td style="padding-right: 10px; padding-bottom: 10px">
                                                        <a class='dropdown-button btn' onclick="" data-beloworigin="true" data-activates='dropdown1' style="background-color: #007BFF; padding-bottom: 5px">EVALUATE &#xf077;</a>

                                                        <div id='dropdown1' class='dropdown-content' style="background-color: transparent">
                                                            <table>
                                                                <tr style="background-color: #007BFF; margin-top: 10px" onmouseover="ChangeBackgroundColor(this)" onmouseout="RestoreBackgroundColor(this)">
                                                                    <td>
                                                                        <dx:ASPxButton ID="DependentApprove" ClientInstanceName="DependentApprove" runat="server" Text="Approve" Font-Bold="false" Font-Names="Roboto !important" AutoPostBack="false" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Left" Border-BorderWidth="0" ForeColor="White" BackColor="Transparent" Paddings-PaddingTop="5px" Width="130px">
                                                                            <ClientSideEvents Click="DependentApprove" />
                                                                        </dx:ASPxButton>
                                                                    </td>
                                                                </tr>
                                                                <tr style="background-color: #007BFF; margin-top: 10px" onmouseover="ChangeBackgroundColor(this)" onmouseout="RestoreBackgroundColor(this)">
                                                                    <td>
                                                                        <dx:ASPxButton ID="DependentDisapprove" ClientInstanceName="DependentDisapprove" runat="server" Text="Recognition" Font-Bold="false" Font-Names="Roboto !important" AutoPostBack="false" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Left" Border-BorderWidth="0" ForeColor="White" BackColor="Transparent" Paddings-PaddingTop="5px" Width="130px">
                                                                            <ClientSideEvents Click="DependentDisapprove" />
                                                                        </dx:ASPxButton>
                                                                    </td>
                                                                </tr>
                                                                <%--  <tr style="background-color: #007BFF; margin-top: 10px" onmouseover="ChangeBackgroundColor(this)" onmouseout="RestoreBackgroundColor(this)">
                                                                    <td>
                                                                        <dx:ASPxButton ID="DependentPending" ClientInstanceName="DependentPending" runat="server" Text="Pending" Font-Bold="false" Font-Names="Roboto !important" AutoPostBack="false" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Left" Border-BorderWidth="0" ForeColor="White" BackColor="Transparent" Paddings-PaddingTop="5px" Width="130px">
                                                                            <ClientSideEvents Click="DependentPending" />
                                                                        </dx:ASPxButton>
                                                                    </td>
                                                                </tr>--%>
                                                            </table>
                                                        </div>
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



    <%-- DEPENDENT CERT FILE INFORMATION --%>
    <dx:ASPxPopupControl ID="filePictureEditDependent" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="false" ShowFooter="true"
        PopupHorizontalAlign="Center" PopupVerticalAlign="Above" ClientInstanceName="filePictureEditDependent"
        HeaderText="&#xf039; Picture Information" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#7986CD" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BackColor="#eeeeee">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="800px" />
        <ClientSideEvents PopUp="function(s,e) { editimageCallbackDependent.PerformCallback(DependentID); }" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="editimageCallbackDependent" ClientInstanceName="editimageCallbackDependent" runat="server" OnCallback="editimageCallbackDependent_Callback">
                    <ClientSideEvents BeginCallback="function(s,e){ SearchLoadingDependent.GetItemByName('LoadingCallbackDependent').SetVisible(true); }" EndCallback="function(s,e){ SearchLoadingDependent.GetItemByName('LoadingCallbackDependent').SetVisible(false); }" />
                    <SettingsLoadingPanel Enabled="false" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout runat="server" ClientInstanceName="SearchLoadingDependent" ID="ASPxFormLayout18" Width="100%" Paddings-PaddingLeft="10px">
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
                                                        <dx:ASPxLabel ID="ASPxLabel32" runat="server" Text="Latest Image for IPCR" ForeColor="#525252" Font-Size="1.01em" Font-Bold="false" Font-Names="Roboto, FontAwesome !important"></dx:ASPxLabel>
                                                        <dx:ASPxBinaryImage ID="ClientBinaryImageDependent" ClientInstanceName="ClientBinaryImageDependent" Width="200" Height="200" ShowLoadingImage="true" runat="server" ClientReadOnly="true">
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
                                                        <dx:ASPxLabel ID="ASPxLabel33" runat="server" Text="Image/Picture Uploaded" ForeColor="#525252" Font-Size="1.01em" Font-Bold="false" Font-Names="Roboto, FontAwesome !important"></dx:ASPxLabel>
                                                        <dx:ASPxGridView ID="UpdateImageGridviewDependent" ClientInstanceName="UpdateImageGridviewDependent" runat="server" AutoGenerateColumns="False" Width="100%" OnDataBinding="UpdateImageGridviewDependent_DataBinding">
                                                            <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                            <ClientSideEvents CustomButtonClick="OnDependentActionClick" />
                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                            <Settings ColumnMinWidth="90" />
                                                            <SettingsPopup>
                                                                <HeaderFilter Height="350" Width="250" />
                                                            </SettingsPopup>
                                                            <SettingsSearchPanel CustomEditorID="txtSearch2" Delay="1000" />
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
                                                            <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="false" />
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
                                                                        <dx:GridViewCommandColumnCustomButton ID="ImageUpdatePreviewDependent" Text="Preview" Visibility="AllDataRows">
                                                                            <Styles Style-ForeColor="#35B86B">
                                                                                <Style ForeColor="#35B86B"></Style>
                                                                            </Styles>
                                                                        </dx:GridViewCommandColumnCustomButton>
                                                                        <dx:GridViewCommandColumnCustomButton ID="ImageUpdateDownloadDependent" Text="Download" Visibility="AllDataRows">
                                                                            <Styles Style-ForeColor="#35B86B">
                                                                                <Style ForeColor="#35B86B"></Style>
                                                                            </Styles>
                                                                        </dx:GridViewCommandColumnCustomButton>
                                                                    </CustomButtons>
                                                                </dx:GridViewCommandColumn>
                                                            </Columns>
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
                                                <dx:ASPxUploadControl ID="ASPxUploadControl4" runat="server" AutoStartUpload="true" OnFileUploadComplete="ASPxUploadControl4_FileUploadComplete"
                                                    Paddings-PaddingTop="8px" Paddings-PaddingBottom="8px"
                                                    ShowProgressPanel="true">
                                                    <ClientSideEvents FileUploadComplete="ImageUploadFileCompleteDependent" FilesUploadStart="ImageUploadStart" />
                                                    <ValidationSettings
                                                        AllowedFileExtensions=".png,.jpg,.jpeg" NotAllowedFileExtensionErrorText="Please upload only IMAGE file.">
                                                    </ValidationSettings>
                                                    <AdvancedModeSettings EnableMultiSelect="false" EnableFileList="false" EnableDragAndDrop="True" />

                                                    <Paddings PaddingTop="8px" PaddingBottom="8px"></Paddings>
                                                </dx:ASPxUploadControl>
                                                <dx:ASPxLabel ID="ASPxLabel34" runat="server" ClientInstanceName="UploadtxtVisible" ClientVisible="false" ForeColor="Red" Font-Size=".91em" Font-Bold="true" Font-Names="Roboto !important"></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>

                                        <CaptionSettings Location="Top"></CaptionSettings>

                                        <CaptionStyle Font-Bold="True" Font-Size="Medium"></CaptionStyle>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ShowCaption="False" Name="LoadingCallbackDependent" ClientVisible="false">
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

        <HeaderStyle Wrap="True" BackColor="#7986CD" Font-Names="Roboto Regular" ForeColor="White"></HeaderStyle>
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
                                                <ClientSideEvents Click="onImageUpdateSubmitDependent" />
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





    <%-- APPLICATION LOGS --%>
    <dx:ASPxPopupControl ID="ApplicationLogs" runat="server" CloseAction="OuterMouseClick" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="ApplicationLogs"
        ShowFooter="true"
        ShowCloseButton="true"
        FooterStyle-Paddings-PaddingTop="5px"
        FooterText="Bureau of Immigration © 2022 | Version 1.0.0"
        FooterStyle-HorizontalAlign="Center"
        FooterStyle-Font-Names="Roboto !important" FooterStyle-ForeColor="Black"
        FooterStyle-BackColor="White" FooterStyle-Border-BorderColor="White"
        BorderTop-BorderColor="#007BFF" BorderTop-BorderWidth="5"
        HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" ShowHeader="false">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="600px" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout27" CssClass="formLayout" Paddings-PaddingLeft="20px">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                            <Paddings PaddingTop="10px"></Paddings>

                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Left" Width="10%" VerticalAlign="Middle" ClientVisible="false">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <img src="../../assets/images/Jira.png" width="40" height="40" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="left" Width="90%" VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="ASPxLabel39" Wrap="true" runat="server" Text="Application Information" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Left" Paddings-PaddingRight="30px" ColumnSpan="1">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="ASPxLabel42" Wrap="True" runat="server" Text="View all the information regarding the Application." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>

                                    <Paddings PaddingRight="30px"></Paddings>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>

                    <Paddings PaddingLeft="20px"></Paddings>
                </dx:ASPxFormLayout>
                <dx:ASPxPageControl ID="ASPxPageControl3" ClientInstanceName="ApplicationLogsControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-Border-BorderStyle="Solid" ActiveTabStyle-BackColor="White" ActiveTabStyle-Border-BorderColor="White" ActiveTabStyle-BorderBottom-BorderColor="#7986CD" TabStyle-HoverStyle-BackColor="#f8f9fa" ActiveTabStyle-Border-BorderWidth="2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true" EnableTabScrolling="true" Paddings-PaddingLeft="30px">
                    <TabPages>
                        <dx:TabPage Text="Authority">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="ApplicationDetailsForm" CssClass="formLayout">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                        <Items>
                                            <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true">
                                                <GroupBoxStyle>
                                                    <Caption Font-Bold="true" Font-Size="16" />
                                                </GroupBoxStyle>
                                                <Items>
                                                    <dx:LayoutItem ShowCaption="False">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <ul class="collapsible">
                                                                    <li>
                                                                        <div class="collapsible-header">
                                                                            <p>&#xf067; <span style="font-family: Roboto !important;">Evaluator</span></p>
                                                                        </div>
                                                                        <div class="collapsible-body">
                                                                            <p>
                                                                                <dx:ASPxLabel ID="ASPxLabel41" ClientInstanceName="Evaluationtxt" Wrap="True" runat="server" Font-Bold="false" Font-Size="Small" Font-Names="Roboto !important"></dx:ASPxLabel>
                                                                            </p>
                                                                        </div>
                                                                    </li>
                                                                    <li>
                                                                        <div class="collapsible-header">
                                                                            <p>&#xf067; <span style="font-family: Roboto !important;">Reviewer</span></p>
                                                                        </div>
                                                                        <div class="collapsible-body">
                                                                            <p>
                                                                                <dx:ASPxLabel ID="ASPxLabel43" ClientInstanceName="Reviewingtxt" Wrap="True" runat="server" Font-Bold="false" Font-Size="Small" Font-Names="Roboto !important"></dx:ASPxLabel>
                                                                            </p>
                                                                        </div>
                                                                    </li>
                                                                    <li>
                                                                        <div class="collapsible-header">
                                                                            <p>&#xf067; <span style="font-family: Roboto !important;">Recommending</span></p>
                                                                        </div>
                                                                        <div class="collapsible-body">
                                                                            <p>
                                                                                <dx:ASPxLabel ID="ASPxLabel44" ClientInstanceName="Recommendingtxt" Wrap="True" runat="server" Font-Bold="false" Font-Size="Small" Font-Names="Roboto !important"></dx:ASPxLabel>
                                                                            </p>
                                                                        </div>
                                                                    </li>
                                                                    <li>
                                                                        <div class="collapsible-header">
                                                                            <p>&#xf067; <span style="font-family: Roboto !important;">Approval</span></p>
                                                                        </div>
                                                                        <div class="collapsible-body">
                                                                            <p>
                                                                                <dx:ASPxLabel ID="ASPxLabel45" ClientInstanceName="Approvaltxt" Wrap="True" runat="server" Font-Bold="false" Font-Size="Small" Font-Names="Roboto !important"></dx:ASPxLabel>
                                                                            </p>
                                                                        </div>
                                                                    </li>
                                                                </ul>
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
                        <dx:TabPage Text="Action">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout29" CssClass="formLayout" ClientVisible="true" UseDefaultPaddings="false" Width="100%" Paddings-PaddingLeft="20px">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                        <Items>
                                            <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="false">
                                                <GroupBoxStyle>
                                                    <Caption Font-Bold="true" Font-Size="13" />
                                                </GroupBoxStyle>
                                                <Items>
                                                    <dx:LayoutItem ShowCaption="False">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <div class="card-content">
                                                                    <div style="overflow: auto; max-height: 390px; width: 100%; overflow-x: auto">
                                                                        <dx:ASPxCallbackPanel ID="commentRefresh" ClientInstanceName="commentRefresh" runat="server" OnCallback="commentRefresh_Callback">
                                                                            <ClientSideEvents BeginCallback="function(s,e){ ApplicationDetailsLoading.GetItemByName('DetailsLoadingCallback').SetVisible(true); }" EndCallback="function(s,e){ ApplicationDetailsLoading.GetItemByName('DetailsLoadingCallback').SetVisible(false); }" />

                                                                            <SettingsLoadingPanel Enabled="false" />
                                                                            <PanelCollection>
                                                                                <dx:PanelContent>
                                                                                    <asp:DataList ID="CommentList" Visible="true" runat="server" ItemStyle-Wrap="true" OnDataBinding="CommentList_DataBinding">
                                                                                        <ItemStyle Wrap="True"></ItemStyle>
                                                                                        <ItemTemplate>
                                                                                            <div style="padding: 0px;">
                                                                                                <div class="card">
                                                                                                    <table class="card-content templateTable" style="border: none; width: 100%;">
                                                                                                        <tr>
                                                                                                            <td style="border: none;"><%--&#xf2bc;--%><span style="border: none; padding: 5px 5px; font-weight: bold; text-align: left; font-size: 1em; font-family: Roboto !important"><%# Eval("REFERENCE_NO") %></span>
                                                                                                            </td>
                                                                                                        </tr>
                                                                                                        <tr>
                                                                                                            <td style="border: none;"><%--&#xf06a;--%> <span style="border: none; padding: 5px 5px; text-align: left; font-size: .81em; font-family: Roboto !important"><%# Eval("ACT_TAKEN") %></span>
                                                                                                            </td>
                                                                                                        </tr>
                                                                                                        <tr>
                                                                                                            <td style="border: none;"><%--&#xf1f9;--%> <span style="border: none; padding: 5px 5px; text-align: left; font-size: .81em; font-family: Roboto !important"><%# Eval("FULLNAME") %></span>
                                                                                                            </td>
                                                                                                            <td style="border: none; padding: 5px 5px; text-align: right; font-size: .81em; font-family: Roboto !important"><%# Eval("ACTION_DATE")%>
                                                                                                            </td>
                                                                                                        </tr>
                                                                                                    </table>
                                                                                                </div>
                                                                                            </div>
                                                                                        </ItemTemplate>
                                                                                    </asp:DataList>
                                                                                </dx:PanelContent>
                                                                            </PanelCollection>
                                                                        </dx:ASPxCallbackPanel>
                                                                    </div>
                                                                </div>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>
                                                    </dx:LayoutItem>
                                                </Items>
                                            </dx:LayoutGroup>
                                        </Items>

                                        <Paddings PaddingLeft="20px"></Paddings>
                                    </dx:ASPxFormLayout>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                    </TabPages>
                </dx:ASPxPageControl>
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout30" ClientInstanceName="ApplicationDetailsLoading" Width="100%">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                    <Items>
                        <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="true">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" Name="DetailsLoadingCallback" ClientVisible="true" HorizontalAlign="Left" VerticalAlign="Bottom">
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
            </dx:PopupControlContentControl>
        </ContentCollection>

        <BorderTop BorderColor="#007BFF" BorderWidth="5px"></BorderTop>
    </dx:ASPxPopupControl>


    <%-- POPUP NO SLOT --%>
    <dx:ASPxPopupControl ID="ASPxPopupControl2" runat="server" CloseAction="OuterMouseClick" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="PickSlot" ShowFooter="true"
        ShowCloseButton="true"
        HeaderText="&#xf0c9; Application Action" ShowHeader="false" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#007BFF" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BorderTop-BorderColor="White" Border-BorderColor="White" Border-BorderWidth="2">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="400px" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout34" CssClass="formLayout" Width="100%" Height="100%" Paddings-PaddingLeft="5px">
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
                                                <i class="fa fa-exclamation-circle" style="color: orange; font-size: 42px"></i>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingLeft="10px" Paddings-PaddingTop="5px" VerticalAlign="Middle" HorizontalAlign="Center">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="center-align">
                                                <dx:ASPxLabel ID="ASPxLabel65" runat="server" Text="Appointment date required" Font-Bold="false" Font-Size="X-Large" Font-Names="Roboto !important"></dx:ASPxLabel>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingLeft="10px" Paddings-PaddingTop="10px" VerticalAlign="Middle" HorizontalAlign="Center">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="center-align">
                                                <dx:ASPxLabel ID="ASPxLabel58" runat="server" Text="Please select a valid date to proceed." Font-Bold="false" Font-Size="Medium" ForeColor="GrayText" Font-Names="Roboto !important"></dx:ASPxLabel>
                                                <dx:ASPxLabel ID="ASPxLabel68" runat="server" Text="Contact MISD if the error persist." Font-Bold="false" Font-Size="Medium" ForeColor="GrayText" Font-Names="Roboto !important"></dx:ASPxLabel>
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
                            <dx:LayoutItem ShowCaption="False" VerticalAlign="Middle" HorizontalAlign="Center" Paddings-PaddingLeft="10px">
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


    <%-- POPUP --%>
    <dx:ASPxPopupControl ID="popupMessageControl" runat="server" CloseAction="OuterMouseClick" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="popupMessageControl" ShowFooter="true"
        ShowCloseButton="true"
        HeaderText="&#xf0c9; Application Action" ShowHeader="false" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#007BFF" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BorderTop-BorderColor="White" Border-BorderColor="White" Border-BorderWidth="2">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="400px" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout32" CssClass="formLayout" Width="100%" Height="100%" Paddings-PaddingLeft="5px">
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
                                                <i class="fa fa-warning" style="color: red; font-size: 36px"></i>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingLeft="10px" Paddings-PaddingTop="5px" VerticalAlign="Middle" HorizontalAlign="Center">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="center-align">
                                                <dx:ASPxLabel ID="ASPxLabel56" runat="server" Text="Something went wrong" Font-Bold="false" Font-Size="X-Large" Font-Names="Roboto !important"></dx:ASPxLabel>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingLeft="10px" Paddings-PaddingTop="10px" VerticalAlign="Middle" HorizontalAlign="Center">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="center-align">
                                                <dx:ASPxLabel ID="ASPxLabel64" runat="server" Text="Exceeded allotted evaluation time. Please go re-evaluate the application." Font-Bold="false" Font-Size="Medium" ForeColor="GrayText" Font-Names="Roboto !important"></dx:ASPxLabel>
                                                <dx:ASPxLabel ID="ASPxLabel66" runat="server" Text="Contact MISD if the error persist." Font-Bold="false" Font-Size="Medium" ForeColor="GrayText" Font-Names="Roboto !important"></dx:ASPxLabel>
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
                            <dx:LayoutItem ShowCaption="False" VerticalAlign="Middle" HorizontalAlign="Center" Paddings-PaddingLeft="10px">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="buttonsContainer">
                                            <table>
                                                <tr>
                                                    <td>
                                                        <dx:ASPxButton ID="popupOK" runat="server" Text="okay" AutoPostBack="false" CssClass="submitButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                            <ClientSideEvents Click="function(s,e){popupMessageControl.Hide();}" />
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


    <%-- POPUP DECLINE --%>
    <dx:ASPxPopupControl ID="popupComplianceApprove" runat="server" CloseAction="None" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="popupComplianceApprove" ShowFooter="false"
        ShowCloseButton="true"
        HeaderText="&#xf0c9; Application Action" ShowHeader="false" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#007BFF" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important"
        AllowDragging="True" PopupAnimationType="Slide" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BorderTop-BorderColor="White" Border-BorderColor="White" Border-BorderWidth="2">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowTop" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="450px" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout35" CssClass="formLayout" Width="100%" Height="100%">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingLeft="10px" VerticalAlign="Middle" HorizontalAlign="Left">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="center-align">
                                                <i class="fa fa-warning" style="color: red; font-size: 20px; vertical-align: top"><span style="color: dimgray; font-family: Roboto !important; margin-left: 5px; font-size: 24px;">Approve Application?</span></i>
                                                <dx:ASPxLabel ID="ASPxLabel17" Text="" runat="server" Font-Bold="false" Font-Size="Large" ForeColor="GrayText" Font-Names="Roboto !important"></dx:ASPxLabel>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>

                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingLeft="10px" VerticalAlign="Middle" HorizontalAlign="Left">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="align-justify">
                                                <dx:ASPxLabel ID="ASPxLabel59" Text="This application has a pending compliance. Please make sure the documents are all compliant with the requirements." runat="server" Font-Bold="false" Font-Size="Medium" ForeColor="GrayText" Font-Names="Roboto !important"></dx:ASPxLabel>
                                            </div>
                                            <div class="align-justify" style="margin-top: 10px">
                                                <dx:ASPxLabel ID="ASPxLabel60" Text=" Press okay to proceed with the process." runat="server" Font-Bold="false" Font-Size="Medium" ForeColor="GrayText" Font-Names="Roboto !important"></dx:ASPxLabel>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" VerticalAlign="Middle" HorizontalAlign="Right" Paddings-PaddingTop="40px">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <table>
                                                <tr>
                                                    <td style="padding-right: 10px">
                                                        <dx:ASPxButton ID="ASPxButton4" ClientInstanceName="tblCancel" runat="server" Text="Back" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Right" Border-BorderWidth="1" Border-BorderColor="White" ForeColor="#42526e" BackColor="White" HoverStyle-BackColor="#eeeeee">
                                                            <ClientSideEvents Click="function(s,e){popupComplianceApprove.Hide();}" />
                                                        </dx:ASPxButton>
                                                    </td>
                                                    <td>
                                                        <dx:ASPxButton ID="popupOK" runat="server" Text="Approve" Font-Bold="false" AutoPostBack="false" CssClass="submitButton overrideButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" BackColor="Red" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="Red" Font-Names="Roboto !important">
                                                            <ClientSideEvents Click="ComplianceApprovalClick" />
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
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>



    <%-- POPUP NO SLOT --%>
    <dx:ASPxPopupControl ID="Updated" runat="server" CloseAction="OuterMouseClick" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="Updated" ShowFooter="true"
        ShowCloseButton="true"
        HeaderText="&#xf0c9; Application Action" ShowHeader="false" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#007BFF" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BorderTop-BorderColor="White" Border-BorderColor="White" Border-BorderWidth="2">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="400px" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout36" CssClass="formLayout" Width="100%" Height="100%" Paddings-PaddingLeft="5px">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" Name="Warning" Paddings-PaddingLeft="10px" VerticalAlign="Middle" HorizontalAlign="Center">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="center-align">
                                                <i class="fa fa-times-circle" style="color: red; font-size: 42px"></i>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingLeft="10px" Paddings-PaddingTop="5px" VerticalAlign="Middle" HorizontalAlign="Center">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="center-align">
                                                <dx:ASPxLabel ID="ASPxLabel63" ClientInstanceName="txtUpdatedPayment" Text="Pending application" runat="server" Font-Bold="false" Font-Size="X-Large" Font-Names="Roboto !important"></dx:ASPxLabel>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingLeft="10px" Paddings-PaddingTop="10px" VerticalAlign="Middle" HorizontalAlign="Center">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="center-align">
                                                <dx:ASPxLabel ID="ASPxLabel69" runat="server" Text="Please evaluate the clients dependent to proceed." Font-Bold="false" Font-Size="Medium" ForeColor="GrayText" Font-Names="Roboto !important" ClientVisible="true"></dx:ASPxLabel>
                                                <dx:ASPxLabel ID="ASPxLabel70" runat="server" Text="Contact MISD if the error persist." Font-Bold="false" Font-Size="Medium" ForeColor="GrayText" Font-Names="Roboto !important"></dx:ASPxLabel>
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
                            <dx:LayoutItem ShowCaption="False" VerticalAlign="Middle" HorizontalAlign="Center" Paddings-PaddingLeft="10px">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="buttonsContainer">
                                            <table>
                                                <tr>
                                                    <td>
                                                        <dx:ASPxButton ID="popupOK" runat="server" Text="okay" AutoPostBack="false" CssClass="submitButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                            <ClientSideEvents Click="function(s,e){Updated.Hide();}" />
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

    <%--DRVSS CODES/RA 9225 UPDATE START--%>
    <dx:ASPxCallbackPanel runat="server" ID="sendrecordsrequest" ClientInstanceName="sendrecordsrequest" OnCallback="sendrecordsrequest_Callback">
        <ClientSideEvents EndCallback='function(){ alert(hfselectedid.Get("alertext")); window.open("../../ra9225/document-requests.aspx", "_blank"); }' />
        <PanelCollection>
            <dx:PanelContent>
    <dx:ASPxHiddenField runat="server" ID="hfselectedid" ClientInstanceName="hfselectedid"></dx:ASPxHiddenField>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
    <dx:ASPxPopupControl ID="ppcdrvss" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="ppcdrvss" ShowFooter="true"
        ShowCloseButton="true"
        HeaderText="Application Action" ShowHeader="true" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#007BFF" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" ShowOnPageLoad="false">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="450px" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout37" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                            <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                            </GridSettings>

                            <Paddings PaddingTop="10px"></Paddings>

                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" Width="20%" VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <%--<i class='fa fa-id-badge blue-color'></i>--%>
                                            <img src="../../assets/images/search.png" width="50" height="50" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" Width="80%" VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="ASPxLabel67" runat="server" Text="Records Verification:" Font-Bold="true" Font-Size="Large"></dx:ASPxLabel>
                                            <dx:ASPxLabel ID="ASPxLabel71" runat="server" Text="Send a request to verify if the applicant has records within the bureau?" Font-Bold="false" Font-Size="Medium" ForeColor="GrayText" Font-Names="Roboto !important"></dx:ASPxLabel>
                                            <dx:ASPxLabel ID="ASPxLabel72" runat="server" Text="" Font-Bold="true" Font-Size="Large" ClientVisible="false"></dx:ASPxLabel>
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
        <HeaderStyle Wrap="True" BackColor="#007BFF" Font-Names="Roboto !important" ForeColor="White"></HeaderStyle>
        <FooterContentTemplate>
            <dx:ASPxFormLayout runat="server" Width="100%" CssClass="clearPaddings">
                <Styles LayoutItem-CssClass="clearPaddings" LayoutGroup-CssClass="clearPaddings" />
                <Items>
                    <dx:LayoutGroup GroupBoxDecoration="None">
                        <Paddings Padding="0" />
                        <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                            <Breakpoints>
                                <dx:LayoutBreakpoint MaxWidth="400" ColumnCount="2" Name="S" />
                                <dx:LayoutBreakpoint MaxWidth="768" ColumnCount="2" Name="M" />
                                <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="2" Name="L" />
                            </Breakpoints>
                        </GridSettings>
                        <Items>
                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="left" ColumnSpan="1" Width="90%">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="buttonsContainer">
                                            <table>
                                                <tr>
                                                    <td>
                                                        <%--<dx:ASPxButton ID="RecentView" runat="server" Text="&#xf02e; Recent" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Right" Border-BorderWidth="1" Border-BorderColor="White" ForeColor="#42526e" BackColor="White" HoverStyle-BackColor="#eeeeee" HoverStyle-Font-Underline="false">
                                                        </dx:ASPxButton>--%>
                                                    </td>
                                                </tr>
                                            </table>
                                        </div>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" ColumnSpan="1">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="buttonsContainer">
                                            <table>
                                                <tr>
                                                    <td style="padding-right: 20px;">
                                                        <dx:ASPxButton ID="btn1" ClientInstanceName="btn1" CssClass="cancelButton" Width="100px" runat="server" Text="NO" AutoPostBack="false" AllowFocus="false" ClientVisible="true" BackColor="White" ForeColor="#0052CC" Border-BorderWidth="1" Border-BorderColor="#0052CC">
                                                            <%--<ClientSideEvents Click=' function test() { if (confirm("Send a request?")) { sendrecordsrequest.PerformCallback(); } }' />--%>
                                                            <ClientSideEvents Click=' function() { ppcdrvss.Hide(); }' />
                                                        </dx:ASPxButton>
                                                    </td>
                                                    <td>
                                                        <dx:ASPxButton ID="btn2" ClientInstanceName="btn2" runat="server" Width="100px" Text="YES" AutoPostBack="false" CssClass="submitButton" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                            <%--<ClientSideEvents Click=' function test() { var newaddress = "../../DRVSS/DeroImage.aspx?val1=" + txtlastname.GetText() + " " + txtfirstname.GetText() + " " + txtmiddlename.GetText() + " " ; window.open(newaddress, "_blank"); }' />--%>
                                                            <ClientSideEvents Click=' function() {  ppcdrvss.Hide(); sendrecordsrequest.PerformCallback(); }' />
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
    <%--DRVSS CODES/RA 9225 UPDATE END--%>

    <asp:SqlDataSource runat="server" ID="countrySQL" ConnectionString='<%$ ConnectionStrings:BI_BSI_DB %>' ProviderName='<%$ ConnectionStrings:BI_BSI_DB.ProviderName %>' SelectCommand='SELECT "COUNTRY_NAME", "COUNTRY_ID" FROM "COUNTRIES"'></asp:SqlDataSource>
    <%-- APPOINTMENT TESTING --%>
    <script type="text/javascript" src="../Content/Javascript/application-appointment.js"></script>

    <!--JavaScript at end of body for optimized loading-->
    <%--<script type="text/javascript" src="../Content/Javascript/materialize.min.js"></script>--%>
</asp:Content>
