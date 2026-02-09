<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="task-owner.aspx.cs" Inherits="BIIS_PORTAL.pms.task_owner" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link href="css/style.css" rel="stylesheet" />
    <script src="js/cmn.js"></script>
    <script src="js/taskOwner.js"></script>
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
                                                <h5 class="lblPageTitleHead">Task Management</h5>
                                                <label class="lblUserLoc">MISD - Project Management System</label>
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
                                                        <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="PROJECT_NAME" Caption="PROJECT NAME" VisibleIndex="1" Visible="true">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="PROJECT_TYPE_ID" Caption="PROJECT TYPE ID" VisibleIndex="2" Visible="false">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="PROJECT_TYPE" Caption="PROJECT TYPE" VisibleIndex="2">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="PROJECT_DESC" Caption="PROJECT DESC" Visible="false" ReadOnly="True" VisibleIndex="3">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="STATUS" Caption="STATUS" VisibleIndex="5">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <%--<dx:GridViewDataDateColumn FieldName="DATE_CREATED" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" SortOrder="Descending" Caption="DATE ENCODED" VisibleIndex="6"></dx:GridViewDataDateColumn>--%>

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
                                                        <Header Font-Bold="false" HorizontalAlign="Left" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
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
                                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                            </SettingsPager>
                                                                            <ClientSideEvents CustomButtonClick="OnAttachCustomBtnClick" />

                                                                            <Columns>
                                                                                <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataMemoColumn FieldName="ATTACHMENT_NAME" Caption="Filename" VisibleIndex="1" Visible="true" Width="70%">
                                                                                    <CellStyle Wrap="True" CssClass="wrapEmail"></CellStyle>
                                                                                </dx:GridViewDataMemoColumn>

                                                                                <dx:GridViewCommandColumn Caption=" " VisibleIndex="2" Visible="false">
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

                                                    <dx:ASPxCallbackPanel runat="server" ID="cbpTaskActions" ClientInstanceName="cbpTaskActions" OnCallback="cbpTaskActions_Callback">
                                                        <ClientSideEvents EndCallback="TaskActionECB" />
                                                        <PanelCollection>
                                                            <dx:PanelContent>

                                                                <asp:HiddenField ID="ActionVal" ClientIDMode="Static" runat="server" />
                                                                <asp:HiddenField ID="hidSelectedTaskId" ClientIDMode="Static" runat="server" />
                                                                <asp:HiddenField ID="hidSelectedTaskStatusId" ClientIDMode="Static" runat="server" />

                                                                <div class="row" style="margin-top: 10px !important;">

                                                                    <dx:ASPxGridView ID="gridTasks" ClientInstanceName="gridTasks" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" DataSourceID="dtTasksByStep" OnDataBinding="gridTasks_DataBinding">
                                                                        <SettingsDetail ShowDetailRow="True"></SettingsDetail>
                                                                        <SettingsLoadingPanel ImagePosition="Top" />
                                                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                        <Settings ColumnMinWidth="90" ShowColumnHeaders="false" />
                                                                        <Columns>
                                                                            <dx:GridViewDataDateColumn FieldName="ID" CellStyle-Font-Bold="false" Caption="ID" VisibleIndex="1" Visible="false"></dx:GridViewDataDateColumn>
                                                                            <dx:GridViewDataDateColumn FieldName="STEP_NAME" CellStyle-Font-Bold="false" Caption="STEP NAME" VisibleIndex="2" Visible="true"></dx:GridViewDataDateColumn>
                                                                            <dx:GridViewDataDateColumn FieldName="POSITION" CellStyle-Font-Bold="false" Caption="POSITION" VisibleIndex="3" Visible="false"></dx:GridViewDataDateColumn>
                                                                        </Columns>
                                                                        <Templates>
                                                                            <DetailRow>
                                                                                <div style="padding: 3px 3px 2px 3px">

                                                                                    <dx:ASPxGridView ID="gridTasksDetails" ClientInstanceName="gridTasksDetails" runat="server" AutoGenerateColumns="False" KeyFieldName="ID" DataSourceID="dtTasksDetails" OnBeforePerformDataSelect="gridTasksDetails_BeforePerformDataSelect" OnHtmlDataCellPrepared="gridTasksDetails_HtmlDataCellPrepared">
                                                                                        <SettingsLoadingPanel ImagePosition="Top" />
                                                                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                        <Settings ColumnMinWidth="90" ShowColumnHeaders="true" />
                                                                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                                                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                        </SettingsPager>
                                                                                        <SettingsDetail ShowDetailRow="false" />
                                                                                        <ClientSideEvents CustomButtonClick="OnTaskCustomBtnClick" />
                                                                                        <Columns>
                                                                                            <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" VisibleIndex="1" Visible="false"></dx:GridViewDataTextColumn>
                                                                                            <dx:GridViewDataTextColumn FieldName="TASK_NAME" Caption="Task Name" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                                            <dx:GridViewDataDateColumn FieldName="DATE_FROM" PropertiesDateEdit-DisplayFormatString="MMM dd, yyyy" Caption="Date From" VisibleIndex="3" Visible="false"></dx:GridViewDataDateColumn>
                                                                                            <dx:GridViewDataDateColumn FieldName="DATE_TO" PropertiesDateEdit-DisplayFormatString="MMM dd, yyyy" Caption="Date To" VisibleIndex="4" Visible="false"></dx:GridViewDataDateColumn>
                                                                                            <dx:GridViewDataTextColumn FieldName="TIMELINE" Caption="Task Timeline" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                                                                            <dx:GridViewDataTextColumn FieldName="TASK_STATUS_ID" Caption="TASK_STATUS_ID" VisibleIndex="5" Visible="false"></dx:GridViewDataTextColumn>
                                                                                            <dx:GridViewDataTextColumn FieldName="STATUS" Caption="Status" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                                                                            <dx:GridViewDataTextColumn FieldName="DEP_ON" Caption="Dependent On" VisibleIndex="6" Visible="false"></dx:GridViewDataTextColumn>
                                                                                            <dx:GridViewDataTextColumn FieldName="CNTOWNER" Caption="Owner(s)" VisibleIndex="7" Visible="false"></dx:GridViewDataTextColumn>

                                                                                            <dx:GridViewCommandColumn Caption="Owner(s)" VisibleIndex="8">
                                                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                                                <CustomButtons>
                                                                                                    <dx:GridViewCommandColumnCustomButton ID="cbTaskOwner" Text=" ">
                                                                                                        <Image IconID="print_profile_16x16devav" />
                                                                                                    </dx:GridViewCommandColumnCustomButton>
                                                                                                </CustomButtons>
                                                                                            </dx:GridViewCommandColumn>

                                                                                            <dx:GridViewCommandColumn Caption="Notes" VisibleIndex="8">
                                                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                                                <CustomButtons>
                                                                                                    <dx:GridViewCommandColumnCustomButton ID="cbTaskRemarks" Text=" ">
                                                                                                        <Image IconID="reports_addheader_16x16office2013" />
                                                                                                    </dx:GridViewCommandColumnCustomButton>
                                                                                                </CustomButtons>
                                                                                            </dx:GridViewCommandColumn>

                                                                                            <%--<dx:GridViewCommandColumn Caption="" VisibleIndex="9">
                                                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                                                <CustomButtons>
                                                                                                    <dx:GridViewCommandColumnCustomButton ID="cbEditTask" Text=" ">
                                                                                                        <Image IconID="actions_edit_16x16devav" />
                                                                                                    </dx:GridViewCommandColumnCustomButton>
                                                                                                </CustomButtons>
                                                                                            </dx:GridViewCommandColumn>--%>
                                                                                        </Columns>
                                                                                        <%--<Templates>
                                                                                                    <DetailRow>
                                                                                                        <div style="padding: 3px 3px 2px 3px">
                                                                                                            <label>hello world</label>
                                                                                                        </div>
                                                                                                    </DetailRow>
                                                                                                </Templates>--%>
                                                                                        <Styles>
                                                                                            <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" BackColor="#118ab2" ForeColor="#ffffff"></Header>
                                                                                            <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid" BackColor="#eeeeee" ForeColor="#333333" HorizontalAlign="Center"></Cell>
                                                                                            <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                                                                                        </Styles>
                                                                                    </dx:ASPxGridView>

                                                                                </div>
                                                                            </DetailRow>
                                                                        </Templates>
                                                                        <Styles>
                                                                            <%--<Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>--%>
                                                                            <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid" BackColor="#073b4c" ForeColor="#ffffff"></Cell>
                                                                            <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                                                                        </Styles>
                                                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10" Visible="false">
                                                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                        </SettingsPager>
                                                                    </dx:ASPxGridView>

                                                                    <asp:SqlDataSource ID="dtTasksByStep" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MISD_PMS %>' ProviderName='<%$ ConnectionStrings:BI_MISD_PMS.ProviderName %>'
                                                                        SelectCommand="SELECT DISTINCT pts.ID, pts.STEP_NAME, pts.POSITION FROM PROJ_TASKS pt INNER JOIN PROJ_TYPE_STEPS pts ON pt.PROJ_TYPE_STEP_ID = pts.ID WHERE pt.PROJ_ID = :PROJ_ID ORDER BY pts.POSITION ASC">
                                                                        <SelectParameters>
                                                                            <asp:Parameter Name="PROJ_ID" Type="String"></asp:Parameter>
                                                                        </SelectParameters>
                                                                    </asp:SqlDataSource>

                                                                    <asp:SqlDataSource ID="dtTasksDetails" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MISD_PMS %>' ProviderName='<%$ ConnectionStrings:BI_MISD_PMS.ProviderName %>'
                                                                        SelectCommand="SELECT pt.ID, pt.TASK_NAME, pt.TASK_STATUS_ID, ts.STATUS, pt.DATE_FROM, pt.DATE_TO, CONCAT(to_char(pt.DATE_FROM,'dd-Mon-yyyy'), (' - ' || to_char(pt.DATE_TO,'dd-Mon-yyyy'))) AS TIMELINE, pt1.TASK_NAME AS DEP_ON, COUNT(pto.ID) AS CNTOWNER FROM PROJ_TASKS pt LEFT JOIN PROJ_TASKS pt1 ON pt.DEPENDENT_ON = pt1.ID LEFT JOIN PROJ_TASK_OWNERS pto ON pto.TASK_ID = pt.ID LEFT JOIN TASK_STATUS ts ON ts.ID = pt.TASK_STATUS_ID WHERE pt.PROJ_ID = :PROJ_ID AND pt.TASK_TYPE='0' AND pt.PROJ_TYPE_STEP_ID = :PROJ_TYPE_STEP_ID GROUP BY pt.ID, pt.TASK_NAME, pt.TASK_STATUS_ID, ts.STATUS, pt.DATE_FROM, pt.DATE_TO, pt1.TASK_NAME  ORDER BY DATE_FROM ASC">
                                                                        <SelectParameters>
                                                                            <asp:Parameter Name="PROJ_ID" Type="String"></asp:Parameter>
                                                                            <asp:Parameter Name="PROJ_TYPE_STEP_ID" Type="String"></asp:Parameter>
                                                                        </SelectParameters>
                                                                    </asp:SqlDataSource>

                                                                </div>

                                                            </dx:PanelContent>
                                                        </PanelCollection>
                                                    </dx:ASPxCallbackPanel>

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

                                                <%--POPUP TASKS OWNERS--%>
                                                <dx:ASPxPopupControl ID="popupTaskOwners" ClientInstanceName="popupTaskOwners" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
                                                    PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="true" ShowCloseButton="true" CloseButtonImage-IconID="actions_close_16x16office2013"
                                                    HeaderText="Task Owner(s)" HeaderStyle-Paddings-PaddingBottom="15px" HeaderStyle-Paddings-PaddingTop="15px" HeaderStyle-Wrap="True"
                                                    HeaderStyle-BackColor="#194569" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular"
                                                    AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
                                                    <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="500px" MaxWidth="600px" />
                                                    <ContentCollection>
                                                        <dx:PopupControlContentControl runat="server">


                                                            <dx:ASPxCallbackPanel runat="server" ID="cbpTaskOwner" ClientInstanceName="cbpTaskOwner" OnCallback="cbpTaskOwner_Callback">
                                                                <ClientSideEvents EndCallback="cbpTaskOwnerEndCallback" />
                                                                <PanelCollection>
                                                                    <dx:PanelContent>

                                                                        <asp:HiddenField ID="TaskOwnerActionVal" ClientIDMode="Static" runat="server" />


                                                                        <asp:HiddenField ID="hidSelectedTaskOwnerId" ClientIDMode="Static" runat="server" />
                                                                        <asp:HiddenField ID="hidSelectedTaskOwnerName" ClientIDMode="Static" runat="server" />

                                                                        <div class="container1" style="padding: 0px 10px;">
                                                                            <div class="row" style="padding: 20px;">

                                                                                <dx:ASPxPanel ID="pnlTaskOwnerLists" ClientInstanceName="pnlTaskOwnerLists" runat="server" ClientVisible="true">
                                                                                    <PanelCollection>
                                                                                        <dx:PanelContent>

                                                                                            <%--<dx:ASPxHyperLink ID="lnkAddTaskOwner" ClientInstanceName="lnkAddTaskOwner" runat="server" Text="Add Task Owner" Style="float: right; cursor: pointer; padding-top: 10px; color: #507dc1; font-weight: bold; letter-spacing: 1px;">
                                                                                                <ClientSideEvents Click="AddTaskOwner" />
                                                                                            </dx:ASPxHyperLink>--%>
                                                                                            <dx:ASPxGridView ID="gridTaskOwners" ClientInstanceName="gridTaskOwners" runat="server" AutoGenerateColumns="false" Width="100%" OnDataBinding="gridTaskOwners_DataBinding">
                                                                                                <SettingsLoadingPanel ImagePosition="Top" Text="Loading Transaction....." />
                                                                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                                <Settings ColumnMinWidth="90" />
                                                                                                <%--<ClientSideEvents CustomButtonClick="OnTaskOwnerCustomBtnClick" />--%>
                                                                                                <Columns>
                                                                                                    <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                                                                                                    <dx:GridViewDataTextColumn FieldName="USER_ID" Caption="USER_ID" VisibleIndex="1" Visible="false"></dx:GridViewDataTextColumn>
                                                                                                    <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="2"></dx:GridViewDataTextColumn>

                                                                                                    <%--<dx:GridViewCommandColumn Caption=" " VisibleIndex="9">
                                                                                                        <HeaderStyle HorizontalAlign="Center" />
                                                                                                        <CustomButtons>
                                                                                                            <dx:GridViewCommandColumnCustomButton ID="cbTaskOwnerRemove" Text=" ">
                                                                                                                <Image IconID="edit_delete_16x16office2013" />
                                                                                                            </dx:GridViewCommandColumnCustomButton>
                                                                                                        </CustomButtons>
                                                                                                    </dx:GridViewCommandColumn>--%>
                                                                                                </Columns>
                                                                                                <Styles>
                                                                                                    <Header Font-Bold="false" HorizontalAlign="left" Border-BorderStyle="None" BackColor="#118ab2" ForeColor="#ffffff"></Header>
                                                                                                    <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid" HorizontalAlign="left"></Cell>
                                                                                                    <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                                                                                                </Styles>
                                                                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                                </SettingsPager>
                                                                                            </dx:ASPxGridView>

                                                                                        </dx:PanelContent>
                                                                                    </PanelCollection>
                                                                                </dx:ASPxPanel>

                                                                                <%--<dx:ASPxPanel ID="pnlAddTaskOwner" ClientInstanceName="pnlAddTaskOwner" runat="server" ClientVisible="false">
                                                                                    <PanelCollection>
                                                                                        <dx:PanelContent>

                                                                                            <dx:ASPxHyperLink ID="lnkBackTaskOwnerList" ClientInstanceName="lnkBackTaskOwnerList" runat="server" Text="Back to Owner List(s)" Style="float: right; cursor: pointer; padding-top: 10px; color: #507dc1; font-weight: bold; letter-spacing: 1px;">
                                                                                                <ClientSideEvents Click="BackTaskOwnerList" />
                                                                                            </dx:ASPxHyperLink>

                                                                                            <dx:ASPxTokenBox ID="tokenAddTaskOwner" ClientInstanceName="tokenAddTaskOwner" runat="server" AllowCustomTokens="false" DataSourceID="ds_addTaskOwner" TextField="FULLNAME" ValueField="USER_ID" ItemValueType="System.String" Style="border: solid 1px #eeeeee; min-height: 100px;" Width="100%" Caption="Owner/Assign Personnel" CaptionSettings-Position="Top">
                                                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                            </dx:ASPxTokenBox>
                                                                                            <asp:SqlDataSource ID="ds_addTaskOwner" runat="server" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>'
                                                                                                SelectCommand="SELECT a.USER_ID, a.FULLNAME FROM EMP_INFO a LEFT JOIN DIVISION_CLUSTER b ON a.PRESENT_DIV_CLUSTER = b.ID WHERE b.CLUSTER_ABBR='MISD' ORDER BY FULLNAME"></asp:SqlDataSource>
                                                                                            <br />
                                                                                            <dx:ASPxButton ID="btnAddTaskOwner" ClientInstanceName="btnAddTaskOwner" runat="server" Text="Save" AutoPostBack="false" CssClass="blue pull-right" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                                                                <ClientSideEvents Click="SaveNewTaskOwners" />
                                                                                            </dx:ASPxButton>

                                                                                        </dx:PanelContent>
                                                                                    </PanelCollection>
                                                                                </dx:ASPxPanel>--%>
                                                                            </div>
                                                                            <div class="row" style="padding: 0px 20px;">
                                                                                <dx:ASPxLabel ID="lblMsgPTO" ClientInstanceName="lblMsgPTO" runat="server" Text="" CssClass="lblMsg"></dx:ASPxLabel>
                                                                            </div>
                                                                        </div>

                                                                    </dx:PanelContent>
                                                                </PanelCollection>
                                                            </dx:ASPxCallbackPanel>


                                                        </dx:PopupControlContentControl>
                                                    </ContentCollection>
                                                    <FooterTemplate>
                                                        <div class="row" style="padding: 20px; background-color: #eeeeee;">
                                                            <div class="col s12">
                                                                <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="ASPxButton1" runat="server" Text="Close" AutoPostBack="false" CssClass="red pull-right" UseSubmitBehavior="false" AllowFocus="false" Style="margin-right: 5px;">
                                                                    <ClientSideEvents Click="function(s,e){popupTaskOwners.Hide();}" />
                                                                </dx:ASPxButton>
                                                            </div>
                                                        </div>
                                                    </FooterTemplate>
                                                </dx:ASPxPopupControl>

                                                <%--POPUP TASKS NOTES--%>
                                                <dx:ASPxPopupControl ID="popupNotes" ClientInstanceName="popupNotes" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
                                                    PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="true" ShowCloseButton="true" CloseButtonImage-IconID="actions_close_16x16office2013"
                                                    HeaderText="Task Notes" HeaderStyle-Paddings-PaddingBottom="15px" HeaderStyle-Paddings-PaddingTop="15px" HeaderStyle-Wrap="True"
                                                    HeaderStyle-BackColor="#194569" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular"
                                                    AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
                                                    <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="500px" MaxWidth="80%" />
                                                    <ContentCollection>
                                                        <dx:PopupControlContentControl runat="server">

                                                            <dx:ASPxCallbackPanel runat="server" ID="cbpTaskNotes" ClientInstanceName="cbpTaskNotes" OnCallback="cbpTaskNotes_Callback">
                                                                <ClientSideEvents EndCallback="cbpTaskNotesEndCallback" />
                                                                <PanelCollection>
                                                                    <dx:PanelContent>

                                                                        <asp:HiddenField ID="TaskNoteActionVal" ClientIDMode="Static" runat="server" />

                                                                        <div class="container1" style="padding: 0px 10px;">
                                                                            <div class="row" style="padding: 20px;">

                                                                                <dx:ASPxPanel ID="pnlTaskNotesLists" ClientInstanceName="pnlTaskNotesLists" runat="server" ClientVisible="true">
                                                                                    <PanelCollection>
                                                                                        <dx:PanelContent>
                                                                                            <dx:ASPxHyperLink ID="lnkAddTaskNotes" ClientInstanceName="lnkAddTaskNotes" runat="server" Text="Add Task Note" Style="float: right; cursor: pointer; padding-top: 10px; color: #507dc1; font-weight: bold; letter-spacing: 1px;">
                                                                                                <ClientSideEvents Click="AddTaskNotes" />
                                                                                            </dx:ASPxHyperLink>

                                                                                            <dx:ASPxGridView ID="gridTaskNotes" ClientInstanceName="gridTaskNotes" runat="server" AutoGenerateColumns="false" Width="100%" OnDataBinding="gridTaskNotes_DataBinding">
                                                                                                <SettingsLoadingPanel ImagePosition="Top" Text="Loading Transaction....." />
                                                                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                                <Settings ColumnMinWidth="90" />
                                                                                                <%--<ClientSideEvents CustomButtonClick="OnTaskNotesCustomBtnClick" />--%>
                                                                                                <Columns>
                                                                                                    <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                                                                                                    <dx:GridViewDataTextColumn FieldName="NOTES" Caption="Remarks" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                                                    <dx:GridViewDataTextColumn FieldName="CREATED_BY_FULLNAME" Caption="Remarks By" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                                                    <dx:GridViewDataDateColumn FieldName="CREATED" PropertiesDateEdit-DisplayFormatString="MMM dd, yyyy hh:mm:ss" Caption="Remarks Date" VisibleIndex="3"></dx:GridViewDataDateColumn>
                                                                                                    <%--<dx:GridViewCommandColumn Caption=" " VisibleIndex="9">
                                                                                                        <HeaderStyle HorizontalAlign="Center" />
                                                                                                        <CustomButtons>
                                                                                                            <dx:GridViewCommandColumnCustomButton ID="cbTaskNotesRemove" Text=" ">
                                                                                                                <Image IconID="edit_delete_16x16office2013" />
                                                                                                            </dx:GridViewCommandColumnCustomButton>
                                                                                                        </CustomButtons>
                                                                                                    </dx:GridViewCommandColumn>--%>
                                                                                                </Columns>
                                                                                                <Styles>
                                                                                                    <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" BackColor="#118ab2" ForeColor="#ffffff"></Header>
                                                                                                    <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid" HorizontalAlign="Center"></Cell>
                                                                                                    <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                                                                                                </Styles>
                                                                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                                </SettingsPager>
                                                                                            </dx:ASPxGridView>

                                                                                        </dx:PanelContent>
                                                                                    </PanelCollection>
                                                                                </dx:ASPxPanel>

                                                                                <dx:ASPxPanel ID="pnlAddTaskNotes" ClientInstanceName="pnlAddTaskNotes" runat="server" ClientVisible="false">
                                                                                    <PanelCollection>
                                                                                        <dx:PanelContent>
                                                                                            <dx:ASPxHyperLink ID="lnkBackTaskNotesList" ClientInstanceName="lnkBackTaskNotesList" runat="server" Text="Back to Notes List(s)" Style="float: right; cursor: pointer; padding-top: 10px; color: #507dc1; font-weight: bold; letter-spacing: 1px;">
                                                                                                <ClientSideEvents Click="BackTaskNotesList" />
                                                                                            </dx:ASPxHyperLink>

                                                                                            <dx:ASPxComboBox Width="50%" runat="server" ID="EditTaskStatus" ClientInstanceName="EditTaskStatus" DataSourceID="ds_taskTaskStatus" TextField="STATUS" ValueField="ID" Caption="Task Status" CaptionSettings-Position="Top">
                                                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                            </dx:ASPxComboBox>
                                                                                            <asp:SqlDataSource ID="ds_taskTaskStatus" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MISD_PMS %>' ProviderName='<%$ ConnectionStrings:BI_MISD_PMS.ProviderName %>' SelectCommand="SELECT * FROM TASK_STATUS WHERE IS_DELETED='0' ORDER BY POSITION ASC"></asp:SqlDataSource>

                                                                                            <dx:ASPxMemo runat="server" ID="txtTaskNote" ClientInstanceName="txtTaskNote" Rows="8" MaxLength="500" Caption="Task Note" CaptionSettings-Position="Top">
                                                                                                <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                                                            </dx:ASPxMemo>
                                                                                            <br />
                                                                                            <dx:ASPxButton ID="btnAddTaskNote" ClientInstanceName="btnAddTaskNote" runat="server" Text="Save" AutoPostBack="false" CssClass="blue pull-right" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                                                                <ClientSideEvents Click="SaveNewTaskNotes" />
                                                                                            </dx:ASPxButton>
                                                                                        </dx:PanelContent>
                                                                                    </PanelCollection>
                                                                                </dx:ASPxPanel>

                                                                            </div>
                                                                            <div class="row" style="padding: 0px 20px;">
                                                                                <dx:ASPxLabel ID="lblMsgNotes" ClientInstanceName="lblMsgNotes" runat="server" Text="..." CssClass="lblMsg"></dx:ASPxLabel>
                                                                            </div>
                                                                        </div>

                                                                    </dx:PanelContent>
                                                                </PanelCollection>
                                                            </dx:ASPxCallbackPanel>


                                                        </dx:PopupControlContentControl>
                                                    </ContentCollection>
                                                    <FooterTemplate>
                                                        <div class="row" style="padding: 20px; background-color: #eeeeee;">
                                                            <div class="col s12">
                                                                <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="ASPxButton1" runat="server" Text="Close" AutoPostBack="false" CssClass="red pull-right" UseSubmitBehavior="false" AllowFocus="false" Style="margin-right: 5px;">
                                                                    <ClientSideEvents Click="function(s,e){popupNotes.Hide();}" />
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
