<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-trainings.aspx.cs" Inherits="BIIS_PORTAL.E_Learning.manage_trainings" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script src="js/manageTrainings.js"></script>
    <link href="css/style.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <dx:ASPxCallbackPanel runat="server" ID="cbpGetDetails" ClientInstanceName="cbpGetDetails" OnCallback="cbpGetDetails_Callback">
        <ClientSideEvents EndCallback="cbpGetDetailsEndCallBack" />
        <PanelCollection>
            <dx:PanelContent>

                <asp:HiddenField ID="cbGetDetailsAction" ClientIDMode="Static" runat="server" />

                <%--<asp:HiddenField runat="server" ID="hidSelRemoveAttachId" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidSelRemoveAttachFilename" ClientIDMode="Static" />--%>

                <dx:ASPxPageControl ID="MainPageControl" ClientInstanceName="MainPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                    <TabPages>

                        <%--list--%>
                        <dx:TabPage Text="Main">
                            <ContentCollection>
                                <dx:ContentControl>

                                    <div class="container1" style="margin: 0px 150px;">
                                        <div class="row">
                                            <div class="col s12">
                                                <h5 class="lblPageTitleHead">Manage Training Information</h5>
                                                <label class="lblUserLoc">Center for Training & Reasearch</label>

                                                <br />
                                                <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnDataBinding="MainGrid_DataBinding">
                                                    <ClientSideEvents CustomButtonClick="onDetailsClick" ToolbarItemClick="toolbarMainGridClick" />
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
                                                        <dx:GridViewDataTextColumn FieldName="TRAINING_ID" Caption="TRAINING ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="TRAINING_NAME" Caption="TRAINING NAME" VisibleIndex="1" Visible="true">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="TRAINING_DESC" Caption="DESCRIPTION" VisibleIndex="2" Visible="false">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="ELIGIBILITY" Caption="ELIGIBILITY" Visible="true" ReadOnly="True" VisibleIndex="3">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="INTERACTIVITY" Caption="INTERACTIVITY" Visible="true" ReadOnly="True" VisibleIndex="4">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <%--<dx:GridViewDataTextColumn FieldName="STATUS" Caption="STATUS" Visible="false" ReadOnly="True" VisibleIndex="4">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>--%>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_ENCODED" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" SortOrder="Descending" Caption="DATE ENCODED" VisibleIndex="6">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataDateColumn>

                                                        <dx:GridViewCommandColumn Caption=" " VisibleIndex="7">
                                                            <HeaderStyle HorizontalAlign="Center" />
                                                            <CustomButtons>
                                                                <dx:GridViewCommandColumnCustomButton ID="EDIT" Image-IconID="actions_edit_16x16devav" Visibility="AllDataRows" Text="Details">
                                                                    <Styles Style-ForeColor="#333333"></Styles>
                                                                </dx:GridViewCommandColumnCustomButton>
                                                            </CustomButtons>
                                                        </dx:GridViewCommandColumn>
                                                    </Columns>
                                                    <Styles>
                                                        <Header Font-Bold="false" HorizontalAlign="Left" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                                                        <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                                        <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                                                    </Styles>
                                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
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
                                                                <dx:GridViewToolbarItem Command="Custom" BeginGroup="true" Name="CreateNewTraining" Text="New Training">
                                                                    <Image IconID="actions_add_16x16office2013"></Image>
                                                                </dx:GridViewToolbarItem>
                                                            </Items>
                                                        </dx:GridViewToolbar>
                                                    </Toolbars>
                                                </dx:ASPxGridView>

                                                <%--<br />
                                                <dx:ASPxDateEdit ID="modDate" ClientInstanceName="modDate" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" Caption="Start Date" Width="100%" EditFormat="Custom">
                                                    <CaptionSettings Position="Top" VerticalAlign="Middle" />
                                                    <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                </dx:ASPxDateEdit>
                                                <dx:ASPxTimeEdit ID="modTime" ClientInstanceName="modTime" runat="server" Caption="Start Time" Width="100%">
                                                    <CaptionSettings Position="Top" VerticalAlign="Middle" />
                                                    <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                </dx:ASPxTimeEdit>

                                                <dx:ASPxButton runat="server" ID="btnTest" ClientInstanceName="btnTest" AutoPostBack="false" CssClass="btn pull-right blue1" Text="TEST" UseSubmitBehavior="false" Style="margin-top: 0px;" ClientVisible="true">
                                                    <ClientSideEvents Click="test123" />
                                                </dx:ASPxButton>--%>
                                            </div>
                                        </div>
                                    </div>

                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>

                        <%--manage training--%>
                        <dx:TabPage Text="Create Training">
                            <ContentCollection>
                                <dx:ContentControl>

                                    <div style="padding-top: 20px;">
                                        <div class="row">
                                            <a href="#" onclick="onBackClick()" class="flow-text" style="float: left; color: #787878; margin-left: 20px;"><i class="fa fa-arrow-left"></i>&nbsp;BACK |</a>
                                            <dx:ASPxLabel ID="lblHeadName" ClientInstanceName="lblHeadName" runat="server" CssClass="head1" Style="text-transform: uppercase;"></dx:ASPxLabel>
                                        </div>
                                    </div>

                                    <div class="iprofile">
                                        <div class="row">
                                            <div class="col s12">
                                                <div class="card" style="padding: 20px; margin-top: -15px !important; min-height: 600px !important;">
                                                    <div class="card-body1">

                                                        <dx:ASPxCallbackPanel runat="server" ID="cbpActions" ClientInstanceName="cbpActions" OnCallback="cbpActions_Callback">
                                                            <ClientSideEvents EndCallback="actionsEndCallback" />
                                                            <PanelCollection>
                                                                <dx:PanelContent>

                                                                    <asp:HiddenField ID="hidCbpAction" ClientIDMode="Static" runat="server" />
                                                                    <asp:HiddenField ID="actionCallback" ClientIDMode="Static" runat="server" />

                                                                    <dx:ASPxHiddenField runat="server" ClientInstanceName="hfModTraining" ID="hfModTraining"></dx:ASPxHiddenField>
                                                                    <dx:ASPxHiddenField runat="server" ClientInstanceName="hfModModule" ID="hfModModule"></dx:ASPxHiddenField>

                                                                    <asp:HiddenField runat="server" ID="hidTrainingID" ClientIDMode="Static" />
                                                                    <asp:HiddenField runat="server" ID="hidTrainingName" ClientIDMode="Static" />

                                                                    <asp:HiddenField runat="server" ID="hidSelRemoveAttachId" ClientIDMode="Static" />
                                                                    <asp:HiddenField runat="server" ID="hidSelRemoveAttachFilename" ClientIDMode="Static" />

                                                                    <asp:HiddenField runat="server" ID="hidSelModuleId" ClientIDMode="Static" />

                                                                    <asp:HiddenField runat="server" ID="hidSelParticipantId" ClientIDMode="Static" />
                                                                    <asp:HiddenField runat="server" ID="hidSelParticipantUserId" ClientIDMode="Static" />
                                                                    <asp:HiddenField runat="server" ID="hidSelParticipantName" ClientIDMode="Static" />

                                                                    <%--details--%>
                                                                    <dx:ASPxPageControl ID="actionsTab" ClientInstanceName="actionsTab" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" ActiveTabStyle-Border-BorderColor="#507DC1" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true" TabAlign="Justify">
                                                                        <ClientSideEvents TabClick="onActionsTabClick" />
                                                                        <TabPages>
                                                                            <%--TRAINING INFO--%>
                                                                            <dx:TabPage Name="tabAction_TrainingInfo" Text="Training Information">
                                                                                <ContentCollection>
                                                                                    <dx:ContentControl>

                                                                                        <div class="col xl4 l4 m12 s12">
                                                                                            <dx:ASPxComboBox Width="100%" runat="server" ID="addcmbTrainingType" ClientInstanceName="addcmbTrainingType" Caption="Interactivity" CaptionSettings-Position="Top">
                                                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                                <Items>
                                                                                                    <dx:ListEditItem Text="CORE" Value="CORE" />
                                                                                                    <dx:ListEditItem Text="FUNCTIONAL" Value="FUNCTIONAL" />
                                                                                                    <dx:ListEditItem Text="LEADERSHIP" Value="LEADERSHIP" />
                                                                                                </Items>
                                                                                            </dx:ASPxComboBox>

                                                                                            <dx:ASPxTextBox Width="100%" runat="server" ID="addtxtName" ClientInstanceName="addtxtName" MaxLength="150" Caption="Training Name" CaptionSettings-Position="Top">
                                                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                            </dx:ASPxTextBox>

                                                                                            <dx:ASPxMemo runat="server" ID="addtxtDesc" ClientInstanceName="addtxtDesc" Rows="7" MaxLength="500" Caption="Training Description" CaptionSettings-Position="Top">
                                                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                            </dx:ASPxMemo>

                                                                                            
                                                                                        </div>

                                                                                        <div class="col xl4 l4 m12 s12">
                                                                                            <dx:ASPxComboBox Width="100%" runat="server" ID="addcmbSG" ClientInstanceName="addcmbSG" Caption="Salary Grade Selection" CaptionSettings-Position="Top" SelectedIndex="0">
                                                                                                <ClientSideEvents SelectedIndexChanged="SGSIC" />
                                                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                                <Items>
                                                                                                    <dx:ListEditItem Text="NONE" Value="NONE" />
                                                                                                    <dx:ListEditItem Text="SALARY GRADE" Value="SALARY GRADE" />
                                                                                                    <dx:ListEditItem Text="SALARY GRADE [UP]" Value="SALARY GRADE [UP]" />
                                                                                                    <dx:ListEditItem Text="SALARY GRADE [DOWN]" Value="SALARY GRADE [DOWN]" />
                                                                                                    <dx:ListEditItem Text="SALARY GRADE RANGE" Value="SALARY GRADE RANGE" />
                                                                                                </Items>
                                                                                            </dx:ASPxComboBox>

                                                                                            <div class="col xl6 l6 m12 s12" style="padding-left: 0px !important;">
                                                                                                <dx:ASPxTextBox runat="server" ID="addtxtSGfrom" ClientInstanceName="addtxtSGfrom" ClientEnabled="false" Caption="Salary Grade" MaskSettings-Mask="<0..33>" CaptionSettings-Position="Top">
                                                                                                    <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                                </dx:ASPxTextBox>
                                                                                            </div>

                                                                                            <div class="col xl6 l6 m12 s12" style="padding-right: 0px !important;">
                                                                                                <dx:ASPxTextBox runat="server" ID="addtxtSGto" ClientInstanceName="addtxtSGto" ClientEnabled="false" Caption="Salary Grade To" MaskSettings-Mask="<0..33>" CaptionSettings-Position="Top">
                                                                                                    <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                                </dx:ASPxTextBox>
                                                                                            </div>


                                                                                            <dx:ASPxMemo runat="server" ID="addtxtElig" ClientInstanceName="addtxtElig" Rows="7" MaxLength="500" Caption="Eligibility" CaptionSettings-Position="Top">
                                                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                            </dx:ASPxMemo>
                                                                                            <%--<dx:ASPxTextBox Width="100%" runat="server" ID="addtxtEligibility" ClientInstanceName="addtxtEligibility" MaxLength="150" Caption="Eligibility" CaptionSettings-Position="Top">
                                                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                            </dx:ASPxTextBox>--%>
                                                                                        </div>

                                                                                        <div class="col xl4 l4 m12 s12">
                                                                                            <dx:ASPxTextBox Width="100%" runat="server" ID="addtxtObj" ClientInstanceName="addtxtObj" MaxLength="150" Caption="Objective" CaptionSettings-Position="Top">
                                                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                            </dx:ASPxTextBox>

                                                                                            <dx:ASPxTextBox Width="100%" runat="server" ID="addtxtMethodology" ClientInstanceName="addtxtMethodology" MaxLength="150" Caption="Methodology" CaptionSettings-Position="Top">
                                                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                            </dx:ASPxTextBox>

                                                                                            <dx:ASPxComboBox Width="100%" runat="server" ID="addcmbInteractivity" ClientInstanceName="addcmbInteractivity" Caption="Interactivity" CaptionSettings-Position="Top">
                                                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                                <Items>
                                                                                                    <dx:ListEditItem Text="INTERACTIVE" Value="INTERACTIVE" />
                                                                                                    <dx:ListEditItem Text="NON-INTERACTIVE" Value="NON-INTERACTIVE" />
                                                                                                    <dx:ListEditItem Text="HYBRID" Value="HYBRID" />
                                                                                                </Items>
                                                                                            </dx:ASPxComboBox>

                                                                                            <dx:ASPxTextBox Width="100%" runat="server" ID="addtxtVenue" ClientInstanceName="addtxtVenue" MaxLength="150" Caption="Venue" CaptionSettings-Position="Top">
                                                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                            </dx:ASPxTextBox>

                                                                                        </div>

                                                                                        <div class="col s12" style="margin-top:20px;">
                                                                                            <dx:ASPxButton runat="server" ID="btnSaveTrainingInfo" ClientInstanceName="btnSaveTrainingInfo" AutoPostBack="false" CssClass="btn pull-right blue1" Text="SAVE TRAINING DETAILS" UseSubmitBehavior="false" Style="margin-top: 0px;" ClientVisible="true">
                                                                                                <ClientSideEvents Click="SaveNewTrainingInfo" />
                                                                                            </dx:ASPxButton>

                                                                                            <dx:ASPxButton runat="server" ID="btnUpdateTrainingInfo" ClientInstanceName="btnUpdateTrainingInfo" AutoPostBack="false" CssClass="btn pull-right" Text="UPDATE TRAINING DETAILS" UseSubmitBehavior="false" Style="margin-top: 0px;" ClientVisible="false">
                                                                                                <ClientSideEvents Click="UpdateTrainingInfo" />
                                                                                            </dx:ASPxButton>
                                                                                        </div>

                                                                                    </dx:ContentControl>
                                                                                </ContentCollection>
                                                                            </dx:TabPage>

                                                                            <%--MODULES--%>
                                                                            <dx:TabPage Name="tabAction_Modules" Text="Modules" ClientEnabled="false">
                                                                                <ContentCollection>
                                                                                    <dx:ContentControl>


                                                                                        <div class="col xl7 l7 m12 s12">

                                                                                            <div class="col xl6 l6 m12 s12" style="padding-left: 0px !important;">
                                                                                                <dx:ASPxTextBox Width="100%" runat="server" ID="modName" ClientInstanceName="modName" MaxLength="150" Caption="Module Name" CaptionSettings-Position="Top">
                                                                                                    <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                                </dx:ASPxTextBox>

                                                                                                <dx:ASPxMemo runat="server" ID="modDesc" ClientInstanceName="modDesc" Rows="5" MaxLength="500" Caption="Module Description" CaptionSettings-Position="Top">
                                                                                                    <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                                </dx:ASPxMemo>

                                                                                                <div class="col xl6 l6 m12 s12" style="padding-left: 0px !important;">
                                                                                                    <dx:ASPxDateEdit ID="modStartDate" ClientInstanceName="modStartDate" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" Caption="Start Date" Width="100%" EditFormat="Custom">
                                                                                                        <CaptionSettings Position="Top" VerticalAlign="Middle" />
                                                                                                        <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                                    </dx:ASPxDateEdit>
                                                                                                    <dx:ASPxDateEdit ID="modEndDate" ClientInstanceName="modEndDate" runat="server" DisplayFormatString="MMMM dd, yyyy" EditFormatString="MMMM dd, yyyy" Caption="End Date" Width="100%" EditFormat="Custom">
                                                                                                        <CaptionSettings Position="Top" VerticalAlign="Middle" />
                                                                                                        <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                                    </dx:ASPxDateEdit>
                                                                                                </div>
                                                                                                <div class="col xl6 l6 m12 s12" style="padding-right: 0px !important;">
                                                                                                    <dx:ASPxTimeEdit ID="modStartTime" ClientInstanceName="modStartTime" runat="server" Caption="Start Time" Width="100%" DisplayFormatString="HH:mm" EditFormat="Custom" EditFormatString="HH:mm">
                                                                                                        <CaptionSettings Position="Top" VerticalAlign="Middle" />
                                                                                                        <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                                    </dx:ASPxTimeEdit>
                                                                                                    <dx:ASPxTimeEdit ID="modEndTime" ClientInstanceName="modEndTime" runat="server" Caption="End Time" Width="100%" DisplayFormatString="HH:mm" EditFormat="Custom" EditFormatString="HH:mm">
                                                                                                        <CaptionSettings Position="Top" VerticalAlign="Middle" />
                                                                                                        <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                                    </dx:ASPxTimeEdit>
                                                                                                </div>

                                                                                            </div>
                                                                                            <div class="col xl6 l6 m12 s12" style="padding-right: 0px !important;">
                                                                                                <dx:ASPxTextBox Width="100%" runat="server" ID="modLecturerName" ClientInstanceName="modLecturerName" MaxLength="150" Caption="Lecturer Fullname" CaptionSettings-Position="Top">
                                                                                                    <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                                </dx:ASPxTextBox>
                                                                                                <dx:ASPxTextBox Width="100%" runat="server" ID="modLecturerAffiliation" ClientInstanceName="modLecturerAffiliation" MaxLength="150" Caption="Lecturer Affiliation" CaptionSettings-Position="Top">
                                                                                                    <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                                </dx:ASPxTextBox>
                                                                                                <%-- <dx:ASPxTextBox Width="100%" runat="server" ID="modLecturerEmail" ClientInstanceName="modLecturerEmail" MaxLength="150" Caption="Lecturer Email Address" CaptionSettings-Position="Top">
                                                                                                    <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                                </dx:ASPxTextBox>
                                                                                                <dx:ASPxTextBox Width="100%" runat="server" ID="modLecturerContact" ClientInstanceName="modLecturerContact" MaxLength="150" Caption="Lecturer Contact No." CaptionSettings-Position="Top">
                                                                                                    <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                                </dx:ASPxTextBox>--%>
                                                                                            </div>

                                                                                            <div class="col s12" style="margin-top: 20px;">
                                                                                                <dx:ASPxButton runat="server" ID="btnSaveModuleDet" ClientInstanceName="btnSaveModuleDet" AutoPostBack="false" CssClass="btn pull-right blue1" Text="SAVE MODULE DETAILS" UseSubmitBehavior="false" Style="margin-top: 0px;" ClientVisible="true">
                                                                                                    <ClientSideEvents Click="SaveNewModuleDet" />
                                                                                                </dx:ASPxButton>

                                                                                                <dx:ASPxButton runat="server" ID="btnUpdateModuleDet" ClientInstanceName="btnUpdateModuleDet" AutoPostBack="false" CssClass="btn pull-right blue" Text="UPDATE MODULE DETAILS" UseSubmitBehavior="false" Style="margin-top: 0px;" ClientVisible="false">
                                                                                                    <ClientSideEvents Click="UpdateModuleDet" />
                                                                                                </dx:ASPxButton>

                                                                                                <dx:ASPxButton runat="server" ID="btnClearModuleFields" ClientInstanceName="btnClearModuleFields" AutoPostBack="false" CssClass="btn pull-right gray" Text="CLEAR" UseSubmitBehavior="false" Style="margin-right: 5px;" ClientVisible="false">
                                                                                                    <ClientSideEvents Click="ClearModuleFields" />
                                                                                                </dx:ASPxButton>
                                                                                            </div>

                                                                                        </div>


                                                                                        <div class="col xl5 l5 m12 s12" style="padding-top: 13px;">
                                                                                            <%--<label class="inputCustom" style="display: block; margin-bottom: 0px;">Module List(s)</label>--%>
                                                                                            <dx:ASPxGridView ID="GridModule" ClientInstanceName="GridModule" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="MODULE_ID" OnDataBinding="GridModule_DataBinding">
                                                                                                <ClientSideEvents CustomButtonClick="onDetailsClickModule" />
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

                                                                                                <SettingsSearchPanel CustomEditorID="txtSearchModule" Delay="1000" />
                                                                                                <Columns>
                                                                                                    <dx:GridViewDataTextColumn FieldName="MODULE_ID" Caption="MODULE ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                    <dx:GridViewDataTextColumn FieldName="TRAINING_ID" Caption="TRAINING ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                    <dx:GridViewDataTextColumn FieldName="MODULE_NAME" Caption="MODULE NAME" VisibleIndex="1" Visible="true">
                                                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                    <dx:GridViewDataTextColumn FieldName="MODULE_DESC" Caption="DESCRIPTION" VisibleIndex="2" Visible="false">
                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                    </dx:GridViewDataTextColumn>


                                                                                                    <dx:GridViewDataDateColumn FieldName="START_DATE" Caption="START DATE" VisibleIndex="3" Visible="false">
                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                        <PropertiesDateEdit DisplayFormatString="MMM dd, yyyy"></PropertiesDateEdit>
                                                                                                    </dx:GridViewDataDateColumn>
                                                                                                    <dx:GridViewDataDateColumn FieldName="END_DATE" Caption="END DATE" VisibleIndex="4" Visible="false">
                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                        <PropertiesDateEdit DisplayFormatString="MMM dd, yyyy"></PropertiesDateEdit>
                                                                                                    </dx:GridViewDataDateColumn>
                                                                                                    <dx:GridViewDataTextColumn FieldName="START_TIME" Caption="START TIME" VisibleIndex="5" Visible="false">
                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                    <dx:GridViewDataTextColumn FieldName="END_TIME" Caption="END TIME" VisibleIndex="6" Visible="false">
                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                    </dx:GridViewDataTextColumn>

                                                                                                    <dx:GridViewDataTextColumn FieldName="LECTURER_NAME" Caption="LECTURER NAME" VisibleIndex="7" Visible="false">
                                                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                    </dx:GridViewDataTextColumn>

                                                                                                    <dx:GridViewDataTextColumn FieldName="LECTURER_AFFILIATION" Caption="LECTURER AFFILIATION" VisibleIndex="8" Visible="false">
                                                                                                        <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                    </dx:GridViewDataTextColumn>

                                                                                                    <dx:GridViewCommandColumn Caption=" " VisibleIndex="9">
                                                                                                        <HeaderStyle HorizontalAlign="Left" />
                                                                                                        <CustomButtons>
                                                                                                            <dx:GridViewCommandColumnCustomButton ID="SELECT_MOD" Image-IconID="actions_edit_16x16devav" Visibility="AllDataRows" Text="Edit">
                                                                                                                <Styles Style-ForeColor="#333333"></Styles>
                                                                                                            </dx:GridViewCommandColumnCustomButton>
                                                                                                        </CustomButtons>
                                                                                                    </dx:GridViewCommandColumn>
                                                                                                </Columns>
                                                                                                <Styles>
                                                                                                    <Header Font-Bold="false" HorizontalAlign="Left" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                                                                                                    <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                                                                                    <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                                                                                                </Styles>
                                                                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                                </SettingsPager>
                                                                                                <Toolbars>
                                                                                                    <dx:GridViewToolbar Visible="true">
                                                                                                        <Items>
                                                                                                            <dx:GridViewToolbarItem>
                                                                                                                <Template>
                                                                                                                    <dx:ASPxButtonEdit ID="txtSearchModule" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                                    </dx:ASPxButtonEdit>
                                                                                                                </Template>
                                                                                                            </dx:GridViewToolbarItem>
                                                                                                        </Items>
                                                                                                    </dx:GridViewToolbar>
                                                                                                </Toolbars>
                                                                                            </dx:ASPxGridView>
                                                                                        </div>

                                                                                    </dx:ContentControl>
                                                                                </ContentCollection>
                                                                            </dx:TabPage>

                                                                            <%--BATCH--%>
                                                                            <dx:TabPage Name="tabAction_Batch" Text="Batch" ClientEnabled="false">
                                                                                <ContentCollection>
                                                                                    <dx:ContentControl>
                                                                                        <div class="col s1"></div>
                                                                                        <div class="col s10">
                                                                                            <dx:ASPxGridView ID="gridTrainingBatch" ClientInstanceName="gridTrainingBatch" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="BATCH_ID" OnDataBinding="gridTrainingBatch_DataBinding" OnRowInserting="gridTrainingBatch_RowInserting" OnRowUpdating="gridTrainingBatch_RowUpdating">
                                                                                                <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading....." />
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

                                                                                                <SettingsSearchPanel CustomEditorID="txtSearchBatch" Delay="1000" />
                                                                                                <Columns>
                                                                                                    <dx:GridViewDataTextColumn FieldName="BATCH_ID" Caption="BATCH ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                    <dx:GridViewDataTextColumn FieldName="TRAINING_ID" Caption="TRAINING ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                    <dx:GridViewDataTextColumn FieldName="BATCH_NO" Caption="BATCH NO" VisibleIndex="1" Visible="true">
                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                        <PropertiesTextEdit>
                                                                                                            <ValidationSettings RequiredField-IsRequired="true"></ValidationSettings>
                                                                                                        </PropertiesTextEdit>
                                                                                                    </dx:GridViewDataTextColumn>
                                                                                                    <dx:GridViewDataDateColumn FieldName="START_DATE" PropertiesDateEdit-DisplayFormatString="MMM dd, yyyy" Caption="START DATE" VisibleIndex="2">
                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                        <PropertiesDateEdit>
                                                                                                            <ValidationSettings RequiredField-IsRequired="true"></ValidationSettings>
                                                                                                        </PropertiesDateEdit>
                                                                                                    </dx:GridViewDataDateColumn>
                                                                                                    <dx:GridViewDataDateColumn FieldName="END_DATE" PropertiesDateEdit-DisplayFormatString="MMM dd, yyyy" Caption="END DATE" VisibleIndex="3">
                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                        <PropertiesDateEdit>
                                                                                                            <ValidationSettings RequiredField-IsRequired="true"></ValidationSettings>
                                                                                                        </PropertiesDateEdit>
                                                                                                    </dx:GridViewDataDateColumn>
                                                                                                    <dx:GridViewDataTextColumn FieldName="NO_OF_DAYS" Caption="NO OF DAYS" VisibleIndex="4">
                                                                                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                        <PropertiesTextEdit>
                                                                                                            <ValidationSettings RequiredField-IsRequired="true"></ValidationSettings>
                                                                                                        </PropertiesTextEdit>
                                                                                                    </dx:GridViewDataTextColumn>

                                                                                                    <dx:GridViewCommandColumn Caption=" " VisibleIndex="6" ShowUpdateButton="false" ShowEditButton="true" ShowDeleteButton="false">
                                                                                                        <CellStyle HorizontalAlign="Center" ForeColor="#333333"></CellStyle>
                                                                                                    </dx:GridViewCommandColumn>
                                                                                                </Columns>
                                                                                                <Styles>
                                                                                                    <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                                                                                                    <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                                                                                    <FocusedRow BackColor="#D3E7F0" ForeColor="Black"></FocusedRow>
                                                                                                </Styles>
                                                                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                                                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                                </SettingsPager>
                                                                                                <Toolbars>
                                                                                                    <dx:GridViewToolbar Visible="true">
                                                                                                        <Items>
                                                                                                            <dx:GridViewToolbarItem>
                                                                                                                <Template>
                                                                                                                    <dx:ASPxButtonEdit ID="txtSearchBatch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                                    </dx:ASPxButtonEdit>
                                                                                                                </Template>
                                                                                                            </dx:GridViewToolbarItem>
                                                                                                            <dx:GridViewToolbarItem Command="New" Text="Add New Batch" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                                                        </Items>
                                                                                                    </dx:GridViewToolbar>
                                                                                                </Toolbars>
                                                                                            </dx:ASPxGridView>
                                                                                        </div>

                                                                                    </dx:ContentControl>
                                                                                </ContentCollection>
                                                                            </dx:TabPage>

                                                                            <%--ATTACHMENT--%>
                                                                            <dx:TabPage Name="tabAction_Attach" Text="Attachments" ClientEnabled="false">
                                                                                <ContentCollection>
                                                                                    <dx:ContentControl>

                                                                                        <div class="col xl10 l10 m12 s12">
                                                                                            <div class="col xl5 l5 m12 s12">
                                                                                                <label class="inputCustom">File Attachment(s)</label>
                                                                                                <dx:ASPxUploadControl ID="AddAttachments" ClientInstanceName="AddAttachments" runat="server" AdvancedModeSettings-EnableMultiSelect="true" AutoStartUpload="true" Width="100%" OnFileUploadComplete="AddAttachments_FileUploadComplete" ShowProgressPanel="true" FileUploadMode="OnPageLoad">
                                                                                                    <ClientSideEvents FileUploadComplete="function(s,e){ uploadComplete(s,e); }" />
                                                                                                </dx:ASPxUploadControl>
                                                                                                <dx:ASPxTokenBox runat="server" AllowCustomTokens="false" ID="tokenUploadedFiles" Width="100%" ClientInstanceName="tokenUploadedFiles" Style="border: solid 1px #eeeeee; min-height: 190px;"></dx:ASPxTokenBox>
                                                                                                <br />
                                                                                                <dx:ASPxComboBox runat="server" ID="cmbAttachmentGrp" ClientInstanceName="cmbAttachmentGrp" DataSourceID="sqlAttachmentGrp" Width="100%" TextField="GROUP_NAME" ValueField="ID" SelectedIndex="0">
                                                                                                    <ClientSideEvents SelectedIndexChanged="" />
                                                                                                </dx:ASPxComboBox>
                                                                                                <asp:SqlDataSource ID="sqlAttachmentGrp" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT * FROM TRAINING_ATTACH_ACCESSGRP WHERE IS_DELETED=0 ORDER BY GROUP_NAME ASC"></asp:SqlDataSource>

                                                                                                <div class="col s12" style="margin-top: 20px;">
                                                                                                    <dx:ASPxButton runat="server" ID="btnSaveAttachments" ClientInstanceName="btnSaveAttachments" AutoPostBack="false" CssClass="btn pull-right blue1" Text="SAVE ATTACHMENTS" UseSubmitBehavior="false" Style="margin-top: 0px;" ClientVisible="true">
                                                                                                        <ClientSideEvents Click="SaveNewAttachments" />
                                                                                                    </dx:ASPxButton>
                                                                                                </div>
                                                                                            </div>
                                                                                            <div class="col xl7 l7 m12 s12">
                                                                                                <label class="inputCustom" style="display: block; margin-bottom: 5px;">Attachment List(s)</label>
                                                                                                <dx:ASPxGridView ID="gridAttachments" ClientInstanceName="gridAttachments" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnDataBinding="gridAttachments_DataBinding">
                                                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                                    <Settings ColumnMinWidth="90" />
                                                                                                    <Settings ShowFooter="false" />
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
                                                                                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                                    </SettingsPager>
                                                                                                    <ClientSideEvents CustomButtonClick="OnAttachCustomBtnClick" />

                                                                                                    <Columns>
                                                                                                        <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="true" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                                                                                                        <dx:GridViewDataTextColumn FieldName="ATTACHMENT_NAME" Caption="FILENAME" VisibleIndex="1" Visible="true" Width="60%">
                                                                                                            <CellStyle Wrap="True" CssClass="wrapEmail" HorizontalAlign="Left"></CellStyle>
                                                                                                        </dx:GridViewDataTextColumn>
                                                                                                        <dx:GridViewDataTextColumn FieldName="DOC_ACCESS_GROUP" Caption="ACCESS_GROUP" VisibleIndex="2" Visible="false" Width="30%">
                                                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                        </dx:GridViewDataTextColumn>
                                                                                                        <dx:GridViewDataTextColumn FieldName="GROUP_NAME" Caption="ACCESS GROUP" VisibleIndex="3" Visible="true">
                                                                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                                                                        </dx:GridViewDataTextColumn>


                                                                                                        <dx:GridViewCommandColumn Caption=" " VisibleIndex="8">
                                                                                                            <HeaderStyle HorizontalAlign="Center" />
                                                                                                            <CustomButtons>
                                                                                                                <dx:GridViewCommandColumnCustomButton ID="cbDownload" Text=" ">
                                                                                                                    <Image IconID="actions_download_16x16office2013" />
                                                                                                                </dx:GridViewCommandColumnCustomButton>
                                                                                                                <dx:GridViewCommandColumnCustomButton ID="cbDelete" Text=" ">
                                                                                                                    <Image IconID="actions_deletelist2_16x16office2013" />
                                                                                                                </dx:GridViewCommandColumnCustomButton>
                                                                                                            </CustomButtons>
                                                                                                        </dx:GridViewCommandColumn>


                                                                                                    </Columns>
                                                                                                    <Styles>
                                                                                                        <Header Font-Bold="false" HorizontalAlign="Left" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                                                                                                        <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                                                                                        <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                                                                                                    </Styles>

                                                                                                </dx:ASPxGridView>
                                                                                            </div>
                                                                                        </div>



                                                                                    </dx:ContentControl>
                                                                                </ContentCollection>
                                                                            </dx:TabPage>

                                                                            <%--PARTICIPANTS--%>
                                                                            <dx:TabPage Name="tabAction_Participants" Text="Participants" ClientEnabled="false">
                                                                                <ContentCollection>
                                                                                    <dx:ContentControl>
                                                                                        <div class="col xl1 l1 m12 s12"></div>
                                                                                        <div class="col xl4 l4 m12 s12">
                                                                                            <dx:ASPxTokenBox ID="tokenAddParticipants" ClientInstanceName="tokenAddParticipants" runat="server" AllowCustomTokens="false" DataSourceID="ds_addParticipants" TextField="FULLNAME" ValueField="USER_ID" ItemValueType="System.String" Style="border: solid 1px #eeeeee; min-height: 100px;" Width="100%" Caption="Participants" CaptionSettings-Position="Top">
                                                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                            </dx:ASPxTokenBox>
                                                                                            <asp:SqlDataSource ID="ds_addParticipants" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>'
                                                                                                SelectCommand="SELECT a.USER_ID, a.FULLNAME FROM EMP_INFO a LEFT JOIN DIVISION_CLUSTER b ON a.PRESENT_DIV_CLUSTER = b.ID ORDER BY FULLNAME"></asp:SqlDataSource>
                                                                                            <br />
                                                                                            <dx:ASPxButton ID="btnAddParticipants" ClientInstanceName="btnAddParticipants" runat="server" Text="Save" AutoPostBack="false" CssClass="blue1 pull-right" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                                                                <ClientSideEvents Click="SaveNewParticipants" />
                                                                                            </dx:ASPxButton>
                                                                                        </div>
                                                                                        <div class="col xl6 l6 m12 s12">
                                                                                            <dx:ASPxGridView ID="gridParticipants" ClientInstanceName="gridParticipants" runat="server" AutoGenerateColumns="false" Width="100%" OnDataBinding="gridParticipants_DataBinding">
                                                                                                <SettingsLoadingPanel ImagePosition="Top" Text="Loading Participants....." />
                                                                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                                <Settings ColumnMinWidth="90" />
                                                                                                <ClientSideEvents CustomButtonClick="OnParticipantsCustomBtnClick" />
                                                                                                <Columns>
                                                                                                    <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                                                                                                    <dx:GridViewDataTextColumn FieldName="TRAINING_ID" Caption="TRAINING_ID" VisibleIndex="1" Visible="false"></dx:GridViewDataTextColumn>
                                                                                                    <dx:GridViewDataTextColumn FieldName="USER_ID" Caption="USER_ID" VisibleIndex="2" Visible="false"></dx:GridViewDataTextColumn>
                                                                                                    <dx:GridViewDataTextColumn FieldName="PARTICIPANT_NAME" Caption="PARTICIPANTS" VisibleIndex="3"></dx:GridViewDataTextColumn>

                                                                                                    <dx:GridViewCommandColumn Caption=" " VisibleIndex="9">
                                                                                                        <HeaderStyle HorizontalAlign="Center" />
                                                                                                        <CustomButtons>
                                                                                                            <dx:GridViewCommandColumnCustomButton ID="cbRemoveParticipant" Text=" ">
                                                                                                                <Image IconID="edit_delete_16x16office2013" />
                                                                                                            </dx:GridViewCommandColumnCustomButton>
                                                                                                        </CustomButtons>
                                                                                                    </dx:GridViewCommandColumn>
                                                                                                </Columns>
                                                                                                <Styles>
                                                                                                    <Header Font-Bold="false" HorizontalAlign="Left" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                                                                                                    <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                                                                                    <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                                                                                                </Styles>
                                                                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                                </SettingsPager>
                                                                                            </dx:ASPxGridView>
                                                                                        </div>


                                                                                    </dx:ContentControl>
                                                                                </ContentCollection>
                                                                            </dx:TabPage>

                                                                        </TabPages>
                                                                    </dx:ASPxPageControl>

                                                                    <div class="col s12">
                                                                        <dx:ASPxLabel ID="lblMsgAction" ClientInstanceName="lblMsgAction" runat="server" Text="" CssClass="lMsg1"></dx:ASPxLabel>
                                                                    </div>

                                                                </dx:PanelContent>
                                                            </PanelCollection>
                                                        </dx:ASPxCallbackPanel>

                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>


                        <%--<dx:TabPage Text="">
                            <ContentCollection>
                                <dx:ContentControl>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>--%>
                    </TabPages>
                </dx:ASPxPageControl>

                <%-- POPUP ACTIONS --%>
                <dx:ASPxPopupControl ID="PopupActions" ClientInstanceName="PopupActions" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
                    PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="true" ShowCloseButton="true" CloseButtonImage-IconID="actions_close_16x16office2013"
                    HeaderText="System Meesage" HeaderStyle-Paddings-PaddingBottom="15px" HeaderStyle-Paddings-PaddingTop="15px" HeaderStyle-Wrap="True"
                    HeaderStyle-BackColor="#194569" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular"
                    AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
                    <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="500px" MaxWidth="500px" />
                    <ContentCollection>
                        <dx:PopupControlContentControl runat="server">
                            <div class="container1" style="padding: 0px 10px;">
                                <div class="row" style="padding: 20px;">
                                    <dx:ASPxLabel ID="lblPopupMessageHead" ClientInstanceName="lblPopupMessageHead" runat="server" CssClass="popupMsgHead"></dx:ASPxLabel>
                                    <dx:ASPxLabel ID="lblPopupMessage" ClientInstanceName="lblPopupMessage" runat="server" CssClass="popupMsgBody"></dx:ASPxLabel>
                                </div>
                            </div>
                        </dx:PopupControlContentControl>
                    </ContentCollection>
                    <FooterTemplate>
                        <div class="row" style="padding: 20px; background-color: #eeeeee;">
                            <div class="col s12">
                                <dx:ASPxButton ID="btnPopupActionSave" ClientInstanceName="btnPopupActionSave" runat="server" Text="Confirm" AutoPostBack="false" CssClass="blue pull-right" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="false">
                                    <ClientSideEvents Click="SavePopupAction" />
                                </dx:ASPxButton>

                                <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="ASPxButton1" runat="server" Text="Close" AutoPostBack="false" CssClass="red pull-right" UseSubmitBehavior="false" AllowFocus="false" Style="margin-right: 5px;">
                                    <ClientSideEvents Click="function(s,e){PopupActions.Hide();}" />
                                </dx:ASPxButton>
                            </div>
                        </div>
                    </FooterTemplate>
                </dx:ASPxPopupControl>


            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>

</asp:Content>
