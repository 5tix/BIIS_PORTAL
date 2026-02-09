<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-examination.aspx.cs" Inherits="BIIS_PORTAL.exam.manage_examination" %>

<%@ Register Assembly="DevExpress.Xpo.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Xpo" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <script>

        var title = '';


        function ASPxCallbackPanelModules_ChangeModule(itemName) {
            ASPxCallbackPanelModules.PerformCallback(itemName);
            var tab = AspxPageControl1.GetTab(1);
            tab.SetVisible(true);
            tab.SetText(title);
            AspxPageControl1.SetActiveTabIndex(1);
        }

        function AspxPageControl1_ActiveTabChanged(s, e) {
            var index = e.tab.index;

            if (index == 0) {
                AspxPageControl1.GetTab(1).SetVisible(false);
                ASPxCallbackPanelModules.SetContentHtml(null);
            }
        }

        function GoBackToExamTab() {
            AspxPageControl1.GetTab(1).SetVisible(false);
            ASPxCallbackPanelModules.SetContentHtml(null);
            AspxPageControl1.SetActiveTabIndex(0);
        }



        function ASPxGridView1_CustomButtonClick(s, e) {
            if (e.buttonID == 'btnManualCheck') {
                title = "Manual Checking";
                ASPxCallbackPanelModules_ChangeModule('ManualCheck;' + e.visibleIndex);
            } else if (e.buttonID == 'btnViewResult') {
                ASPxGridView1.GetRowValues(e.visibleIndex, 'ID', ViewExamResults);
            } else if (e.buttonID == 'btnManageExaminees') {
                title = 'Manage Examinees';
                ASPxCallbackPanelModules_ChangeModule('ManageExaminees;' + e.visibleIndex);
            } else if (e.buttonID == 'btnManageQuestionaires') {
                title = 'Manage Questionaires';
                ASPxCallbackPanelModules_ChangeModule('ManageQuestionaires;' + e.visibleIndex);
            } else if (e.buttonID == 'btnCustomConfirm') {
                if (confirm('Are you sure you want to confirm/start the examination?'))
                    e.processOnServer = true;
            } else if (e.buttonID == 'btnCustomFinalize') {
                if (confirm('Are you sure you want to finalize/end the examination?'))
                    e.processOnServer = true;
            }
        }

        function ASPxGridView1_ToolbarItemClick(s, e) {
            if (e.item.name == 'btnDuplicate') {
                if (confirm('Are you sure you want to Duplicate exam?'))
                    e.processOnServer = true;
            }
            else if (e.item.name == 'btnQnAStats') {
                ASPxGridView1.GetSelectedFieldValues('ID', QnACallback)
            }

        }

        function QnACallback(values) {
            if (values.length == 0)
                return;
            window.open('report/question-and-answer-stats.aspx?examId=' + values, '_blank')
        }

        function ViewExamResults(values) {
            if (values.length == 0)
                return;
            window.location.href = 'report/view-exam-result.aspx?examId=' + values
        }

    </script>
    <div class="container">
        <div class="row">
            <div class="col s12">
                <dx:ASPxPageControl runat="server" ID="AspxPageControl1" ClientInstanceName="AspxPageControl1" Width="100%">
                    <ClientSideEvents ActiveTabChanged="function(s,e) { AspxPageControl1_ActiveTabChanged(s,e);  }" />
                    <TabPages>
                        <dx:TabPage Text="Examination">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView ID="ASPxGridView1" runat="server" Width="100%" ClientInstanceName="ASPxGridView1" DataSourceID="XpoDataSource1" AutoGenerateColumns="False" KeyFieldName="ID" SettingsBehavior-AllowSelectByRowClick="true" OnRowUpdating="ASPxGridView1_RowUpdating" OnCustomButtonInitialize="ASPxGridView1_CustomButtonInitialize" OnCustomButtonCallback="ASPxGridView1_CustomButtonCallback" OnToolbarItemClick="ASPxGridView1_ToolbarItemClick" OnCustomErrorText="ASPxGridView1_CustomErrorText">
                                        <ClientSideEvents CallbackError="function(s,e) { alert(e.message); e.handled = true; }" />
                                        <ClientSideEvents CustomButtonClick="ASPxGridView1_CustomButtonClick" />
                                        <ClientSideEvents ToolbarItemClick="function(s,e) { ASPxGridView1_ToolbarItemClick(s,e); }" />
                                        <Images>
                                            <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <EditFormLayoutProperties>
                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                            <SettingsItemCaptions VerticalAlign="Middle" Location="Top" />
                                        </EditFormLayoutProperties>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                        <Settings ShowHeaderFilterButton="true" ColumnMinWidth="90" />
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
                                        <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                        <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <SettingsSearchPanel CustomEditorID="txtSearch" />

                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="ID" Visible="false" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataComboBoxColumn FieldName="COURSE_ID!Key" VisibleIndex="1">
                                                <PropertiesComboBox DataSourceID="XpoDataSource2" ValueField="ID" TextField="COURSE_NAME">
                                                    <ValidationSettings>
                                                        <RequiredField IsRequired="true" />
                                                    </ValidationSettings>
                                                </PropertiesComboBox>
                                            </dx:GridViewDataComboBoxColumn>
                                            <dx:GridViewDataTextColumn FieldName="EXAM_NAME" VisibleIndex="1">
                                                <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                                <PropertiesTextEdit>
                                                    <ValidationSettings>
                                                        <RequiredField IsRequired="true" />
                                                    </ValidationSettings>
                                                </PropertiesTextEdit>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn VisibleIndex="2" FieldName="EXAM_DESC">
                                                <PropertiesTextEdit>
                                                    <ValidationSettings>
                                                        <RequiredField IsRequired="true" />
                                                    </ValidationSettings>
                                                </PropertiesTextEdit>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn Visible="false" FieldName="EXAM_DATE" VisibleIndex="3">
                                                <PropertiesDateEdit>
                                                    <ValidationSettings>
                                                        <RequiredField IsRequired="true" />
                                                    </ValidationSettings>
                                                </PropertiesDateEdit>
                                            </dx:GridViewDataDateColumn>
                                            <dx:GridViewDataSpinEditColumn FieldName="PASSING_RATE" VisibleIndex="3">
                                                <PropertiesSpinEdit MaxValue="100" MinValue="1" DecimalPlaces="0">
                                                    <ValidationSettings>
                                                        <RequiredField IsRequired="true" />
                                                    </ValidationSettings>
                                                </PropertiesSpinEdit>
                                            </dx:GridViewDataSpinEditColumn>
                                            <dx:GridViewDataSpinEditColumn FieldName="MIN_SCORE" VisibleIndex="3">
                                                <PropertiesSpinEdit MaxValue="100" MinValue="1" DecimalPlaces="0">
                                                    <ValidationSettings>
                                                        <RequiredField IsRequired="true" />
                                                    </ValidationSettings>
                                                </PropertiesSpinEdit>
                                            </dx:GridViewDataSpinEditColumn>
                                            <dx:GridViewDataDateColumn FieldName="STATUS" EditFormSettings-Visible="false" VisibleIndex="3"></dx:GridViewDataDateColumn>

                                            <dx:GridViewDataDateColumn Caption="DateTime Start" FieldName="SCHED_TIME_START" VisibleIndex="4">
                                                <PropertiesDateEdit DisplayFormatString="dd MMM, yyyy hh:mm tt" EditFormatString="dd/MM/yyyy hh:mm tt">
                                                     <ValidationSettings>
                                                        <RequiredField IsRequired="true" />
                                                    </ValidationSettings>
                                                    <TimeSectionProperties Visible="true">
                                                        <TimeEditProperties EditFormatString="hh:mm tt" DisplayFormatString="hh:mm tt"></TimeEditProperties>
                                                    </TimeSectionProperties>
                                                </PropertiesDateEdit>
                                              
                                            </dx:GridViewDataDateColumn>
                                            <dx:GridViewDataDateColumn Caption="DateTime End"  FieldName="SCHED_TIME_END" VisibleIndex="5">
                                                 <PropertiesDateEdit DisplayFormatString="dd MMM, yyyy hh:mm tt" EditFormatString="dd/MM/yyyy hh:mm tt">
                                                     <DateRangeSettings StartDateEditID="SCHED_TIME_START" />
                                                     <ValidationSettings>
                                                        <RequiredField IsRequired="true" />
                                                    </ValidationSettings>
                                                    <TimeSectionProperties Visible="true">
                                                        <TimeEditProperties EditFormatString="hh:mm tt" DisplayFormatString="hh:mm tt"></TimeEditProperties>
                                                    </TimeSectionProperties>
                                                </PropertiesDateEdit>

                                            </dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="DURATION" EditFormSettings-Visible="false" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="EXAM_LOCATION" VisibleIndex="7">
                                                <PropertiesTextEdit>
                                                    <ValidationSettings>
                                                        <RequiredField IsRequired="true" />
                                                    </ValidationSettings>
                                                </PropertiesTextEdit>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ADMINISTERED_BY" VisibleIndex="8">
                                                <PropertiesTextEdit>
                                                    <ValidationSettings>
                                                        <RequiredField IsRequired="true" />
                                                    </ValidationSettings>
                                                </PropertiesTextEdit>
                                            </dx:GridViewDataTextColumn>

                                            <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false" VisibleIndex="9"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="UP_BY_DATE" Visible="false" VisibleIndex="10"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false" VisibleIndex="11"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="OptimisticLockFieldInDataLayer" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewCommandColumn Caption="Action">
                                                <CustomButtons>
                                                    <dx:GridViewCommandColumnCustomButton ID="btnManageExaminees" Visibility="Invisible" Text="Examinees" />
                                                    <dx:GridViewCommandColumnCustomButton ID="btnManageQuestionaires" Visibility="Invisible" Text="Questionaires" />

                                                    <dx:GridViewCommandColumnCustomButton ID="btnCustomConfirm" Visibility="Invisible" Text="Confirm" />
                                                    <dx:GridViewCommandColumnCustomButton ID="btnManualCheck" Visibility="Invisible" Text="Manual Checking" />
                                                    <%--   <dx:GridViewCommandColumnCustomButton ID="btnCustomFinalize" Visibility="Invisible" Text="Finalize" />--%>
                                                    <dx:GridViewCommandColumnCustomButton ID="btnViewResult" Visibility="Invisible" Text="Result" />

                                                </CustomButtons>

                                            </dx:GridViewCommandColumn>
                                        </Columns>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        </Styles>
                                        <Toolbars>
                                            <dx:GridViewToolbar Visible="true">
                                                <Items>
                                                    <dx:GridViewToolbarItem>
                                                        <Template>
                                                            <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                        </Template>
                                                    </dx:GridViewToolbarItem>
                                                    <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                    <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                    <dx:GridViewToolbarItem Command="Custom" Text="Duplicate" Name="btnDuplicate" BeginGroup="true" DisplayMode="ImageWithText" />
                                                    <dx:GridViewToolbarItem Visible="false" Command="Custom" Text="Q&A Stats" Name="btnQnAStats" BeginGroup="true" DisplayMode="ImageWithText" />
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>

                                        <Templates>
                                            <EditForm>
                                                <dx:ASPxGridViewTemplateReplacement runat="server" ID="r" ReplacementType="EditFormContent"></dx:ASPxGridViewTemplateReplacement>
                                                <div style="display: none">
                                                    <asp:TextBox runat="server" ID="fake" Text='<%# Bind("OptimisticLockFieldInDataLayer") %>'></asp:TextBox>
                                                </div>
                                            </EditForm>
                                        </Templates>


                                    </dx:ASPxGridView>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="Modules" ClientVisible="false">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxCallbackPanel runat="server" ID="ASPxCallbackPanelModules" ClientInstanceName="ASPxCallbackPanelModules" Width="100%" OnCallback="ASPxCallbackPanelModules_Callback">
                                        <ClientSideEvents CallbackError="function(s,e) { GoBackToExamTab(); }" />
                                    </dx:ASPxCallbackPanel>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                    </TabPages>
                </dx:ASPxPageControl>


            </div>
        </div>
    </div>





    <dx:XpoDataSource runat="server" DefaultSorting="EXAM_DATE DESC" TypeName="BI_EXAM.Models.EXAM_EXAMINATION" ID="XpoDataSource1"></dx:XpoDataSource>

    <dx:XpoDataSource runat="server" TypeName="BI_EXAM.Models.EXAM_COURSE" ID="XpoDataSource2">
    </dx:XpoDataSource>

    <%-- This script is for manage-questionaires --%>
    <script>

        function ASPxGridViewManageQuestionaires_ToolbarItemClick(s, e) {

            if (e.item.name != 'ManageQuestions')
                return;

            ASPxGridViewManageQuestionaires.GetSelectedFieldValues('ID;GROUP_NAME;GROUP_TYPE', ASPxGridViewManageQuestionaires_OnGetSelectedFieldValues);
        }

        function ASPxGridViewManageQuestionaires_OnGetSelectedFieldValues(values) {

            if (values.length == 0) {
                alert('Select Group');
                return;
            }

            ASPxTextBoxGroupId.SetText(values[0][0]);
            var groupType = values[0][2];
            if (groupType == "MULTIPLE CHOICE") {

                var tab = AspxPageControlManageQuestionaires.GetTab(1);
                tab.SetVisible(true);
                tab.SetText(values[0][1] + ' (' + values[0][2] + ')');
                AspxPageControlManageQuestionaires.SetActiveTabIndex(1);
                ASPxGridViewMCQuestions.Refresh();

            } else if (groupType == "EXACT") {

                var tab = AspxPageControlManageQuestionaires.GetTab(2);
                tab.SetVisible(true);
                tab.SetText(values[0][1] + ' (' + values[0][2] + ')');
                AspxPageControlManageQuestionaires.SetActiveTabIndex(2);
                ASPxGridViewExactQuestions.Refresh();

            } else if (groupType == "ESSAY") {

                var tab = AspxPageControlManageQuestionaires.GetTab(3);
                tab.SetVisible(true);
                tab.SetText(values[0][1] + ' (' + values[0][2] + ')');
                AspxPageControlManageQuestionaires.SetActiveTabIndex(3);
                ASPxGridViewEssayQuestions.Refresh();

            }





        }

        function AspxPageControlManageQuestionaires_ActiveTabChanged(s, e) {
            var index = e.tab.index;

            if (index == 0) {
                AspxPageControlManageQuestionaires.GetTab(1).SetVisible(false);
                AspxPageControlManageQuestionaires.GetTab(2).SetVisible(false);
                AspxPageControlManageQuestionaires.GetTab(3).SetVisible(false);
                return;
            }
        }

    </script>


</asp:Content>
