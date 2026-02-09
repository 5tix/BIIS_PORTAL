<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ctr-elearnmanageparticipants.aspx.cs" Inherits="BIIS_PORTAL.ELearning.Admin.ctr_elearnmanageparticipants" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function onEnlistingClick(s, e) {
            if (e.item.name == "CustomEnlisting") {
                var indexTab = (PendingPageControl.GetActiveTab()).index;
                PendingPageControl.SetActiveTab(PendingPageControl.GetTab(indexTab + 2));
            }
            if (e.item.name == "CustomActivity") {
                var indexTab = (PendingPageControl.GetActiveTab()).index;
                PendingPageControl.SetActiveTab(PendingPageControl.GetTab(indexTab - 2));
            }
            if (e.item.name == "CustomEmployee") {
                var indexTab = (ParticipantsPageControl.GetActiveTab()).index;
                ParticipantsPageControl.SetActiveTab(ParticipantsPageControl.GetTab(indexTab + 2));
            }
            if (e.item.name == "CustomParticipants") {
                var indexTab = (ParticipantsPageControl.GetActiveTab()).index;
                ParticipantsPageControl.SetActiveTab(ParticipantsPageControl.GetTab(indexTab - 2));
            }
            if (e.item.name == "CustomNominies") {
                var indexTab = (ParticipantsPageControl.GetActiveTab()).index;
                ParticipantsPageControl.SetActiveTab(ParticipantsPageControl.GetTab(indexTab - 1));
            }
            if (e.item.name == "CustomNominiespar") {
                var indexTab = (ParticipantsPageControl.GetActiveTab()).index;
                ParticipantsPageControl.SetActiveTab(ParticipantsPageControl.GetTab(indexTab + 1));
            }
        }
        function onParticipantsClick(s, e) {
            if (e.buttonID == 'participants') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnParticipantValues);
            }
            else {
                s.GetRowValues(s.GetFocusedRowIndex(), 'COURSE_NAME', onParticipantsView);
            }
        }
        function OnParticipantValues(values) {
            //alert(values);
            learnIDCallback.PerformCallback(values);
            var indexTab = (PendingPageControl.GetActiveTab()).index;
            PendingPageControl.SetActiveTab(PendingPageControl.GetTab(indexTab + 1));
        }
        function onParticipantsView(values) {
            window.open('/elearning/courseinformation.aspx?id=' + values + '');
        }
        function onBackClick() {
            var indexTab = (PendingPageControl.GetActiveTab()).index;
            PendingPageControl.SetActiveTab(PendingPageControl.GetTab(indexTab - 1));
        }
        function onRemoveParticipantsClick() {
            var r = confirm("Press OK to confirm");
            if (r == true) {
                removeparticipants.PerformCallback();
                _elearnEmployee.Refresh();
            }
        }
        function onGridParticipantsClick(s, e) {
            s.GetSelectedFieldValues("EMP_ID", GetSelectedParticipants);
        }
        function GetSelectedParticipants(values) {
            $("#HiddenParticipants").val(values);
        }
        function onRequestCLick(s, e) {
            s.GetSelectedFieldValues("ID", GetSelectedRequestCallback);
        }
        function GetSelectedRequestCallback(values) {
            $("#HiddenFieldApprove").val(values);
        }
        function onApporveClick() {
            //alert($("#HiddenFieldApprove").val());
            var r = confirm("Press OK to confirm");
            if (r == true) {
                participantsApprove.PerformCallback("Approve");
                _elearnrequest.Refresh();
            }
        }
        function onDeclineClick() {
            var r = confirm("Press OK to confirm");
            if (r == true) {
                participantsApprove.PerformCallback("Decline");
                _elearnrequest.Refresh();
            }
        }
        function onBatchScheduleChange(s, e) {
            addEmployeeCallback.PerformCallback("Select");
            //_elearnmainaAddNominees.Refresh();
        }
        function onaddEndCallback() {
            _elearnmainaAddNominees.Refresh();
             ASPxLoadingPanel.Hide();
        }
        function onNomineesAddSelect(s, e) {
            s.GetSelectedFieldValues("EMP_NO", GetSelectedFieldValuesCallback);
        }
        function GetSelectedFieldValuesCallback(values) {
            $("#addEmployeetoNominee").val(values);

        }
        function onAddemployeetoNomineeClick() {
            var r = confirm("Press OK to confirm");
            if (r == true) {
                addEmployeeCallback.PerformCallback("Add");
                //_elearnmainaAddNominees.Refresh();
            }
        }
        function onNomineesGridSelect(s, e) {
            s.GetSelectedFieldValues("ID", GetSelectedNomineesValues);
        }
        function GetSelectedNomineesValues(values) {
            $("#removeNominees").val(values);
        }
        function onRemoveNomineesClick() {
            var r = confirm("Press OK to confirm");
            if (r == true) {
                removeParticipantsCallback.PerformCallback();
                _elearnmainNominees.Refresh();
            }
        }
        function modalCall() {
            ASPxLoadingPanel.Show();
        }
        function modalend() {
            ASPxLoadingPanel.Hide();
        }

    </script>
    <style type="text/css">
        .formLayout {
            max-width: 1300px;
            margin: auto;
        }
    </style>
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

                                    <h4 style="color: black">Activity List</h4>
                                    <dx:ASPxGridView ID="_elearnmain" ClientInstanceName="_elearnmain" runat="server" AutoGenerateColumns="false" Width="100%" DataSourceID="_elearnmainSQL">
                                        <ClientSideEvents ToolbarItemClick="onEnlistingClick" CustomButtonClick="onParticipantsClick" />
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
                                            <dx:GridViewDataTextColumn FieldName="COURSE_NAME" Caption="ACTIVITY NAME" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="COURSE_DESC" Caption="ACTIVITY DESCRIPTION" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="COURSE_CODE" Caption="ACTIVITY CODE" VisibleIndex="3">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="INTERACTIVITY" VisibleIndex="4">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5">
                                                <HeaderStyle HorizontalAlign="Center" />
                                                <CustomButtons>
                                                    <dx:GridViewCommandColumnCustomButton ID="participants" Text="Participants" Visibility="AllDataRows">
                                                    </dx:GridViewCommandColumnCustomButton>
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
                                                    <dx:GridViewToolbarItem BeginGroup="true" Name="CustomEnlisting" Text="Enlisting Request" DisplayMode="ImageWithText">
                                                        <Image IconID="people_mr_16x16devav"></Image>
                                                    </dx:GridViewToolbarItem>
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>

                                    </dx:ASPxGridView>
                                    <asp:SqlDataSource runat="server" ID="_elearnmainSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand="SELECT ELEARNING_MAIN.ID, ELEARNING_MAIN.COURSE_NAME, ELEARNING_MAIN.COURSE_DESC, ELEARNING_MAIN.COURSE_CODE, COURSE_INFORMATION.INTERACTIVITY FROM ELEARNING_MAIN, COURSE_INFORMATION WHERE ELEARNING_MAIN.ID = COURSE_INFORMATION.COURSE_ID"></asp:SqlDataSource>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="participants">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout1" CssClass="formLayout" UseDefaultPaddings="false">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="1000" />
                                        <Items>
                                            <dx:LayoutGroup ShowCaption="False" ColCount="2" GroupBoxDecoration="None" UseDefaultPaddings="false">
                                                <Items>
                                                    <dx:LayoutItem ShowCaption="False" Width="100%">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                
                                                                <dx:ASPxCallbackPanel ID="learnIDCallback" ClientInstanceName="learnIDCallback" runat="server" OnCallback="learnIDCallback_Callback" Width="100%" EnableCallbackAnimation="false" HideContentOnCallback="false">
                                                                    <ClientSideEvents BeginCallback="modalCall" EndCallback="modalend" />
                                                                    <SettingsLoadingPanel Enabled="false"  />
                                                                   <LoadingPanelStyle Wrap="True"></LoadingPanelStyle>
                                                                    <SettingsAdaptivity CollapseAtWindowInnerHeight="1000" CollapseAtWindowInnerWidth="1000" />
                                                                    <PanelCollection>
                                                                        <dx:PanelContent>
                                                                            <a href="#" onclick="onBackClick()" class="flow-text"><i class="fa fa-long-arrow-left"></i>&nbsp;Back</a>
                                                                            <dx:ASPxPageControl ID="ASPxPageControl2" ClientInstanceName="ParticipantsPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false">
                                                                                <TabPages>
                                                                                    <dx:TabPage Text="Activity Participants">
                                                                                        <ContentCollection>
                                                                                            <dx:ContentControl>
                                                                                                <h4>
                                                                                                    <asp:Label runat="server" ID="ActPartlbl" Text="" ForeColor="Black"></asp:Label></h4>
                                                                                                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout2" CssClass="formLayout" Width="100%" UseDefaultPaddings="false">
                                                                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="1000" />
                                                                                                    <Items>
                                                                                                        <dx:LayoutItem ShowCaption="False" Width="100%">
                                                                                                            <LayoutItemNestedControlCollection>
                                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                                    <dx:ASPxCallbackPanel ID="removeparticipants" ClientInstanceName="removeparticipants" runat="server" OnCallback="removeparticipants_Callback">
                                                                                                                        <PanelCollection>
                                                                                                                            <dx:PanelContent>

                                                                                                                                <dx:ASPxGridView ID="_elearnEmployee" ClientInstanceName="_elearnEmployee" runat="server" AutoGenerateColumns="false" Width="100%" DataSourceID="_elearnmainpartcipantsSQL" KeyFieldName="ID" OnHtmlDataCellPrepared="_elearnEmployee_HtmlDataCellPrepared">
                                                                                                                                    <ClientSideEvents ToolbarItemClick="onEnlistingClick" SelectionChanged="onGridParticipantsClick" />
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

                                                                                                                                    <SettingsSearchPanel CustomEditorID="txtSearch12" Delay="1000" />
                                                                                                                                    <Columns>
                                                                                                                                        <dx:GridViewCommandColumn ShowSelectCheckbox="True" SelectAllCheckboxMode="None" VisibleIndex="0" Caption="SELECT "></dx:GridViewCommandColumn>
                                                                                                                                        <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                                                                                                                                        <dx:GridViewDataTextColumn FieldName="EMP_ID" VisibleIndex="2" Caption="EMPLOYEE NUMBER">
                                                                                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                                        </dx:GridViewDataTextColumn>
                                                                                                                                        <dx:GridViewDataTextColumn FieldName="FULLNAME" VisibleIndex="1" Caption="EMPLOYEE NAME"></dx:GridViewDataTextColumn>
                                                                                                                                        <dx:GridViewDataDateColumn FieldName="COURSE_DATE" VisibleIndex="3" Caption="ACTIVITY SCHEDULE">
                                                                                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                                            <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy" EditFormat="DateTime" TimeSectionProperties-Visible="true">
                                                                                                                                            </PropertiesDateEdit>
                                                                                                                                        </dx:GridViewDataDateColumn>
                                                                                                                                        <dx:GridViewDataTextColumn FieldName="STATUS" VisibleIndex="4" Caption="STATUS">
                                                                                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                                        </dx:GridViewDataTextColumn>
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
                                                                                                                                                        <dx:ASPxButtonEdit ID="txtSearch12" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                                                                        </dx:ASPxButtonEdit>
                                                                                                                                                    </Template>

                                                                                                                                                </dx:GridViewToolbarItem>

                                                                                                                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                                                                                <dx:GridViewToolbarItem BeginGroup="true" Name="CustomEmployee" Text="ADD NOMINEE" DisplayMode="ImageWithText">
                                                                                                                                                    <Image IconID="actions_add_16x16office2013"></Image>
                                                                                                                                                </dx:GridViewToolbarItem>
                                                                                                                                                <dx:GridViewToolbarItem BeginGroup="true" Name="CustomNominiespar" Text="Nominees" DisplayMode="ImageWithText">
                                                                                                                                                    <Image IconID="people_mr_16x16devav"></Image>
                                                                                                                                                </dx:GridViewToolbarItem>
                                                                                                                                            </Items>
                                                                                                                                        </dx:GridViewToolbar>
                                                                                                                                    </Toolbars>
                                                                                                                                </dx:ASPxGridView>

                                                                                                                            </dx:PanelContent>
                                                                                                                        </PanelCollection>
                                                                                                                    </dx:ASPxCallbackPanel>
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
                                                                                                                                <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="employeePartremove" runat="server" Text="REMOVE" Width="80" AutoPostBack="false" Image-IconID="outlookinspired_markcomplete_svg_white_16x16">
                                                                                                                                    <ClientSideEvents Click="onRemoveParticipantsClick" />
                                                                                                                                </dx:ASPxButton>

                                                                                                                            </td>

                                                                                                                        </tr>
                                                                                                                    </table>
                                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                                            </LayoutItemNestedControlCollection>
                                                                                                        </dx:LayoutItem>

                                                                                                    </Items>
                                                                                                </dx:ASPxFormLayout>


                                                                                                <asp:SqlDataSource runat="server" ID="_elearnmainpartcipantsSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand="SELECT LEARNING_EMP_COURSE.ID, LEARNING_EMP_COURSE.EMP_ID, LEARNING_EMP_COURSE.FULLNAME, COURSE_BATCH.COURSE_DATE, LEARNING_EMP_COURSE.STATUS FROM LEARNING_EMP_COURSE, COURSE_BATCH WHERE LEARNING_EMP_COURSE.COURSE_ID = COURSE_BATCH.COURSEID AND LEARNING_EMP_COURSE.BATCHNUMBER = COURSE_BATCH.BATCHNUMBER AND (LEARNING_EMP_COURSE.COURSE_ID = :COURSE_ID) AND (LEARNING_EMP_COURSE.ISDELETED = 0)">
                                                                                                    <SelectParameters>
                                                                                                        <asp:SessionParameter SessionField="COURSE_ID" Name="COURSE_ID"></asp:SessionParameter>
                                                                                                    </SelectParameters>
                                                                                                </asp:SqlDataSource>
                                                                                            </dx:ContentControl>
                                                                                        </ContentCollection>
                                                                                    </dx:TabPage>
                                                                                    <dx:TabPage Text="nominies">
                                                                                        <ContentCollection>
                                                                                            <dx:ContentControl>
                                                                                                <h4>
                                                                                                    <asp:Label runat="server" ID="nominieslbl" Text="" ForeColor="Black"></asp:Label></h4>
                                                                                                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout4" CssClass="formLayout" Width="100%" UseDefaultPaddings="false">
                                                                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="1000" />
                                                                                                    <Items>
                                                                                                        <dx:LayoutItem ShowCaption="False" Width="100%">
                                                                                                            <LayoutItemNestedControlCollection>
                                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                                    <dx:ASPxCallbackPanel ID="removeParticipantsCallback" ClientInstanceName="removeParticipantsCallback" runat="server" OnCallback="removeParticipantsCallback_Callback">
                                                                                                                        <SettingsLoadingPanel Enabled="true" />
                                                                                                                        <PanelCollection>
                                                                                                                            <dx:PanelContent>
                                                                                                                                <dx:ASPxGridView ID="_elearnmainNominees" ClientInstanceName="_elearnmainNominees" runat="server" AutoGenerateColumns="false" Width="100%" DataSourceID="_elearnmainNomineesSQL" KeyFieldName="ID" OnHtmlDataCellPrepared="_elearnmainNominees_HtmlDataCellPrepared">
                                                                                                                                    <ClientSideEvents ToolbarItemClick="onEnlistingClick" SelectionChanged="onNomineesGridSelect" />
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

                                                                                                                                    <SettingsSearchPanel CustomEditorID="txtSearch21" Delay="1000" />
                                                                                                                                    <Columns>
                                                                                                                                        <dx:GridViewCommandColumn ShowSelectCheckbox="True" SelectAllCheckboxMode="None" VisibleIndex="0" Caption="SELECT "></dx:GridViewCommandColumn>
                                                                                                                                        <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                                                                                                                                        <dx:GridViewDataTextColumn FieldName="FULLNAME" VisibleIndex="0" Caption="EMPLOYEE NAME"></dx:GridViewDataTextColumn>
                                                                                                                                        <dx:GridViewDataTextColumn FieldName="EMP_ID" VisibleIndex="1" Caption="EMPLOYEE ID">
                                                                                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                                        </dx:GridViewDataTextColumn>
                                                                                                                                        <dx:GridViewDataDateColumn FieldName="COURSE_DATE" VisibleIndex="2" Caption="ACTIVITY SCHEDULE">
                                                                                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                                            <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy" EditFormat="DateTime" TimeSectionProperties-Visible="true"></PropertiesDateEdit>
                                                                                                                                        </dx:GridViewDataDateColumn>
                                                                                                                                        <dx:GridViewDataTextColumn FieldName="STATUS" VisibleIndex="3" Caption="STATUS">
                                                                                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                                        </dx:GridViewDataTextColumn>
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
                                                                                                                                                        <dx:ASPxButtonEdit ID="txtSearch21" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                                                                        </dx:ASPxButtonEdit>
                                                                                                                                                    </Template>

                                                                                                                                                </dx:GridViewToolbarItem>

                                                                                                                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                                                                                <dx:GridViewToolbarItem BeginGroup="true" Name="CustomNominies" Text="Participants" DisplayMode="ImageWithText">
                                                                                                                                                    <Image IconID="people_mr_16x16devav"></Image>
                                                                                                                                                </dx:GridViewToolbarItem>
                                                                                                                                            </Items>
                                                                                                                                        </dx:GridViewToolbar>
                                                                                                                                    </Toolbars>
                                                                                                                                </dx:ASPxGridView>
                                                                                                                            </dx:PanelContent>
                                                                                                                        </PanelCollection>
                                                                                                                    </dx:ASPxCallbackPanel>
                                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                                            </LayoutItemNestedControlCollection>
                                                                                                        </dx:LayoutItem>
                                                                                                        <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                                                                            <LayoutItemNestedControlCollection>
                                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                                    <table>
                                                                                                                        <tr>
                                                                                                                            <td style="padding-top: 10px">
                                                                                                                                <asp:HiddenField ID="removeNominees" ClientIDMode="Static" runat="server" />
                                                                                                                                <dx:ASPxButton ID="nomineesRemove" ClientInstanceName="nomineesRemove" runat="server" Text="REMOVE" Width="80" AutoPostBack="false" Image-IconID="outlookinspired_markcomplete_svg_white_16x16">
                                                                                                                                    <ClientSideEvents Click="onRemoveNomineesClick" />
                                                                                                                                </dx:ASPxButton>

                                                                                                                            </td>

                                                                                                                        </tr>
                                                                                                                    </table>
                                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                                            </LayoutItemNestedControlCollection>
                                                                                                        </dx:LayoutItem>
                                                                                                    </Items>
                                                                                                </dx:ASPxFormLayout>

                                                                                                <asp:SqlDataSource runat="server" ID="_elearnmainNomineesSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand="SELECT COURSE_NOMINATION_APPROVAL.ID, EMP_INFO.FULLNAME, COURSE_NOMINATION_APPROVAL.EMP_ID, COURSE_BATCH.COURSE_DATE, COURSE_NOMINATION_APPROVAL.STATUS FROM EMP_INFO, COURSE_NOMINATION_APPROVAL, COURSE_BATCH WHERE EMP_INFO.EMP_NO = COURSE_NOMINATION_APPROVAL.EMP_ID AND COURSE_NOMINATION_APPROVAL.COURSE_ID = COURSE_BATCH.COURSEID AND COURSE_NOMINATION_APPROVAL.BATCHNUMBER = COURSE_BATCH.BATCHNUMBER AND (COURSE_NOMINATION_APPROVAL.COURSE_ID = :COURSE_ID) AND COURSE_NOMINATION_APPROVAL.STATUS = 0">
                                                                                                    <SelectParameters>
                                                                                                        <asp:SessionParameter SessionField="COURSE_ID" Name="COURSE_ID"></asp:SessionParameter>
                                                                                                    </SelectParameters>
                                                                                                </asp:SqlDataSource>
                                                                                            </dx:ContentControl>
                                                                                        </ContentCollection>

                                                                                    </dx:TabPage>
                                                                                    <dx:TabPage Text="add employee">
                                                                                        <ContentCollection>
                                                                                            <dx:ContentControl>
                                                                                                <h4>
                                                                                                    <asp:Label runat="server" ID="addnomineeslbl" Text="" ForeColor="Black"></asp:Label></h4>

                                                                                                <div class="row">
                                                                                                    <div class="col s12 m6 l6">
                                                                                                        <dx:ASPxComboBox ID="_batchCode" Caption="Activity Schedule" ClientInstanceName="_batchCode" DataSourceID="_batchsql" EnableCallbackMode="true" runat="server" TextField="BATCHNUMBER" ValueField="BATCHNUMBER" TextFormatString="{0}" Width="100%">
                                                                                                            <ClientSideEvents SelectedIndexChanged="onBatchScheduleChange" />
                                                                                                            <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                                                                                                            <CaptionSettings Position="Left" VerticalAlign="Middle" />
                                                                                                            <Columns>
                                                                                                                <dx:ListBoxColumn FieldName="BATCHNUMBER" Caption="BATCH NUMBER" Width="100px" />
                                                                                                                <dx:ListBoxColumn FieldName="COURSE_DATE" Caption="START DATE" Width="200px">
                                                                                                                </dx:ListBoxColumn>
                                                                                                                <dx:ListBoxColumn FieldName="COURSE_DATE_TO" Caption="END DATE" Width="200px" />
                                                                                                            </Columns>
                                                                                                        </dx:ASPxComboBox>
                                                                                                        <asp:SqlDataSource runat="server" ID="_batchsql" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand="SELECT BATCHNUMBER, COURSE_DATE, COURSE_DATE_TO FROM COURSE_BATCH WHERE (COURSEID = :COURSEID)  AND (COURSE_DATE > :COURSE_DATE) ORDER BY BATCHNUMBER ASC">
                                                                                                            <SelectParameters>
                                                                                                                <asp:SessionParameter SessionField="BATCH_COURSE_ID" Name="COURSEID"></asp:SessionParameter>
                                                                                                                <asp:SessionParameter SessionField="BATCH_COURSE_DATE" Name="COURSE_DATE"></asp:SessionParameter>
                                                                                                            </SelectParameters>
                                                                                                        </asp:SqlDataSource>
                                                                                                    </div>
                                                                                                </div>
                                                                                                <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout3" CssClass="formLayout" Width="100%" UseDefaultPaddings="false">
                                                                                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="1000" />
                                                                                                    <Items>
                                                                                                        <dx:LayoutItem ShowCaption="False" Width="100%">
                                                                                                            <LayoutItemNestedControlCollection>
                                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                                    <dx:ASPxCallbackPanel ID="addEmployeeCallback" ClientInstanceName="addEmployeeCallback" runat="server" OnCallback="addEmployeeCallback_Callback" EnableCallbackAnimation="false">
                                                                                                                        <SettingsLoadingPanel Enabled="false" />
                                                                                                                        <ClientSideEvents EndCallback="onaddEndCallback" BeginCallback="modalCall" />
                                                                                                                        <PanelCollection>
                                                                                                                            <dx:PanelContent>
                                                                                                                                <dx:ASPxGridView ID="_elearnmainParticipants" ClientInstanceName="_elearnmainaAddNominees" runat="server" AutoGenerateColumns="false" Width="100%" DataSourceID="_learnmainAddnomineeSQL" KeyFieldName="USER_ID" OnHtmlDataCellPrepared="_elearnmainParticipants_HtmlDataCellPrepared">
                                                                                                                                    <ClientSideEvents ToolbarItemClick="onEnlistingClick" SelectionChanged="onNomineesAddSelect" />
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

                                                                                                                                    <SettingsSearchPanel CustomEditorID="txtSearch22" Delay="1000" />

                                                                                                                                    <Columns>
                                                                                                                                        <dx:GridViewCommandColumn ShowSelectCheckbox="True" SelectAllCheckboxMode="None" VisibleIndex="0" Caption="SELECT "></dx:GridViewCommandColumn>
                                                                                                                                        <dx:GridViewDataTextColumn FieldName="USER_ID" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                                                                                                                                        <dx:GridViewDataTextColumn FieldName="FULLNAME" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                                                                                        <dx:GridViewDataTextColumn FieldName="EMP_NO" VisibleIndex="2" Caption="EMPLOYEE NO">
                                                                                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                                                                        </dx:GridViewDataTextColumn>
                                                                                                                                        <dx:GridViewDataTextColumn FieldName="PLANTILLA" VisibleIndex="3"></dx:GridViewDataTextColumn>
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
                                                                                                                                                        <dx:ASPxButtonEdit ID="txtSearch22" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                                                                                        </dx:ASPxButtonEdit>
                                                                                                                                                    </Template>

                                                                                                                                                </dx:GridViewToolbarItem>

                                                                                                                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                                                                                <dx:GridViewToolbarItem BeginGroup="true" Name="CustomParticipants" Text="Participants" DisplayMode="ImageWithText">
                                                                                                                                                    <Image IconID="people_mr_16x16devav"></Image>
                                                                                                                                                </dx:GridViewToolbarItem>
                                                                                                                                                <dx:GridViewToolbarItem BeginGroup="true" Name="CustomNominies" Text="Nominees" DisplayMode="ImageWithText">
                                                                                                                                                    <Image IconID="people_mr_16x16devav"></Image>
                                                                                                                                                </dx:GridViewToolbarItem>
                                                                                                                                            </Items>
                                                                                                                                        </dx:GridViewToolbar>
                                                                                                                                    </Toolbars>
                                                                                                                                </dx:ASPxGridView>
                                                                                                                            </dx:PanelContent>
                                                                                                                        </PanelCollection>
                                                                                                                    </dx:ASPxCallbackPanel>

                                                                                                                    <asp:SqlDataSource runat="server" ID="_learnmainAddnomineeSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand="SELECT USER_ID, FULLNAME, EMP_NO, PLANTILLA FROM EMP_INFO WHERE (NOT EXISTS (SELECT ID, EMP_ID, COURSE_ID, FULLNAME, STATUS, LOGINTIME, BATCHNUMBER, TRAININGID, DESIGNATION, UPLOADER_NAME, UPLOADER_ID, UPLOAD_DATE, ISDELETED, ISONLINE FROM LEARNING_EMP_COURSE WHERE (EMP_ID = EMP_INFO.EMP_NO) AND (ISDELETED = 0) AND (COURSE_ID = :COURSE_ID))) AND (NOT EXISTS (SELECT ID, COURSE_ID, EMP_ID, STATUS, BATCHNUMBER, UPLOADER_NAME, UPLOADER_ID, UPLOAD_DATE FROM COURSE_NOMINATION_APPROVAL WHERE (EMP_ID = EMP_INFO.EMP_NO) AND (COURSE_ID = :COURSE_ID) AND (STATUS = 0)))">
                                                                                                                        <SelectParameters>
                                                                                                                            <asp:SessionParameter SessionField="EMP_ADD_ID" Name="COURSE_ID"></asp:SessionParameter>
                                                                                                                        </SelectParameters>
                                                                                                                    </asp:SqlDataSource>
                                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                                            </LayoutItemNestedControlCollection>
                                                                                                        </dx:LayoutItem>
                                                                                                        <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                                                                            <LayoutItemNestedControlCollection>
                                                                                                                <dx:LayoutItemNestedControlContainer>
                                                                                                                    <table>
                                                                                                                        <tr>
                                                                                                                            <td style="padding-top: 10px">
                                                                                                                                <asp:HiddenField ID="addEmployeetoNominee" ClientIDMode="Static" runat="server" />
                                                                                                                                <dx:ASPxButton ID="employeeAdd" ClientInstanceName="employeeAdd" runat="server" Text="ADD NOMINEE" Width="80" AutoPostBack="false" Image-IconID="outlookinspired_markcomplete_svg_white_16x16">
                                                                                                                                    <ClientSideEvents Click="onAddemployeetoNomineeClick" />
                                                                                                                                </dx:ASPxButton>
                                                                                                                            </td>

                                                                                                                        </tr>
                                                                                                                    </table>
                                                                                                                </dx:LayoutItemNestedControlContainer>
                                                                                                            </LayoutItemNestedControlCollection>
                                                                                                        </dx:LayoutItem>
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
                        <dx:TabPage Text="request">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="formLayout" CssClass="formLayout" Width="100%" UseDefaultPaddings="false">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="1000" />
                                        <Items>
                                            <dx:LayoutItem ShowCaption="False" Width="100%">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>

                                                        <h4>Activity Enlisting Request</h4>
                                                        <dx:ASPxCallbackPanel ID="participantsApprove" ClientInstanceName="participantsApprove" runat="server" OnCallback="participantsApprove_Callback">
                                                            <SettingsLoadingPanel Enabled="true" />
                                                            <PanelCollection>
                                                                <dx:PanelContent>

                                                                    <dx:ASPxGridView ID="_elearnrequest" ClientInstanceName="_elearnrequest" runat="server" AutoGenerateColumns="false" Width="100%" DataSourceID="_elearnrequestSQL" KeyFieldName="ID">
                                                                        <ClientSideEvents ToolbarItemClick="onEnlistingClick" SelectionChanged="onRequestCLick" />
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

                                                                        <SettingsSearchPanel CustomEditorID="txtSearch3" Delay="1000" />
                                                                        <Columns>
                                                                            <dx:GridViewCommandColumn ShowSelectCheckbox="True" SelectAllCheckboxMode="None" VisibleIndex="0" Caption="SELECT "></dx:GridViewCommandColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="3" Visible="false"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="COURSE_NAME" VisibleIndex="1" Caption="ACTIVITY NAME"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="EMP_ID" VisibleIndex="2" Caption="EMPLOYEE ID">
                                                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                            </dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="STATUS" VisibleIndex="6" Visible="false"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="DESIGNATION" VisibleIndex="5" Caption="DESIGNATION"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="UPLOADER_NAME" VisibleIndex="2" Caption="EMPLOYEE NAME"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataDateColumn FieldName="UPLOAD_DATE" VisibleIndex="4" Caption="REQUEST DATE">
                                                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy" EditFormat="DateTime" TimeSectionProperties-Visible="true"></PropertiesDateEdit>
                                                                            </dx:GridViewDataDateColumn>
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
                                                                                            <dx:ASPxButtonEdit ID="txtSearch3" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                            </dx:ASPxButtonEdit>
                                                                                        </Template>

                                                                                    </dx:GridViewToolbarItem>

                                                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                                    <dx:GridViewToolbarItem BeginGroup="true" Name="CustomActivity" Text="Activity Participants" DisplayMode="ImageWithText">
                                                                                        <Image IconID="people_mr_16x16devav"></Image>
                                                                                    </dx:GridViewToolbarItem>
                                                                                </Items>
                                                                            </dx:GridViewToolbar>
                                                                        </Toolbars>
                                                                    </dx:ASPxGridView>
                                                                </dx:PanelContent>
                                                            </PanelCollection>
                                                        </dx:ASPxCallbackPanel>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right" Width="100%">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <table>
                                                            <tr>
                                                                <td style="padding-right: 10px; padding-top: 10px">
                                                                    <asp:HiddenField ID="HiddenFieldApprove" ClientIDMode="Static" runat="server" />
                                                                    <dx:ASPxButton ID="_CourseApprove" ClientInstanceName="_CourseApprove" runat="server" Text="APPROVE" Width="80" AutoPostBack="false" Image-IconID="outlookinspired_markcomplete_svg_white_16x16">
                                                                        <ClientSideEvents Click="onApporveClick" />
                                                                    </dx:ASPxButton>
                                                                </td>
                                                                <td style="padding-right: 10px; padding-top: 10px">
                                                                    <dx:ASPxButton ID="_CourseDecline" ClientInstanceName="_CourseDecline" runat="server" Text="DECLINE" Width="80" AutoPostBack="false" Image-IconID="snap_snapdeletelist_svg_white_16x16">
                                                                        <ClientSideEvents Click="onDeclineClick" />
                                                                    </dx:ASPxButton>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>

                                        </Items>
                                    </dx:ASPxFormLayout>

                                    <asp:SqlDataSource runat="server" ID="_elearnrequestSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand="SELECT COURSE_REQUEST.ID, ELEARNING_MAIN.COURSE_NAME, COURSE_REQUEST.EMP_ID, COURSE_REQUEST.STATUS, COURSE_REQUEST.BATCHNUMBER, COURSE_REQUEST.DESIGNATION, COURSE_REQUEST.UPLOADER_NAME, COURSE_REQUEST.UPLOADER_ID, COURSE_REQUEST.UPLOAD_DATE, COURSE_REQUEST.ISCANCELED FROM COURSE_REQUEST, ELEARNING_MAIN WHERE COURSE_REQUEST.COURSE_ID = ELEARNING_MAIN.ID AND (COURSE_REQUEST.STATUS = 0)"></asp:SqlDataSource>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                    </TabPages>
                </dx:ASPxPageControl>
            </div>
        </div>
    </div>
    <dx:ASPxLoadingPanel ID="ASPxLoadingPanel" runat="server" ClientInstanceName="ASPxLoadingPanel" Modal="true" Width="10%" LoadingDivStyle-Opacity="50" ImagePosition="Top" Image-Url="/assets/images/rolling.svg" />
</asp:Content>
