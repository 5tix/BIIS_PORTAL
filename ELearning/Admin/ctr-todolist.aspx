<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ctr-todolist.aspx.cs" Inherits="BIIS_PORTAL.ELearning.Admin.ctr_todolist" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        var ID;
        function onExamClick(s, e) {
            if (e.item.name == "CustomExam") {
                var indexTab = (PendingPageControl.GetActiveTab()).index;
                PendingPageControl.SetActiveTab(PendingPageControl.GetTab(indexTab + 1));
            }
            if (e.item.name == "CustomActivity") {
                var indexTab = (PendingPageControl.GetActiveTab()).index;
                PendingPageControl.SetActiveTab(PendingPageControl.GetTab(indexTab - 1));
            }
        }
        function onViewCLick(s, e) {
            if (e.buttonID == 'view') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnViewValues);
            }
        }
        function OnViewValues(values) {
            //alert(values);
            ID = values;
            TodoListCallback.PerformCallback(ID);
            userTodoListpopup.Show();
        }
        function myProfileOnCLick() {
            window.open('/elearning/learnuser.aspx', '_self');
        }
        $(document).ready(function () {
            $('.materialboxed').materialbox();
        });

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container">
        <div class="row">
            <div class="col s12">
                <dx:ASPxPageControl ID="ASPxPageControl1" ClientInstanceName="PendingPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false">
                    <TabPages>
                        <dx:TabPage Text="main">
                            <ContentCollection>
                                <dx:ContentControl>

                                    <h4 style="color: black">My Activity To-Do-List</h4>
                                    <dx:ASPxGridView ID="_elearnmain" ClientInstanceName="_elearnmain" runat="server" AutoGenerateColumns="false" Width="100%" DataSourceID="_elearnmainSQL" KeyFieldName="ID" OnBeforePerformDataSelect="_elearnmain_BeforePerformDataSelect">
                                        <ClientSideEvents ToolbarItemClick="onExamClick" CustomButtonClick="onViewCLick" />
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
                                            <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="COURSE_NAME" VisibleIndex="0" Caption="Activity Name"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="COURSE_DESC" VisibleIndex="1" Caption="Activity Description"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="SPEAKER" VisibleIndex="2" Caption="Speaker"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="INFO" VisibleIndex="3" Caption="Activity Instruction"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="COURSE_DATE" VisibleIndex="4" Caption="Start-Date">
                                                <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt" EditFormat="DateTime" TimeSectionProperties-Visible="true" />
                                            </dx:GridViewDataDateColumn>
                                            <dx:GridViewDataDateColumn FieldName="COURSE_DATE_TO" VisibleIndex="5" Caption="End-Date">
                                                <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy hh:mm tt" EditFormat="DateTime" TimeSectionProperties-Visible="true" />
                                            </dx:GridViewDataDateColumn>
                                            <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                                                <HeaderStyle HorizontalAlign="Center" />
                                                <CustomButtons>
                                                    <dx:GridViewCommandColumnCustomButton ID="view" Text="View" Visibility="AllDataRows">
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
                                            <dx:GridViewToolbar   Visible="true">
                                                <Items>

                                                    <dx:GridViewToolbarItem>
                                                        <Template>
                                                            <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                            </dx:ASPxButtonEdit>
                                                        </Template>

                                                    </dx:GridViewToolbarItem>

                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                    <dx:GridViewToolbarItem BeginGroup="true" Name="CustomExam" Text="My Exam" DisplayMode="ImageWithText">
                                                        <Image IconID="people_mr_16x16devav"></Image>
                                                    </dx:GridViewToolbarItem>
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>

                                    </dx:ASPxGridView>
                                    <asp:SqlDataSource runat="server" ID="_elearnmainSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand="SELECT ELEARNING_MAIN.ID, ELEARNING_MAIN.COURSE_NAME, ELEARNING_MAIN.COURSE_DESC, COURSE_INFORMATION.SPEAKER, COURSE_INFORMATION.INFO, COURSE_BATCH.COURSE_DATE, COURSE_BATCH.COURSE_DATE_TO FROM ELEARNING_MAIN, LEARNING_EMP_COURSE, COURSE_INFORMATION, COURSE_BATCH WHERE ELEARNING_MAIN.ID = LEARNING_EMP_COURSE.COURSE_ID AND LEARNING_EMP_COURSE.COURSE_ID = COURSE_INFORMATION.COURSE_ID AND LEARNING_EMP_COURSE.BATCHNUMBER = COURSE_BATCH.BATCHNUMBER AND LEARNING_EMP_COURSE.COURSE_ID = COURSE_BATCH.COURSEID AND (LEARNING_EMP_COURSE.EMP_ID = :EMP_ID) AND (COURSE_BATCH.COURSE_DATE_TO > :CURRENTDATE) AND (LEARNING_EMP_COURSE.ISDELETED = 0)">
                                        <SelectParameters>
                                            <asp:SessionParameter SessionField="EMP_ID" Name="EMP_ID"></asp:SessionParameter>
                                            <asp:SessionParameter SessionField="CURRENTDATE" Name="CURRENTDATE"></asp:SessionParameter>
                                        </SelectParameters>
                                    </asp:SqlDataSource>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="exam">
                            <ContentCollection>
                                <dx:ContentControl>

                                    <h4 style="color: black">My Exam To-Do-List</h4>
                                    <dx:ASPxGridView ID="ASPxGridView1" ClientInstanceName="_elearnmain" runat="server" AutoGenerateColumns="false" Width="100%" DataSourceID="_elearnmainSQL" KeyFieldName="ID">
                                        <ClientSideEvents ToolbarItemClick="onExamClick" />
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

                                        <SettingsSearchPanel CustomEditorID="txtSearch1" Delay="1000" />


                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        </Styles>
                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>

                                        <Toolbars>
                                            <dx:GridViewToolbar   Visible="true">
                                                <Items>

                                                    <dx:GridViewToolbarItem>
                                                        <Template>
                                                            <dx:ASPxButtonEdit ID="txtSearch1" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                            </dx:ASPxButtonEdit>
                                                        </Template>

                                                    </dx:GridViewToolbarItem>

                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                    <dx:GridViewToolbarItem BeginGroup="true" Name="CustomActivity" Text="My Activity" DisplayMode="ImageWithText">
                                                        <Image IconID="people_mr_16x16devav"></Image>
                                                    </dx:GridViewToolbarItem>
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

    <dx:ASPxPopupControl ID="userTodoListpopup" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="userTodoListpopup"
        HeaderText="Activty Overview Information" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" MaxWidth="700px" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="TodoListCallback" ClientInstanceName="TodoListCallback" runat="server" OnCallback="TodoListCallback_Callback">
                    <SettingsLoadingPanel Enabled="true" />
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout runat="server" ID="traininginfo" CssClass="formLayout">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
                                <Items>
                                    <dx:LayoutGroup Caption="Training Information" ColCount="2" GroupBoxDecoration="none" UseDefaultPaddings="false" Paddings-PaddingTop="10">
                                        <Paddings PaddingTop="10px"></Paddings>
                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="14" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem Caption="Activity Name" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxTextBox runat="server" ID="tbFirstName" Text="" ReadOnly="true" ReadOnlyStyle-ForeColor="Black">
                                                        </dx:ASPxTextBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>

                                            <dx:LayoutItem Caption="Speaker" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox2" Text="" ReadOnly="true" ReadOnlyStyle-ForeColor="Black">
                                                        </dx:ASPxTextBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>

                                            <dx:LayoutItem Caption="Start-Date" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox4" Text="" ReadOnly="true" ReadOnlyStyle-ForeColor="Black">
                                                        </dx:ASPxTextBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>

                                            <dx:LayoutItem Caption="End-Date" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox5" Text="" ReadOnly="true" ReadOnlyStyle-ForeColor="Black">
                                                        </dx:ASPxTextBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>

                                            <dx:LayoutItem ShowCaption="False" ColumnSpan="2">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxRoundPanel ID="trainingdesc" ClientInstanceName="trainingdesc" HeaderText="Training Description" runat="server" Width="100%" AllowCollapsingByHeaderClick="true" Font-Size="13" Font-Bold="true" ShowCollapseButton="true" Collapsed="true">
                                                            <PanelCollection>
                                                                <dx:PanelContent>
                                                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout2" CssClass="formLayout">
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                                                                        <Items>

                                                                            <dx:LayoutItem ShowCaption="False">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>

                                                                                        <div class="card">


                                                                                            <%--<span class="card-title">New in Build 1.2</span>--%>
                                                                                            <asp:DataList ID="VideoDataList" Visible="true" runat="server" AutoGenerateColumns="false">
                                                                                                <ItemTemplate>
                                                                                                    <div class="card-content">
                                                                                                        <video class="responsive-video" id="VideoPlayer" src='<%# Eval("Id", "/Elearning/HTTPHandler/LearnDescription.ashx?Id={0}") %>' controls="controls"
                                                                                                            width="100%" height="150%" preload="metadata" />
                                                                                                        <%--<img class="responsive-img" id="VideoPlayer" src='<%# Eval("Id", "HTTPHandler/LearnDescription.ashx?Id={0}") %>' width="100%" height="150%"/>--%>
                                                                                                    </div>
                                                                                                </ItemTemplate>
                                                                                            </asp:DataList>
                                                                                            <asp:DataList ID="ImageList" Visible="true" runat="server" AutoGenerateColumns="false">
                                                                                                <ItemTemplate>
                                                                                                    <div class="card-content">

                                                                                                        <img class="materialboxed responsive-img" id="ImagePlayer" src='<%# Eval("Id", "/Elearning/HTTPHandler/LearnDescription.ashx?Id={0}") %>' width="100%" height="150%" />

                                                                                                    </div>
                                                                                                </ItemTemplate>
                                                                                            </asp:DataList>

                                                                                            <div class="card-content">
                                                                                                <%--<span class="card-title">New in Build 1.2</span>--%>
                                                                                                <dx:ASPxLabel runat="server" ID="coursedesc" ClientInstanceName="coursedesc" Text="" Font-Bold="false" Font-Size="Medium">
                                                                                                </dx:ASPxLabel>
                                                                                            </div>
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
                                            <dx:LayoutItem ShowCaption="False" ColumnSpan="2">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxRoundPanel ID="ASPxRoundPanel1" ClientInstanceName="trainingdesc" HeaderText="Training Instruction" runat="server" Width="100%" AllowCollapsingByHeaderClick="true" Font-Size="13" Font-Bold="true" ShowCollapseButton="true" Collapsed="true">
                                                            <PanelCollection>
                                                                <dx:PanelContent>
                                                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout1" CssClass="formLayout">
                                                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                                                                        <Items>

                                                                            <dx:LayoutItem ShowCaption="False">
                                                                                <LayoutItemNestedControlCollection>
                                                                                    <dx:LayoutItemNestedControlContainer>
                                                                                        <div class="card">

                                                                                            <%--<span class="card-title">New in Build 1.2</span>--%>
                                                                                            <asp:DataList ID="VideoInstruction" Visible="true" runat="server" AutoGenerateColumns="false">
                                                                                                <ItemTemplate>
                                                                                                    <div class="card-content">
                                                                                                        <video class="responsive-video" id="VideoPlayer" src='<%# Eval("Id", "/Elearning/HTTPHandler/LearnInstruction.ashx?Id={0}") %>' controls="controls"
                                                                                                            width="100%" height="100%" preload="metadata" />
                                                                                                        <%--<img class="responsive-img" id="VideoPlayer" src='<%# Eval("Id", "HTTPHandler/LearnDescription.ashx?Id={0}") %>' width="100%" height="150%"/>--%>
                                                                                                    </div>
                                                                                                </ItemTemplate>
                                                                                            </asp:DataList>
                                                                                            <asp:DataList ID="ImageInstruction" Visible="true" runat="server" AutoGenerateColumns="false">
                                                                                                <ItemTemplate>
                                                                                                    <div class="card-content">
                                                                                                        <img class="materialboxed responsive-img" id="ImagePlayer" src='<%# Eval("Id", "/Elearning/HTTPHandler/LearnInstruction.ashx?Id={0}") %>' width="100%" height="100%" />
                                                                                                    </div>
                                                                                                </ItemTemplate>
                                                                                            </asp:DataList>
                                                                                            <div class="card-content">
                                                                                                <dx:ASPxLabel runat="server" ID="courseins" ClientInstanceName="courseins" Text="" Font-Bold="false" Font-Size="Medium">
                                                                                                </dx:ASPxLabel>

                                                                                            </div>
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

                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <table>
                                                            <tr>
                                                                <td style="padding-top: 10px">
                                                                    <asp:HiddenField ID="HiddenParticipants" ClientIDMode="Static" runat="server" />
                                                                    <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="myActivity" runat="server" Text="GO TO ACTIVITY" Width="80" AutoPostBack="false" Image-IconID="outlookinspired_markcomplete_svg_white_16x16">
                                                                        <ClientSideEvents Click="myProfileOnCLick" />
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
