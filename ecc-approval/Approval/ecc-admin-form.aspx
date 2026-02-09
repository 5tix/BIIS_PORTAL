<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ecc-admin-form.aspx.cs" Inherits="BIIS_PORTAL.ecc_approval.Approval.ecc_admin_form" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">

        function onDetailsClick(s, e) {
            if (e.buttonID == 'CLEAR') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REF_NO', OnDetailsValues);
            }
            if (e.buttonID == 'DETAILS') {

                s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REF_NO', OnStatusValues);
            }
        }
        function OnStatusValues(values) {
            ApplicationDetails.Show();
            ProfileCallback.PerformCallback(values[0]);
        }
        function OnDetailsValues(values) {
            $("#ReferenceID").val(values[1]);
            if (confirm("Press OK to Confirm"))
                ClearCallback.PerformCallback(values[0]);
        }
        function ClearEndCallback() {
            MainGridARP.Refresh();
        }
        function onVoidClick(s, e) {
            if (e.buttonID == 'VOID') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REF_NO', OnVoidValues);
            }
        }
        function OnVoidValues(values) {
            $("#ReferenceNo").val(values[1]);
            if (confirm("Press OK to Confirm"))
                VoidCallback.PerformCallback(values[0]);
        }
        function VoidEndCallback() {
            MainGridReview.Refresh();
        }
        function OnMyInfoPopup() {

        }
        function Showinformation() {
            LoadingPanel.Hide();
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <h4 style="color: black; text-align: center">EMIGRATION CLEARANCE CERTIFICATE</h4>
    <h5 style="color: black; text-align: center">MANAGE ECC</h5>

    <div class="container">
        <div class="row">
            <div class="col s12">
                <dx:ASPxPageControl ID="ReviewingPageControl" ClientInstanceName="ReviewingPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true">
                    <TabPages>
                         <dx:TabPage Text="APPLICATION STATUS">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView ID="ApplicationGrid" ClientInstanceName="ApplicationGrid" runat="server" AutoGenerateColumns="false" Width="100%">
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

                                        <SettingsSearchPanel CustomEditorID="txtSearchStatus" Delay="1000" />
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
                                                            <dx:ASPxButtonEdit ID="txtSearchStatus" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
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

                        <dx:TabPage Text="CLEAR ARPS VERIFICATION">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <asp:HiddenField ID="ReferenceID" ClientIDMode="Static" runat="server" />
                                    <dx:ASPxCallback ID="ClearCallback" ClientInstanceName="ClearCallback" runat="server" OnCallback="ClearCallback_Callback">
                                        <ClientSideEvents EndCallback="ClearEndCallback" />
                                    </dx:ASPxCallback>
                                    <dx:ASPxGridView ID="MainGridARP" ClientInstanceName="MainGridARP" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID">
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
                                                    <dx:GridViewCommandColumnCustomButton ID="CLEAR" Text="CLEAR" Visibility="AllDataRows">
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
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="FOR COMPLIANCE/REVIEW">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <asp:HiddenField ID="ReferenceNo" ClientIDMode="Static" runat="server" />
                                    <dx:ASPxCallback ID="VoidCallback" ClientInstanceName="VoidCallback" runat="server" OnCallback="VoidCallback_Callback">
                                        <ClientSideEvents EndCallback="VoidEndCallback" />
                                    </dx:ASPxCallback>
                                    <dx:ASPxGridView ID="MainGridReview" ClientInstanceName="MainGridReview" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID">
                                        <ClientSideEvents CustomButtonClick="onVoidClick" />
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

                                        <SettingsSearchPanel CustomEditorID="txtSearchvoid" Delay="1000" />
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
                                                    <dx:GridViewCommandColumnCustomButton ID="VOID" Text="VOID" Visibility="AllDataRows">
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
                                                            <dx:ASPxButtonEdit ID="txtSearchvoid" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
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
                    </TabPages>
                </dx:ASPxPageControl>
            </div>
        </div>
    </div>
     <dx:ASPxPopupControl ID="ApplicationDetails" runat="server" ClientInstanceName="ApplicationDetails" HeaderText="Application Details" CloseOnEscape="false" CloseAction="OuterMouseClick" ShowFooter="false">
        <ContentStyle Paddings-Padding="0" Paddings-PaddingTop="12" />
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" MaxWidth="1500px" />
        <ClientSideEvents PopUp="OnMyInfoPopup" />
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxCallbackPanel ID="ApplicationDetailsCallback" ClientInstanceName="ApplicationDetailsCallback" runat="server">
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout runat="server" ID="formLayout" UseDefaultPaddings="false">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="576" />
                                <Items>
                                    <dx:LayoutItem ShowCaption="False">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer>
                                                <div class="1">
                                                    <div class="row">
                                                        <div class="col s11 offset-s1">
                                                            <a href="#" onclick="ApplicationDetails.Hide()" class="flow-text"><i class="fa fa-long-arrow-left"></i>&nbsp;Back to Main</a>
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
                                                                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout1">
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
                                                                                                                <dx:ASPxDateEdit ID="dateLatestTravel" ClientInstanceName="dateLatestTravel" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" NullText="Latest Travel" NullTextStyle-Font-Italic="true" ClientReadOnly="true">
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
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                </Items>
                            </dx:ASPxFormLayout>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>


    <dx:ASPxLoadingPanel ID="LoadingPanel" runat="server" ClientInstanceName="LoadingPanel" Modal="true" Width="10%" LoadingDivStyle-Opacity="50" ImagePosition="Top" Image-Url="/assets/images/rolling.svg"/>

</asp:Content>
