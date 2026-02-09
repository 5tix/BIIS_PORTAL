<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-project.aspx.cs" Inherits="BIIS_PORTAL.pms.manage_project" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link href="css/style.css" rel="stylesheet" />
    <script src="js/cmn.js"></script>
    <script src="js/manageProject.js"></script>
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
                <asp:HiddenField runat="server" ID="hidProjTypeId" ClientIDMode="Static" />

                <asp:HiddenField runat="server" ID="hidSelRemoveAttachId" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidSelRemoveAttachFilename" ClientIDMode="Static" />

                <dx:ASPxPageControl ID="MainPageControl" ClientInstanceName="MainPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                    <TabPages>

                        <dx:TabPage Text="Main">
                            <ContentCollection>
                                <dx:ContentControl>

                                    <div class="container1" style="margin: 0px 150px;">
                                        <div class="row">
                                            <div class="col s12">
                                                <h5 class="lblPageTitleHead">Project Management System</h5>
                                                <label class="lblUserLoc">MISD - Project Management</label>
                                                <br />
                                                <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnDataBinding="MainGrid_DataBinding">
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
                                                        <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="PROJECT_NAME" Caption="PROJECT NAME" VisibleIndex="1" Visible="true"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="PROJECT_TYPE_ID" Caption="PROJECT TYPE ID" VisibleIndex="2" Visible="false"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="PROJECT_TYPE" Caption="PROJECT TYPE" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="PROJECT_DESC" Caption="PROJECT DESC" Visible="false" ReadOnly="True" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="STATUS" Caption="STATUS" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_CREATED" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" SortOrder="Descending" Caption="DATE ENCODED" VisibleIndex="6"></dx:GridViewDataDateColumn>

                                                        <dx:GridViewCommandColumn Caption=" " VisibleIndex="7">
                                                            <HeaderStyle HorizontalAlign="Center" />
                                                            <CustomButtons>
                                                                <dx:GridViewCommandColumnCustomButton ID="VIEW" Image-IconID="actions_edit_16x16devav" Visibility="AllDataRows" Text="View Details">
                                                                    <Styles Style-ForeColor="#333333"></Styles>
                                                                </dx:GridViewCommandColumnCustomButton>
                                                            </CustomButtons>
                                                        </dx:GridViewCommandColumn>
                                                    </Columns>
                                                    <Styles>
                                                        <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                                                        <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid" HorizontalAlign="Center"></Cell>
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

                        <dx:TabPage Text="Details">
                            <ContentCollection>
                                <dx:ContentControl>

                                    <div class="row" style="margin-bottom: 0px !important;">
                                        <div class="col xl7 l7 m12 s12">
                                            <a href="#" onclick="onBackClick()" class="flow-text" style="float: left; color: #D0D0D0; margin-left: 20px;"><i class="fa fa-arrow-left"></i>&nbsp;BACK |</a>
                                            <dx:ASPxLabel ID="lblSelProjName" ClientInstanceName="lblSelProjName" runat="server" CssClass="head1" Text="..." Style="text-transform: none;"></dx:ASPxLabel>
                                        </div>
                                        <div class="col xl5 l5 m12 s12">
                                            <dx:ASPxLabel ID="lblUser_Name" ClientInstanceName="lblUser_Name" runat="server" CssClass="btn small btn0 pull-right" Style="margin: 0px 20px;"></dx:ASPxLabel>
                                        </div>
                                    </div>

                                    <div class="iprofile">
                                        <div class="row">
                                            <div class="col xl4 l4 m12 s12">
                                                <div class="card" style="padding: 20px;">
                                                    <div class="card-body1">
                                                        <%--PROJECT DETAILS--%>
                                                        <dx:ASPxLabel ID="lblProjDesc" ClientInstanceName="lblProjDesc" runat="server" Text="..." CssClass="cbody2" Style="text-align: justify; margin-bottom: 15px;"></dx:ASPxLabel>
                                                        <table id="tb_projdetails">
                                                            <tr>
                                                                <th>Project Type:</th>
                                                                <td>
                                                                    <dx:ASPxLabel ID="lblProjtype" ClientInstanceName="lblProjtype" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <th>Stakeholder(s):</th>
                                                                <td>
                                                                    <dx:ASPxLabel ID="lblStakeholders" ClientInstanceName="lblStakeholders" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <th>Priority:</th>
                                                                <td>
                                                                    <dx:ASPxLabel ID="lblPriority" ClientInstanceName="lblPriority" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <th>Scope:</th>
                                                                <td>
                                                                    <dx:ASPxLabel ID="lblScope" ClientInstanceName="lblScope" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <th>Status:</th>
                                                                <td>
                                                                    <dx:ASPxLabel ID="lblProjectStatus" ClientInstanceName="lblProjectStatus" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                                                </td>
                                                            </tr>
                                                        </table>

                                                        <br />

                                                        <%--ATTACHMENTS--%>
                                                        <div>
                                                            <label style="float: left; font-size: 15px; color: #333; margin-top: 8px; margin-bottom: 4px;">Attachment(s)</label>
                                                            <dx:ASPxHyperLink ID="lnkAddAttachment" ClientInstanceName="lnkAddAttachment" runat="server" Text="Add Attachments" Style="float: right; cursor: pointer; padding-top: 10px; color: #507dc1; font-weight: bold; letter-spacing: 1px;">
                                                                <ClientSideEvents Click="AddAttachments" />
                                                            </dx:ASPxHyperLink>
                                                            <dx:ASPxCallbackPanel runat="server" ID="cbpAttachments" ClientInstanceName="cbpAttachments" OnCallback="cbpAttachments_Callback">
                                                                <ClientSideEvents EndCallback="cbpAttachmentsECB" />
                                                                <PanelCollection>
                                                                    <dx:PanelContent>
                                                                        <asp:HiddenField runat="server" ID="hidAttachmentsAction" ClientIDMode="Static" />
                                                                        <dx:ASPxGridView ID="gridAttachmentsEdit" ClientInstanceName="gridAttachmentsEdit" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnDataBinding="gridAttachmentsEdit_DataBinding">
                                                                            <SettingsLoadingPanel ImagePosition="Top" />
                                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                            <Settings ColumnMinWidth="90" ShowColumnHeaders="false" />
                                                                            <SettingsPopup>
                                                                                <FilterControl AutoUpdatePosition="False"></FilterControl>
                                                                            </SettingsPopup>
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
                                                                    </dx:PanelContent>
                                                                </PanelCollection>
                                                            </dx:ASPxCallbackPanel>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="col xl8 l8 m12 s12" style="margin-top: 7px; background-color: #f2f2f2; min-height: 350px; padding: 20px; border: 1px solid #eeeeee; border-radius: 5px;">

                                                <div class="row">
                                                    <%--<dx:ASPxButton runat="server" ID="btnAddTask" ClientInstanceName="btnAddTask" AutoPostBack="false" CssClass="btn pull-left btn2" Text="Add New Task" Image-IconID="tasks_newtask_32x32office2013" Style="margin-top: 0px;">
                                                        <ClientSideEvents Click="AddTaskPopup" />
                                                    </dx:ASPxButton>--%>
                                                </div>

                                                <%--POPUP MESSAGE--%>
                                                <dx:ASPxPopupControl ID="PopupSystemMsg" ClientInstanceName="PopupSystemMsg" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
                                                    PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="false" ShowHeader="false"
                                                    AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
                                                    <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="450px" />
                                                    <ContentCollection>
                                                        <dx:PopupControlContentControl runat="server">
                                                            <div class="container1" style="padding: 0px 10px;">
                                                                <div class="row" style="padding: 20px;">
                                                                    <dx:ASPxLabel ID="lblMessageHead" ClientInstanceName="lblMessageHead" runat="server" CssClass="popupMsgHead"></dx:ASPxLabel>
                                                                    <dx:ASPxLabel ID="lblMessageBody" ClientInstanceName="lblMessageBody" runat="server" CssClass="popupMsgBody"></dx:ASPxLabel>
                                                                </div>
                                                                <div class="row center-align">
                                                                    <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="ASPxButton1" runat="server" Text="Close" AutoPostBack="false" CssClass="btn small red" UseSubmitBehavior="false" AllowFocus="false" Style="margin-right: 5px;">
                                                                        <ClientSideEvents Click="function(s,e){PopupSystemMsg.Hide();}" />
                                                                    </dx:ASPxButton>
                                                                </div>
                                                            </div>
                                                        </dx:PopupControlContentControl>
                                                    </ContentCollection>
                                                </dx:ASPxPopupControl>

                                                <%--POPUP ACTION--%>
                                                <dx:ASPxPopupControl ID="PopupActions" ClientInstanceName="PopupActions" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
                                                    PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="true" ShowCloseButton="true" CloseButtonImage-IconID="actions_close_16x16office2013"
                                                    HeaderText="System Message" HeaderStyle-Paddings-PaddingBottom="15px" HeaderStyle-Paddings-PaddingTop="15px" HeaderStyle-Wrap="True"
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
                                                                <dx:ASPxPanel ID="pnlPopupRemarks" ClientInstanceName="pnlPopupRemarks" runat="server" ClientVisible="true">
                                                                    <PanelCollection>
                                                                        <dx:PanelContent>
                                                                            <div class="row" style="padding-left: 20px;">
                                                                                <dx:ASPxMemo runat="server" ID="txtPopupRemarks" ClientInstanceName="txtPopupRemarks" Rows="5" MaxLength="500" Caption="REMARKS" CaptionSettings-Position="Top" Width="100%">
                                                                                    <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                </dx:ASPxMemo>
                                                                            </div>
                                                                        </dx:PanelContent>
                                                                    </PanelCollection>
                                                                </dx:ASPxPanel>

                                                            </div>
                                                            <div class="row" style="padding: 0px 20px;">
                                                                <dx:ASPxLabel ID="lblMsgPopupAction" ClientInstanceName="lblMsgPopupAction" runat="server" Text="..." CssClass="lblMsg" Style="color: #700000 !important;"></dx:ASPxLabel>
                                                            </div>
                                                        </dx:PopupControlContentControl>
                                                    </ContentCollection>
                                                    <FooterTemplate>
                                                        <div class="row" style="padding: 20px; background-color: #eeeeee;">
                                                            <div class="col s12">
                                                                <dx:ASPxButton ID="btnPopupActionSave" ClientInstanceName="btnPopupActionSave" runat="server" Text="Confirm" AutoPostBack="false" CssClass="blue pull-right" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                                    <ClientSideEvents Click="SavePopupAction" />
                                                                </dx:ASPxButton>

                                                                <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="ASPxButton1" runat="server" Text="Close" AutoPostBack="false" CssClass="red pull-right" UseSubmitBehavior="false" AllowFocus="false" Style="margin-right: 5px;">
                                                                    <ClientSideEvents Click="function(s,e){PopupActions.Hide();}" />
                                                                </dx:ASPxButton>
                                                            </div>
                                                        </div>
                                                    </FooterTemplate>
                                                </dx:ASPxPopupControl>

                                                <%-- POPUP ATTACHMENTS MESSAGE --%>
                                                <dx:ASPxPopupControl ID="popup_Attachments" ClientInstanceName="popup_Attachments" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
                                                    PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="true" ShowCloseButton="true" CloseButtonImage-IconID="actions_close_16x16office2013"
                                                    HeaderText="Add Attachments" HeaderStyle-Paddings-PaddingBottom="15px" HeaderStyle-Paddings-PaddingTop="15px" HeaderStyle-Wrap="True"
                                                    HeaderStyle-BackColor="#194569" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular" FooterStyle-BackColor="#eeeeee"
                                                    AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
                                                    <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="500px" />
                                                    <ContentCollection>
                                                        <dx:PopupControlContentControl runat="server">

                                                            <dx:ASPxCallbackPanel runat="server" ID="cbpAddAttachments" ClientInstanceName="cbpAddAttachments" OnCallback="cbpAddAttachments_Callback">
                                                                <ClientSideEvents EndCallback="cbpAddAttachECB" />
                                                                <PanelCollection>
                                                                    <dx:PanelContent>

                                                                        <asp:HiddenField ID="AddAttachActionVal" ClientIDMode="Static" runat="server" />

                                                                        <div class="container1" style="padding: 10px 40px;">
                                                                            <div class="row">
                                                                                <div class="col s12" style="padding-top: 10px;">
                                                                                    <label class="inputCustom">File Attachment(s)</label>
                                                                                    <dx:ASPxUploadControl Width="100%" runat="server" ID="addAttachments" ClientInstanceName="addAttachments" AdvancedModeSettings-EnableMultiSelect="true" AutoStartUpload="true" OnFileUploadComplete="addAttachments_FileUploadComplete" ShowProgressPanel="true" FileUploadMode="OnPageLoad">
                                                                                        <ClientSideEvents FileUploadComplete="function(s,e){ uploadComplete(s,e); }" />
                                                                                    </dx:ASPxUploadControl>
                                                                                    <dx:ASPxTokenBox runat="server" AllowCustomTokens="false" ID="tokenUploadedFiles" Width="100%" ClientInstanceName="tokenUploadedFiles" Style="border: solid 1px #eeeeee; min-height: 180px;"></dx:ASPxTokenBox>
                                                                                </div>
                                                                            </div>
                                                                            <div class="row" style="padding: 0px 20px;">
                                                                                <dx:ASPxLabel ID="lblMsgAddAttach" ClientInstanceName="lblMsgAddAttach" runat="server" Text="..." CssClass="lblMsg"></dx:ASPxLabel>
                                                                            </div>
                                                                        </div>

                                                                    </dx:PanelContent>
                                                                </PanelCollection>
                                                            </dx:ASPxCallbackPanel>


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
                                            </div>



                                        </div>
                                    </div>


                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>

                    </TabPages>
                </dx:ASPxPageControl>

            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>

</asp:Content>
