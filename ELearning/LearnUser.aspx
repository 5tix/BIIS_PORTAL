<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="LearnUser.aspx.cs" Inherits="BIIS_PORTAL.ELearning.LearnUser" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        var javacourseID
        var modalID;
        function OnViewClick(s, e) {

            //s.GetRowValues(s.GetFocusedRowIndex(), 'COURSE_DATE_TO', RowKeyValue);
            s.GetRowValues(s.GetFocusedRowIndex(), 'COURSE_NAME', RowKeyValue);

        }
        function RowKeyValue(values) {
            window.open('courseinformationuser.aspx?id=' + values + '');

        }
        function OnSectionClick(s, e) {
            if (e.buttonID == 'approve') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', SectionRowValue);
            }
            else {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', SectionDecline);
            }
        }
        function SectionRowValue(values) {
            var r = confirm("Press OK to confirm");
            if (r == true) {
                approvalpopup.PerformCallback(values)
                pcapprove.Show();
                modalID = values;
            }

        }
        function OnDeclineClick() {
            declinecallback.PerformCallback(javacourseID);
            pcdecline.Hide();
        }
        function SectionDecline(values) {
            var r = confirm("Press OK to Decline");
            if (r == true) {
                pcdecline.Show();
                javacourseID = values;
            } else { }

        }
        function forapprovalend() {
            if ($("#approvalcheck").val() == "1") {
                window.open('ReportLoad/IDPrint.aspx?id=' + modalID + '');
                forapproval.Refresh();
                $("#approvalcheck").val() = "0";
            }
            forapproval.Refresh();
        }
        function fordeclineend() {
            forapproval.Refresh();
        }
        function OnFileUploadComplete(s, e) {
            M.toast({ html: 'UPLOAD COMPLETE', displayLength: 3000 });
            $('#success_message_File').html("FileUpLoad Complete");
        }
        function OnInformationLoad() {


        }
        function OnApprovalClickModal() {
            approvalcallback1.PerformCallback(modalID);
            pcapprove.Hide();
        }
        function OnCancelClick(s, e) {
            if (e.buttonID == 'cancel') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', CancelRowValues);
            }

        }
        function CancelRowValues(values) {

            var r = confirm("Press OK to Cancel");
            if (r == true) {
                pendingCallback.PerformCallback(values);
            } else { }

        }
        function pendingEndCallback() {
            PendingCourses.Refresh();
            historyCourses.Refresh();
        }
        function OnHistoryClick(s, e) {

            if (e.item.name == "CustomHistory") {
                var indexTab = (PendingPageControl.GetActiveTab()).index;
                PendingPageControl.SetActiveTab(PendingPageControl.GetTab(indexTab + 1));
            }

        }
        function OnPendingToolClick(s, e) {
            if (e.item.name == "CustomPending") {
                var indexTab = (PendingPageControl.GetActiveTab()).index;
                PendingPageControl.SetActiveTab(PendingPageControl.GetTab(indexTab - 1));
            }
        }
        function OnMyLegibilityClick(s, e) {
            if (e.item.name == "CustomInformation") {
                myinforpopup.Show();
            }
        }
        function OnMyInfoPopup() {
            myinfocallbackpanel.PerformCallback();
        }

    </script>
    <style type="text/css">
        .groupCaption {
            margin-bottom: 4px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="container">
        <div class="row">
            <div class="col s12">
                <dx:ASPxPageControl ID="UserPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" TabPosition="Left" ActiveTabIndex="0" EnableHierarchyRecreation="True" Paddings-PaddingTop="33px">
                    <TabPages>
                        <dx:TabPage Text="My Course List" ActiveTabStyle-HorizontalAlign="Right">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView ID="mycourselist" ClientInstanceName="mycourselist" runat="server" AutoGenerateColumns="False" DataSourceID="mycourselistSQL" OnBeforePerformDataSelect="mycourselist_BeforePerformDataSelect" OnHtmlDataCellPrepared="mycourselist_HtmlDataCellPrepared" Width="100%">
                                        <ClientSideEvents CustomButtonClick="OnViewClick" ToolbarItemClick="OnMyLegibilityClick" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                        <Settings ColumnMinWidth="90" />
                                        <SettingsPopup>
                                            <HeaderFilter Height="350" Width="250" />
                                        </SettingsPopup>

                                        <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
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
                                                    <dx:GridViewToolbarItem BeginGroup="true" Name="CustomInformation" Text="My Eligibility" DisplayMode="ImageWithText">
                                                        <Image IconID="support_info_16x16office2013"></Image>
                                                    </dx:GridViewToolbarItem>
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                        <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="COURSE_CODE" Caption="COURSE CODE" VisibleIndex="0">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="COURSE_NAME" Caption="TITLE" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="VENUE" Caption="VENUE" VisibleIndex="2">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="COURSE_DATE" Caption="ACTIVITY DATE" VisibleIndex="3">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                                            </dx:GridViewDataDateColumn>
                                            <dx:GridViewDataDateColumn FieldName="COURSE_DATE_TO" Visible="false" VisibleIndex="3">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                                            </dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="STATUS" Visible="true" VisibleIndex="4">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                                                <HeaderStyle HorizontalAlign="Center" />
                                                <CustomButtons>
                                                    <dx:GridViewCommandColumnCustomButton ID="gridviewinfo" Text="VIEW" Visibility="AllDataRows">
                                                    </dx:GridViewCommandColumnCustomButton>
                                                </CustomButtons>
                                            </dx:GridViewCommandColumn>
                                        </Columns>

                                    </dx:ASPxGridView>
                                    <asp:SqlDataSource runat="server" ID="mycourselistSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand="SELECT ELEARNING_MAIN.COURSE_CODE, ELEARNING_MAIN.COURSE_NAME, COURSE_INFORMATION.VENUE,COURSE_BATCH.COURSE_DATE,COURSE_BATCH.COURSE_DATE_TO, LEARNING_EMP_COURSE.STATUS FROM ELEARNING_MAIN, LEARNING_EMP_COURSE, COURSE_BATCH, COURSE_INFORMATION WHERE ELEARNING_MAIN.ID = LEARNING_EMP_COURSE.COURSE_ID AND LEARNING_EMP_COURSE.ISDELETED = 0 AND LEARNING_EMP_COURSE.COURSE_ID = COURSE_BATCH.COURSEID AND LEARNING_EMP_COURSE.BATCHNUMBER = COURSE_BATCH.BATCHNUMBER AND LEARNING_EMP_COURSE.COURSE_ID = COURSE_INFORMATION.COURSE_ID AND (LEARNING_EMP_COURSE.EMP_ID = :EMP) AND (COURSE_BATCH.COURSE_DATE <= :DATETIME)">
                                        <SelectParameters>
                                            <asp:SessionParameter SessionField="EMP_ID" Name="EMP"></asp:SessionParameter>
                                            <asp:SessionParameter SessionField="COURSE_DATE" Name="DATETIME"></asp:SessionParameter>
                                        </SelectParameters>
                                    </asp:SqlDataSource>
                                </dx:ContentControl>
                            </ContentCollection>

                        </dx:TabPage>
                        <dx:TabPage Text="Upcoming" ActiveTabStyle-HorizontalAlign="Right">
                            <ContentCollection>
                                <dx:ContentControl>


                                    <dx:ASPxGridView ID="myupcomming" ClientInstanceName="myupcomming" runat="server" AutoGenerateColumns="False" DataSourceID="SQlUpcoming" OnBeforePerformDataSelect="mycourselist_BeforePerformDataSelect" OnHtmlDataCellPrepared="mycourselist_HtmlDataCellPrepared" Width="100%">
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                        <Settings ColumnMinWidth="90" />
                                        <SettingsPopup>
                                            <HeaderFilter Height="350" Width="250" />
                                        </SettingsPopup>

                                        <SettingsSearchPanel CustomEditorID="txtupcomming" Delay="1000" />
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
                                                            <dx:ASPxButtonEdit ID="txtupcomming" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                            </dx:ASPxButtonEdit>
                                                        </Template>

                                                    </dx:GridViewToolbarItem>

                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                        <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="COURSE_CODE" Caption="COURSE CODE" VisibleIndex="0">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="COURSE_NAME" Caption="TITLE" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="VENUE" Caption="VENUE" VisibleIndex="2">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="COURSE_DATE" Caption="ACTIVITY DATE" VisibleIndex="3">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                                            </dx:GridViewDataDateColumn>
                                            <dx:GridViewDataDateColumn FieldName="COURSE_DATE_TO" Visible="false" VisibleIndex="3">
                                            </dx:GridViewDataDateColumn>
                                        </Columns>
                                    </dx:ASPxGridView>
                                    <asp:SqlDataSource runat="server" ID="SQlUpcoming" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand="SELECT ELEARNING_MAIN.COURSE_CODE, ELEARNING_MAIN.COURSE_NAME, COURSE_INFORMATION.VENUE,COURSE_BATCH.COURSE_DATE,COURSE_BATCH.COURSE_DATE_TO,LEARNING_EMP_COURSE.STATUS FROM ELEARNING_MAIN, LEARNING_EMP_COURSE, COURSE_BATCH, COURSE_INFORMATION WHERE ELEARNING_MAIN.ID = LEARNING_EMP_COURSE.COURSE_ID AND LEARNING_EMP_COURSE.COURSE_ID = COURSE_BATCH.COURSEID AND LEARNING_EMP_COURSE.ISDELETED = 0 AND LEARNING_EMP_COURSE.BATCHNUMBER = COURSE_BATCH.BATCHNUMBER AND LEARNING_EMP_COURSE.COURSE_ID = COURSE_INFORMATION.COURSE_ID AND (LEARNING_EMP_COURSE.EMP_ID = :EMP_ID) AND (COURSE_BATCH.COURSE_DATE > :COURSE_DATE)">
                                        <SelectParameters>
                                            <asp:SessionParameter SessionField="EMP_ID" Name="EMP_ID"></asp:SessionParameter>
                                            <asp:SessionParameter SessionField="COURSE_DATE" Name="COURSE_DATE"></asp:SessionParameter>
                                        </SelectParameters>
                                    </asp:SqlDataSource>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="Approval" ActiveTabStyle-HorizontalAlign="Right">
                            <ContentCollection>
                                <dx:ContentControl>


                                    <dx:ASPxCallback ID="declinecallback" ClientInstanceName="declinecallback" runat="server" OnCallback="fordeclinecallback_Callback1">
                                        <ClientSideEvents EndCallback="fordeclineend" />
                                    </dx:ASPxCallback>
                                    <dx:ASPxCallbackPanel ID="approvalcallback1" ClientInstanceName="approvalcallback1" runat="server" OnCallback="forapprovalcallback_Callback">
                                        <ClientSideEvents EndCallback="forapprovalend" />
                                        <PanelCollection>
                                            <dx:PanelContent>
                                                <asp:HiddenField ID="approvalcheck" ClientIDMode="Static" runat="server" />
                                                <dx:ASPxGridView ID="forapproval" ClientInstanceName="forapproval" runat="server" AutoGenerateColumns="False" DataSourceID="forapprovalSQL" Width="100%">
                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                    <Settings ColumnMinWidth="90" />
                                                    <ClientSideEvents CustomButtonClick="OnSectionClick" />
                                                    <SettingsPopup>
                                                        <HeaderFilter Height="350" Width="250" />
                                                    </SettingsPopup>

                                                    <SettingsSearchPanel CustomEditorID="txtapproval" Delay="1000" />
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
                                                                        <dx:ASPxButtonEdit ID="txtapproval" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                        </dx:ASPxButtonEdit>
                                                                    </Template>

                                                                </dx:GridViewToolbarItem>

                                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                            </Items>
                                                        </dx:GridViewToolbar>
                                                    </Toolbars>
                                                    <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="COURSE_CODE" Caption="COURSE CODE" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="COURSE_NAME" Caption="TITLE" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataTextColumn FieldName="VENUE" Caption="VENUE" VisibleIndex="2">
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <dx:GridViewDataDateColumn FieldName="COURSE_DATE" Caption="ACTIVITY DATE" VisibleIndex="3">
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                            <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                                                        </dx:GridViewDataDateColumn>
                                                        <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                                                            <HeaderStyle HorizontalAlign="Center" />
                                                            <CustomButtons>
                                                                <dx:GridViewCommandColumnCustomButton ID="approve" Text="CONFIRM" Visibility="AllDataRows">
                                                                </dx:GridViewCommandColumnCustomButton>
                                                            </CustomButtons>
                                                            <CustomButtons>
                                                                <dx:GridViewCommandColumnCustomButton ID="decline" Text="DECLINE" Visibility="AllDataRows">
                                                                </dx:GridViewCommandColumnCustomButton>
                                                            </CustomButtons>
                                                        </dx:GridViewCommandColumn>
                                                    </Columns>

                                                </dx:ASPxGridView>
                                            </dx:PanelContent>
                                        </PanelCollection>

                                    </dx:ASPxCallbackPanel>
                                    <asp:SqlDataSource runat="server" ID="forapprovalSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand="SELECT ELEARNING_MAIN.ID, ELEARNING_MAIN.COURSE_CODE, ELEARNING_MAIN.COURSE_NAME, COURSE_INFORMATION.VENUE, COURSE_BATCH.COURSE_DATE FROM COURSE_INFORMATION, ELEARNING_MAIN, COURSE_NOMINATION_APPROVAL, COURSE_BATCH WHERE COURSE_INFORMATION.COURSE_ID = ELEARNING_MAIN.ID AND ELEARNING_MAIN.ID = COURSE_NOMINATION_APPROVAL.COURSE_ID AND COURSE_NOMINATION_APPROVAL.COURSE_ID = COURSE_BATCH.COURSEID AND COURSE_NOMINATION_APPROVAL.BATCHNUMBER = COURSE_BATCH.BATCHNUMBER AND (COURSE_NOMINATION_APPROVAL.STATUS = 0) AND (COURSE_NOMINATION_APPROVAL.EMP_ID = :EMP_ID)">
                                        <SelectParameters>
                                            <asp:SessionParameter SessionField="EMP_ID" Name="EMP_ID"></asp:SessionParameter>
                                        </SelectParameters>
                                    </asp:SqlDataSource>

                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="Request" ActiveTabStyle-HorizontalAlign="Right">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxPageControl ID="ASPxPageControl1" ClientInstanceName="PendingPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false">
                                        <TabPages>
                                            <dx:TabPage Text="Pending">
                                                <ContentCollection>
                                                    <dx:ContentControl>
                                                        <dx:ASPxCallbackPanel ID="pendingCallback" ClientInstanceName="pendingCallback" runat="server" OnCallback="pendingCallback_Callback">
                                                            <ClientSideEvents EndCallback="pendingEndCallback" />
                                                            <PanelCollection>
                                                                <dx:PanelContent>
                                                                    <dx:ASPxGridView ID="PendingCourses" ClientInstanceName="PendingCourses" runat="server" AutoGenerateColumns="False" DataSourceID="PendingSql" OnBeforePerformDataSelect="PendingCourses_BeforePerformDataSelect" OnHtmlDataCellPrepared="PendingCourses_HtmlDataCellPrepared" KeyFieldName="ID" Width="100%">
                                                                        <ClientSideEvents CustomButtonClick="OnCancelClick" ToolbarItemClick="OnHistoryClick" />
                                                                        <SettingsSearchPanel CustomEditorID="txtSearchPending" Delay="1000" />
                                                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                        <Settings ColumnMinWidth="90" />
                                                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                        </SettingsPager>
                                                                        <SettingsBehavior AllowEllipsisInText="true" />

                                                                        <Toolbars>
                                                                            <dx:GridViewToolbar   Visible="true">
                                                                                <Items>

                                                                                    <dx:GridViewToolbarItem>
                                                                                        <Template>
                                                                                            <dx:ASPxButtonEdit ID="txtSearchPending" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                            </dx:ASPxButtonEdit>
                                                                                        </Template>

                                                                                    </dx:GridViewToolbarItem>
                                                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                    <dx:GridViewToolbarItem BeginGroup="true" Name="CustomHistory" Text="History" DisplayMode="ImageWithText">
                                                                                        <Image IconID="history_historyitem_16x16office2013"></Image>
                                                                                    </dx:GridViewToolbarItem>



                                                                                </Items>
                                                                            </dx:GridViewToolbar>

                                                                        </Toolbars>



                                                                        <SettingsPopup>
                                                                            <HeaderFilter MinHeight="140px"></HeaderFilter>
                                                                        </SettingsPopup>
                                                                        <Styles>
                                                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                            <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                                        </Styles>
                                                                        <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />
                                                                        <Columns>
                                                                            <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="COURSE_NAME" Caption="COURSE NAME" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="EMP_ID" Visible="false" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="STATUS" VisibleIndex="1">
                                                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                            </dx:GridViewDataTextColumn>
                                                                            <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                                <CustomButtons>
                                                                                    <dx:GridViewCommandColumnCustomButton ID="cancel" Text="CANCEL" Visibility="AllDataRows">
                                                                                    </dx:GridViewCommandColumnCustomButton>
                                                                                </CustomButtons>
                                                                            </dx:GridViewCommandColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="UPLOADER_NAME" Visible="false" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="UPLOADER_ID" Visible="false" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="UPLOAD_DATE" Visible="false" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                                                        </Columns>
                                                                    </dx:ASPxGridView>
                                                                    <asp:SqlDataSource runat="server" ID="PendingSql" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand="SELECT COURSE_REQUEST.ID, ELEARNING_MAIN.COURSE_NAME, COURSE_REQUEST.EMP_ID, COURSE_REQUEST.STATUS, COURSE_REQUEST.BATCHNUMBER, COURSE_REQUEST.UPLOADER_NAME, COURSE_REQUEST.UPLOADER_ID, COURSE_REQUEST.UPLOAD_DATE FROM COURSE_REQUEST, ELEARNING_MAIN WHERE COURSE_REQUEST.COURSE_ID = ELEARNING_MAIN.ID AND (COURSE_REQUEST.EMP_ID = :EMP_ID) AND COURSE_REQUEST.STATUS = 0">
                                                                        <SelectParameters>
                                                                            <asp:SessionParameter SessionField="EMP_ID" Name="EMP_ID" Type="String"></asp:SessionParameter>
                                                                        </SelectParameters>
                                                                    </asp:SqlDataSource>
                                                                </dx:PanelContent>
                                                            </PanelCollection>
                                                        </dx:ASPxCallbackPanel>
                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:TabPage>
                                            <dx:TabPage Text="History">
                                                <ContentCollection>
                                                    <dx:ContentControl>

                                                        <dx:ASPxGridView ID="historyCourses" ClientInstanceName="historyCourses" runat="server" AutoGenerateColumns="False" DataSourceID="_learnHistorySQL" OnBeforePerformDataSelect="historyCourses_BeforePerformDataSelect" OnHtmlDataCellPrepared="historyCourses_HtmlDataCellPrepared" Width="100%">
                                                            <ClientSideEvents ToolbarItemClick="OnPendingToolClick" />
                                                            <SettingsSearchPanel CustomEditorID="txtSearchhistory" Delay="1000" />
                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                            <Settings ColumnMinWidth="90" />
                                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                            </SettingsPager>
                                                            <SettingsBehavior AllowEllipsisInText="true" />

                                                            <Columns>
                                                                <dx:GridViewDataTextColumn FieldName="COURSE_NAME" Caption="COURSE NAME" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="STATUS" Caption="STATUS" VisibleIndex="1">
                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="ISCANCELED" Visible="false" VisibleIndex="1">
                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="ISDECLINED" Visible="false" VisibleIndex="1">
                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                </dx:GridViewDataTextColumn>

                                                            </Columns>
                                                            <Toolbars>
                                                                <dx:GridViewToolbar   Visible="true">
                                                                    <Items>

                                                                        <dx:GridViewToolbarItem>
                                                                            <Template>
                                                                                <dx:ASPxButtonEdit ID="txtSearchhistory" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                </dx:ASPxButtonEdit>
                                                                            </Template>

                                                                        </dx:GridViewToolbarItem>
                                                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                        <dx:GridViewToolbarItem BeginGroup="true" Name="CustomPending" Text="Pending" DisplayMode="ImageWithText">
                                                                            <Image IconID="history_historyitem_16x16office2013"></Image>
                                                                        </dx:GridViewToolbarItem>
                                                                    </Items>
                                                                </dx:GridViewToolbar>
                                                            </Toolbars>



                                                            <SettingsPopup>
                                                                <HeaderFilter MinHeight="140px"></HeaderFilter>
                                                            </SettingsPopup>
                                                            <Styles>
                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                            </Styles>

                                                            <Columns>
                                                            </Columns>
                                                        </dx:ASPxGridView>
                                                        <asp:SqlDataSource runat="server" ID="_learnHistorySQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand="SELECT COURSE_REQUEST.ID, ELEARNING_MAIN.COURSE_NAME, COURSE_REQUEST.STATUS ,COURSE_REQUEST.ISCANCELED ,COURSE_REQUEST.ISDECLINED FROM ELEARNING_MAIN, COURSE_REQUEST WHERE ELEARNING_MAIN.ID = COURSE_REQUEST.COURSE_ID AND (COURSE_REQUEST.STATUS <> 0) AND (COURSE_REQUEST.EMP_ID = :EMP_ID)">
                                                            <SelectParameters>
                                                                <asp:SessionParameter SessionField="EMP_ID" Name="EMP_ID"></asp:SessionParameter>
                                                            </SelectParameters>
                                                        </asp:SqlDataSource>
                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:TabPage>
                                        </TabPages>
                                    </dx:ASPxPageControl>

                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                    </TabPages>
                </dx:ASPxPageControl>
            </div>
        </div>
    </div>
    <dx:ASPxPopupControl ID="pcdecline" runat="server" Width="320" CloseAction="CloseButton" CloseOnEscape="true" Modal="True"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="pcdecline"
        HeaderText="DECLINE" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout ID="_ModalLayout" runat="server" Width="100%" Height="100%">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                    <Items>

                        <dx:LayoutGroup Caption="Please Indicate To Why You Decline. Attach File If Necesary" ColCount="2" GroupBoxDecoration="HeadingLine" UseDefaultPaddings="false" Paddings-PaddingTop="10">


                            <Paddings PaddingTop="10px"></Paddings>


                            <GroupBoxStyle>
                                <Caption Font-Bold="true" Font-Size="14" />
                            </GroupBoxStyle>
                            <Items>
                                <dx:LayoutItem Caption="Attach File" CaptionStyle-Font-Size="Medium" Width="100%" CaptionStyle-ForeColor="#000000" CaptionSettings-Location="Top">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                            <dx:ASPxUploadControl ID="ASPxUploadControl1" runat="server" AutoStartUpload="true" UploadMode="Auto" AdvancedModeSettings-EnableMultiSelect="false" OnFileUploadComplete="ASPxUploadControl1_FileUploadComplete">
                                                <ClientSideEvents FileUploadComplete="OnFileUploadComplete" />
                                                <AdvancedModeSettings EnableMultiSelect="false" EnableFileList="false" EnableDragAndDrop="True" />
                                                <ValidationSettings
                                                    AllowedFileExtensions=".pdf" NotAllowedFileExtensionErrorText="Please upload only PDF file.">
                                                </ValidationSettings>
                                            </dx:ASPxUploadControl>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>

                                <dx:LayoutItem Caption="Reason For Decline" CaptionStyle-Font-Size="Medium" Width="100%" CaptionStyle-ForeColor="#000000" CaptionSettings-Location="Top">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                            <dx:ASPxMemo ID="Comment" ClientInstanceName="Comment" ClientIDMode="Static" runat="server" Height="100px"></dx:ASPxMemo>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>

                                <dx:LayoutItem ShowCaption="False" Width="10%" Paddings-PaddingTop="10px">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                            <dx:ASPxButton ID="txtSubmit" ClientInstanceName="txtSubmit" runat="server" Text="Submit" AutoPostBack="false" Image-IconID="arrows_doubleprev_svg_white_16x16">
                                                <ClientSideEvents Click="OnDeclineClick" />
                                            </dx:ASPxButton>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem ShowCaption="False" Width="10%" Paddings-PaddingTop="10px">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                            <dx:ASPxButton ID="txtCancel" ClientInstanceName="txtCancel" runat="server" Text="Cancel" AutoPostBack="false" Image-IconID="arrows_doublenext_svg_white_16x16">
                                                <ClientSideEvents Click="function(s, e) {pcdecline.Hide();}"></ClientSideEvents>
                                            </dx:ASPxButton>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>

                    </Items>
                </dx:ASPxFormLayout>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>


    <dx:ASPxPopupControl ID="pcapprove" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="pcapprove"
        HeaderText="Activty Overview Information" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" MaxWidth="400px" />
        <ClientSideEvents PopUp="OnInformationLoad" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxCallbackPanel ID="approvalpopup" ClientInstanceName="approvalpopup" runat="server" EnableCallbackAnimation="false" OnCallback="approvalpopup_Callback" Width="100%">
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout ID="ASPxFormLayout1" runat="server" Width="100%" Height="100%">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="1000" />
                                <Items>
                                    <dx:LayoutGroup Caption="Activity Information" ColCount="2" GroupBoxDecoration="none" UseDefaultPaddings="false" Paddings-PaddingTop="10" Width="100%">


                                        <Paddings PaddingTop="10px"></Paddings>


                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="14" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem Caption="Activity Name" Paddings-PaddingBottom="10" ColumnSpan="2" Width="100%">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>

                                                        <dx:ASPxLabel ID="actName" ClientInstanceName="actName" runat="server" Text="" Font-Size="Larger" Font-Bold="true" ForeColor="Black" Font-Names="Courier New">
                                                        </dx:ASPxLabel>


                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                                <Paddings PaddingBottom="15px"></Paddings>
                                                <CaptionStyle Font-Size="Larger" ForeColor="Black" Font-Names=""></CaptionStyle>
                                            </dx:LayoutItem>

                                            <dx:LayoutItem Caption="Activity Date" CaptionStyle-Font-Size="Medium" Paddings-PaddingBottom="10" ColumnSpan="2">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>


                                                        <dx:ASPxLabel ID="actDate" ClientInstanceName="actDate" runat="server" Text="" Font-Size="Larger" Font-Bold="true" ForeColor="Black" Font-Names="Courier New"></dx:ASPxLabel>

                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                                <Paddings PaddingBottom="15px"></Paddings>
                                                <CaptionStyle Font-Size="Larger" ForeColor="Black" Font-Names=""></CaptionStyle>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Activity Speaker" CaptionStyle-Font-Size="Medium" Paddings-PaddingBottom="10" ColumnSpan="2">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>


                                                        <dx:ASPxLabel ID="actSpeaker" ClientInstanceName="actSpeaker" runat="server" Text="" Font-Size="Larger" Font-Bold="true" ForeColor="Black" Font-Names="Courier New"></dx:ASPxLabel>

                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                                <Paddings PaddingBottom="15px"></Paddings>
                                                <CaptionStyle Font-Size="Larger" ForeColor="Black" Font-Names=""></CaptionStyle>
                                            </dx:LayoutItem>

                                            <dx:LayoutItem Caption="Activity Venue" CaptionStyle-Font-Size="Medium" Paddings-PaddingBottom="10" ColumnSpan="2">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>


                                                        <dx:ASPxLabel ID="actVenue" ClientInstanceName="actVenue" runat="server" Text="" Font-Size="Larger" Font-Bold="true" ForeColor="Black" Font-Names="Courier New"></dx:ASPxLabel>

                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                                <Paddings PaddingBottom="15px"></Paddings>
                                                <CaptionStyle Font-Size="Larger" ForeColor="Black" Font-Names=""></CaptionStyle>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <table>
                                                            <tr>
                                                                <td style="padding-top: 10px">

                                                                    <dx:ASPxButton ID="txtapporepop" ClientInstanceName="txtapporepop" runat="server" Text="CONFIRM" AutoPostBack="false" Image-IconID="arrows_doublenext_svg_white_16x16">
                                                                        <ClientSideEvents Click="OnApprovalClickModal" />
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

    <dx:ASPxPopupControl ID="myinforpopup" runat="server" ClientInstanceName="myinforpopup" HeaderText="My Legibility" CloseOnEscape="false" CloseAction="OuterMouseClick" ShowFooter="false">
        <ContentStyle Paddings-Padding="0" Paddings-PaddingTop="12" />
        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" MaxWidth="700px" />
        <ClientSideEvents PopUp="OnMyInfoPopup" />
        <ContentCollection>
            <dx:PopupControlContentControl>
                <dx:ASPxCallbackPanel ID="myinfocallbackpanel" ClientInstanceName="myinfocallbackpanel" runat="server" OnCallback="myinfocallbackpanel_Callback">
                    <PanelCollection>
                        <dx:PanelContent>
                            <dx:ASPxFormLayout runat="server" ID="formLayout">
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="576" />
                                <Items>
                                    <dx:LayoutGroup Caption="Employee Details" ColCount="2" GroupBoxDecoration="HeadingLine" Paddings-Padding="0" Paddings-PaddingTop="10">
                                        <GroupBoxStyle>
                                            <Caption Font-Bold="true" Font-Size="13" CssClass="groupCaption" />
                                        </GroupBoxStyle>
                                        <Items>
                                            <dx:LayoutItem Caption="Employee Number" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxTextBox runat="server" ID="tbFirstName" Text="" ReadOnly="true" ReadOnlyStyle-ForeColor="Black">
                                                        </dx:ASPxTextBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Fullname" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox1" Text="" ReadOnly="true" ReadOnlyStyle-ForeColor="Black">
                                                        </dx:ASPxTextBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Designation" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox2" Text="" ReadOnly="true" ReadOnlyStyle-ForeColor="Black">
                                                        </dx:ASPxTextBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Plantilla" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox3" Text="" ReadOnly="true" ReadOnlyStyle-ForeColor="Black">
                                                        </dx:ASPxTextBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Present Office" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxTextBox runat="server" ID="ASPxTextBox4" Text="" ReadOnly="true" ReadOnlyStyle-ForeColor="Black">
                                                        </dx:ASPxTextBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Nature Of Appointment" CaptionStyle-Font-Size="Medium" CaptionSettings-Location="Top">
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
                                                        <dx:ASPxLabel ID="warninglbl" runat="server" Text="*Please update your profile inorder to enlist to activities." Enabled="false" Font-Bold="true" Font-Size="Medium">
                                                            <DisabledStyle ForeColor="Red"></DisabledStyle>
                                                        </dx:ASPxLabel>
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
