<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ecc-printing-form.aspx.cs" Inherits="BIIS_PORTAL.ecc_approval.Approval.ecc_printing_form" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        var ApplicationID = "";
        var ParentID = "";

        function onDetailsClick(s, e) {
            if (e.buttonID == 'DETAILS') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID;PARENT_ID', OnDetailsValues);
            }
        }
        function OnDetailsValues(values) {
            ApplicationID = values[0];
            ParentID = values[1];
            $("#ParentID").val(ParentID);
            var indexTab = (ReviewingPageControl.GetActiveTab()).index;
            ReviewingPageControl.SetActiveTab(ReviewingPageControl.GetTab(indexTab + 1));
            ProfileCallback.PerformCallback(values[0]);
        }
        function Showinformation() {
            LoadingPanel.Hide();
        }
        function OnEvaluateClick() {
            if (confirm("Press OK to Confirm")) {
                DataPopulateCallback.PerformCallback(ApplicationID);
                LoadingPanel.SetText('Generating File.....')
                LoadingPanel.Show();
            }
        }
        function onBackClick() {
            MainGrid.Refresh();
            var indexTab = (ReviewingPageControl.GetActiveTab()).index;
            ReviewingPageControl.SetActiveTab(ReviewingPageControl.GetTab(indexTab - 1));
        }

        function DataPopulateEnd() {
            if ((ParentID == "") || (ParentID == null))
                window.open('/ecc-approval/approval/ecc-printingreport.aspx?ReportID=' + ApplicationID + '&Page=Resend', '_self');
            else
                window.open('/ecc-approval/approval/ecc-printingexemp.aspx?ReportID=' + ApplicationID + '&ParentID=' + ParentID + '&Page=Resend', '_self');
        }
        function onSendClick() {
            if (confirm("Press OK to Confirm"))
                myemail.Show();
        }
        function onSubmitCLick() {
            myemail.Hide();
            SendEmailCallback.PerformCallback(ApplicationID);
            SendingPanel.Show();
        }
        function EmailPopulate() {
            emailPopulate.PerformCallback(ApplicationID);
        }
        function SendEmailCallbackEnd() {
            M.toast({ html: 'SENDING COMPLETE', displayLength: 3000 });
            SendingPanel.Hide();
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <h4 style="color: black; text-align: center">EMIGRATION CLEARANCE CERTIFICATE</h4>
    <h5 style="color: black; text-align: center">MANAGE RELEASED</h5>
    <dx:ASPxPageControl ID="ReviewingPageControl" ClientInstanceName="ReviewingPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false">
        <TabPages>
            <dx:TabPage Text="Main">
                <ContentCollection>
                    <dx:ContentControl>
                        <div class="container">
                            <div class="row">
                                <div class="col s12">
                                    <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID">
                                        <ClientSideEvents CustomButtonClick="onDetailsClick" />
                                        <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....."/>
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
                                            <dx:GridViewDataTextColumn FieldName="PARENT_ID" Visible="false" VisibleIndex="3">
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
                                    <dx:ASPxCallback ID="SendEmailCallback" ClientInstanceName="SendEmailCallback" runat="server" OnCallback="SendEmailCallback_Callback">
                                        <ClientSideEvents EndCallback="SendEmailCallbackEnd" />
                                    </dx:ASPxCallback>
                                    <dx:ASPxCallback ID="DataPopulateCallback" ClientInstanceName="DataPopulateCallback" runat="server" OnCallback="DataPopulateCallback_Callback">
                                        <ClientSideEvents EndCallback="DataPopulateEnd" />
                                    </dx:ASPxCallback>
                                    <dx:ASPxCallbackPanel ID="ProfileCallback" ClientInstanceName="ProfileCallback" runat="server" OnCallback="ProfileCallback_Callback">
                                        <SettingsLoadingPanel Enabled="false" />
                                        <ClientSideEvents EndCallback="Showinformation" BeginCallback="function(s,e){ LoadingPanel.SetText('Loading Profile.....'); LoadingPanel.Show(); }" />
                                        <PanelCollection>
                                            <dx:PanelContent>
                                                <asp:HiddenField ID="successcallback" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="TravelDateHidden" ClientIDMode="Static" runat="server" />
                                                <asp:HiddenField ID="ParentID" ClientIDMode="Static" runat="server" />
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
                                                                                <dx:LayoutItem FieldName="APPROVED_BY" Caption="APPROVED BY:" Paddings-PaddingBottom="9px" CaptionStyle-Font-Size="11" CaptionStyle-Font-Bold="true" HorizontalAlign="Center" Height="50%">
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
                                                                                        <dx:ASPxBinaryImage ID="ProfileImage" runat="server" ShowLoadingImage="true" Width="250px" Height="250px" Border-BorderStyle="Groove" Border-BorderWidth="1px" BorderBottom-BorderColor="Gray" CssClass="responsive-img"></dx:ASPxBinaryImage>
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
                                                </div>
                                                <div class="col s11 m11 l7 xl7">
                                                    <div class="card">
                                                        <div class="card-content">
                                                            <dx:ASPxCallback ID="PrintCallback" ClientInstanceName="PrintCallback" runat="server">
                                                            </dx:ASPxCallback>
                                                            <dx:ASPxFormLayout runat="server" ID="ApplicationDetails" ClientInstanceName="ApplicationDetails">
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
                                                                                        <dx:ASPxDateEdit ID="dateEccValidity" ClientInstanceName="dateEccValidity" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="ECC Validity" NullTextStyle-Font-Italic="true" EditFormat="Custom" ClientReadOnly="true">
                                                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                        </dx:ASPxDateEdit>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="LATEST_TRAVEL" Caption="Latest Travel" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxDateEdit ID="dateLatestTravel" ClientInstanceName="dateLatestTravel" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="Latest Admission" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                        </dx:ASPxDateEdit>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem FieldName="ECC_EXPIRY" Caption="Expiry Of Authorized To Stay" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxDateEdit ID="dateStay" ClientInstanceName="dateStay" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="Expiry Of Authorized To Stay" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                        </dx:ASPxDateEdit>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>

                                                                            <dx:LayoutItem FieldName="ICARD" Caption="I-Card Number" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxTextBox runat="server" ID="tbicardnumber" Text="" NullText="I-Card Number" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                        </dx:ASPxTextBox>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>

                                                                            <dx:LayoutItem FieldName="ICR" Caption="CRTV/CRPE/CRTS/CRTT/ICR" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxTextBox runat="server" ID="tbicrnumber" Text="" NullText="ICR Number" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
                                                                                        </dx:ASPxTextBox>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                                <dx:LayoutItem FieldName="DOWNGRADED" Caption="DOWNGRADED" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <dx:ASPxCheckBox ID="chkdowngrade" ClientInstanceName="chkdowngrade" Text="Downgraded To 9A" Font-Size="X-Large" runat="server" ClientReadOnly="true">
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
                                                                                        <dx:ASPxMemo ID="txtremarks" ClientInstanceName="txtremarks" runat="server" Height="120px" ClientReadOnly="true"></dx:ASPxMemo>
                                                                                    </dx:LayoutItemNestedControlContainer>
                                                                                </LayoutItemNestedControlCollection>
                                                                            </dx:LayoutItem>
                                                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <table>
                                                                                            <tr>
                                                                                                <td style="padding-right: 20px; padding-top: 10px">
                                                                                                    <dx:ASPxButton ID="txtComplete" ClientInstanceName="txtComplete" runat="server" Text="PRINT APPLICATION" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                                                                        <ClientSideEvents Click="OnEvaluateClick" />
                                                                                                    </dx:ASPxButton>
                                                                                                </td>
                                                                                                <td style="padding-right: 0px; padding-top: 10px">
                                                                                                    <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="txtresend" runat="server" Text="RE-SEND EMAIL" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                                                                        <ClientSideEvents Click="onSendClick" />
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
    <dx:ASPxLoadingPanel ID="LoadingPanel" runat="server" ClientInstanceName="LoadingPanel" Modal="true" Width="10%" LoadingDivStyle-Opacity="50" ImagePosition="Top" Image-Url="/assets/images/rolling.svg"/>
    <dx:ASPxLoadingPanel ID="SendingPanel" runat="server" ClientInstanceName="SendingPanel" Modal="true" Width="10%" LoadingDivStyle-Opacity="50" ImagePosition="Top" Image-Url="/assets/images/rolling.svg" Text="Sending File....." />

    <%-- EMAIL POPUP --%>
    <dx:ASPxPopupControl ID="myemail" runat="server" ClientInstanceName="myemail" HeaderText="Email" CloseOnEscape="false" CloseAction="OuterMouseClick" ShowFooter="false">
        <ContentStyle Paddings-Padding="0" Paddings-PaddingTop="12" />
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" MaxWidth="500px" />
        <ClientSideEvents PopUp="EmailPopulate" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="emailPopulate" ClientInstanceName="emailPopulate" runat="server" OnCallback="emailPopulate_Callback">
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

                                            <dx:LayoutItem Caption="Client Email" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top" CaptionStyle-Font-Bold="true" Width="100%" ColumnSpan="2">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                                        <dx:ASPxTextBox runat="server" ID="txtEmail" Text="">
                                                        </dx:ASPxTextBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>

                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <table>
                                                            <tr>
                                                                <td style="padding-right: 10px; padding-top: 10px">
                                                                    <dx:ASPxButton ID="ASPxButton2" ClientInstanceName="txtComplete" runat="server" Text="RESEND" AutoPostBack="false">
                                                                        <ClientSideEvents Click="onSubmitCLick" />
                                                                    </dx:ASPxButton>
                                                                </td>
                                                                <td style="padding-top: 10px">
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
    <script type="text/javascript" src="/ELearning/js/materialize.min.js"></script>
</asp:Content>
