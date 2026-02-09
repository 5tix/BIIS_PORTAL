<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="application-approval.aspx.cs" Inherits="BIIS_PORTAL.bi_bsi.Admin.applications_approval" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <!--Import Google Icon Font-->
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet" />
    <!--Let browser know website is optimized for mobile-->
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons" />
    <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Roboto|Varela+Round" />
    <link rel="stylesheet" href="../Content/Css/application-evaluation.css" />
    <script type="text/javascript" src="../Content/Javascript/application-approval.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxPageControl ID="ApprovalPageControl" ClientInstanceName="ApprovalPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
        <TabPages>
            <dx:TabPage Text="Main">
                <ContentCollection>
                    <dx:ContentControl>
                        <dx:ASPxPageControl ID="ApprovalGridPage" ClientInstanceName="ApprovalGridPage" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                            <TabPages>
                                <dx:TabPage Text="Main">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <div class="1">
                                                <div class="row">
                                                    <div class="col xl11 offset-xl1 s12 m12">
                                                        <div class="col s12 m12 xl11">
                                                            <h4 style="color: black; text-align: center">RA 9225 APPLICATION</h4>
                                                            <h5 style="color: black; text-align: center">APPROVAL SYSTEM</h5>
                                                            <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID">
                                                                <ClientSideEvents CustomButtonClick="onDetailsClick" ToolbarItemClick="onToolbarClick" />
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

                                                                <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                                                                <Columns>
                                                                    <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="DOCKET_NO" Caption="PETITION NUMBER" ReadOnly="True" VisibleIndex="1">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" ReadOnly="True" VisibleIndex="3">
                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="REFERENCE ID" VisibleIndex="2">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" Caption="APPLICATION TYPE" VisibleIndex="4">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="STATUS_DESC" Caption="APPLICATION STATUS" VisibleIndex="5">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="REMARKS" VisibleIndex="3" Visible="false">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="SERVICE_ID" Caption="SERVICE ID" VisibleIndex="6" Visible="false">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="7">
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
                                                                            <dx:GridViewToolbarItem BeginGroup="true" Name="DECLINE" Text="FOR DISMISSAL" DisplayMode="ImageWithText">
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
                                <dx:TabPage Text="DECLINE">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <div class="1">
                                                <div class="row">
                                                    <div class="col xl11 offset-xl1 s12 m12">
                                                        <div class="col s12 m12 xl11">
                                                            <h4 style="color: black; text-align: center">RA 9225 APPLICATION</h4>
                                                            <h5 style="color: black; text-align: center">DISMISSAL SYSTEM</h5>
                                                            <dx:ASPxGridView ID="DeclineGrid" ClientInstanceName="DeclineGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID">
                                                                <ClientSideEvents CustomButtonClick="onDetailsClick" ToolbarItemClick="onToolbarClick" />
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

                                                                <SettingsSearchPanel CustomEditorID="txtSearch1" Delay="1000" />
                                                                <Columns>
                                                                    <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="DOCKET_NO" Caption="PETITION NUMBER" ReadOnly="True" VisibleIndex="1">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" ReadOnly="True" VisibleIndex="2">
                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="REFERENCE ID" VisibleIndex="3">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" Caption="APPLICATION TYPE" VisibleIndex="4">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="STATUS_DESC" Caption="APPLICATION STATUS" VisibleIndex="5">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="REMARKS" VisibleIndex="3" Visible="false">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="SERVICE_ID" Caption="SERVICE ID" VisibleIndex="6" Visible="false">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                                                                        <HeaderStyle HorizontalAlign="Center" />
                                                                        <CustomButtons>
                                                                            <dx:GridViewCommandColumnCustomButton ID="DECDETAILS" Text="DETAILS" Visibility="AllDataRows">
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
                                                                                    <dx:ASPxButtonEdit ID="txtSearch1" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                    </dx:ASPxButtonEdit>
                                                                                </Template>
                                                                            </dx:GridViewToolbarItem>
                                                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                            <dx:GridViewToolbarItem BeginGroup="true" Name="APPROVAL" Text="FOR APPROVAL" DisplayMode="ImageWithText">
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
                                <dx:TabPage Text="CANCEL">
                                    <ContentCollection>
                                        <dx:ContentControl>

                                            <div class="1">
                                                <div class="row">
                                                    <div class="col xl11 offset-xl1 s12 m12">
                                                        <div class="col s12 m12 xl11">
                                                            <h4 style="color: black; text-align: center">RA 9225 APPLICATION</h4>
                                                            <h5 style="color: black; text-align: center">CANCELLATION SYSTEM</h5>
                                                            <dx:ASPxGridView ID="CancelationGrid" ClientInstanceName="CancelationGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID">
                                                                <ClientSideEvents CustomButtonClick="onDetailsClick" ToolbarItemClick="onToolbarClick" />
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

                                                                <SettingsSearchPanel CustomEditorID="txtSearch2" Delay="1000" />
                                                                <Columns>
                                                                    <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="DOCKET_NO" Caption="PETITION NUMBER" ReadOnly="True" VisibleIndex="1">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" ReadOnly="True" VisibleIndex="2">
                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="REFERENCE ID" VisibleIndex="3">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" Caption="APPLICATION TYPE" VisibleIndex="4">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="STATUS_DESC" Caption="APPLICATION STATUS" VisibleIndex="5">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="REMARKS" VisibleIndex="3" Visible="false">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="SERVICE_ID" Caption="SERVICE ID" VisibleIndex="6" Visible="false">
                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    </dx:GridViewDataTextColumn>
                                                                    <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                                                                        <HeaderStyle HorizontalAlign="Center" />
                                                                        <CustomButtons>
                                                                            <dx:GridViewCommandColumnCustomButton ID="CANDETAILS" Text="DETAILS" Visibility="AllDataRows">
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
                                                                                    <dx:ASPxButtonEdit ID="txtSearch2" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                    </dx:ASPxButtonEdit>
                                                                                </Template>
                                                                            </dx:GridViewToolbarItem>
                                                                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                            <dx:GridViewToolbarItem BeginGroup="true" Name="APP" Text="FOR APPROVAL" DisplayMode="ImageWithText">
                                                                                <Image IconID="richedit_documentproperties_svg_16x16"></Image>
                                                                            </dx:GridViewToolbarItem>
                                                                            <dx:GridViewToolbarItem BeginGroup="true" Name="CAN" Text="FOR DISMISSAL" DisplayMode="ImageWithText">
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
            <dx:TabPage Text="Main">
                <ContentCollection>
                    <dx:ContentControl>
                        <div class="1">
                            <div class="row">
                                <div class="col s10 offset-l1">
                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout25" ClientInstanceName="PersonalLayout" Paddings-Padding="0px">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                        <Items>
                                            <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="false">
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
                                <div class="col s11 offset-s1">
                                    <dx:ASPxCallbackPanel ID="ApplicationInformationCallback" ClientInstanceName="ApplicationInformationCallback" runat="server" OnCallback="ApplicationInformationCallback_Callback">
                                        <SettingsLoadingPanel Enabled="false" />
                                        <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Loading Information'); LoadingPanel.Show();}" EndCallback="ApplicationInformationEndCallback" />
                                        <PanelCollection>
                                            <dx:PanelContent>
                                                <asp:HiddenField ID="Evalhidden" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="Revhidden" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="Rechidden" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="Apphidden" ClientIDMode="Static" runat="server" />

                                                <asp:HiddenField ID="successcallback" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="dependentCallback" ClientIDMode="Static" runat="server" />
                                                <%-- TOP --%>
                                                <div class="col s11 m11 xl11">
                                                    <dx:ASPxRoundPanel ID="TopLayout" ClientInstanceName="TopLayout" runat="server" ClientVisible="false" Width="100%" Height="50px" AllowCollapsingByHeaderClick="true" Font-Size="13" Font-Bold="true" ShowCollapseButton="true" ShowHeader="false" BackColor="#eff2f7" Border-BorderColor="Transparent" Border-BorderWidth="0">
                                                        <PanelCollection>
                                                            <dx:PanelContent>
                                                                <dx:ASPxFormLayout runat="server" ID="ApplicationTopDetails" ClientInstanceName="ApplicationTopDetails" CssClass="formLayout" ClientVisible="true" Height="50%">
                                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="650" />
                                                                    <Items>
                                                                        <dx:LayoutGroup ShowCaption="False" ColCount="5" GroupBoxDecoration="None" UseDefaultPaddings="false">
                                                                            <SettingsItemCaptions Location="Bottom" HorizontalAlign="Center" />
                                                                            <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                                                <Breakpoints>
                                                                                    <dx:LayoutBreakpoint MaxWidth="300" ColumnCount="1" Name="S" />
                                                                                    <dx:LayoutBreakpoint MaxWidth="800" ColumnCount="3" Name="M" />
                                                                                    <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="5" Name="L" />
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
                                                                                <dx:LayoutItem FieldName="REVIEWED_BY" Caption="REVIEWED BY:" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Center" Height="50%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxLabel ID="ASPxLabel2" ClientInstanceName="tbreview" runat="server" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>
                                                                                <dx:LayoutItem FieldName="APPROVED_BY" Caption="APPROVED BY:" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Center" Height="50%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxLabel ID="ASPxLabel7" ClientInstanceName="tbaeva" runat="server" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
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
                                                <div class="col s11 m11 l3 xl3">
                                                    <div class="card" style="border-radius: 8px">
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
                                                                                        <dx:ASPxLabel ID="ASPxLabel1" Wrap="true" runat="server" Text="Application Information" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                                                                        <dx:ASPxLabel ID="ASPxLabel57" Wrap="True" runat="server" Text="Details for the initial application." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                        </Items>
                                                                    </dx:LayoutGroup>
                                                                    <dx:LayoutGroup ShowCaption="False" ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="true">
                                                                        <SettingsItemCaptions Location="Top" />
                                                                        <GroupBoxStyle>
                                                                            <Caption Font-Bold="true" Font-Size="13" />
                                                                        </GroupBoxStyle>
                                                                        <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                                            <Breakpoints>
                                                                                <dx:LayoutBreakpoint MaxWidth="300" ColumnCount="1" Name="S" />
                                                                                <dx:LayoutBreakpoint MaxWidth="590" ColumnCount="1" Name="M" />
                                                                            </Breakpoints>
                                                                        </GridSettings>
                                                                        <Items>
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
                                                                            <dx:LayoutItem FieldName="APPOINTMENT_DATE" Caption="Appointment Date" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important" ClientVisible="false">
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
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col s11 m11 l8 xl8">
                                                    <div class="card" style="border-radius: 8px">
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
                                                                                                                        <td>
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
                                                                                                                                <dx:ASPxButtonEdit runat="server" ID="txtSearchBox" ClientInstanceName="txtSearchBox" NullTextDisplayMode="UnfocusedAndFocused" NullTextStyle-Font-Italic="true" NullText="Click to Show Alias" Width="100%" AutoPostBack="false" ClientReadOnly="true">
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
                                                                                                                                <dx:ASPxTextBox runat="server" ID="txtGender" Text="" ClientInstanceName="txtGender" NullText="Email" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                                </dx:ASPxTextBox>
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
                                                                                                                                <dx:ASPxDateEdit ID="txtIssunceDate" ClientInstanceName="txtIssunceDate" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="Issuance Date" NullTextStyle-Font-Italic="true" DisabledStyle-ForeColor="Black">
                                                                                                                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                                    <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                                                </dx:ASPxDateEdit>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem FieldName="COUNTRY_NAME" Caption="Issuance place" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxTextBox runat="server" ID="txtIssuancePlace" ClientInstanceName="txtIssuancePlace" Text="" NullText="Issuance Place" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                                                                </dx:ASPxTextBox>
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
                                                                                                                                <ClientSideEvents Click="onReviewingEditClick" />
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
                                                                                        <dx:TabPage Text="I-Card Profile" TabStyle-Paddings-PaddingLeft="10px">
                                                                                            <ContentCollection>
                                                                                                <dx:ContentControl>
                                                                                                    <dx:ASPxGridView ID="iCardInformation" ClientInstanceName="iCardInformation" runat="server" AutoGenerateColumns="False" Width="100%">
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
                                                                                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5" Visible="false">
                                                                                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                                        </SettingsPager>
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
                                                                                                            <dx:GridViewDataTextColumn FieldName="ID" Visible="false">
                                                                                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                            </dx:GridViewDataTextColumn>
                                                                                                            <dx:GridViewDataTextColumn FieldName="FIRST_NAME" Caption="FIRST NAME" VisibleIndex="0">
                                                                                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                            </dx:GridViewDataTextColumn>
                                                                                                            <dx:GridViewDataTextColumn FieldName="MIDDLE_NAME" Caption="MIDDLE NAME" VisibleIndex="1">
                                                                                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                            </dx:GridViewDataTextColumn>
                                                                                                            <dx:GridViewDataTextColumn FieldName="LAST_NAME" Caption="LAST NAME" VisibleIndex="2">
                                                                                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                            </dx:GridViewDataTextColumn>
                                                                                                            <dx:GridViewDataTextColumn FieldName="DOB" Caption="BIRTHDATE" VisibleIndex="3">
                                                                                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                            </dx:GridViewDataTextColumn>
                                                                                                        </Columns>
                                                                                                    </dx:ASPxGridView>
                                                                                                </dx:ContentControl>
                                                                                            </ContentCollection>
                                                                                        </dx:TabPage>
                                                                                        <dx:TabPage Text="Principal Documents">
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
                                                                                                                <CellStyle HorizontalAlign="Center"></CellStyle>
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






                                                        </div>

                                                    </div>




                                                    <%-- DEPENDENT --%>
                                                    <div id="dependentDiv" class="card" style="padding: 0px,0px,0px,0px; display: block; border-radius: 8px">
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
                                                                    <dx:LayoutGroup Caption="" ColCount="3" GroupBoxDecoration="None">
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
                                                                            <dx:LayoutItem ShowCaption="False" Width="100%">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxGridView ID="DependentProfile" ClientInstanceName="DependentProfile" runat="server" AutoGenerateColumns="False" Width="100%" KeyFieldName="ID" OnDataBinding="DependentProfile_DataBinding">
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
                                                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5" Visible="false">
                                                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                            </SettingsPager>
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
                                                                                            <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />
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
                                                                    <dx:LayoutGroup Caption="" ColCount="3" GroupBoxDecoration="None" Paddings-Padding="0">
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
                                                                                        <table style="table-layout: auto; width: fit-content()" class="responsive-table">
                                                                                            <tr>
                                                                                                <td style="padding-right: 10px; padding-top: 0px">
                                                                                                    <dx:ASPxButton ID="ASPxButton4" ClientInstanceName="txtDeny" runat="server" Text="DENY APPLICATION" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="Red" Font-Names="Roboto !important">
                                                                                                        <ClientSideEvents Click="onDenyClick" />
                                                                                                    </dx:ASPxButton>
                                                                                                </td>
                                                                                                <td>
                                                                                                    <dx:ASPxButton ID="ASPxButton8" runat="server" Text="Certificate" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93" Font-Names="Roboto !important">
                                                                                                        <ClientSideEvents Click="onPrintAllClick" />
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
                                                                                        <table style="table-layout: auto; width: fit-content()" class="responsive-table">
                                                                                            <tr>
                                                                                                <td style="padding-right: 10px; padding-top: 0px">
                                                                                                    <dx:ASPxButton ID="txtDecline" ClientInstanceName="txtDecline" runat="server" Text="COMPLIANCE" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                                                                        <ClientSideEvents Click="OnDeclineClick" />
                                                                                                    </dx:ASPxButton>
                                                                                                </td>
                                                                                                <td style="padding-right: 0px; padding-top: 0px">
                                                                                                    <dx:ASPxButton ID="txtComplete" ClientInstanceName="txtComplete" runat="server" Text="APPROVE APPLICATION" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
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
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <span class="card-title grey-text text-darken-4" onclick="CloseAlias()" style="padding: 0px,0px,0px,0px; display: inline; font-size: 1.2em; cursor: pointer"><i class="material-icons right">&#xf00d;</i></span>
                <dx:ASPxCallbackPanel ID="AliasPopupCallback" ClientInstanceName="AliasPopupCallback" runat="server" Width="100%">
                    <SettingsLoadingPanel Enabled="false" />
                    <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Fetching Information....');LoadingPanel.Hide();}" />
                    <PanelCollection>
                        <dx:PanelContent>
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
                                    <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="false" Paddings-PaddingTop="10">
                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="16" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem ShowCaption="False">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxGridView ID="AliasGrid" ClientInstanceName="AliasGrid" runat="server" AutoGenerateColumns="false" Width="100%" DataSourceID="AliasSQL" KeyFieldName="ID" OnBeforePerformDataSelect="AliasGrid_BeforePerformDataSelect">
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

                                                            <SettingsSearchPanel CustomEditorID="txtSearchAlias" Delay="1000" />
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
                                                        </dx:ASPxGridView>
                                                        <asp:SqlDataSource runat="server" ID="AliasSQL"
                                                            ConnectionString='<%$ ConnectionStrings:BI_BSI_DB %>'
                                                            ProviderName='<%$ ConnectionStrings:BI_BSI_DB.ProviderName %>'
                                                            SelectCommand='SELECT * FROM "ALIAS" WHERE ("APP_ID" = :APP_ID)'>
                                                            <SelectParameters>
                                                                <asp:SessionParameter SessionField="APP_ID" Name="APP_ID" Type="String"></asp:SessionParameter>
                                                            </SelectParameters>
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



    <%-- COMPLIANCE POPUP --%>
    <dx:ASPxPopupControl ID="compliancePopup" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="compliancePopup"
        ShowFooter="true"
        ShowCloseButton="true"
          FooterStyle-Paddings-PaddingTop="5px"
        FooterText="Bureau of Immigration © 2022 | Version 1.0.0"
        FooterStyle-HorizontalAlign="Center"
        FooterStyle-Font-Names="Roboto !important" FooterStyle-ForeColor="Black"
        FooterStyle-BackColor="White" FooterStyle-Border-BorderColor="White"
        HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" ShowHeader="false" BorderTop-BorderColor="#007BFF" BorderTop-BorderWidth="5">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="700px" />
        <ClientSideEvents PopUp="function (s,e) { txtComplianceContent.SetText(''); }" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="formLayout" CssClass="formLayout" Paddings-PaddingLeft="20px" Font-Names="Roboto !important">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="false" Paddings-PaddingTop="10">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="left" VerticalAlign="Middle">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel ID="ASPxLabel13" Wrap="true" runat="server" Text="Compliance Information" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                            <dx:ASPxLabel ID="ASPxLabel16" Wrap="True" runat="server" Text="Instruction for the evaluator." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                        <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="false" Paddings-PaddingTop="10">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem ShowCaption="False" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxMemo runat="server" ID="txtComplianceContent" Rows="10"
                                                Text="" NullText="Set Instruction for the Evaluator....." Font-Names="Roboto !important" ClientInstanceName="txtComplianceContent" NullTextStyle-Font-Italic="true" NullTextDisplayMode="UnfocusedAndFocused">
                                            </dx:ASPxMemo>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <table>
                                                <tr>
                                                    <td style="padding-right: 10px">
                                                        <dx:ASPxButton ID="ASPxButton3" ClientInstanceName="tblCancel" runat="server" Text="Back" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Right" Border-BorderWidth="1" Border-BorderColor="White" ForeColor="#42526e" BackColor="White" HoverStyle-BackColor="#eeeeee">
                                                            <ClientSideEvents Click="function(s,e){compliancePopup.Hide();}" />
                                                        </dx:ASPxButton>
                                                    </td>
                                                    <td>
                                                        <dx:ASPxButton ID="ASPxButton6" ClientInstanceName="btnCompliance" CssClass="submitButton" runat="server" Text="SUBMIT APPLICATION" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                            <ClientSideEvents Click="onComplianceClick" />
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


    <%-- FILE POPUP --%>
    <dx:ASPxPopupControl runat="server" ID="DocumentPreview" ClientInstanceName="DocumentPreview" PopupHorizontalAlign="WindowCenter"
        PopupVerticalAlign="WindowCenter" ScrollBars="None" CloseAnimationType="Fade" Modal="true" AutoUpdatePosition="True"
        HeaderText="Document Preview" HeaderStyle-HorizontalAlign="Center" EnableViewState="false" PopupAnimationType="None" AllowDragging="true" Height="700px" Width="750px">
    </dx:ASPxPopupControl>

    <dx:ASPxLoadingPanel ID="LoadingPanel" runat="server" ClientInstanceName="LoadingPanel" Modal="true" Width="10%" LoadingDivStyle-Opacity="50" ImagePosition="Left" ImageSpacing="10px" />

    <dx:ASPxLoadingPanel ID="ASPxLoadingPanel1" runat="server" ClientInstanceName="LoadingPanel" Modal="true" Width="10%" LoadingDivStyle-Opacity="50" ImagePosition="Left" ImageSpacing="10px" />
    <%-- DOCUMENT PREVIEW --%>
    <dx:ASPxPopupControl ID="DocumentPrint" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="DocumentPrint" ShowFooter="true"
        HeaderText="&#xf15c; CERTIFICATE PREVIEW" HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True" HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MinHeight="600px" MaxHeight="100%" MaxWidth="1000px" />
        <ClientSideEvents PopUp="DocumentInit" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="DocumentPrintCallbackPanel" ClientInstanceName="DocumentPrintCallbackPanel" runat="server" Width="100%" OnCallback="DocumentPrintCallbackPanel_Callback">
                    <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Generating Document.....'); LoadingPanel.Show();}" EndCallback="function(s,e){LoadingPanel.Hide();}" />
                    <SettingsLoadingPanel Enabled="false" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout3" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                <Items>

                                    <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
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
                                            <dx:LayoutItem ShowCaption="False">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxGridView ID="PrintPrincipalDocuments" ClientInstanceName="PrintPrincipalDocuments" runat="server" AutoGenerateColumns="False" Width="100%" OnDataBinding="PrintPrincipalDocuments_DataBinding">
                                                            <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                            <ClientSideEvents CustomButtonClick="onActionButtonClick" />
                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                            <SettingsBehavior AllowDragDrop="false" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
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
                                                            <SettingsBehavior AllowFocusedRow="True" />
                                                            <Columns>
                                                                <dx:GridViewBandColumn Caption="PRINCIPAL DOCUMENTS" HeaderStyle-Font-Size="Medium">
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false" VisibleIndex="0">
                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="PRINCIPAL NAME" VisibleIndex="1">
                                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="2" Width="30%">
                                                                            <HeaderStyle HorizontalAlign="Center" />
                                                                            <CustomButtons>
                                                                                <dx:GridViewCommandColumnCustomButton ID="PrintPreview" Text="Preview" Visibility="AllDataRows">
                                                                                </dx:GridViewCommandColumnCustomButton>
                                                                                <dx:GridViewCommandColumnCustomButton ID="PrintDownload" Text="Download" Visibility="AllDataRows">
                                                                                </dx:GridViewCommandColumnCustomButton>
                                                                            </CustomButtons>
                                                                        </dx:GridViewCommandColumn>
                                                                    </Columns>
                                                                </dx:GridViewBandColumn>

                                                            </Columns>
                                                        </dx:ASPxGridView>
                                                        <%--  --%>
                                                        <dx:ASPxGridView ID="PrintDependentDocuments" ClientInstanceName="PrintDependentDocuments" runat="server" AutoGenerateColumns="False" Width="100%" OnDataBinding="PrintDependentDocuments_DataBinding">
                                                            <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
                                                            <ClientSideEvents CustomButtonClick="onActionButtonClick" />
                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                            <SettingsBehavior AllowDragDrop="false" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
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
                                                            <SettingsBehavior AllowFocusedRow="True" />
                                                            <Columns>
                                                                <dx:GridViewBandColumn Caption="DEPENDENT DOCUMENTS" HeaderStyle-Font-Size="Medium">
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false">
                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="DEPENDENT FULLNAME" VisibleIndex="0">
                                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="2" Width="30%">
                                                                            <HeaderStyle HorizontalAlign="Center" />
                                                                            <CustomButtons>
                                                                                <dx:GridViewCommandColumnCustomButton ID="PrintDependentPreview" Text="Preview" Visibility="AllDataRows">
                                                                                </dx:GridViewCommandColumnCustomButton>
                                                                                <dx:GridViewCommandColumnCustomButton ID="PrintDependentDownload" Text="Download" Visibility="AllDataRows">
                                                                                </dx:GridViewCommandColumnCustomButton>
                                                                            </CustomButtons>
                                                                        </dx:GridViewCommandColumn>
                                                                    </Columns>
                                                                </dx:GridViewBandColumn>

                                                            </Columns>
                                                        </dx:ASPxGridView>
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
        <FooterTemplate>
            <dx:ASPxFormLayout runat="server" ID="footerFormLayout" Width="100%" CssClass="clearPaddings" SettingsItems-HorizontalAlign="Right">
                <Styles LayoutItem-CssClass="clearPaddings" LayoutGroup-CssClass="clearPaddings" />
                <Items>
                    <dx:LayoutGroup GroupBoxDecoration="None">
                        <Paddings Padding="0" />
                        <Items>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <div class="buttonsContainer">
                                            <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="txtDecline" CssClass="submitButton" runat="server" Text="&#xf14a; PRINT ALL DOCUMENTS" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                <ClientSideEvents Click="onPrintAllClick" />
                                            </dx:ASPxButton>
                                            <dx:ASPxButton ID="ASPxButton2" runat="server" Text="CLOSE" AutoPostBack="false" CssClass="cancelButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                <ClientSideEvents Click="function(s,e){DocumentPrint.Hide();}" />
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


    <%-- POPUP DECLINE --%>
    <dx:ASPxPopupControl ID="popupDeniedMessage" runat="server" CloseAction="None" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="popupDeniedMessage" ShowFooter="false"
        ShowCloseButton="true"
        HeaderText="&#xf0c9; Application Action" ShowHeader="false" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#007BFF" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important"
        AllowDragging="True" PopupAnimationType="Slide" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BorderTop-BorderColor="White" Border-BorderColor="White" Border-BorderWidth="2">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowTop" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="450px" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout4" CssClass="formLayout" Width="100%" Height="100%">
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
                                                <i class="fa fa-warning" style="color: red; font-size: 20px; vertical-align: top"><span style="color: dimgray; font-family: Roboto !important; margin-left: 5px; font-size: 24px;">Deny Application?</span></i>
                                                <dx:ASPxLabel ID="ASPxLabel9" Text="" runat="server" Font-Bold="false" Font-Size="Large" ForeColor="GrayText" Font-Names="Roboto !important"></dx:ASPxLabel>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>

                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingLeft="10px" VerticalAlign="Middle" HorizontalAlign="Left">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="align-justify">
                                                <dx:ASPxLabel ID="ASPxLabel12" Text="If you proceed, this application would be denied." runat="server" Font-Bold="false" Font-Size="Medium" ForeColor="GrayText" Font-Names="Roboto !important"></dx:ASPxLabel>
                                            </div>
                                            <div class="align-justify" style="margin-top: 10px">
                                                <dx:ASPxLabel ID="ASPxLabel14" Text=" Press okay to proceed with the process." runat="server" Font-Bold="false" Font-Size="Medium" ForeColor="GrayText" Font-Names="Roboto !important"></dx:ASPxLabel>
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
                                                        <dx:ASPxButton ID="ASPxButton5" ClientInstanceName="tblCancel" runat="server" Text="Back" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Right" Border-BorderWidth="1" Border-BorderColor="White" ForeColor="#42526e" BackColor="White" HoverStyle-BackColor="#eeeeee">
                                                            <ClientSideEvents Click="function(s,e){popupDeniedMessage.Hide();}" />
                                                        </dx:ASPxButton>
                                                    </td>
                                                    <td>
                                                        <dx:ASPxButton ID="popupOK" runat="server" Text="Deny Application" Font-Bold="false" AutoPostBack="false" CssClass="submitButton overrideButton" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" BackColor="Red" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="Red" Font-Names="Roboto !important">
                                                            <ClientSideEvents Click="DenyApplication" />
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


    <%-- POPUP MESSAGE --%>
    <dx:ASPxPopupControl ID="ASPxPopupControl1" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="MessageControl" ShowFooter="true"
        ShowCloseButton="true"
        HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" ShowHeader="false" BorderTop-BorderColor="#007BFF" BorderTop-BorderWidth="5" FooterStyle-BackColor="White">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="450px" />
        <ClientSideEvents PopUp="MessageControlpopup" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout2" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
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
                                            <dx:ASPxLabel ID="ASPxLabel23" Wrap="True" runat="server" Text="Are you sure?" Font-Bold="true" Font-Size="X-Large"></dx:ASPxLabel>
                                            <dx:ASPxLabel ID="ASPxLabel25" ClientInstanceName="popupMessage" Wrap="True" runat="server" Text="------" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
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
    </dx:ASPxPopupControl>



    <%-- POPUP --%>
    <dx:ASPxPopupControl ID="popupMessageControl" runat="server" CloseAction="OuterMouseClick" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="popupMessageControl" ShowFooter="true"
        ShowCloseButton="true"
        HeaderText="&#xf0c9; Application Action" ShowHeader="false" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#007BFF" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BorderTop-BorderColor="White" Border-BorderColor="White" Border-BorderWidth="2">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="450px" />
        <ClientSideEvents PopUp="ChangePopupText" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout15" ClientInstanceName="popupMessageClient" CssClass="formLayout" Width="100%" Height="100%" Paddings-PaddingLeft="5px">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                    <Items>
                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">
                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="16" />
                            </GroupBoxStyle>
                            <Items>
                             <dx:LayoutItem ShowCaption="False" Name="Warning" ClientVisible="false" Paddings-PaddingLeft="10px" VerticalAlign="Middle" HorizontalAlign="Center">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="center-align">
                                                <i class="fa fa-exclamation-triangle" style="color: red; font-size: 42px"></i>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" Name="LightWarning" ClientVisible="false" Paddings-PaddingLeft="10px" VerticalAlign="Middle" HorizontalAlign="Center">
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
                                                <dx:ASPxLabel ID="ASPxLabel19" ClientInstanceName="popupMessageControlTxt" runat="server" Font-Bold="false" Font-Size="X-Large" Font-Names="Roboto !important"></dx:ASPxLabel>
                                            </div>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" Paddings-PaddingLeft="10px" Paddings-PaddingTop="10px" VerticalAlign="Middle" HorizontalAlign="Center">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <div class="center-align">
                                                <dx:ASPxLabel ID="ASPxLabel58" ClientInstanceName="txtinstruction" runat="server" Text="Please input instruction for the evaluator." Font-Bold="false" Font-Size="Medium" ForeColor="GrayText" Font-Names="Roboto !important" ClientVisible="true"></dx:ASPxLabel>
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
        HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" ShowHeader="false" BorderTop-BorderColor="#007BFF" BorderTop-BorderWidth="5">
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
                                                                                    <asp:DataList ID="CommentList" Visible="true" runat="server" AutoGenerateColumns="false" ItemStyle-Wrap="true" OnDataBinding="CommentList_DataBinding">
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

                    <Paddings PaddingLeft="30px"></Paddings>

                    <ActiveTabStyle Border-BorderColor="White" Border-BorderStyle="Solid" Border-BorderWidth="2px" BackColor="White" Font-Bold="True">
                        <BorderBottom BorderColor="#7986CD"></BorderBottom>
                    </ActiveTabStyle>

                    <TabStyle>
                        <HoverStyle BackColor="#F8F9FA"></HoverStyle>
                    </TabStyle>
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


    <%-- VIEW-ONGOING --%>
    <dx:ASPxPopupControl ID="EmailLogsPopup" runat="server" CloseAction="OuterMouseClick" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="EmailLogsPopup"
        ShowFooter="true"
        ShowCloseButton="true"
        FooterStyle-Paddings-PaddingTop="5px"
        FooterText="Bureau of Immigration © 2022 | Version 1.0.0"
        FooterStyle-HorizontalAlign="Center"
        HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular" FooterStyle-Font-Names="Roboto !important" FooterStyle-ForeColor="Black"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" ShowHeader="false" BorderTop-BorderColor="#007BFF" BorderTop-BorderWidth="5" FooterStyle-BackColor="White" FooterStyle-Border-BorderColor="White">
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


    <%-- DEPENDENT INFORMATION --%>
    <dx:ASPxPopupControl ID="DependentCallbackInformationControl" runat="server" CloseAction="CloseButton" CloseOnEscape="true" ShowFooter="true" ShowHeader="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="DependentCallbackInformationControl"
        HeaderText="&#xf039; Dependent Information" HeaderStyle-Wrap="True"
        FooterStyle-Paddings-PaddingTop="5px"
        FooterText="Bureau of Immigration © 2022 | Version 1.0.0"
        FooterStyle-HorizontalAlign="Center"
        FooterStyle-Border-BorderColor="White"
        FooterStyle-Font-Names="Roboto !important" FooterStyle-ForeColor="Black"
        HeaderStyle-BackColor="#7986CD" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BackColor="white">
        <ClientSideEvents PopUp="ondependentInformationPopup" />
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MinHeight="600px" MaxHeight="100%" MaxWidth="1200px" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="dependentInformationCallback" ClientInstanceName="dependentInformationCallback" runat="server" OnCallback="dependentInformationCallback_Callback">
                    <ClientSideEvents BeginCallback="function(s,e){ DependentSearchLoading.GetItemByName('DependentLoadingCallback').SetVisible(true); }" EndCallback="function(s,e){ DependentSearchLoading.GetItemByName('DependentLoadingCallback').SetVisible(false); }" />
                    <SettingsLoadingPanel Enabled="false" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout20" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                <Items>
                                    <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="true" Paddings-PaddingTop="10">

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
                                            </dx:LayoutItem>
                                            <dx:LayoutItem ShowCaption="False" Width="90%" VerticalAlign="Middle" HorizontalAlign="Left" Paddings-PaddingRight="30px">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxLabel ID="ASPxLabel28" Wrap="True" runat="server" Text="The details shown are the informations encoded by the Principal/Dependent in the Online System" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                        <dx:ASPxLabel ID="ASPxLabel29" Wrap="True" runat="server" Text="You can customize the details in the Administration section." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                </Items>
                            </dx:ASPxFormLayout>
                            <dx:ASPxPageControl ID="DependentInformationPageControl" ClientInstanceName="DependentInformationPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-Border-BorderStyle="Solid" ActiveTabStyle-BackColor="White" ActiveTabStyle-Border-BorderColor="White" ActiveTabStyle-BorderBottom-BorderColor="#7986CD" TabStyle-HoverStyle-BackColor="#f8f9fa" ActiveTabStyle-Border-BorderWidth="2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true" EnableTabScrolling="true">
                                <TabPages>
                                    <dx:TabPage Text="Personal Information" Name="DPInformation" TabStyle-Paddings-PaddingLeft="10px">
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
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="50%">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <div class="buttonsContainer">
                                                                                <table>
                                                                                    <tr>
                                                                                        <td style="padding-right: 8px;">
                                                                                            <dx:ASPxButton ID="ASPxButton16" runat="server" Text="Refresh &#xf021;" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                                            </dx:ASPxButton>
                                                                                        </td>
                                                                                        <td >
                                                                                            <dx:ASPxButton ID="ASPxButton18" ClientInstanceName="DependentScrollControl" runat="server" Text="Next &#xf0a9;" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                                                <ClientSideEvents Click="onDepenedentNextClick" />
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
                                                                </dx:ContentControl>
                                                            </ContentCollection>
                                                        </dx:TabPage>
                                                    </TabPages>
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
                                                                                        <td  style="padding-right: 8px;">
                                                                                            <dx:ASPxButton ID="ASPxButton15" runat="server" Text="Refresh &#xf021;" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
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
                                                                            <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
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
                                                                    <dx:ASPxGridView ID="UpdateDependentDocument" ClientInstanceName="UpdateDependentDocument" runat="server" KeyFieldName="ID" AutoGenerateColumns="false" Width="100%" SettingsCommandButton-ApplyFilterButton-Styles-FocusRectStyle-BackColor="#fafbfc" OnDataBinding="UpdateDependentDocument_DataBinding">
                                                                        <ClientSideEvents CustomButtonClick="OnDependentActionClick" />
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
                                                                            <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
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
                                                                        <ClientSideEvents CustomButtonClick="OnDependentActionClick" />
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
                                                                            <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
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
        <HeaderStyle Wrap="True" BackColor="#7986CD" Font-Names="Roboto !important" ForeColor="White"></HeaderStyle>
    </dx:ASPxPopupControl>


</asp:Content>
