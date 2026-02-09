<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="application-main.aspx.cs" Inherits="BIIS_PORTAL.bi_bsi.Admin.application_main" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <!--Import Google Icon Font-->
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet" />
    <!--Let browser know website is optimized for mobile-->
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons" />
    <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Roboto|Varela+Round" />
    <link rel="stylesheet" href="../Content/Css/application-evaluation.css" />
    <script type="text/javascript" src="../Content/Javascript/application-main.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <dx:ASPxPageControl ID="ApprovalPageControl" ClientInstanceName="ApprovalPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
        <TabPages>
            <dx:TabPage Text="Main">
                <ContentCollection>
                    <dx:ContentControl>
                        <div class="1">
                            <div class="row">
                                <div class="col s10 offset-l1">
                                    <h4 style="color: black; text-align: center">RA 9225 APPLICATIONS</h4>
                                    <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnDataBinding="MainGrid_DataBinding">
                                        <ClientSideEvents CustomButtonClick="onDetailsClick" ToolbarItemClick="onComplianceClick" />
                                        <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="527"></SettingsAdaptivity>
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
                                            <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="REFERENCE ID" VisibleIndex="1">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="2">
                                                <CellStyle HorizontalAlign="Left"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="SERVICE_NAME" Caption="APPLICATION TYPE" VisibleIndex="3">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="STATUS_DESC" Caption="APPLICATION STATUS" VisibleIndex="4">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="SERVICE_ID" Caption="SERVICE ID" VisibleIndex="5" Visible="false">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Caption="APPLICATION FILED" VisibleIndex="6">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy"></PropertiesDateEdit>
                                            </dx:GridViewDataDateColumn>
                                            <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="6">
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
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                    </dx:ASPxGridView>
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
                                        <ClientSideEvents BeginCallback="function(s,e){LoadingPanel.Show();}" EndCallback="ApplicationInformationEndCallback" />
                                        <PanelCollection>
                                            <dx:PanelContent>


                                                <asp:HiddenField ID="Evalhidden" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="Revhidden" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="Rechidden" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="Apphidden" ClientIDMode="Static" runat="server" />

                                                <asp:HiddenField ID="successcallback" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="dependentCallback" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="HAppointmentDate" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="AppointmentID" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="PreferedDate" ClientIDMode="Static" runat="server" />
                                                <div class="col s11 m11 xl11">
                                                    <dx:ASPxRoundPanel ID="TopLayout" ClientInstanceName="TopLayout" Visible="false" runat="server" Width="100%" Height="50px" AllowCollapsingByHeaderClick="true" Font-Size="13" Font-Bold="true" ShowCollapseButton="true" ShowHeader="false" BackColor="#eff2f7" Border-BorderColor="Transparent" Border-BorderWidth="0">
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
                                                                                <dx:LayoutItem FieldName="ID" Caption="APPLICATION ID" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Center" Height="50%">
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
                                                                                        <dx:ASPxLabel ID="ASPxLabel2" Wrap="true" runat="server" Text="Application Information" Font-Bold="true" Font-Size="Medium"></dx:ASPxLabel>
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
                                                                                        <dx:ASPxLabel ID="ASPxLabel15" ClientInstanceName="lbllastUpdated" runat="server" Text="-----" Font-Size="Medium" Font-Bold="false"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="SERVICE_NAME" Caption="Application Type" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="lblLastName" runat="server" Font-Size="Medium" Font-Bold="false"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="REMARKS" Caption="Remarks" CaptionStyle-Font-Size="1.01em" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" CaptionStyle-ForeColor="#525252" CaptionStyle-Font-Names="Roboto !important">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel3" runat="server" Font-Size="Medium" Font-Bold="false"></dx:ASPxLabel>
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
                                                                                        <dx:ASPxLabel ID="ASPxLabel4" ClientInstanceName="txtStatus" runat="server" Font-Size="Medium" Font-Bold="false" ForeColor="Red"></dx:ASPxLabel>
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
                                                                                <dx:ASPxPageControl ID="PrincipalInformationControl" ClientInstanceName="PrincipalInformationControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-Border-BorderStyle="Solid" ActiveTabStyle-BackColor="White" ActiveTabStyle-Border-BorderColor="White" ActiveTabStyle-BorderBottom-BorderColor="#7986CD" TabStyle-HoverStyle-BackColor="#f8f9fa" ActiveTabStyle-Border-BorderWidth="2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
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
                                                                                                                                <dx:ASPxTextBox runat="server" ID="txtIssuanceplace" ClientInstanceName="txtIssuanceplace" Text="" NullText="Issuance Place" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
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
                                                                                                    <dx:ASPxGridView ID="iCardInformation" ClientInstanceName="iCardInformation" runat="server" AutoGenerateColumns="False" OnDataBinding="iCardInformation_DataBinding" Width="100%">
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
                                                                                        <dx:TabPage Text="Principal Documents" TabStyle-Paddings-PaddingLeft="10px">
                                                                                            <ContentCollection>
                                                                                                <dx:ContentControl>
                                                                                                    <dx:ASPxGridView ID="PrincipalDocuments" ClientInstanceName="PrincipalDocuments" runat="server" AutoGenerateColumns="False" OnDataBinding="PrincipalDocuments_DataBinding">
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
                                                                                                        <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />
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
                                                                                        <dx:TabPage Text="Complied Documents" Name="CompliedDocuments" ClientVisible="true" TabStyle-Paddings-PaddingLeft="10px">
                                                                                            <ContentCollection>
                                                                                                <dx:ContentControl>
                                                                                                    <dx:ASPxGridView ID="CompliedGrid" ClientInstanceName="CompliedGrid" runat="server" AutoGenerateColumns="False" OnDataBinding="CompliedGrid_DataBinding">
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
                                                                                                        <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />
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
                                                </div>

                                                <%-- BUTTON --%>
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
    <dx:ASPxLoadingPanel ID="EmailSent" runat="server" ClientInstanceName="EmailSent" Modal="true" Width="10%" LoadingDivStyle-Opacity="50" ImagePosition="Left" ImageSpacing="10px" Text="Sending Email....." />

    <%-- FILE POPUP --%>
    <dx:ASPxPopupControl runat="server" ID="DocumentPreview" ClientInstanceName="DocumentPreview" PopupHorizontalAlign="WindowCenter"
        PopupVerticalAlign="WindowCenter" ScrollBars="None" CloseAnimationType="Fade" Modal="true" AutoUpdatePosition="True"
        HeaderText="Document Preview" HeaderStyle-HorizontalAlign="Center" EnableViewState="false" PopupAnimationType="None" AllowDragging="true" Height="700px" Width="750px">
    </dx:ASPxPopupControl>


    <%-- APPLICATION LOGS --%>
    <dx:ASPxPopupControl ID="ApplicationLogs" runat="server" CloseAction="OuterMouseClick" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="ApplicationLogs"
        ShowFooter="true"
        ShowCloseButton="true"
        FooterText="RA 9225 System | Bureau of Immigration"
        Font-Names="Roboto !important"
        FooterStyle-Font-Names="Roboto !important"
        HeaderStyle-Paddings-PaddingBottom="5px" HeaderStyle-Paddings-PaddingTop="5px" HeaderStyle-Wrap="True"
        HeaderStyle-BackColor="#17a2b8" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular"
        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" ShowHeader="false" BorderTop-BorderColor="#007BFF" BorderTop-BorderWidth="5" FooterStyle-BackColor="#eeeeee" FooterStyle-Paddings-PaddingTop="5px">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxWidth="600px" />

        <FooterStyle BackColor="#EEEEEE" Font-Names="Roboto !important">
            <Paddings PaddingTop="5px"></Paddings>
        </FooterStyle>

        <HeaderStyle Wrap="True" BackColor="#17A2B8" Font-Names="Roboto Regular" ForeColor="White">
            <Paddings PaddingTop="5px" PaddingBottom="5px"></Paddings>
        </HeaderStyle>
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

        <FooterStyle BackColor="#EEEEEE" Font-Names="Roboto !important">
            <Paddings PaddingTop="5px"></Paddings>
        </FooterStyle>

        <HeaderStyle Wrap="True" BackColor="#17A2B8" Font-Names="Roboto !important" ForeColor="White">
            <Paddings PaddingTop="5px" PaddingBottom="5px"></Paddings>
        </HeaderStyle>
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
                                        <Paddings PaddingTop="10px"></Paddings>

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
                                                                <dx:GridViewDataTextColumn FieldName="APP_ID" VisibleIndex="1" Visible="false" >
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

                                <Paddings PaddingLeft="20px"></Paddings>
                            </dx:ASPxFormLayout>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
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
                                                                                        <td style="padding-right: 10px;">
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
                                                                            <dx:ASPxButton ID="ASPxButton15" runat="server" Text="Refresh &#xf021;" Font-Bold="true" AutoPostBack="false" CssClass="submitButton" EnableTheming="true" RenderMode="Outline" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" HorizontalAlign="Center" Border-BorderWidth="0" BorderLeft-BorderColor="White" ForeColor="#42526e" BackColor="#eeeeee" HoverStyle-BackColor="#858a93">
                                                                            </dx:ASPxButton>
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
    </dx:ASPxPopupControl>

</asp:Content>
