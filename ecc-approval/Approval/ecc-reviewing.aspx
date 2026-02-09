<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ecc-reviewing.aspx.cs" Inherits="BIIS_PORTAL.ecc_approval.Approval.ecc_reviewing" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        var ApplicationID = "";
        function onDetailsClick(s, e) {
            if (e.buttonID == 'DETAILS') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REF_NO', OnDetailsValues);
            }
        }
        function OnDetailsValues(values) {
            ApplicationID = values[0];
            $("#ReferenceID").val(values[1]);
            var indexTab = (ReviewingPageControl.GetActiveTab()).index;
            ReviewingPageControl.SetActiveTab(ReviewingPageControl.GetTab(indexTab + 1));
            ProfileCallback.PerformCallback(values[0]);
        }
        function Showinformation() {
            LoadingPanel.Hide();
            var elem = document.getElementById('RejectionDIV');
            if (lblstatus.GetValue() == "FOR REVIEWING")
                txtComplete.SetVisible(true);
            else
                chkdowngrade.SetEnabled(false)

            if (RejectNote.GetValue() != "")
                elem.style.display = "block";

            if (chkdowngrade.GetChecked()) {
                dateLatestTravel.SetEnabled(false);
                TravelGrid.SetEnabled(false);
            }
            else {
                dateLatestTravel.SetEnabled(true);
                TravelGrid.SetEnabled(true);
            }
        }
        function OnEvaluateClick() {
            if (confirm("Press OK to Confirm")) {
                if ((dateLatestTravel.GetValue() == "") || (dateLatestTravel.GetValue() == null) && (!chkdowngrade.GetChecked())) {
                    //dateLatestTravel.SetIsRequired(false);
                    alert("Travel Admission Required");
                }
                else {
                    ProfileCallback.PerformCallback("UPDATE");
                    LoadingPanel.SetText('Saving Changes.....')
                }
            }

        }
        function onBackClick() {
            MainGrid.Refresh();
            var indexTab = (ReviewingPageControl.GetActiveTab()).index;
            ReviewingPageControl.SetActiveTab(ReviewingPageControl.GetTab(indexTab - 1));
        }
        function onViewCLick(s, e) {
            if (e.buttonID == 'SELECT') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'TRAVEL_DATE', OnTravelDate);
            }
        }
        function OnTravelDate(values) {
            alert("Date Selected");
            var TravelDate = new Date(values).toLocaleDateString();
            dateLatestTravel.SetDate(new Date(TravelDate));
        }
        function OnEmailSending() {
            myemail.Show();
        }
        function OnSendClick() {
            if (confirm("Press OK to Confirm")) {
                if ((SendtoClient.GetValue() == "") || (SendtoClient.GetValue() == null))
                    alert("CANNOT SEND EMPTY MESSAGE");
                else
                    SendMailCallback.PerformCallback(ApplicationID);
            }
        }
        function DownGradeChange() {
            if (chkdowngrade.GetChecked()) {
                dateLatestTravel.SetEnabled(false);
                TravelGrid.SetEnabled(false);
            }
            else {
                dateLatestTravel.SetEnabled(true);
                TravelGrid.SetEnabled(true);
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <h4 style="color: black; text-align: center">EMIGRATION CLEARANCE CERTIFICATE</h4>
    <h5 style="color: black; text-align: center">REVIEWING SYSTEM</h5>
    <dx:ASPxPageControl ID="ReviewingPageControl" ClientInstanceName="ReviewingPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
        <TabPages>
            <dx:TabPage Text="Main">
                <ContentCollection>
                    <dx:ContentControl>
                        <div class="container">
                            <div class="row">
                                <div class="col s12">
                                    <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID">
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

                                        <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="REF_NO" Caption="REFERENCE ID" VisibleIndex="1">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="NAME" Caption="APPLICATION TYPE" VisibleIndex="2">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="STATUS_DESC" Caption="STATUS" VisibleIndex="3">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="PROFILE_ID" Visible="false" VisibleIndex="3">
                                            </dx:GridViewDataTextColumn>

                                            <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                                                <HeaderStyle HorizontalAlign="Center" />
                                                <CustomButtons>
                                                    <dx:GridViewCommandColumnCustomButton ID="DETAILS" Text="DETAILS" Visibility="AllDataRows">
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
            <dx:TabPage Name="ProfileInfo">
                <ContentCollection>
                    <dx:ContentControl>

                        <div class="1">
                            <div class="row">
                                <div class="col s11 offset-s1">
                                    <a href="#" onclick="onBackClick()" class="flow-text"><i class="fa fa-long-arrow-left"></i>&nbsp;Back to Main</a>
                                    <dx:ASPxCallbackPanel ID="ProfileCallback" ClientInstanceName="ProfileCallback" runat="server" OnCallback="ProfileCallback_Callback">
                                        <SettingsLoadingPanel Enabled="false" />
                                        <ClientSideEvents EndCallback="Showinformation" BeginCallback="function(s,e){ LoadingPanel.SetText('Loading Profile.....');LoadingPanel.Show(); }" />
                                        <PanelCollection>
                                            <dx:PanelContent>
                                                <asp:HiddenField ID="successcallback" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="ReferenceID" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="isExisting" ClientIDMode="Static" runat="server" />
                                                <div class="col s11 m11 xl11">
                                                    <dx:ASPxRoundPanel ID="trainingcourse" ClientInstanceName="trainingcourse" runat="server" Width="100%" Height="50px" AllowCollapsingByHeaderClick="true" Font-Size="13" Font-Bold="true" ShowCollapseButton="true" ShowHeader="false" BackColor="Transparent">
                                                        <PanelCollection>
                                                            <dx:PanelContent>
                                                                <dx:ASPxFormLayout runat="server" ID="AppGrid" ClientInstanceName="AppGrid" CssClass="formLayout" ClientVisible="true" Height="50%">
                                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="650" />
                                                                    <Items>
                                                                        <dx:LayoutGroup ShowCaption="False" ColCount="4" GroupBoxDecoration="None" UseDefaultPaddings="false">
                                                                            <SettingsItemCaptions Location="Bottom" HorizontalAlign="Center" />
                                                                            <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                                                <Breakpoints>
                                                                                    <dx:LayoutBreakpoint MaxWidth="300" ColumnCount="1" Name="S" />
                                                                                    <dx:LayoutBreakpoint MaxWidth="800" ColumnCount="2" Name="M" />
                                                                                    <dx:LayoutBreakpoint MaxWidth="1500" ColumnCount="4" Name="L" />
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
                                                                                <dx:LayoutItem FieldName="REF_NO" Caption="REFERENCE ID" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Center" Height="50%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxLabel ID="ASPxLabel6" ClientInstanceName="tbRefNo" runat="server" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>
                                                                                <dx:LayoutItem FieldName="REVIEWED_BY" Caption="REVIEWED BY:" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Center" Height="50%">
                                                                                    <LayoutItemNestedControlCollection>
                                                                                        <dx:LayoutItemNestedControlContainer>
                                                                                            <dx:ASPxLabel ID="ASPxLabel7" ClientInstanceName="tbReview" runat="server" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                                                                        </dx:LayoutItemNestedControlContainer>
                                                                                    </LayoutItemNestedControlCollection>
                                                                                </dx:LayoutItem>
                                                                                <dx:LayoutItem FieldName="APPROVED_BY" Caption="APPROVED/REJECTED BY:" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Center" Height="50%">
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
                                                <div class="col s11 m11 l4 xl4">
                                                    <div class="card">
                                                        <div class="card-content">
                                                            <dx:ASPxFormLayout runat="server" ID="PersonalLayout" ClientInstanceName="PersonalLayout" CssClass="formLayout" UseDefaultPaddings="false" ClientVisible="true">
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="590" />
                                                                <Items>
                                                                    <dx:LayoutGroup ShowCaption="False" GroupBoxDecoration="HeadingLine" UseDefaultPaddings="false" Paddings-PaddingTop="10">
                                                                        <SettingsItemCaptions Location="Top" HorizontalAlign="Center" />
                                                                        <GroupBoxStyle>
                                                                            <Caption Font-Bold="true" Font-Size="13" />
                                                                        </GroupBoxStyle>
                                                                        <Items>
                                                                            <dx:LayoutItem Caption="Profile Image" HorizontalAlign="Center" CaptionStyle-Font-Size="Medium" CaptionStyle-Font-Bold="true">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxBinaryImage ID="ProfileImage" ClientInstanceName="ProfileImage" runat="server" ShowLoadingImage="true" Width="250px" Height="250px" Border-BorderStyle="Groove" Border-BorderWidth="1px" BorderBottom-BorderColor="Gray" CssClass="responsive-img"></dx:ASPxBinaryImage>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                        </Items>
                                                                    </dx:LayoutGroup>
                                                                    <dx:LayoutGroup ShowCaption="False" ColCount="2" GroupBoxDecoration="HeadingLine" UseDefaultPaddings="false" Width="100%">
                                                                        <SettingsItemCaptions Location="Top" />
                                                                        <GroupBoxStyle>
                                                                            <Caption Font-Bold="true" Font-Size="13" />
                                                                        </GroupBoxStyle>
                                                                        <GridSettings StretchLastItem="true" ChangeCaptionLocationAtWidth="660">
                                                                            <Breakpoints>
                                                                                <dx:LayoutBreakpoint MaxWidth="300" ColumnCount="1" Name="S" />
                                                                                <dx:LayoutBreakpoint MaxWidth="590" ColumnCount="2" Name="M" />
                                                                            </Breakpoints>
                                                                        </GridSettings>
                                                                        <Items>
                                                                            <dx:LayoutItem FieldName="LastName" Caption="Last Name" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="Medium" CaptionStyle-Font-Bold="true">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="lblLastName" runat="server" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="FirstName" Caption="First Name" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="Medium" CaptionStyle-Font-Bold="true">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="lblFirstName" runat="server" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="Sex" Caption="Gender" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="Medium" CaptionStyle-Font-Bold="true">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel1" runat="server" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="BirthDate" Caption="Date Of Birth" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="Medium" CaptionStyle-Font-Bold="true">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel2" runat="server" Font-Size="Large" Font-Bold="true" DisplayFormatString="MMMM dd, yyyy"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="Citizenship" Caption="Citizenship" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="Medium" CaptionStyle-Font-Bold="true">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="ASPxLabel3" runat="server" Font-Size="Large" Font-Bold="true"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem Caption="Status" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="Medium" CaptionStyle-Font-Bold="true">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="lblstatus" ClientInstanceName="lblstatus" runat="server" Font-Size="Large" Font-Bold="true" ForeColor="Red"></dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                        </Items>
                                                                    </dx:LayoutGroup>
                                                                </Items>
                                                            </dx:ASPxFormLayout>
                                                        </div>
                                                    </div>
                                                    <div id="RejectionDIV" class="card" style="padding: 0px,0px,0px,0px; display: none;">
                                                        <dx:ASPxRoundPanel ID="trainingdesc" ClientInstanceName="trainingdesc" HeaderText="DISAPPROVAL NOTE" runat="server" Width="100%" AllowCollapsingByHeaderClick="true" Font-Size="13" Font-Bold="true" ShowCollapseButton="true" Collapsed="true">
                                                            <PanelCollection>
                                                                <dx:PanelContent>
                                                                    <dx:ASPxFormLayout runat="server" ID="REGNOTE" ClientInstanceName="REGNOTE" CssClass="formLayout" UseDefaultPaddings="false" ClientVisible="true" Width="100%" Height="100%">
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="1000" />
                                                                        <Items>
                                                                            <dx:LayoutGroup ShowCaption="False" ColCount="1" GroupBoxDecoration="HeadingLine" UseDefaultPaddings="false">
                                                                                <SettingsItemCaptions Location="Top" />
                                                                                <GroupBoxStyle>
                                                                                    <Caption Font-Bold="true" Font-Size="13" />
                                                                                </GroupBoxStyle>
                                                                                <Items>
                                                                                    <dx:LayoutItem FieldName="REG_NOTE" ShowCaption="False">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxLabel ID="RejectNote" ClientInstanceName="RejectNote" runat="server" Font-Size="Large" Font-Bold="true" ForeColor="Red"></dx:ASPxLabel>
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
                                                    <div class="card">
                                                        <dx:ASPxRoundPanel ID="ASPxRoundPanel1" ClientInstanceName="trainingdesc" HeaderText="REVIEWER ACTION" runat="server" Width="100%" AllowCollapsingByHeaderClick="true" Font-Size="13" Font-Bold="true" ShowCollapseButton="true" Collapsed="true">
                                                            <PanelCollection>
                                                                <dx:PanelContent>

                                                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout1" ClientInstanceName="REGNOTE" CssClass="formLayout" UseDefaultPaddings="false" ClientVisible="true" Paddings-PaddingTop="0" Height="100%" Width="100%">
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="1000" />
                                                                        <Items>
                                                                            <dx:LayoutGroup ShowCaption="False" ColCount="1" GroupBoxDecoration="HeadingLine" UseDefaultPaddings="false">
                                                                                <SettingsItemCaptions Location="Top" />
                                                                                <GroupBoxStyle>
                                                                                    <Caption Font-Bold="true" Font-Size="13" />
                                                                                </GroupBoxStyle>
                                                                                <Items>
                                                                                    <dx:LayoutItem Caption="REVIEWER INSTRUCTION" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <dx:ASPxLabel ID="ASPxLabel9" Text="You can send Email Instruction to the client using this action" runat="server" Font-Size="Large" Font-Bold="true" ForeColor="Blue"></dx:ASPxLabel>
                                                                                            </dx:LayoutItemNestedControlContainer>
                                                                                        </LayoutItemNestedControlCollection>
                                                                                    </dx:LayoutItem>
                                                                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                                                        <LayoutItemNestedControlCollection>
                                                                                            <dx:LayoutItemNestedControlContainer>
                                                                                                <table>
                                                                                                    <tr>
                                                                                                        <td style="padding-right: 0px; padding-top: 0px">
                                                                                                            <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="txtSendEmail" runat="server" Text="SEND CLIENT EMAIL" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false">
                                                                                                                <ClientSideEvents Click="OnEmailSending" />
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
                                                        </dx:ASPxRoundPanel>
                                                    </div>
                                                </div>
                                                <div class="col s11 m11 l7 xl7">
                                                    <div class="card">
                                                        <div class="card-content">
                                                            <dx:ASPxCallback ID="PrintCallback" ClientInstanceName="PrintCallback" runat="server">
                                                            </dx:ASPxCallback>
                                                            <dx:ASPxFormLayout runat="server" ID="ApplicationDetails" ClientInstanceName="ApplicationDetails" Width="100%">
                                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="800" />
                                                                <Items>
                                                                    <dx:LayoutGroup Caption="Person Information" ColCount="3" GroupBoxDecoration="HeadingLine">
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
                                                                            <dx:LayoutItem FieldName="ECC_VALIDITY" Caption="ECC Validity" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxDateEdit ID="dateEccValidity" ClientInstanceName="dateEccValidity" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="ECC Validity" NullTextStyle-Font-Italic="true" EditFormat="Custom">
                                                                                            
                                                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                        </dx:ASPxDateEdit>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="LATEST_TRAVEL" Caption="Latest Admission" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxDateEdit ID="dateLatestTravel" ClientInstanceName="dateLatestTravel" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="Latest Admission" NullTextStyle-Font-Italic="true">
                                                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />

                                                                                        </dx:ASPxDateEdit>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="ECC_EXPIRY" Caption="Expiry Of Authorized To Stay" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxDateEdit ID="dateStay" ClientInstanceName="dateStay" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="Expiry Of Authorized To Stay" NullTextStyle-Font-Italic="true">
                                                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />

                                                                                        </dx:ASPxDateEdit>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="ICARD" Caption="I-Card Number" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxTextBox runat="server" ID="tbicardnumber" Text="" NullText="I-Card Number" NullTextStyle-Font-Italic="true">
                                                                                        </dx:ASPxTextBox>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>


                                                                            <dx:LayoutItem FieldName="ICR" Caption="CRTV/CRPE/CRTS/CRTT/ICR" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxTextBox runat="server" ID="tbicrnumber" Text="" NullText="ICR Number" NullTextStyle-Font-Italic="true">
                                                                                        </dx:ASPxTextBox>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="DOWNGRADED" Caption="DOWNGRADED" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxCheckBox ID="chkdowngrade" ClientInstanceName="chkdowngrade" Text="Downgraded To 9A" Font-Size="X-Large" runat="server">
                                                                                            <ClientSideEvents CheckedChanged="DownGradeChange" />
                                                                                        </dx:ASPxCheckBox>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>

                                                                        </Items>
                                                                    </dx:LayoutGroup>

                                                                    <dx:LayoutGroup Caption="Passport Information" ColCount="3" GroupBoxDecoration="HeadingLine">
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
                                                                            <dx:LayoutItem FieldName="PassportNo" Caption="Passport Number" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxTextBox runat="server" ID="tbsrcnumber" Text="" NullText="Passport Number" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                        </dx:ASPxTextBox>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="PassportExpiry" Caption="Expiry Date" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxDateEdit ID="dateIssued" ClientInstanceName="dateIssued" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="Expiry Date" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />

                                                                                        </dx:ASPxDateEdit>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="IssuedAt" Caption="Place Issued" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                <SpanRules>
                                                                                    <dx:SpanRule ColumnSpan="1" RowSpan="1" BreakpointName="S"></dx:SpanRule>
                                                                                    <dx:SpanRule ColumnSpan="2" RowSpan="1" BreakpointName="M"></dx:SpanRule>
                                                                                </SpanRules>
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxTextBox runat="server" ID="tbplaceIssued" Text="" NullText="Passport Number" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                        </dx:ASPxTextBox>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="REMARKS" Caption="Remarks" Name="RemarksBox" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" ColumnSpan="3">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxMemo ID="txtremarks" ClientInstanceName="txtremarks" runat="server" Height="120px"></dx:ASPxMemo>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <table>
                                                                                            <tr>
                                                                                                <td style="padding-right: 0px; padding-top: 10px">
                                                                                                    <dx:ASPxButton ID="txtComplete" ClientInstanceName="txtComplete" runat="server" Text="VALIDATE APPLICATION" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="false">
                                                                                                        <ClientSideEvents Click="OnEvaluateClick" />
                                                                                                    </dx:ASPxButton>
                                                                                                </td>
                                                                                            </tr>
                                                                                        </table>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem ShowCaption="False">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxLabel ID="warninglbl" runat="server" Text="*Fill Out/Edit The Necessary Fields." Enabled="false" Font-Bold="true" Font-Size="Medium">
                                                                                            <DisabledStyle ForeColor="Red"></DisabledStyle>
                                                                                        </dx:ASPxLabel>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                        </Items>
                                                                    </dx:LayoutGroup>

                                                                </Items>
                                                            </dx:ASPxFormLayout>

                                                        </div>
                                                    </div>
                                                    <div class="card">
                                                        <div class="card-content">
                                                            <h4 style="color: black; text-align: center">LATEST TRAVEL ADMISSION</h4>

                                                            <dx:ASPxGridView ID="TravelGrid" ClientInstanceName="TravelGrid" runat="server" AutoGenerateColumns="false" Width="100%" OnPageIndexChanged="TravelGrid_PageIndexChanged">
                                                                <ClientSideEvents CustomButtonClick="onViewCLick" />
                                                                <SettingsLoadingPanel ImagePosition="Top" />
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
                                                                    <dx:GridViewDataDateColumn FieldName="TRAVEL_TYPE" CellStyle-Font-Bold="true" Caption="Travel Type" VisibleIndex="6"></dx:GridViewDataDateColumn>
                                                                    <dx:GridViewDataDateColumn FieldName="TRAVEL_DATE" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" SortOrder="Descending" Caption="Travel Date" VisibleIndex="6">
                                                                    </dx:GridViewDataDateColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="TRAVEL_PORT" Caption="Port" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="FLIGHT_NO" Caption="Flight No" VisibleIndex="8"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="ORIGIN" Caption="Origin" VisibleIndex="8"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="DESTINATION" Caption="Destination" VisibleIndex="8"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="TRAVEL_DOC_NUM" Caption="Travel Doc" VisibleIndex="8"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="10">
                                                                        <HeaderStyle HorizontalAlign="Center" />
                                                                        <CustomButtons>
                                                                            <dx:GridViewCommandColumnCustomButton ID="SELECT" Text="SELECT" Visibility="AllDataRows">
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
                                                            <br />
                                                            <dx:ASPxLabel ID="ASPxLabel4" runat="server" Text="*Click Select For Latest Travel." Enabled="false" Font-Bold="true" Font-Size="Medium">
                                                                <DisabledStyle ForeColor="Red"></DisabledStyle>
                                                            </dx:ASPxLabel>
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
    <%-- EMAIL POPUP --%>
    <dx:ASPxPopupControl ID="myemail" runat="server" ClientInstanceName="myemail" HeaderText="Email" CloseOnEscape="false" CloseAction="OuterMouseClick" ShowFooter="false">
        <ContentStyle Paddings-Padding="0" Paddings-PaddingTop="12" />
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" MaxWidth="500px" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallback ID="SendMailCallback" ClientInstanceName="SendMailCallback" runat="server" OnCallback="SendMailCallback_Callback">
                    <ClientSideEvents BeginCallback="function(s,e){ LoadingPanel.SetText('Sending Email.....');LoadingPanel.Show(); }" EndCallback="function(s,e){LoadingPanel.Hide();myemail.Hide(); SendtoClient.SetText('');M.toast({ html: 'EMAIL SENT', displayLength: 3000 });  }" />
                </dx:ASPxCallback>
                <dx:ASPxCallbackPanel ID="emailPopulate" ClientInstanceName="emailPopulate" runat="server">
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout ID="ASPxFormLayout8" runat="server" Width="100%" Height="100%" UseDefaultPaddings="true" Paddings-PaddingLeft="20px">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                                <Items>
                                    <dx:LayoutGroup Caption="" ColCount="2" GroupBoxDecoration="None" UseDefaultPaddings="false">
                                        <Paddings PaddingTop="10px"></Paddings>
                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="14" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem Caption="Email Message" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" Width="100%" ColumnSpan="2">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                                        <dx:ASPxMemo ID="SendtoClient" ClientInstanceName="SendtoClient" runat="server" Height="200px"></dx:ASPxMemo>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <table>
                                                            <tr>
                                                                <td style="padding-right: 10px;">
                                                                    <dx:ASPxButton ID="ASPxButton2" ClientInstanceName="txtComplete" runat="server" Text="SEND EMAIL" AutoPostBack="false">
                                                                        <ClientSideEvents Click="OnSendClick" />
                                                                    </dx:ASPxButton>
                                                                </td>
                                                                <td>
                                                                    <dx:ASPxButton ID="ASPxButton3" ClientInstanceName="txtCancel" runat="server" Text="CANCEL" AutoPostBack="false">
                                                                        <ClientSideEvents Click="function(s, e) {myemail.Hide();}"></ClientSideEvents>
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



    <dx:ASPxLoadingPanel ID="LoadingPanel" runat="server" ClientInstanceName="LoadingPanel" Modal="true" Width="10%" LoadingDivStyle-Opacity="50" ImagePosition="Top" Image-Url="/assets/images/rolling.svg" />
    <script type="text/javascript" src="/ecc-approval/js/materialize.min.js"></script>
</asp:Content>
