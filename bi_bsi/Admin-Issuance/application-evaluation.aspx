<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="application-evaluation.aspx.cs" Inherits="BIIS_PORTAL.bi_bsi.Admin_Issuance.application_evaluation" Async="true" %>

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
    <script type="text/javascript" src="../Content/Javascript/issuance/issuance-evaluation.js"></script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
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
                                                            <h3 style="color: black; text-align: center; font-size: 36px">RA 9225 ISSUANCE APPLICATION</h3>
                                                            <h5 style="color: black; text-align: center; color: #194569">EVALUATION SYSTEM</h5>
                                                            <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" Font-Names="Varela Round!important" OnDataBinding="MainGrid_DataBinding">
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
            <dx:TabPage Text="sub">
                <ContentCollection>
                    <dx:ContentControl>
                        <div class="1">
                            <div class="row">
                                <div class="col xl10 offset-xl1 m10 offset-m1 s11 offset-s1">
                                    <%-- TOP --%>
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
                                                                            </dx:ASPxButton>
                                                                        </td>
                                                                        <td style="padding-right: 8px;">
                                                                            <dx:ASPxButton ID="ASPxButton26" runat="server" Text="&#xf0c9;" ToolTip="Details" Font-Bold="true" AutoPostBack="false" CssClass="topButton-right" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                            </dx:ASPxButton>
                                                                        </td>
                                                                        <td>
                                                                            <dx:ASPxButton ID="ASPxButton25" runat="server" Text="Logs &#xf097;" Font-Bold="true" ToolTip="Logs" AutoPostBack="false" CssClass="topButton-right" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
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
                                        <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.Show();}" EndCallback="onApplicationInformationEndCallback" />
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
                                                                                        <dx:ASPxLabel ID="ASPxLabel40" Wrap="true" runat="server" Text="Client Information" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Left" Paddings-PaddingRight="30px" ColumnSpan="1">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel35" Wrap="True" runat="server" Text="The details shown are the informations encoded by the Client in the Online System" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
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
                                                                                                                                <asp:SqlDataSource runat="server" ID="countrySQL" ConnectionString='<%$ ConnectionStrings:BI_BSI_DB %>' ProviderName='<%$ ConnectionStrings:BI_BSI_DB.ProviderName %>' SelectCommand='SELECT "COUNTRY_NAME", "COUNTRY_ID" FROM "COUNTRIES"'></asp:SqlDataSource>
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
                                                                                                                    <dx:LayoutItem FieldName="DATE_ORDER" Caption="Date of Order of Approval" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                                        <CaptionCellStyle CssClass="Caption-Wrap"></CaptionCellStyle>
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxDateEdit ID="txtDateorder" ClientInstanceName="txtDateorder" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="Date of Approval" NullTextStyle-Font-Italic="true" ClientEnabled="false" DisabledStyle-ForeColor="Black">
                                                                                                                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                                    <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                                                </dx:ASPxDateEdit>
                                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                                    </dx:LayoutItem>
                                                                                                                    <dx:LayoutItem FieldName="DATE_OATH" Caption="Date of Oath of Principal" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="false" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                                <dx:ASPxDateEdit ID="txtDateoath" ClientInstanceName="txtDateoath" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="Date of Oath" NullTextStyle-Font-Italic="true" ClientEnabled="false" DisabledStyle-ForeColor="Black">
                                                                                                                                    <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                                                    <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                                                </dx:ASPxDateEdit>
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
                                                                                        <dx:TabPage Text="Client Documents" Name="PrincipalDocument" TabStyle-Paddings-PaddingLeft="10px">
                                                                                            <ContentCollection>
                                                                                                <dx:ContentControl>
                                                                                                    <dx:ASPxGridView ID="PrincipalDocuments" ClientInstanceName="PrincipalDocuments" runat="server" AutoGenerateColumns="False" Width="100%">
                                                                                                        <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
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
                                                                                                    <dx:ASPxGridView ID="CompliedGrid" ClientInstanceName="CompliedGrid" runat="server" AutoGenerateColumns="False" Width="100%">
                                                                                                        <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Information....." />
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
                                                                                        <dx:ASPxLabel ID="ASPxLabel48" Wrap="true" runat="server" Text="Records Information" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Left" Paddings-PaddingRight="30px" ColumnSpan="1">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel49" Wrap="True" runat="server" Text="The details shown are the informations encoded by the Client in the Online System" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                        <dx:ASPxLabel ID="ASPxLabel50" Wrap="True" runat="server" Text="Click on the -Review- to view information." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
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
                                                                                        <dx:ASPxGridView ID="DependentProfile" ClientInstanceName="DependentProfile" runat="server" AutoGenerateColumns="False" Width="100%" KeyFieldName="ID" EnableTheming="true" OnDataBinding="DependentProfile_DataBinding">
                                                                                            <ClientSideEvents CustomButtonClick="onRecordsClick" />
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
                                                                                                <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Client Name" VisibleIndex="0">
                                                                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                </dx:GridViewDataTextColumn>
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
                                                                                                    </dx:ASPxButton>
                                                                                                </td>
                                                                                                <td>
                                                                                                    <dx:ASPxButton ID="ASPxButton11" ClientInstanceName="txtViewcert" runat="server" Text="CERTIFICATE" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93" Font-Names="Roboto !important">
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
                    <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Fetching Evaluator Data.....'); LoadingPanel.Show();}" EndCallback="onTimelockInformationEnd" />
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



    <%-- POPUP MESSAGE --%>
    <dx:ASPxPopupControl ID="MessageControl" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="MessageControl" ShowFooter="true"
        ShowCloseButton="true"
        HeaderStyle-Wrap="True"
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


    <%-- POPUP RECORDS INFORMATION --%>
    <dx:ASPxPopupControl ID="dependentInformation" runat="server" CloseAction="CloseButton" CloseOnEscape="true" ShowHeader="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="dependentInformation"
        HeaderText="&#xf039; Request Information" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#7986CD" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto !important"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" FooterStyle-BackColor="#eeeeee">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MinHeight="600px" MaxHeight="100%" MaxWidth="1200px" />
        <ClientSideEvents PopUp="ondependentInformationPopup" Closing="RecordsReset" />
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
                                                        <dx:ASPxLabel ID="ASPxLabel28" Wrap="True" runat="server" Text="The details shown are the informations regarding the Request for CTC Verification" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>

                                                <Paddings PaddingRight="30px"></Paddings>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:LayoutGroup>
                                </Items>

                                <Paddings PaddingLeft="20px"></Paddings>
                            </dx:ASPxFormLayout>
                            <dx:ASPxPageControl ID="DependentInformationPageControl" ClientInstanceName="DependentInformationPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-Border-BorderStyle="Solid" ActiveTabStyle-BackColor="White" ActiveTabStyle-Border-BorderColor="White" ActiveTabStyle-BorderBottom-BorderColor="#7986CD" TabStyle-HoverStyle-BackColor="#f8f9fa" ActiveTabStyle-Border-BorderWidth="2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true" EnableTabScrolling="true" Paddings-PaddingLeft="20px">
                                <TabPages>
                                    <dx:TabPage Text="Records Information" Name="DPInformation">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <dx:ASPxPageControl ID="DependentScroll" ClientInstanceName="DependentScroll" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="White" ActiveTabStyle-BorderBottom-BorderColor="#7986CD" ActiveTabStyle-Border-BorderWidth="2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                                                    <TabPages>
                                                        <dx:TabPage Text="Personal Information">
                                                            <ContentCollection>
                                                                <dx:ContentControl>
                                                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout3" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                                        <Items>
                                                                            <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="false" Paddings-PaddingTop="10" ColumnCount="2">
                                                                                <Items>
                                                                                    <dx:LayoutItem ShowCaption="False" Width="50%" VerticalAlign="Middle" HorizontalAlign="Left">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxLabel ID="ASPxLabel7" Wrap="True" runat="server" Text="&#xf1e9; Fetch newly updated information from the records section." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="50%">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <div class="buttonsContainer">
                                                                                                    <table>
                                                                                                        <tr>
                                                                                                            <td>
                                                                                                                <dx:ASPxButton ID="ASPxButton1" runat="server" Text="Refresh &#xf021;" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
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
                                                                    <dx:ASPxFormLayout runat="server" ID="RecordsInformation" ClientInstanceName="RecordsInformation" CssClass="formLayout" Width="100%" Height="100%">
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
                                                                                <GroupBoxStyle>
                                                                                    <Caption Font-Bold="true" Font-Size="16" />
                                                                                </GroupBoxStyle>
                                                                                <Items>
                                                                                    <dx:LayoutItem ShowCaption="False" ColumnSpan="1">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <div class="card">
                                                                                                    <div class="card-content">
                                                                                                        <dx:ASPxFormLayout runat="server" ID="RecordsOverview" ClientInstanceName="RecordsOverview" CssClass="formLayout" ClientVisible="true" Width="100%" Height="100%">
                                                                                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                                                                            <Items>
                                                                                                                <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="false">
                                                                                                                    <GroupBoxStyle>
                                                                                                                        <Caption Font-Bold="true" Font-Size="16" />
                                                                                                                    </GroupBoxStyle>
                                                                                                                    <Items>
                                                                                                                        <dx:LayoutItem ShowCaption="False" HorizontalAlign="left" VerticalAlign="Middle">
                                                                                                                            <LayoutItemNestedControlCollection>
                                                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                                                    <dx:ASPxLabel ID="ASPxLabel51" Wrap="true" runat="server" Text="Request Information" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                                                    <dx:ASPxLabel ID="ASPxLabel52" Wrap="True" runat="server" Text="Details for the application appointment." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                                                            </LayoutItemNestedControlCollection>
                                                                                                                        </dx:LayoutItem>
                                                                                                                    </Items>
                                                                                                                </dx:LayoutGroup>
                                                                                                                <dx:LayoutGroup Caption="SCHEDULE Information" ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="true">
                                                                                                                    <SettingsItemCaptions Location="Top" />
                                                                                                                    <GroupBoxStyle>
                                                                                                                        <Caption Font-Bold="true" Font-Size="16" />
                                                                                                                    </GroupBoxStyle>
                                                                                                                    <Items>
                                                                                                                        <dx:LayoutItem FieldName="STRINGDATE" Caption="Last Updated " CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                                            <LayoutItemNestedControlCollection>
                                                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                                                    <dx:ASPxLabel ID="ASPxLabel12" ClientInstanceName="SchedOffice1" runat="server" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                                                            </LayoutItemNestedControlCollection>
                                                                                                                        </dx:LayoutItem>
                                                                                                                        <dx:LayoutItem FieldName="REMARKS" Caption="Remarks " CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                                            <LayoutItemNestedControlCollection>
                                                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                                                    <dx:ASPxLabel ID="ASPxLabel14" ClientInstanceName="PreSchedDate" runat="server" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                                                            </LayoutItemNestedControlCollection>
                                                                                                                        </dx:LayoutItem>
                                                                                                                        <dx:LayoutItem FieldName="STATUS_DESC" Caption="Request Status " CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                                            <LayoutItemNestedControlCollection>
                                                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                                                    <dx:ASPxLabel ID="txtRecordsStatus" ClientInstanceName="txtRecordsStatus" runat="server" Font-Size="Medium" Font-Bold="true" ForeColor="Red"></dx:ASPxLabel>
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
                                                                                    <dx:LayoutItem ShowCaption="False" ColumnSpan="2">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout2" ClientInstanceName="RecordsOverview" CssClass="formLayout" ClientVisible="true" Width="100%" Height="100%">
                                                                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                                                                                    <Items>
                                                                                                        <dx:LayoutGroup GroupBoxDecoration="None" UseDefaultPaddings="false">
                                                                                                            <GroupBoxStyle>
                                                                                                                <Caption Font-Bold="true" Font-Size="16" />
                                                                                                            </GroupBoxStyle>
                                                                                                            <Items>
                                                                                                                <dx:LayoutItem ShowCaption="False" HorizontalAlign="left" VerticalAlign="Middle">
                                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                                            <dx:ASPxLabel ID="ASPxLabel5" Wrap="true" runat="server" Text="Records Attachment" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                                            <dx:ASPxLabel ID="ASPxLabel6" Wrap="True" runat="server" Text="File Attachment with remarks." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                                                    </LayoutItemNestedControlCollection>
                                                                                                                </dx:LayoutItem>
                                                                                                            </Items>
                                                                                                        </dx:LayoutGroup>
                                                                                                        <dx:LayoutGroup Caption="SCHEDULE Information" GroupBoxDecoration="None" UseDefaultPaddings="false">
                                                                                                            <GroupBoxStyle>
                                                                                                                <Caption Font-Bold="true" Font-Size="16" />
                                                                                                            </GroupBoxStyle>
                                                                                                            <Items>
                                                                                                                <dx:LayoutItem ShowCaption="False">
                                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                                            <dx:ASPxGridView ID="IssuanceAttachment" ClientInstanceName="IssuanceAttachment" runat="server" AutoGenerateColumns="False" Width="100%" KeyFieldName="ID" EnableTheming="true" OnDataBinding="IssuanceAttachment_DataBinding" Paddings-Padding="0">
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
                                                                                                                                    <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="Remarks" VisibleIndex="0">
                                                                                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                                                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="Date Attached" VisibleIndex="1" Visible="true" Width="30%">
                                                                                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                                                        <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy"></PropertiesDateEdit>
                                                                                                                                    </dx:GridViewDataDateColumn>
                                                                                                                                    <dx:GridViewCommandColumn Caption="ACTION" VisibleIndex="5" Width="20%">
                                                                                                                                        <HeaderStyle HorizontalAlign="Center" />
                                                                                                                                        <CustomButtons>
                                                                                                                                            <dx:GridViewCommandColumnCustomButton ID="IssuancePreviewAttachment" Text="Preview" Visibility="AllDataRows">
                                                                                                                                                <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true"></Styles>
                                                                                                                                            </dx:GridViewCommandColumnCustomButton>
                                                                                                                                            <dx:GridViewCommandColumnCustomButton ID="IssuanceDownloadAttachment" Text="Download" Visibility="AllDataRows">
                                                                                                                                                <Styles Style-ForeColor="#35B86B" Style-HoverStyle-Font-Underline="true"></Styles>
                                                                                                                                            </dx:GridViewCommandColumnCustomButton>
                                                                                                                                        </CustomButtons>
                                                                                                                                    </dx:GridViewCommandColumn>
                                                                                                                                </Columns>
                                                                                                                            </dx:ASPxGridView>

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
                                                                                        <td>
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
                                                        <dx:TabPage Text="Client Document">
                                                            <ContentCollection>
                                                                <dx:ContentControl>
                                                                    <dx:ASPxGridView ID="UpdateDependentDocument" ClientInstanceName="UpdateDependentDocument" runat="server" KeyFieldName="ID" AutoGenerateColumns="false" Width="100%" OnDataBinding="UpdateDependentDocument_DataBinding" SettingsCommandButton-ApplyFilterButton-Styles-FocusRectStyle-BackColor="#fafbfc">
                                                                        <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="false" />
                                                                        <ClientSideEvents CustomButtonClick="OnDependentActionClick" />
                                                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5" Visible="false">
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
                                                </dx:ASPxPageControl>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>
                                </TabPages>
                            </dx:ASPxPageControl>
                            <dx:ASPxFormLayout runat="server" ID="DependentSearchLoading" ClientInstanceName="DependentSearchLoading" Width="100%" Paddings-PaddingBottom="14px">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                <Items>
                                    <dx:LayoutGroup ColCount="1" GroupBoxDecoration="None" UseDefaultPaddings="true">
                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="16" />
                                        </GroupBoxStyle>
                                        <Items>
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
                <dx:ASPxCallbackPanel ID="schedCalendarCallback" ClientInstanceName="schedCalendarCallback" runat="server" Width="100%" Height="100%">
                    <SettingsLoadingPanel Enabled="false" />
                    <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.SetText('Fetching Email....');LoadingPanel.Hide();}" EndCallback="onSchedCalendarEndCallback" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxPageControl ID="ASPxPageControl1" ClientInstanceName="SchedulingPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                                <TabPages>
                                    <dx:TabPage Text="Main">
                                        <ContentCollection>
                                            <dx:ContentControl>

                                                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout4" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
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
                                                                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout5" ClientInstanceName="ScheduleInformation" CssClass="formLayout" UseDefaultPaddings="false" ClientVisible="true" Width="100%" Height="100%">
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
                                                                                                                <dx:ASPxLabel ID="ASPxLabel8" Wrap="true" runat="server" Text="Application Information" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                                <dx:ASPxLabel ID="ASPxLabel9" Wrap="True" runat="server" Text="Details for the application appointment." Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>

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
                                                                                                                <dx:ASPxLabel ID="ASPxLabel10" ClientInstanceName="SchedOffice" runat="server" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                        </LayoutItemNestedControlCollection>

                                                                                                        <CaptionSettings Location="Top"></CaptionSettings>

                                                                                                        <CaptionStyle Font-Bold="True" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                                    </dx:LayoutItem>


                                                                                                    <dx:LayoutItem Caption="Preferred Appointment Date " CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                <dx:ASPxLabel ID="ASPxLabel13" ClientInstanceName="PreSchedDate" runat="server" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                        </LayoutItemNestedControlCollection>

                                                                                                        <CaptionSettings Location="Top"></CaptionSettings>

                                                                                                        <CaptionStyle Font-Bold="True" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                                    </dx:LayoutItem>
                                                                                                    <dx:LayoutItem Caption="Appointment Date " CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                <dx:ASPxLabel ID="ASPxLabel16" ClientInstanceName="SchedDate" runat="server" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
                                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                                        </LayoutItemNestedControlCollection>
                                                                                                        <CaptionSettings Location="Top"></CaptionSettings>

                                                                                                        <CaptionStyle Font-Bold="True" Font-Names="Roboto !important" Font-Size="1.01em" ForeColor="#525252"></CaptionStyle>
                                                                                                    </dx:LayoutItem>
                                                                                                    <dx:LayoutItem Caption="Appointment Time " CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                                        <LayoutItemNestedControlCollection>
                                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                                <dx:ASPxLabel ID="ASPxLabel17" ClientInstanceName="SchedTime" runat="server" Font-Bold="false" Font-Size="Medium"></dx:ASPxLabel>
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
                                                                                        <ClientSideEvents Click="function(s,e){ schedPopup.Show(); }" />
                                                                                        </dx:ASPxButton>
                                                                                    </td>
                                                                                    <td>
                                                                                        <dx:ASPxButton ID="ASPxButton2" ClientInstanceName="btnSchedNext" runat="server" Text="Next" CssClass="submitButton" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
                                                                                        <ClientSideEvents Click="onScheduleNextClick" />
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
                                                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout6" CssClass="formLayout" Paddings-PaddingLeft="20px" Width="100%" Height="100%">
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
                                                                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout7" ClientInstanceName="ScheduleInformation" CssClass="formLayout" UseDefaultPaddings="false" ClientVisible="true" Width="100%" Height="100%">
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
                                                                                <PanelCollection>
                                                                                    <dx:PanelContent>
                                                                                        <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout9" ClientInstanceName="ASPxFormLayout6" Width="100%" UseDefaultPaddings="false" Paddings-PaddingLeft="0" Paddings-PaddingRight="0">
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
                                                                                        </dx:ASPxButton>
                                                                                    </td>
                                                                                    <td>
                                                                                        <dx:ASPxButton ID="ASPxButton6" ClientInstanceName="btnSubmitApplication" CssClass="submitButton" runat="server" Text="SUBMIT APPLICATION" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" BackColor="#007BFF" ForeColor="White" Border-BorderWidth="1" Border-BorderColor="#007BFF">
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
                                                                                        <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout11" CssClass="formLayout">
                                                                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                                                                                            <Items>
                                                                                                <dx:LayoutItem ShowCaption="False">
                                                                                                    <LayoutItemNestedControlCollection>
                                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                                            <div class="center-align">
                                                                                                                <i class="fa fa-check-circle" style="color: red; font-size: 32px"></i>
                                                                                                                <dx:ASPxLabel ID="ASPxLabel26" ClientInstanceName="lblEvaluated" Text="APPLICATION EVALUATED" runat="server" Font-Size="Larger" Font-Bold="true" ClientVisible="true" Font-Names="Roboto !important"></dx:ASPxLabel>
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
                                                <dx:ASPxLabel ID="ASPxLabel58" runat="server" Text="Please select a valid date to proceed." Font-Bold="false" Font-Size="Large" ForeColor="GrayText" Font-Names="Roboto !important"></dx:ASPxLabel>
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
                            <dx:LayoutItem ShowCaption="False" VerticalAlign="Middle" HorizontalAlign="Right">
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







    <dx:ASPxLoadingPanel ID="LoadingPanel" runat="server" ClientInstanceName="LoadingPanel" Modal="true" Width="10%" LoadingDivStyle-Opacity="50" ImagePosition="Left" ImageSpacing="10px" />
    <script type="text/javascript" src="../Content/Javascript/issuance/issuance-appointment.js"></script>
</asp:Content>
