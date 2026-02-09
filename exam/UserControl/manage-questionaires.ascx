<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="manage-questionaires.ascx.cs" Inherits="BIIS_PORTAL.exam.UserControl.manage_questionaires" %>
<%@ Register Assembly="DevExpress.Xpo.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Xpo" TagPrefix="dx" %>





<dx:ASPxTextBox runat="server" ID="ASPxTextBoxGroupId" ClientInstanceName="ASPxTextBoxGroupId" ClientVisible="false"></dx:ASPxTextBox>

<div class="col s12">
    <dx:ASPxPageControl runat="server" ID="AspxPageControlManageQuestionaires" ClientInstanceName="AspxPageControlManageQuestionaires" Width="100%">
        <ClientSideEvents ActiveTabChanged="function(s,e) { AspxPageControlManageQuestionaires_ActiveTabChanged(s,e);  }" />
        <TabPages>
            <dx:TabPage Text="Exam Type">
                <ContentCollection>
                    <dx:ContentControl>

                        <dx:ASPxGridView ID="ASPxGridViewManageQuestionaires" runat="server" Width="100%" ClientInstanceName="ASPxGridViewManageQuestionaires" DataSourceID="XpoDataSource1" AutoGenerateColumns="False" KeyFieldName="ID" SettingsBehavior-AllowSelectByRowClick="true" OnRowInserting="ASPxGridViewManageQuestionaires_RowInserting" OnCellEditorInitialize="ASPxGridViewManageQuestionaires_CellEditorInitialize" OnRowDeleting="ASPxGridViewManageQuestionaires_RowDeleting">
                            <ClientSideEvents CallbackError="function(s,e) { alert(e.message); e.handled = true; }" />
                            <ClientSideEvents ToolbarItemClick="function(s,e) { ASPxGridViewManageQuestionaires_ToolbarItemClick(s,e); }" />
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
                            <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                            <SettingsEditing EditFormColumnCount="1"></SettingsEditing>
                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                            </SettingsPager>
                            <SettingsSearchPanel CustomEditorID="txtSearchASPxGridViewManageQuestionaires" />

                            <Columns>
                                <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="EXAM_ID!Key" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="GROUP_NAME" VisibleIndex="2">
                                    <PropertiesTextEdit>
                                        <ValidationSettings>
                                            <RequiredField IsRequired="true" />
                                        </ValidationSettings>
                                    </PropertiesTextEdit>
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="GROUP_DESC" VisibleIndex="5">
                                    <PropertiesTextEdit>
                                        <ValidationSettings>
                                            <RequiredField IsRequired="true" />
                                        </ValidationSettings>
                                    </PropertiesTextEdit>
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataComboBoxColumn FieldName="GROUP_TYPE" VisibleIndex="3">
                                    <PropertiesComboBox>
                                        <Items>
                                            <dx:ListEditItem Value="ESSAY" Text="ESSAY" />
                                            <dx:ListEditItem Value="EXACT" Text="EXACT" />
                                            <dx:ListEditItem Value="MULTIPLE CHOICE" Text="MULTIPLE CHOICE" />
                                        </Items>
                                        <ValidationSettings>
                                            <RequiredField IsRequired="true" />
                                        </ValidationSettings>
                                    </PropertiesComboBox>
                                </dx:GridViewDataComboBoxColumn>
                                <dx:GridViewDataSpinEditColumn FieldName="SORT_ORDER" VisibleIndex="4">
                                    <PropertiesSpinEdit MinValue="0" NullDisplayText="Leave it blank to make it random." NullText="Leave it blank to make it random."></PropertiesSpinEdit>
                                </dx:GridViewDataSpinEditColumn>
                                <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="UP_BY_DATE" Visible="false" VisibleIndex="7"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false" VisibleIndex="8"></dx:GridViewDataDateColumn>
                                <dx:GridViewDataTextColumn FieldName="OptimisticLockFieldInDataLayer" Visible="false"></dx:GridViewDataTextColumn>
                            </Columns>
                            <Styles>
                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                            </Styles>
                            <Toolbars>
                                <dx:GridViewToolbar  Visible="true">
                                    <Items>
                                        <dx:GridViewToolbarItem>
                                            <Template>
                                                <dx:ASPxButtonEdit ID="txtSearchASPxGridViewManageQuestionaires" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                            </Template>
                                        </dx:GridViewToolbarItem>
                                        <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                        <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                        <dx:GridViewToolbarItem Command="Delete" Text="Delete" BeginGroup="true" DisplayMode="ImageWithText" />
                                        <dx:GridViewToolbarItem Name="ManageQuestions" Command="Custom" Text="Manage Questions" BeginGroup="true" DisplayMode="ImageWithText" />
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
            <dx:TabPage Text="Multiple Choice" ClientVisible="false">
                <ContentCollection>
                    <dx:ContentControl>

                        <div class="col s12 m6">
                            <h4>Select Question/s to Add</h4>
                            <dx:ASPxGridView ID="ASPxGridViewMCQuestionsM" runat="server" Width="100%" ClientInstanceName="ASPxGridViewMCQuestionsM" DataSourceID="XpoDataSourceMCQuestionsM" AutoGenerateColumns="False" KeyFieldName="ID">
                                <ClientSideEvents ToolbarItemClick="function(s,e) { ASPxGridViewMCQuestions.PerformCallback(); }" />
                                <Images>
                                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                </Images>
                                <SettingsLoadingPanel ImagePosition="Top" />
                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" />
                                <Settings ColumnMinWidth="90" />
                                <SettingsDataSecurity AllowDelete="false" AllowEdit="false" AllowInsert="false" />
                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsSearchPanel CustomEditorID="txtSearchASPxGridViewMCQuestionsM" />

                                <Columns>
                                    <dx:GridViewCommandColumn ShowSelectCheckbox="True" SelectAllCheckboxMode="Page" VisibleIndex="0"></dx:GridViewCommandColumn>
                                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false" ReadOnly="True" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataComboBoxColumn FieldName="CATEGORY_ID!Key" VisibleIndex="2">
                                        <PropertiesComboBox DataSourceID="XpoDataSourceCategory" ValueField="ID" TextField="CATEGORY_NAME"></PropertiesComboBox>
                                    </dx:GridViewDataComboBoxColumn>
                                    <dx:GridViewDataTextColumn FieldName="QUESTION_W" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="QUESTION_DESC" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="ANSWER_ID!Key" Visible="false" ReadOnly="True" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="QUESTION_IMAGE" Visible="false" ReadOnly="True" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                </Columns>
                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                </Styles>
                                <Toolbars>
                                    <dx:GridViewToolbar  Visible="true">
                                        <Items>
                                            <dx:GridViewToolbarItem>
                                                <Template>
                                                    <dx:ASPxButtonEdit ID="txtSearchASPxGridViewMCQuestionsM" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem Command="Custom" Name="AddSelected" Text="Add Selected" BeginGroup="true" DisplayMode="ImageWithText" />
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                            </dx:ASPxGridView>

                        </div>
                        <div class="col s12 m6">
                            <h4>Selected Questions</h4>
                            <dx:ASPxGridView ID="ASPxGridViewMCQuestions" runat="server" Width="100%" ClientInstanceName="ASPxGridViewMCQuestions" DataSourceID="XpoDataSourceMCQuestions" AutoGenerateColumns="False" SettingsBehavior-AllowSelectByRowClick="true" KeyFieldName="ID" OnCustomCallback="ASPxGridViewMCQuestions_CustomCallback" OnRowDeleting="ASPxGridViewMCQuestions_RowDeleting">
                                <ClientSideEvents CallbackError="function(s,e) { alert(e.message); e.handled = true; }" />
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
                                <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                <SettingsEditing EditFormColumnCount="1"></SettingsEditing>
                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsSearchPanel CustomEditorID="txtSearchASPxGridViewMCQuestions" />



                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="GROUP_QUESTION_ID!Key" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataComboBoxColumn FieldName="CATEGORY_ID!Key" EditFormSettings-Visible="false" VisibleIndex="2">
                                        <PropertiesComboBox DataSourceID="XpoDataSourceCategory" ValueField="ID" TextField="CATEGORY_NAME"></PropertiesComboBox>
                                    </dx:GridViewDataComboBoxColumn>
                                    <dx:GridViewDataTextColumn FieldName="QUESTION_ID!Key" Visible="false" EditFormSettings-Visible="false" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="QUESTION_W" EditFormSettings-Visible="false" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="QUESTION_DESC" EditFormSettings-Visible="false" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="ANSWER_ID!Key" Visible="false" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataSpinEditColumn FieldName="SORT_ORDER" VisibleIndex="4"></dx:GridViewDataSpinEditColumn>
                                    <dx:GridViewDataBinaryImageColumn FieldName="QUESTION_IMAGE" Visible="false" EditFormSettings-Visible="false" VisibleIndex="4">
                                        <PropertiesBinaryImage ImageHeight="400" ImageWidth="400">
                                            <EditingSettings Enabled="true"></EditingSettings>
                                        </PropertiesBinaryImage>
                                    </dx:GridViewDataBinaryImageColumn>
                                    <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="UP_BY_DATE" Visible="false" VisibleIndex="6"></dx:GridViewDataDateColumn>
                                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false" VisibleIndex="7"></dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="OptimisticLockFieldInDataLayer" Visible="false"></dx:GridViewDataTextColumn>
                                </Columns>
                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                </Styles>
                                <Toolbars>
                                    <dx:GridViewToolbar  Visible="true">
                                        <Items>
                                            <dx:GridViewToolbarItem>
                                                <Template>
                                                    <dx:ASPxButtonEdit ID="txtSearchASPxGridViewMCQuestions" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                            <dx:GridViewToolbarItem Command="Delete" Text="Remove" BeginGroup="true" DisplayMode="ImageWithText" />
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


                        </div>


                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>



            <dx:TabPage Text="Exact" ClientVisible="false">
                <ContentCollection>
                    <dx:ContentControl>

                        <div class="col s12 m6">
                            <h4>Select Question/s to Add</h4>
                            <dx:ASPxGridView ID="ASPxGridViewExactQuestionsM" runat="server" Width="100%" ClientInstanceName="ASPxGridViewExactQuestionsM" DataSourceID="XpoDataSourceExactQuestionsM" AutoGenerateColumns="False" KeyFieldName="ID">
                                <ClientSideEvents ToolbarItemClick="function(s,e){ ASPxGridViewExactQuestions.PerformCallback(); }" />
                                <Images>
                                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                </Images>
                                <SettingsLoadingPanel ImagePosition="Top" />
                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" />
                                <Settings ColumnMinWidth="90" />
                                <SettingsDataSecurity AllowDelete="false" AllowEdit="false" AllowInsert="false" />
                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsSearchPanel CustomEditorID="txtSearchASPxGridViewExactQuestionsM" />

                                <Columns>
                                    <dx:GridViewCommandColumn ShowSelectCheckbox="True" SelectAllCheckboxMode="Page" VisibleIndex="0"></dx:GridViewCommandColumn>
                                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="GROUP_QUESTION_ID!Key" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataComboBoxColumn FieldName="CATEGORY_ID!Key" EditFormSettings-Visible="false" VisibleIndex="2">
                                        <PropertiesComboBox DataSourceID="XpoDataSourceCategory" ValueField="ID" TextField="CATEGORY_NAME"></PropertiesComboBox>
                                    </dx:GridViewDataComboBoxColumn>
                                    <dx:GridViewDataTextColumn FieldName="QUESTION_W" EditFormSettings-Visible="false" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="QUESTION_DESC" EditFormSettings-Visible="false" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="ANSWER_W" Visible="false" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="UP_BY_DATE" Visible="false" VisibleIndex="7"></dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false" VisibleIndex="8"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false" VisibleIndex="9"></dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="OptimisticLockFieldInDataLayer" Visible="false"></dx:GridViewDataTextColumn>
                                </Columns>
                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                </Styles>
                                <Toolbars>
                                    <dx:GridViewToolbar  Visible="true">
                                        <Items>
                                            <dx:GridViewToolbarItem>
                                                <Template>
                                                    <dx:ASPxButtonEdit ID="txtSearchASPxGridViewExactQuestionsM" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem Command="Custom" Name="AddSelected" Text="Add Selected" BeginGroup="true" DisplayMode="ImageWithText" />
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                            </dx:ASPxGridView>

                        </div>
                        <div class="col s12 m6">
                            <h4>Selected Questions</h4>
                            <dx:ASPxGridView ID="ASPxGridViewExactQuestions" runat="server" Width="100%" ClientInstanceName="ASPxGridViewExactQuestions" DataSourceID="XpoDataSourceExactQuestions" AutoGenerateColumns="False" SettingsBehavior-AllowSelectByRowClick="true" KeyFieldName="ID" OnCustomCallback="ASPxGridViewExactQuestions_CustomCallback" OnRowDeleting="ASPxGridViewExactQuestions_RowDeleting">
                                <ClientSideEvents CallbackError="function(s,e) { alert(e.message); e.handled = true; }" />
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
                                <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                <SettingsEditing EditFormColumnCount="1"></SettingsEditing>
                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsSearchPanel CustomEditorID="txtSearchASPxGridViewExactQuestions" />



                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="GROUP_QUESTION_ID!Key" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataComboBoxColumn FieldName="CATEGORY_ID!Key" EditFormSettings-Visible="false" VisibleIndex="2">
                                        <PropertiesComboBox DataSourceID="XpoDataSourceCategory" ValueField="ID" TextField="CATEGORY_NAME"></PropertiesComboBox>
                                    </dx:GridViewDataComboBoxColumn>
                                    <dx:GridViewDataTextColumn FieldName="QUESTION_W" EditFormSettings-Visible="false" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="QUESTION_DESC" EditFormSettings-Visible="false" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="ANSWER_W" Visible="false" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="SORT_ORDER" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="UP_BY_DATE" Visible="false" VisibleIndex="7"></dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false" VisibleIndex="8"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false" VisibleIndex="9"></dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="OptimisticLockFieldInDataLayer" Visible="false"></dx:GridViewDataTextColumn>
                                </Columns>
                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                </Styles>
                                <Toolbars>
                                    <dx:GridViewToolbar Visible="true">
                                        <Items>
                                            <dx:GridViewToolbarItem>
                                                <Template>
                                                    <dx:ASPxButtonEdit ID="txtSearchASPxGridViewExactQuestions" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                            <dx:GridViewToolbarItem Command="Delete" Text="Remove" BeginGroup="true" DisplayMode="ImageWithText" />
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

                        </div>

                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>



            <dx:TabPage Text="Essay" ClientVisible="false">
                <ContentCollection>
                    <dx:ContentControl>


                        <div class="col s12 m6">
                            <h4>Select Question/s to Add</h4>
                            <dx:ASPxGridView ID="ASPxGridViewEssayM" runat="server" Width="100%" ClientInstanceName="ASPxGridViewEssayM" DataSourceID="XpoDataSourceEssayQuestionsM" AutoGenerateColumns="False" KeyFieldName="ID">
                                <ClientSideEvents ToolbarItemClick="function(s,e){ ASPxGridViewEssayQuestions.PerformCallback(); }" />
                                <Images>
                                    <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                </Images>
                                <SettingsLoadingPanel ImagePosition="Top" />
                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" />
                                <Settings ColumnMinWidth="90" />
                                <SettingsDataSecurity AllowDelete="false" AllowEdit="false" AllowInsert="false" />
                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsSearchPanel CustomEditorID="txtSearchASPxGridViewEssayM" />
                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                </Styles>
                                <Toolbars>
                                    <dx:GridViewToolbar  Visible="true">
                                        <Items>
                                            <dx:GridViewToolbarItem>
                                                <Template>
                                                    <dx:ASPxButtonEdit ID="txtSearchASPxGridViewEssayM" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem Command="Custom" Name="AddSelected" Text="Add Selected" BeginGroup="true" DisplayMode="ImageWithText" />
                                        </Items>
                                    </dx:GridViewToolbar>
                                </Toolbars>
                                <Columns>
                                    <dx:GridViewCommandColumn ShowSelectCheckbox="True" SelectAllCheckboxMode="Page" VisibleIndex="0"></dx:GridViewCommandColumn>
                                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataComboBoxColumn FieldName="CATEGORY_ID!Key" VisibleIndex="2">
                                        <PropertiesComboBox DataSourceID="XpoDataSourceCategory" ValueField="ID" TextField="CATEGORY_NAME"></PropertiesComboBox>
                                    </dx:GridViewDataComboBoxColumn>
                                    <dx:GridViewDataTextColumn FieldName="QUESTION_W" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="QUESTION_DESC" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="POINTS" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="UP_BY_DATE" Visible="false" VisibleIndex="5"></dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false" VisibleIndex="7"></dx:GridViewDataDateColumn>
                                </Columns>
                            </dx:ASPxGridView>

                        </div>
                        <div class="col s12 m6">
                            <h4>Selected Questions</h4>
                            <dx:ASPxGridView ID="ASPxGridViewEssayQuestions" runat="server" Width="100%" ClientInstanceName="ASPxGridViewEssayQuestions" DataSourceID="XpoDataSourceEssayQuestions" AutoGenerateColumns="False" SettingsBehavior-AllowSelectByRowClick="true" KeyFieldName="ID" OnCustomCallback="ASPxGridViewEssayQuestions_CustomCallback" OnRowDeleting="ASPxGridViewEssayQuestions_RowDeleting">
                                <ClientSideEvents CallbackError="function(s,e) { alert(e.message); e.handled = true; }" />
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
                                <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                                <SettingsEditing EditFormColumnCount="1"></SettingsEditing>
                                <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsSearchPanel CustomEditorID="txtSearchASPxGridViewEssayQuestions" />

                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                </Styles>
                                <Toolbars>
                                    <dx:GridViewToolbar  Visible="true">
                                        <Items>
                                            <dx:GridViewToolbarItem>
                                                <Template>
                                                    <dx:ASPxButtonEdit ID="txtSearchASPxGridViewEssayQuestions" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                </Template>
                                            </dx:GridViewToolbarItem>
                                            <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                            <dx:GridViewToolbarItem Command="Delete" Text="Remove" BeginGroup="true" DisplayMode="ImageWithText" />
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
                                <Columns>
                                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataComboBoxColumn FieldName="CATEGORY_ID!Key" VisibleIndex="1">
                                        <PropertiesComboBox DataSourceID="XpoDataSourceCategory" ValueField="ID" TextField="CATEGORY_NAME"></PropertiesComboBox>
                                    </dx:GridViewDataComboBoxColumn>
                                    <dx:GridViewDataTextColumn FieldName="QUESTION_W" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="QUESTION_DESC" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataSpinEditColumn FieldName="POINTS" VisibleIndex="4">
                                        <PropertiesSpinEdit MinValue="1" MaxValue="100"></PropertiesSpinEdit>
                                    </dx:GridViewDataSpinEditColumn>
                                    <dx:GridViewDataBinaryImageColumn FieldName="QUESTION_IMAGE" EditFormSettings-Visible="True" Visible="false" VisibleIndex="4">
                                        <PropertiesBinaryImage ImageHeight="400" ImageWidth="400">
                                            <EditingSettings Enabled="true"></EditingSettings>
                                        </PropertiesBinaryImage>
                                    </dx:GridViewDataBinaryImageColumn>
                                    <dx:GridViewDataDateColumn FieldName="UP_BY_DATE" Visible="false" VisibleIndex="5"></dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false" VisibleIndex="7"></dx:GridViewDataDateColumn>
                                    <dx:GridViewDataTextColumn FieldName="OptimisticLockFieldInDataLayer" Visible="false"></dx:GridViewDataTextColumn>
                                </Columns>

                            </dx:ASPxGridView>

                        </div>



                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
        </TabPages>
    </dx:ASPxPageControl>
