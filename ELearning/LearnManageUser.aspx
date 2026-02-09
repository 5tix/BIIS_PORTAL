<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="LearnManageUser.aspx.cs" Inherits="BIIS_PORTAL.ELearning.LearnManageUser" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        var feedbackID = "";

        function OnCourseChange() {
            _CourseDesignation.Refresh();
        }
        function OnSendNotice(s, e) {
            s.GetSelectedFieldValues("EMP_ID", GetSelectedFieldToSend);

        }
        function GetSelectedFieldToSend(values) {
            //alert(values);
            $("#printnte").val(values);
        }
        function onClickPrintNTE() {
            var printnte = $("#printnte").val();
            window.open('ReportLoad/NTEPrint.aspx?EMP_ID=' + printnte + '');
        }
        function OnDownloadCLick(s, e) {
            if (e.buttonID == 'dlfile') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnDownload);
            }
        }
        function OnDownload(values) {
            window.open('HTTPHandler/FileDownload.aspx?ID=' + values + '');
        }
        function OnDelineChange() {
            _CourseDeclineGrid.Refresh();
        }
        function OnButtonClickPrint(s, e) {
            if (e.item.name == "CustomReport") {
                generatereport.PerformCallback();
            }
        }
        function generatereportend() {
            var a = $("#isNotEmpty").val();
            var b = $("#ReportCourseID").val();
            if (a != "1") {
                M.toast({ html: 'SELECT ACTIVITY TO GENERATE REPORT', displayLength: 3000 });
            }
            else {
                window.open('ReportLoad/ActivityReportLoad.aspx?ReportID=' + b + '');
            }
        }
        function Feedback(s, e) {
            if (e.buttonID == 'Userfeedback') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'EMP_ID', FeedBackRowValues);
            }
        }
        function FeedBackRowValues(values) {
            feedbackID = values;
            verifypopup.PerformCallback(values);


        }
        function Onverify() {
            if ($("#isNotNull").val() == "true") {
                userfeedbackpopup.Show();
                $("#isNotNull").val("false");
            }
            else {
                M.toast({ html: 'USER HAS NOT YET TO EVALUATE ACTIVITY', displayLength: 3000 });
            }
        }
        function OnfeedbackClick(s, e) {
            var indexTab = (feedbackpagecontrol.GetActiveTab()).index;
            //alert(indexTab);
            var tabName = (feedbackpagecontrol.GetActiveTab()).name;
            //if (ASPxClientEdit.ValidateGroup('group' + tabName))
            feedbackpagecontrol.SetActiveTab(feedbackpagecontrol.GetTab(indexTab + 1));
        }
        function OnfeedprevbackClick(s, e) {
            var indexTab = (feedbackpagecontrol.GetActiveTab()).index;
            //alert(indexTab);
            var tabName = (feedbackpagecontrol.GetActiveTab()).name;
            //if (ASPxClientEdit.ValidateGroup('group' + tabName))
            feedbackpagecontrol.SetActiveTab(feedbackpagecontrol.GetTab(indexTab - 1));
        }
        function OnfeedcloseClick() {
            userfeedbackpopup.Hide();
        }
        function OnFeedBackpopUp() {
            feedbackpopup.PerformCallback(feedbackID);
        }
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <style>
        .rating-row > div {
            float: right;
        }

        .rating-row > span {
            font-size: 18pt;
        }

        .text-row {
            padding: 5px 5px 0 0;
        }
    </style>
    <div class="container">
        <div class="row">
            <div class="col s12 m12 l12">
                <dx:ASPxPageControl ID="UserPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" TabPosition="Left" ActiveTabIndex="0" EnableHierarchyRecreation="True" Paddings-PaddingTop="33px" EnableTabScrolling="true">
                    <TabPages>
                        <dx:TabPage Text="MANAGE">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout1" CssClass="formLayout">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
                                        <Items>
                                            <dx:LayoutGroup Caption="" ColCount="1" GroupBoxDecoration="none" UseDefaultPaddings="false" Paddings-PaddingTop="10">


                                                <Paddings PaddingTop="10px"></Paddings>


                                                <GroupBoxStyle>
                                                    <Caption Font-Bold="true" Font-Size="14" />
                                                </GroupBoxStyle>
                                                <Items>
                                                    <dx:LayoutItem Caption="Course List" CaptionStyle-Font-Size="Medium" Width="30%" CaptionSettings-Location="Top">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxCallbackPanel ID="generatereport" ClientInstanceName="generatereport" runat="server" OnCallback="generatereport_Callback">
                                                                    <ClientSideEvents EndCallback="generatereportend" />
                                                                    <PanelCollection>
                                                                        <dx:PanelContent>
                                                                            <asp:HiddenField ID="isNotEmpty" ClientIDMode="Static" runat="server" />
                                                                            <asp:HiddenField ID="ReportCourseID" ClientIDMode="Static" runat="server" />
                                                                            <dx:ASPxComboBox ID="_CourseSearch" ClientInstanceName="_CourseSearch" runat="server" TextField="COURSE_NAME" ValueField="COURSE_NAME" DataSourceID="_CourseSearchSQL">
                                                                                <ClientSideEvents SelectedIndexChanged="OnCourseChange" />
                                                                            </dx:ASPxComboBox>
                                                                        </dx:PanelContent>
                                                                    </PanelCollection>
                                                                </dx:ASPxCallbackPanel>

                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>

                                                        <Paddings PaddingBottom="10px"></Paddings>

                                                        <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxGridView Width="100%" ID="_CourseDesignation" ClientInstanceName="_CourseDesignation" runat="server" DataSourceID="_UserSql" OnBeforePerformDataSelect="_CourseDesignation_BeforePerformDataSelect" AutoGenerateColumns="False" OnHtmlDataCellPrepared="_CourseDesignation_HtmlDataCellPrepared" KeyFieldName="ID">
                                                                    <ClientSideEvents SelectionChanged="OnSendNotice" ToolbarItemClick="OnButtonClickPrint" CustomButtonClick="Feedback" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text=" Cancel">
                                                                            <Styles>
                                                                                <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                                            </Styles>
                                                                        </CancelButton>
                                                                        <DeleteButton Text="&#xf00d;">
                                                                            <Styles>
                                                                                <Style CssClass="red-text" Font-Size="Large"></Style>
                                                                            </Styles>
                                                                        </DeleteButton>
                                                                        <EditButton Text="&#xf040;">
                                                                            <Styles>
                                                                                <Style Font-Size="Large"></Style>
                                                                            </Styles>
                                                                        </EditButton>
                                                                        <NewButton Text=" ">
                                                                            <Styles>
                                                                                <Style CssClass="fa fa-2x fa-plus-square"></Style>
                                                                            </Styles>
                                                                        </NewButton>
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
                                                                        <dx:GridViewCommandColumn ShowSelectCheckbox="True" Width="100px" Caption="SELECT" VisibleIndex="0"></dx:GridViewCommandColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="EMP_ID" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="COURSE_ID" Visible="false" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="3"></dx:GridViewDataTextColumn>

                                                                        <dx:GridViewDataTextColumn FieldName="STATUS" Caption="STATUS" VisibleIndex="4">
                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                        </dx:GridViewDataTextColumn>

                                                                        <dx:GridViewDataDateColumn FieldName="LOGINTIME" Caption="LOGIN" VisibleIndex="5">
                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                            <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                                                                        </dx:GridViewDataDateColumn>

                                                                        <dx:GridViewDataTextColumn FieldName="BATCHNUMBER" VisibleIndex="6" Visible="false"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="UPLOADER_NAME" Visible="false" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="UPLOADER_ID" Visible="false" VisibleIndex="8"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="UPLOAD_DATE" Visible="false" VisibleIndex="9"></dx:GridViewDataDateColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="ISDELETED" Visible="false" VisibleIndex="10"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="10">
                                                                            <HeaderStyle HorizontalAlign="Center" />
                                                                            <CustomButtons>
                                                                                <dx:GridViewCommandColumnCustomButton ID="Userfeedback" Text="FEEDBACK" Visibility="AllDataRows">
                                                                                </dx:GridViewCommandColumnCustomButton>
                                                                            </CustomButtons>
                                                                        </dx:GridViewCommandColumn>
                                                                    </Columns>
                                                                    <Styles>
                                                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                        <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                        <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>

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
                                                                                <dx:GridViewToolbarItem BeginGroup="false" Name="CustomReport" Text="Generate Report" DisplayMode="ImageWithText">
                                                                                    <Image IconID="print_printviapdf_16x16office2013"></Image>
                                                                                </dx:GridViewToolbarItem>
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />

                                                                </dx:ASPxGridView>

                                                                <asp:SqlDataSource runat="server" ID="_UserSql" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand="SELECT ID, EMP_ID, COURSE_ID, FULLNAME, STATUS, LOGINTIME, BATCHNUMBER, UPLOADER_NAME, UPLOADER_ID, UPLOAD_DATE, ISDELETED FROM LEARNING_EMP_COURSE WHERE (COURSE_ID = :COURSE_ID) AND ISDELETED = 0">
                                                                    <SelectParameters>
                                                                        <asp:SessionParameter SessionField="COURSE_ID" Name="COURSE_ID"></asp:SessionParameter>
                                                                    </SelectParameters>
                                                                </asp:SqlDataSource>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>

                                                        <Paddings PaddingBottom="10px"></Paddings>

                                                        <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <table>
                                                                    <tr>
                                                                        <td>
                                                                            <dx:ASPxButton ID="_EmployeeSend" ClientInstanceName="_EmployeeSend" runat="server" Text="PRINT NOTICE" Width="80" AutoPostBack="false" Image-IconID="iconbuilder_actions_removecircled_svg_white_16x16">
                                                                                <ClientSideEvents Click="onClickPrintNTE" />
                                                                            </dx:ASPxButton>
                                                                            <asp:HiddenField ID="printnte" ClientIDMode="Static" runat="server" />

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

                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="DECLINED">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout2" CssClass="formLayout">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
                                        <Items>
                                            <dx:LayoutGroup Caption="" ColCount="1" GroupBoxDecoration="none" UseDefaultPaddings="false" Paddings-PaddingTop="10">


                                                <Paddings PaddingTop="10px"></Paddings>


                                                <GroupBoxStyle>
                                                    <Caption Font-Bold="true" Font-Size="14" />
                                                </GroupBoxStyle>
                                                <Items>
                                                    <dx:LayoutItem Caption="Course List" CaptionStyle-Font-Size="Medium" Width="30%" CaptionSettings-Location="Top">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxComboBox ID="_CourseDecline" ClientInstanceName="_CourseDecline" runat="server" TextField="COURSE_NAME" ValueField="COURSE_NAME" DataSourceID="_CourseSearchSQL">
                                                                    <ClientSideEvents SelectedIndexChanged="OnDelineChange" />
                                                                </dx:ASPxComboBox>

                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>

                                                        <Paddings PaddingBottom="10px"></Paddings>

                                                        <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxGridView Width="100%" ID="_CourseDeclineGrid" ClientInstanceName="_CourseDeclineGrid" runat="server" DataSourceID="_learningDeclineSQL" AutoGenerateColumns="False" KeyFieldName="ID" OnBeforePerformDataSelect="_CourseDeclineGrid_BeforePerformDataSelect">
                                                                    <ClientSideEvents CustomButtonClick="OnDownloadCLick" />
                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                    <Settings ColumnMinWidth="90" />
                                                                    <SettingsCommandButton>
                                                                        <CancelButton Text=" Cancel">
                                                                            <Styles>
                                                                                <Style CssClass="fa fa-times orange-text pull-right"></Style>
                                                                            </Styles>
                                                                        </CancelButton>
                                                                        <DeleteButton Text="&#xf00d;">
                                                                            <Styles>
                                                                                <Style CssClass="red-text" Font-Size="Large"></Style>
                                                                            </Styles>
                                                                        </DeleteButton>
                                                                        <EditButton Text="&#xf040;">
                                                                            <Styles>
                                                                                <Style Font-Size="Large"></Style>
                                                                            </Styles>
                                                                        </EditButton>
                                                                        <NewButton Text=" ">
                                                                            <Styles>
                                                                                <Style CssClass="fa fa-2x fa-plus-square"></Style>
                                                                            </Styles>
                                                                        </NewButton>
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

                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="COURSEID" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="EMP_ID" Caption="Employee ID" VisibleIndex="2">
                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="REASON" Caption="Reason" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="UPLOADER_NAME" Caption="FullName" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="UPLOADER_ID" Visible="false" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="UPLOAD_DATE" Visible="false" VisibleIndex="7"></dx:GridViewDataDateColumn>
                                                                        <dx:GridViewCommandColumn Caption="Section Action" VisibleIndex="6">
                                                                            <CustomButtons>
                                                                                <dx:GridViewCommandColumnCustomButton ID="dlfile" Text="Download File">
                                                                                    <Image IconID="actions_download_16x16office2013"></Image>
                                                                                </dx:GridViewCommandColumnCustomButton>
                                                                            </CustomButtons>
                                                                            <HeaderStyle HorizontalAlign="Center"></HeaderStyle>
                                                                        </dx:GridViewCommandColumn>
                                                                    </Columns>
                                                                    <Styles>
                                                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                        <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                        <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>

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
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />

                                                                </dx:ASPxGridView>

                                                                <asp:SqlDataSource runat="server" ID="_learningDeclineSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand="SELECT ID, COURSEID, EMP_ID, REASON, FILEATTACHMENT, FILLEEX, UPLOADER_NAME, UPLOADER_ID, UPLOAD_DATE FROM COURSE_NOMINATION_DECLINE WHERE (COURSEID = :COURSEID)">
                                                                    <SelectParameters>
                                                                        <asp:SessionParameter SessionField="COURSEID" Name="COURSEID"></asp:SessionParameter>
                                                                    </SelectParameters>
                                                                </asp:SqlDataSource>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>

                                                        <Paddings PaddingBottom="10px"></Paddings>

                                                        <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                    </dx:LayoutItem>


                                                </Items>
                                            </dx:LayoutGroup>

                                        </Items>
                                    </dx:ASPxFormLayout>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <%--     <dx:TabPage Text="REPORT">
                        </dx:TabPage>--%>
                    </TabPages>
                </dx:ASPxPageControl>
            </div>
        </div>
    </div>
    <asp:SqlDataSource runat="server" ID="_CourseSearchSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>'
        ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'
        SelectCommand='SELECT "COURSE_NAME", "ID" FROM "ELEARNING_MAIN"'></asp:SqlDataSource>
    <script type="text/javascript" src="/ELearning/js/materialize.min.js"></script>
    <dx:ASPxCallbackPanel ID="verifypopup" ClientInstanceName="verifypopup" runat="server" OnCallback="verifypopup_Callback">
        <ClientSideEvents EndCallback="Onverify" />
        <PanelCollection>
            <dx:PanelContent>
                <asp:HiddenField ID="isNotNull" ClientIDMode="Static" runat="server" />
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>

    <dx:ASPxPopupControl ID="userfeedbackpopup" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="false"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="userfeedbackpopup"
        HeaderText="User Activity FeedBack" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" MaxWidth="700px" />
        <ClientSideEvents PopUp="OnFeedBackpopUp" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="OnUserFeedBackCallBack" ClientInstanceName="OnUserFeedBackCallBack" runat="server" OnCallback="OnUserFeedBackCallBack_Callback">
                    <PanelCollection>
                        <dx:PanelContent>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>

                <dx:ASPxCallbackPanel ID="feedbackpopup" ClientInstanceName="feedbackpopup" runat="server" EnableCallbackAnimation="false" OnCallback="feedbackpopup_Callback">
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxPageControl ID="feedbackpagecontrol" ClientInstanceName="feedbackpagecontrol" ActiveTabStyle-Font-Bold="false" ActiveTabStyle-BackColor="White" AutoPostBack="false" runat="server" Width="100%" TabPosition="Bottom" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false">
                                <TabPages>
                                    <dx:TabPage Text="">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <dx:ASPxFormLayout ID="ASPxFormLayout3" runat="server" Width="100%" Height="100%">
                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                                                    <Items>

                                                        <dx:LayoutGroup Caption="Activity Information" ColCount="2" GroupBoxDecoration="none" UseDefaultPaddings="false" Paddings-PaddingTop="10">
                                                            <Paddings PaddingTop="10px"></Paddings>
                                                            <GroupBoxStyle>
                                                                <Caption Font-Bold="true" Font-Size="14" />
                                                            </GroupBoxStyle>
                                                            <Items>
                                                                <dx:LayoutItem Width="100%" ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>

                                                                            <dx:ASPxRoundPanel ID="ratingPanel" runat="server" Width="100%" ShowHeader="false" CssClass="horizontal-center-aligned">
                                                                                <PanelCollection>
                                                                                    <dx:PanelContent runat="server">


                                                                                        <div class="rating-row">
                                                                                            <dx:ASPxLabel ID="lbName" runat="server" Text='' />
                                                                                            <dx:ASPxRatingControl ID="rating" runat="server" ReadOnly="true" />
                                                                                        </div>
                                                                                        <div class="text-row">
                                                                                            <dx:ASPxLabel ID="lbDescription" runat="server" Text="The Topic for the webinar is useful in my line of work." />
                                                                                        </div>

                                                                                    </dx:PanelContent>
                                                                                </PanelCollection>
                                                                            </dx:ASPxRoundPanel>

                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>

                                                                    <Paddings PaddingBottom="10px"></Paddings>

                                                                    <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Width="100%" ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxRoundPanel ID="ASPxRoundPanel1" runat="server" Width="100%" ShowHeader="false" CssClass="horizontal-center-aligned">
                                                                                <PanelCollection>
                                                                                    <dx:PanelContent runat="server">

                                                                                        <div class="rating-row">
                                                                                            <dx:ASPxLabel ID="ASPxLabel1" runat="server" Text='' />
                                                                                            <dx:ASPxRatingControl ID="ASPxRatingControl1" runat="server" ReadOnly="true" />
                                                                                        </div>
                                                                                        <div class="text-row">
                                                                                            <dx:ASPxLabel ID="ASPxLabel2" runat="server" Text="The Webinar helped me bridge the gap between 'what i dont know' and 'what i should know'" />
                                                                                        </div>

                                                                                    </dx:PanelContent>
                                                                                </PanelCollection>
                                                                            </dx:ASPxRoundPanel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>

                                                                    <Paddings PaddingBottom="10px"></Paddings>

                                                                    <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Width="100%" ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxRoundPanel ID="ASPxRoundPanel2" runat="server" Width="100%" ShowHeader="false" CssClass="horizontal-center-aligned">
                                                                                <PanelCollection>
                                                                                    <dx:PanelContent runat="server">

                                                                                        <div class="rating-row">
                                                                                            <dx:ASPxLabel ID="ASPxLabel3" runat="server" Text='' />
                                                                                            <dx:ASPxRatingControl ID="ASPxRatingControl2" runat="server" ReadOnly="true" Value="4" />
                                                                                        </div>
                                                                                        <div class="text-row">
                                                                                            <dx:ASPxLabel ID="ASPxLabel4" runat="server" Text="The duration of the webinar was." />
                                                                                        </div>

                                                                                    </dx:PanelContent>
                                                                                </PanelCollection>
                                                                            </dx:ASPxRoundPanel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>

                                                                    <Paddings PaddingBottom="10px"></Paddings>

                                                                    <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Width="100%" ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxRoundPanel ID="ASPxRoundPanel3" runat="server" Width="100%" ShowHeader="false" CssClass="horizontal-center-aligned">
                                                                                <PanelCollection>
                                                                                    <dx:PanelContent runat="server">

                                                                                        <div class="rating-row">
                                                                                            <dx:ASPxLabel ID="ASPxLabel5" runat="server" Text='Strongly Agree' />
                                                                                            <dx:ASPxRatingControl ID="ASPxRatingControl3" runat="server" ReadOnly="true" Value="4" />
                                                                                        </div>
                                                                                        <div class="text-row">
                                                                                            <dx:ASPxLabel ID="ASPxLabel6" runat="server" Text="The presenters were well-organize and prepared." />
                                                                                        </div>

                                                                                    </dx:PanelContent>
                                                                                </PanelCollection>
                                                                            </dx:ASPxRoundPanel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>

                                                                    <Paddings PaddingBottom="10px"></Paddings>

                                                                    <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Width="100%" ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxRoundPanel ID="ASPxRoundPanel4" runat="server" Width="100%" ShowHeader="false" CssClass="horizontal-center-aligned">
                                                                                <PanelCollection>
                                                                                    <dx:PanelContent runat="server">

                                                                                        <div class="rating-row">
                                                                                            <dx:ASPxLabel ID="ASPxLabel7" runat="server" Text='Strongly Agree' />
                                                                                            <dx:ASPxRatingControl ID="ASPxRatingControl4" runat="server" ReadOnly="true" Value="4" />
                                                                                        </div>
                                                                                        <div class="text-row">
                                                                                            <dx:ASPxLabel ID="ASPxLabel8" runat="server" Text="The presenters were knowledgeable about the course material" />
                                                                                        </div>

                                                                                    </dx:PanelContent>
                                                                                </PanelCollection>
                                                                            </dx:ASPxRoundPanel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>

                                                                    <Paddings PaddingBottom="10px"></Paddings>

                                                                    <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                                </dx:LayoutItem>


                                                            </Items>

                                                        </dx:LayoutGroup>
                                                        <dx:LayoutItem ShowCaption="False" Paddings-PaddingTop="10px" Width="15%">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                                                    <dx:ASPxButton ID="txtnext" ClientInstanceName="txtnext" runat="server" Text="Next" AutoPostBack="false">
                                                                        <ClientSideEvents Click="OnfeedbackClick" />
                                                                    </dx:ASPxButton>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                    </Items>
                                                </dx:ASPxFormLayout>
                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>
                                    <dx:TabPage Text="">
                                        <ContentCollection>
                                            <dx:ContentControl>
                                                <dx:ASPxFormLayout ID="ASPxFormLayout4" runat="server" Width="100%" Height="100%">
                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                                                    <Items>

                                                        <dx:LayoutGroup Caption="Activity Information" ColCount="2" GroupBoxDecoration="none" UseDefaultPaddings="false" Paddings-PaddingTop="10">
                                                            <Paddings PaddingTop="10px"></Paddings>
                                                            <GroupBoxStyle>
                                                                <Caption Font-Bold="true" Font-Size="14" />
                                                            </GroupBoxStyle>
                                                            <Items>
                                                                <dx:LayoutItem Width="100%" ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxRoundPanel ID="ASPxRoundPanel5" runat="server" Width="100%" ShowHeader="false" CssClass="horizontal-center-aligned">
                                                                                <PanelCollection>
                                                                                    <dx:PanelContent runat="server">

                                                                                        <div class="rating-row">
                                                                                            <dx:ASPxLabel ID="ASPxLabel9" runat="server" Text='Strongly Agree' />
                                                                                            <dx:ASPxRatingControl ID="ASPxRatingControl5" runat="server" ReadOnly="true" Value="4" />
                                                                                        </div>
                                                                                        <div class="text-row">
                                                                                            <dx:ASPxLabel ID="ASPxLabel10" runat="server" Text="The visual aids used were effective for learning." />
                                                                                        </div>

                                                                                    </dx:PanelContent>
                                                                                </PanelCollection>
                                                                            </dx:ASPxRoundPanel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>

                                                                    <Paddings PaddingBottom="10px"></Paddings>

                                                                    <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Width="100%" ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxRoundPanel ID="ASPxRoundPanel6" runat="server" Width="100%" ShowHeader="false" CssClass="horizontal-center-aligned">
                                                                                <PanelCollection>
                                                                                    <dx:PanelContent runat="server">

                                                                                        <div class="rating-row">
                                                                                            <dx:ASPxLabel ID="ASPxLabel11" runat="server" Text='Strongly Agree' />
                                                                                            <dx:ASPxRatingControl ID="ASPxRatingControl6" runat="server" ReadOnly="true" Value="4" />
                                                                                        </div>
                                                                                        <div class="text-row">
                                                                                            <dx:ASPxLabel ID="ASPxLabel12" runat="server" Text="The training facilitators were responsive in addressing concerns on the webinar." />
                                                                                        </div>

                                                                                    </dx:PanelContent>
                                                                                </PanelCollection>
                                                                            </dx:ASPxRoundPanel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>

                                                                    <Paddings PaddingBottom="10px"></Paddings>

                                                                    <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Width="100%" ShowCaption="False">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                            <dx:ASPxRoundPanel ID="ASPxRoundPanel7" runat="server" Width="100%" ShowHeader="false" CssClass="horizontal-center-aligned">
                                                                                <PanelCollection>
                                                                                    <dx:PanelContent runat="server">

                                                                                        <div class="rating-row">
                                                                                            <dx:ASPxLabel ID="ASPxLabel13" runat="server" Text='Strongly Agree' />
                                                                                            <dx:ASPxRatingControl ID="ASPxRatingControl7" runat="server" ReadOnly="true" Value="4" />
                                                                                        </div>
                                                                                        <div class="text-row">
                                                                                            <dx:ASPxLabel ID="ASPxLabel14" runat="server" Text="Overall, I am satisfied with the training presentaion." />
                                                                                        </div>

                                                                                    </dx:PanelContent>
                                                                                </PanelCollection>
                                                                            </dx:ASPxRoundPanel>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>

                                                                    <Paddings PaddingBottom="10px"></Paddings>

                                                                    <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem Width="100%" Caption="Comments/Suggestion" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>


                                                                            <dx:ASPxMemo ID="ASPxLabel16" runat="server" Text="" Height="100px" />


                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>

                                                                    <Paddings PaddingBottom="10px"></Paddings>

                                                                    <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem ShowCaption="False" Width="10%" Paddings-PaddingTop="10px">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                                                            <dx:ASPxButton ID="txtSubmit" ClientInstanceName="txtSubmit" runat="server" Text="Previous" AutoPostBack="false" Image-IconID="arrows_doubleprev_svg_white_16x16" ValidationGroup="Tabfeed">
                                                                                <ClientSideEvents Click="OnfeedprevbackClick" />
                                                                            </dx:ASPxButton>
                                                                            <dx:ASPxValidationSummary ID="validate5" runat="server" ValidationGroup="Tabfeed">
                                                                            </dx:ASPxValidationSummary>
                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>
                                                                <dx:LayoutItem ShowCaption="False" Width="10%" Paddings-PaddingTop="10px">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                                                            <dx:ASPxButton ID="txtCancel" ClientInstanceName="txtCancel" runat="server" Text="Close" AutoPostBack="false" Image-IconID="arrows_doublenext_svg_white_16x16">
                                                                                <ClientSideEvents Click="function(s, e) { userfeedbackpopup.Hide(); }" />
                                                                            </dx:ASPxButton>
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



                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>



</asp:Content>
