<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="create-project.aspx.cs" Inherits="BIIS_PORTAL.pms.create_project" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script src="js/createProject.js"></script>
    <link href="css/style.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <dx:ASPxCallbackPanel runat="server" ID="cbpGetDetails" ClientInstanceName="cbpGetDetails" OnCallback="cbpGetDetails_Callback">
        <ClientSideEvents EndCallback="cbpGetDetailsEndCallBack" />
        <PanelCollection>
            <dx:PanelContent>

                <asp:HiddenField ID="cbGetDetailsAction" ClientIDMode="Static" runat="server" />

                <asp:HiddenField ID="hidCbpAction" ClientIDMode="Static" runat="server" />

                <asp:HiddenField runat="server" ID="hidProjID" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidProjName" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidProjStatus" ClientIDMode="Static" />

                <asp:HiddenField runat="server" ID="hidSelRemoveAttachId" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidSelRemoveAttachFilename" ClientIDMode="Static" />

                <dx:ASPxPageControl ID="MainPageControl" ClientInstanceName="MainPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                    <TabPages>

                        <%--list--%>
                        <dx:TabPage Text="Main">
                            <ContentCollection>
                                <dx:ContentControl>

                                    <div class="container1" style="margin: 0px 150px;">
                                        <div class="row">
                                            <div class="col s12">
                                                <h5 class="lblPageTitleHead">CREATE NEW PROJECT</h5>
                                                <label class="lblUserLoc">MISD - Project Management System</label>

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
                                                        <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="PROJECT_NAME" Caption="PROJECT NAME" VisibleIndex="1" Visible="true">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="PROJECT_TYPE" Caption="PROJECT TYPE" VisibleIndex="2">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="PROJECT_DESC" Caption="PROJECT DESC" Visible="false" ReadOnly="True" VisibleIndex="3">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="PRIORITY" Caption="PRIORITY" ReadOnly="True" VisibleIndex="5">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="STATUS" Caption="STATUS" VisibleIndex="4">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" SortOrder="Descending" Caption="DATE ENCODED" VisibleIndex="6">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataDateColumn>

                                                        <dx:GridViewCommandColumn Caption="ACTION" VisibleIndex="7">
                                                            <HeaderStyle HorizontalAlign="Center" />
                                                            <CustomButtons>
                                                                <dx:GridViewCommandColumnCustomButton ID="EDIT" Image-IconID="actions_edit_16x16devav" Visibility="AllDataRows" Text="Modify">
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
                                                                <dx:GridViewToolbarItem Command="Custom" BeginGroup="true" Name="CreateNewProject" Text="New Project">
                                                                    <Image IconID="actions_addfile_16x16office2013"></Image>
                                                                </dx:GridViewToolbarItem>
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

                        <%--Create Project--%>
                        <dx:TabPage Text="Create Project">
                            <ContentCollection>
                                <dx:ContentControl>

                                    <dx:ASPxCallbackPanel runat="server" ID="cbpActionsCreate" ClientInstanceName="cbpActionsCreate" OnCallback="cbpActionsCreate_Callback">
                                        <ClientSideEvents EndCallback="actionsEndCallbackCreate" />
                                        <PanelCollection>
                                            <dx:PanelContent>

                                                <asp:HiddenField ID="actionCallback" ClientIDMode="Static" runat="server" />

                                                <div class="container1" style="padding-top: 20px; margin: 0px 120px;">
                                                    <div class="row">
                                                        <a href="#" onclick="onBackClick()" class="flow-text" style="float: left; color: #D0D0D0; margin-left: 20px;"><i class="fa fa-arrow-left"></i>&nbsp;BACK |</a>
                                                        <label class="head1">Create New Project</label>
                                                    </div>
                                                    <div class="card row" style="padding: 20px; border-radius: 8px; padding-bottom: 40px;">

                                                        <div class="col xl4 l4 m12 s12">
                                                            <dx:ASPxTextBox Width="100%" runat="server" ID="txtProjName" ClientInstanceName="txtProjName" MaxLength="150" Caption="Project Name" CaptionSettings-Position="Top">
                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                            </dx:ASPxTextBox>

                                                            <dx:ASPxComboBox Width="100%" runat="server" ID="cmbProjType" ClientInstanceName="cmbProjType" DataSourceID="dtcmb_ProjectType1" TextField="TYPE_NAME" ValueField="ID" Caption="Project Type" CaptionSettings-Position="Top">
                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                            </dx:ASPxComboBox>

                                                            <dx:ASPxTextBox Width="100%" runat="server" ID="txtStakeholders" ClientInstanceName="txtStakeholders" Caption="Stakeholder(s)" CaptionSettings-Position="Top">
                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                            </dx:ASPxTextBox>
                                                        </div>

                                                        <div class="col xl4 l4 m12 s12">
                                                            <dx:ASPxMemo runat="server" ID="txtProjDesc" ClientInstanceName="txtProjDesc" Rows="7" MaxLength="500" Caption="Project Description" CaptionSettings-Position="Top">
                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                            </dx:ASPxMemo>

                                                            <div class="col xl6 l6 m12 s12" style="padding-left: 0px;">
                                                                <dx:ASPxComboBox Width="100%" runat="server" ID="cmbPriority" ClientInstanceName="cmbPriority" Caption="Priority" CaptionSettings-Position="Top">
                                                                    <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                    <Items>
                                                                        <dx:ListEditItem Text="Low" Value="Low" />
                                                                        <dx:ListEditItem Text="Medium" Value="Medium" />
                                                                        <dx:ListEditItem Text="High" Value="High" />
                                                                    </Items>
                                                                </dx:ASPxComboBox>
                                                            </div>
                                                            <div class="col xl6 l6 m12 s12">
                                                                <dx:ASPxComboBox Width="100%" runat="server" ID="cmbScope" ClientInstanceName="cmbScope" Caption="Scope" CaptionSettings-Position="Top">
                                                                    <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                    <Items>
                                                                        <dx:ListEditItem Text="Low" Value="Low" />
                                                                        <dx:ListEditItem Text="Medium" Value="Medium" />
                                                                        <dx:ListEditItem Text="High" Value="High" />
                                                                    </Items>
                                                                </dx:ASPxComboBox>
                                                            </div>

                                                        </div>

                                                        <div class="col xl4 l4 m12 s12">
                                                            <label class="inputCustom">File Attachment(s)</label>
                                                            <dx:ASPxUploadControl ID="addAttachments1" ClientInstanceName="addAttachments1" runat="server" AdvancedModeSettings-EnableMultiSelect="true" AutoStartUpload="true" Width="100%" OnFileUploadComplete="addAttachments1_FileUploadComplete" ShowProgressPanel="true" FileUploadMode="OnPageLoad">
                                                                <ClientSideEvents FileUploadComplete="function(s,e){ uploadComplete(s,e); }" />
                                                            </dx:ASPxUploadControl>
                                                            <dx:ASPxTokenBox runat="server" AllowCustomTokens="false" ID="tokenUploadedFiles" Width="100%" ClientInstanceName="tokenUploadedFiles" Style="border: solid 1px #eeeeee; min-height: 190px;"></dx:ASPxTokenBox>
                                                        </div>

                                                        <div class="col s12" style="padding: 10px;">
                                                            <dx:ASPxLabel ID="lblMsg" ClientInstanceName="lblMsg" runat="server" Text="" CssClass="lblMsg"></dx:ASPxLabel>
                                                        </div>

                                                        <div class="col s12" style="padding: 20px; background-color: #eeeeee;">
                                                            <dx:ASPxButton runat="server" ID="btnCreateProject" ClientInstanceName="btnCreateProject" AutoPostBack="false" CssClass="btn pull-right blue1" Text="Submit Project" UseSubmitBehavior="false" Style="margin-top: 0px;">
                                                                <ClientSideEvents Click="CreateProject" />
                                                            </dx:ASPxButton>
                                                            <dx:ASPxButton ID="btnBack1" ClientInstanceName="btnBack1" runat="server" Text="Back" AutoPostBack="false" CssClass="btn gray pull-right" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" Style="margin-right: 5px;">
                                                                <ClientSideEvents Click="onBackClick" />
                                                            </dx:ASPxButton>
                                                        </div>

                                                    </div>
                                                </div>








                                            </dx:PanelContent>
                                        </PanelCollection>
                                    </dx:ASPxCallbackPanel>



                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>

                        <%--Edit Project--%>
                        <dx:TabPage Text="Edit Project">
                            <ContentCollection>
                                <dx:ContentControl>

                                    <dx:ASPxCallbackPanel runat="server" ID="cbpActionsUpdate" ClientInstanceName="cbpActionsUpdate" OnCallback="cbpActionsUpdate_Callback">
                                        <ClientSideEvents EndCallback="actionsEndCallbackUpdate" />
                                        <PanelCollection>
                                            <dx:PanelContent>

                                                <asp:HiddenField ID="actionCallback1" ClientIDMode="Static" runat="server" />

                                                <div class="container1" style="padding-top: 20px; margin: 0px 120px;">
                                                    <div class="row">
                                                        <a href="#" onclick="onBackClick()" class="flow-text" style="float: left; color: #D0D0D0; margin-left: 0px;"><i class="fa fa-arrow-left"></i>&nbsp;BACK |</a>
                                                        <dx:ASPxLabel ID="lblSelProjName" ClientInstanceName="lblSelProjName" runat="server" CssClass="head1" Text="Test 1234"></dx:ASPxLabel>
                                                        <dx:ASPxLabel ID="lblSelProjStatus" ClientInstanceName="lblSelProjStatus" runat="server" CssClass="head1_sub"></dx:ASPxLabel>
                                                    </div>
                                                    <div class="card row" style="padding: 20px; border-radius: 8px;">




                                                        <div class="col xl4 l4 m12 s12">
                                                            <dx:ASPxTextBox Width="100%" runat="server" ID="editProjName" ClientInstanceName="editProjName" MaxLength="150" Caption="Project Name" CaptionSettings-Position="Top">
                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                            </dx:ASPxTextBox>

                                                            <dx:ASPxComboBox Width="100%" runat="server" ID="editProjType" ClientInstanceName="editProjType" DataSourceID="dtcmb_ProjectType1" TextField="TYPE_NAME" ValueField="ID" Caption="Project Type" CaptionSettings-Position="Top">
                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                            </dx:ASPxComboBox>


                                                            <dx:ASPxTextBox Width="100%" runat="server" ID="editStakeholders" ClientInstanceName="editStakeholders" Caption="Stakeholder(s)" CaptionSettings-Position="Top">
                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                            </dx:ASPxTextBox>

                                                            <div class="col xl6 l6 m12 s12" style="padding-left: 0px;">
                                                                <dx:ASPxComboBox Width="100%" runat="server" ID="editPriority" ClientInstanceName="editPriority" Caption="Priority" CaptionSettings-Position="Top">
                                                                    <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                    <Items>
                                                                        <dx:ListEditItem Text="Low" Value="Low" />
                                                                        <dx:ListEditItem Text="Medium" Value="Medium" />
                                                                        <dx:ListEditItem Text="High" Value="High" />
                                                                    </Items>
                                                                </dx:ASPxComboBox>
                                                            </div>
                                                            <div class="col xl6 l6 m12 s12">
                                                                <dx:ASPxComboBox Width="100%" runat="server" ID="editScope" ClientInstanceName="editScope" Caption="Scope" CaptionSettings-Position="Top">
                                                                    <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                    <Items>
                                                                        <dx:ListEditItem Text="Low" Value="Low" />
                                                                        <dx:ListEditItem Text="Medium" Value="Medium" />
                                                                        <dx:ListEditItem Text="High" Value="High" />
                                                                    </Items>
                                                                </dx:ASPxComboBox>
                                                            </div>

                                                        </div>

                                                        <div class="col xl4 l4 m12 s12">
                                                            <dx:ASPxMemo runat="server" ID="editProjDesc" ClientInstanceName="editProjDesc" Rows="7" MaxLength="500" Caption="Project Description" CaptionSettings-Position="Top">
                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                            </dx:ASPxMemo>

                                                            <dx:ASPxMemo runat="server" ID="editRemarks" ClientInstanceName="editRemarks" Rows="7" MaxLength="500" Caption="Remarks" CaptionSettings-Position="Top">
                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                            </dx:ASPxMemo>
                                                        </div>

                                                        <div class="col xl4 l4 m12 s12">
                                                            <label style="float: left; font-size: 16px; color: #333; margin-top: 8px; margin-bottom: 2px;">Attachment(s)</label>
                                                            <dx:ASPxHyperLink ID="lnkAddAttachment" ClientInstanceName="lnkAddAttachment" runat="server" Text="Add Attachments" Style="float: right; cursor: pointer; padding-top: 10px; color: #507dc1; font-weight: bold; letter-spacing: 1px;">
                                                                <ClientSideEvents Click="AddAttachments_Edit" />
                                                            </dx:ASPxHyperLink>
                                                            <dx:ASPxGridView ID="gridAttachmentsEdit" ClientInstanceName="gridAttachmentsEdit" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnDataBinding="gridAttachmentsEdit_DataBinding">
                                                                <SettingsLoadingPanel ImagePosition="Top" />
                                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                <Settings ColumnMinWidth="90" />
                                                                <Settings ShowFooter="false" />
                                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                </SettingsPager>
                                                                <ClientSideEvents CustomButtonClick="OnAttachCustomBtnClick" />

                                                                <Columns>
                                                                    <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataMemoColumn FieldName="ATTACHMENT_NAME" Caption="Filename" VisibleIndex="1" Visible="true" Width="70%">
                                                                        <CellStyle Wrap="True" CssClass="wrapEmail"></CellStyle>
                                                                    </dx:GridViewDataMemoColumn>


                                                                    <dx:GridViewCommandColumn Caption=" " VisibleIndex="2">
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
                                                                    <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                                                                    <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                                                    <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                                                                </Styles>

                                                            </dx:ASPxGridView>
                                                        </div>

                                                        <div class="col s12" style="padding: 20px;">
                                                            <dx:ASPxLabel ID="lblMsg1" ClientInstanceName="lblMsg1" runat="server" Text="" CssClass="lblMsg"></dx:ASPxLabel>
                                                        </div>

                                                        <div class="col s12" style="padding: 20px; background-color: #eeeeee;">
                                                            <dx:ASPxLabel ID="lblEncodedBy" ClientInstanceName="lblEncodedBy" runat="server" CssClass="pull-left head1_sub"></dx:ASPxLabel>
                                                            <dx:ASPxButton runat="server" ID="btnUpdateProject" ClientInstanceName="btnUpdateProject" AutoPostBack="false" CssClass="btn pull-right blue1" Text="Update Project" Style="margin-top: 0px;">
                                                                <ClientSideEvents Click="UpdateProject" />
                                                            </dx:ASPxButton>
                                                            <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="ASPxButton1" runat="server" Text="Close" AutoPostBack="false" CssClass="btn gray pull-right" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" Style="margin-right: 5px;">
                                                                <ClientSideEvents Click="onBackClick" />
                                                            </dx:ASPxButton>
                                                        </div>




                                                    </div>

                                                </div>

                                            </dx:PanelContent>
                                        </PanelCollection>
                                    </dx:ASPxCallbackPanel>

                                    <%-- POPUP ATTACHMENTS MESSAGE --%>
                                    <dx:ASPxPopupControl ID="popup_Attachments" ClientInstanceName="popup_Attachments" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
                                        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="true" ShowCloseButton="true" CloseButtonImage-IconID="actions_close_16x16office2013"
                                        HeaderText="Add Attachments" HeaderStyle-Paddings-PaddingBottom="15px" HeaderStyle-Paddings-PaddingTop="15px" HeaderStyle-Wrap="True"
                                        HeaderStyle-BackColor="#194569" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular" FooterStyle-BackColor="#eeeeee"
                                        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
                                        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="500px" />
                                        <ContentCollection>
                                            <dx:PopupControlContentControl runat="server">
                                                <div class="container1" style="padding: 10px 40px;">
                                                    <div class="row">
                                                        <div class="col s12" style="padding-top: 10px;">
                                                            <label class="inputCustom">File Attachment(s)</label>
                                                            <dx:ASPxUploadControl Width="100%" runat="server" ID="addAttachments2" ClientInstanceName="addAttachments2" AdvancedModeSettings-EnableMultiSelect="true" AutoStartUpload="true" OnFileUploadComplete="addAttachments2_FileUploadComplete" ShowProgressPanel="true" FileUploadMode="OnPageLoad">
                                                                <ClientSideEvents FileUploadComplete="function(s,e){ uploadComplete1(s,e); }" />
                                                            </dx:ASPxUploadControl>
                                                            <dx:ASPxTokenBox runat="server" AllowCustomTokens="false" ID="tokenUploadedFiles1" Width="100%" ClientInstanceName="tokenUploadedFiles1" Style="border: solid 1px #eeeeee; min-height: 180px;"></dx:ASPxTokenBox>
                                                        </div>
                                                    </div>

                                                </div>
                                            </dx:PopupControlContentControl>
                                        </ContentCollection>
                                        <FooterTemplate>
                                            <div class="row" style="padding: 20px; background-color: #eeeeee;">
                                                <div class="col s12 center-align">
                                                    <dx:ASPxButton ID="ASPxButton2" ClientInstanceName="ASPxButton2" runat="server" Text="Close" AutoPostBack="false" CssClass="btn gray" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                        <ClientSideEvents Click="function(s,e){popup_Attachments.Hide();}" />
                                                    </dx:ASPxButton>
                                                    <dx:ASPxButton ID="btnAddAttachments" ClientInstanceName="btnAddAttachments" runat="server" Text="Save Attachment(s)" AutoPostBack="false" CssClass="btn blue1" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                        <ClientSideEvents Click="saveAttachments" />
                                                    </dx:ASPxButton>
                                                </div>
                                            </div>
                                        </FooterTemplate>
                                    </dx:ASPxPopupControl>

                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>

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



                <asp:SqlDataSource ID="dtcmb_ProjectType1" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MISD_PMS %>' ProviderName='<%$ ConnectionStrings:BI_MISD_PMS.ProviderName %>' SelectCommand="SELECT * FROM PROJ_TYPE WHERE IS_DELETED='0'"></asp:SqlDataSource>

            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>

</asp:Content>