</div>



<dx:XpoDataSource runat="server" DefaultSorting="" TypeName="BI_EXAM.Models.EXAM_Q_GROUP" ID="XpoDataSource1" Criteria="EXAM_ID = ?param1"></dx:XpoDataSource>

<dx:XpoDataSource runat="server" DefaultSorting="" TypeName="BI_EXAM.Models.EXAM_Q_CATEGORY" ID="XpoDataSourceCategory"></dx:XpoDataSource>

<%-- MULTIPLE CHOICE --%>

<dx:XpoDataSource runat="server" DefaultSorting="" TypeName="BI_EXAM.Models.EXAM_MC_QUESTIONS" ID="XpoDataSourceMCQuestions" Criteria="GROUP_QUESTION_ID = ?param1">
    <CriteriaParameters>
        <asp:ControlParameter ControlID="ASPxTextBoxGroupId" PropertyName="Text" Name="param1" />
    </CriteriaParameters>
</dx:XpoDataSource>

<dx:XpoDataSource runat="server" DefaultSorting="" TypeName="BI_EXAM.Models.EXAM_M_MC_QUESTIONS" ID="XpoDataSourceMCQuestionsM" Criteria="ANSWER_ID is not null"></dx:XpoDataSource>


<%-- EXACT --%>


<dx:XpoDataSource runat="server" DefaultSorting="" TypeName="BI_EXAM.Models.EXAM_M_EXACT_QUESTIONS" ID="XpoDataSourceExactQuestionsM"></dx:XpoDataSource>


<dx:XpoDataSource runat="server" DefaultSorting="" TypeName="BI_EXAM.Models.EXAM_EXACT_QUESTIONS" ID="XpoDataSourceExactQuestions" Criteria="GROUP_QUESTION_ID = ?param1">
    <CriteriaParameters>
        <asp:ControlParameter ControlID="ASPxTextBoxGroupId" PropertyName="Text" Name="param1" />
    </CriteriaParameters>
</dx:XpoDataSource>



<%-- ESSAY --%>

<dx:XpoDataSource runat="server" DefaultSorting="" TypeName="BI_EXAM.Models.EXAM_ESSAY_QUESTIONS" ID="XpoDataSourceEssayQuestions" Criteria="GROUP_QUESTION_ID = ?param1">
    <CriteriaParameters>
        <asp:ControlParameter ControlID="ASPxTextBoxGroupId" PropertyName="Text" Name="param1" />
    </CriteriaParameters>
</dx:XpoDataSource>

<dx:XpoDataSource runat="server" DefaultSorting="" TypeName="BI_EXAM.Models.EXAM_M_ESSAY_QUESTIONS" ID="XpoDataSourceEssayQuestionsM"></dx:XpoDataSource>
