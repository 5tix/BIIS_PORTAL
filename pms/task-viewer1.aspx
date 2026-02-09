<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="task-viewer1.aspx.cs" Inherits="BIIS_PORTAL.pms.task_viewer1" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link href="css/style.css" rel="stylesheet" />
    <script src="js/cmn.js"></script>
    <script src="js/taskViewer1.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <dx:ASPxCallbackPanel runat="server" ID="cbpGetDetails" ClientInstanceName="cbpGetDetails" OnCallback="cbpGetDetails_Callback">
        <ClientSideEvents EndCallback="cbpGetDetailsEndCallBack" />
        <PanelCollection>
            <dx:PanelContent>

                <asp:HiddenField ID="cbGetDetailsAction" ClientIDMode="Static" runat="server" />
                <asp:HiddenField ID="hidCbpAction" ClientIDMode="Static" runat="server" />

                <asp:HiddenField runat="server" ID="hidTaskID" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidProjName" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidTaskStatus" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidProjID" ClientIDMode="Static" />

                <dx:ASPxPageControl ID="MainPageControl" ClientInstanceName="MainPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                    <TabPages>

                        <dx:TabPage Text="Main">
                            <ContentCollection>
                                <dx:ContentControl>

                                    <div class="container1" style="margin: 0px 150px;">
                                        <div class="row">
                                            <div class="col s12">
                                                <h5 class="lblPageTitleHead">TASK VIEWER</h5>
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
                                                        <dx:GridViewDataTextColumn FieldName="ID" Caption="TASK ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="DATE_TO" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" SortOrder="Ascending" Caption="DUE DATE" VisibleIndex="1">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataDateColumn>
                                                        <dx:GridViewDataTextColumn FieldName="TASK_NAME" Caption="TASK NAME" VisibleIndex="2" Visible="true">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="PROJ_ID" Caption="PROJECT ID" Visible="false" VisibleIndex="3">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="PROJECT_NAME" Caption="PROJECT NAME" Visible="true" VisibleIndex="3">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="TYPE_NAME" Caption="PROJECT TYPE" VisibleIndex="4" Visible="true">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="STEP_NAME" Caption="TASK TYPE" VisibleIndex="5" Visible="true">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="STATUS" Caption="TASK STATUS" VisibleIndex="6" Visible="true">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="TASK_STATUS_ID" Caption="TASK STATUS ID" VisibleIndex="6" Visible="false">
                                                            <CellStyle HorizontalAlign="Left"></CellStyle>
                                                        </dx:GridViewDataTextColumn>

                                                        <dx:GridViewCommandColumn Caption=" " VisibleIndex="7">
                                                            <HeaderStyle HorizontalAlign="Center" />
                                                            <CustomButtons>
                                                                <dx:GridViewCommandColumnCustomButton ID="VIEW" Image-IconID="view_card_16x16devav" Visibility="AllDataRows" Text="View Details">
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
                                                        <p class="cbody2" style="text-align: justify; margin-bottom: 15px;">PROJECT DETAILS</p>
                                                        <table id="tb_projdetails">
                                                            <tr>
                                                                <th>Project Name:</th>
                                                                <td>
                                                                    <dx:ASPxLabel ID="lblProjName" ClientInstanceName="lblProjName" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <th>Project Description:</th>
                                                                <td>
                                                                    <dx:ASPxLabel ID="lblProjDesc" ClientInstanceName="lblProjDesc" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                                                </td>
                                                            </tr>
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



                                                    </div>
                                                </div>
                                            </div>

                                            <div class="col xl8 l8 m12 s12">
                                                <div class="card" style="padding: 20px;">
                                                    <div class="card-body1">
                                                        <div class="row">
                                                            <div class="col xl6 l6 m12 s12">
                                                                <%--TASK DETAILS--%>
                                                                <p class="cbody2" style="text-align: justify; margin-bottom: 15px;">TASK DETAILS</p>
                                                                <table id="tb_taskdetails" class="tbCardDetails">
                                                                    <tr>
                                                                        <th>Task Name:</th>
                                                                        <td>
                                                                            <dx:ASPxLabel ID="lblTaskName" ClientInstanceName="lblTaskName" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <th>Date From:</th>
                                                                        <td>
                                                                            <dx:ASPxLabel ID="lblTaskDTFrom" ClientInstanceName="lblTaskDTFrom" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <th>Date To:</th>
                                                                        <td>
                                                                            <dx:ASPxLabel ID="lblTaskDTTo" ClientInstanceName="lblTaskDTTo" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <th>Status:</th>
                                                                        <td>
                                                                            <dx:ASPxLabel ID="lblTaskStatus" ClientInstanceName="lblTaskStatus" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </div>

                                                            <div class="col xl6 l6 m12 s12">
                                                                <p class="cbody2" style="text-align: justify; margin-bottom: 15px;">TASK OWNERS</p>
                                                                <dx:ASPxGridView ID="gridTaskOwners" ClientInstanceName="gridTaskOwners" runat="server" AutoGenerateColumns="false" Width="100%" OnDataBinding="gridTaskOwners_DataBinding">
                                                                    <SettingsLoadingPanel ImagePosition="Top" Text="Loading Transaction....." />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="USER_ID" Caption="USER_ID" VisibleIndex="1" Visible="false"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="2"></dx:GridViewDataTextColumn>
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
                                                            </div>
                                                        </div>

                                                        <br />

                                                        <p class="cbody2" style="text-align: justify; margin-bottom: 15px;">TASK NOTES</p>
                                                        <dx:ASPxGridView ID="gridTaskNotes" ClientInstanceName="gridTaskNotes" runat="server" AutoGenerateColumns="false" Width="100%" OnDataBinding="gridTaskNotes_DataBinding">
                                                            <SettingsLoadingPanel ImagePosition="Top" Text="Loading Transaction....." />
                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                            <Settings ColumnMinWidth="90" />
                                                            <Columns>
                                                                <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="NOTES" Caption="REMARKS" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="CREATED_BY_FULLNAME" Caption="REMARKS BY" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataDateColumn FieldName="CREATED" PropertiesDateEdit-DisplayFormatString="MMM dd, yyyy hh:mm:ss" Caption="DATE" VisibleIndex="1"></dx:GridViewDataDateColumn>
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


                                                    </div>
                                                </div>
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
