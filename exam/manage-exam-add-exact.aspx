<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-exam-add-exact.aspx.cs" Inherits="BIIS_PORTAL.exam.manage_exam_add_exact" %>

<%@ Register Assembly="DevExpress.Xpo.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Xpo" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style>
        #ctl00_navTop, .page-footer {
            display: none;
        }

        body {
            background: transparent;
        }

        .dxgvTable_MaterialCompact {
            border: none !important;
            box-shadow: none !important;
        }

        .dxgvPagerBottomPanel_MaterialCompact {
            border: none !important;
            box-shadow: none !important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <script>
        function ASPxGridView1_ToolbarItemClick(s, e) {

            if (e.item.name == 'AddQuestion') {
                var tab = AspxPageControl1.GetTab(1);
                tab.SetVisible(true);
                AspxPageControl1.SetActiveTabIndex(1);
            }
            else {
                return;
            }
        }

        function AspxPageControl1_ActiveTabChanged(s, e) {
            var index = e.tab.index;

            if (index == 0) {
                AspxPageControl1.GetTab(1).SetVisible(false);
                return;
            }
        }

        function ASPxGridView2_ToolbarItemClick(s, e) {
            s.PerformCallback();
        }


    </script>

    <div class="container">
        <div class="row">
            <div class="col s12">
                <dx:ASPxPageControl runat="server" ID="AspxPageControl1" ClientInstanceName="AspxPageControl1" Width="100%">
                    <ClientSideEvents ActiveTabChanged="function(s,e) { AspxPageControl1_ActiveTabChanged(s,e);  }" />

                    <TabPages>
                        <dx:TabPage Text="Manage Questions">
                            <ContentCollection>
                                <dx:ContentControl>

                                    <dx:ASPxGridView ID="ASPxGridView1" runat="server" Width="100%" ClientInstanceName="ASPxGridView1" DataSourceID="XpoDataSource1" AutoGenerateColumns="False" SettingsBehavior-AllowSelectByRowClick="true" KeyFieldName="ID">
                                        <ClientSideEvents CallbackError="function(s,e) { alert(e.message); e.handled = true; }" />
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
                                        <SettingsSearchPanel CustomEditorID="txtSearch" />



                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="ID" Visible="false" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="GROUP_QUESTION_ID!Key" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataComboBoxColumn FieldName="CATEGORY_ID!Key" EditFormSettings-Visible="false" VisibleIndex="2">
                                                <PropertiesComboBox DataSourceID="XpoDataSource3" ValueField="ID" TextField="CATEGORY_NAME"></PropertiesComboBox>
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
                                            <dx:GridViewToolbar   Visible="true">
                                                <Items>
                                                    <dx:GridViewToolbarItem>
                                                        <Template>
                                                            <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                        </Template>
                                                    </dx:GridViewToolbarItem>
                                                    <dx:GridViewToolbarItem Command="Custom" Name="AddQuestion" Text="Add Question" BeginGroup="true" DisplayMode="ImageWithText" />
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


                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="Select Question/s" ClientVisible="false">
                            <ContentCollection>
                                <dx:ContentControl>

                                    <dx:ASPxGridView ID="ASPxGridView2" runat="server" Width="100%" ClientInstanceName="ASPxGridView2" DataSourceID="XpoDataSource2" AutoGenerateColumns="False" SettingsBehavior-AllowSelectByRowClick="true" KeyFieldName="ID" OnCustomCallback="ASPxGridView2_CustomCallback">
                                        <ClientSideEvents ToolbarItemClick="function(s,e) { ASPxGridView2_ToolbarItemClick(s,e); }" />
                                        <ClientSideEvents EndCallback="function(s,e){ ASPxGridView1.Refresh(); AspxPageControl1.SetActiveTabIndex(0); }" />
                                        <Images>
                                            <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                        <Settings ColumnMinWidth="90" />
                                        <SettingsDataSecurity AllowDelete="false" AllowEdit="false" AllowInsert="false" />
                                        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <SettingsSearchPanel CustomEditorID="txtSearch" />

                                        <Columns>
                                            <dx:GridViewCommandColumn ShowSelectCheckbox="True" SelectAllCheckboxMode="Page" VisibleIndex="0"></dx:GridViewCommandColumn>
                                            <dx:GridViewDataTextColumn FieldName="ID" Visible="false" ReadOnly="True" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataComboBoxColumn FieldName="CATEGORY_ID!Key" VisibleIndex="2">
                                                <PropertiesComboBox DataSourceID="XpoDataSource3" ValueField="ID" TextField="CATEGORY_NAME"></PropertiesComboBox>
                                            </dx:GridViewDataComboBoxColumn>
                                            <dx:GridViewDataTextColumn FieldName="QUESTION_W" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="QUESTION_DESC" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ANSWER_W" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="UP_BY_USER_ID" Visible="false" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="UP_BY_DATE" Visible="false" VisibleIndex="6"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataDateColumn FieldName="DATE_CREATED" Visible="false" VisibleIndex="7"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="QUESTION_IMAGE" Visible="false" ReadOnly="True" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                        </Columns>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        </Styles>
                                        <Toolbars>
                                            <dx:GridViewToolbar   Visible="true">
                                                <Items>
                                                    <dx:GridViewToolbarItem>
                                                        <Template>
                                                            <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                        </Template>
                                                    </dx:GridViewToolbarItem>
                                                    <dx:GridViewToolbarItem Name="ManageAnswer" Command="Custom" Text="Confirm Selection" BeginGroup="true" DisplayMode="ImageWithText" />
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


    <dx:XpoDataSource runat="server" DefaultSorting="" TypeName="BI_EXAM.Models.EXAM_EXACT_QUESTIONS" ID="XpoDataSource1" Criteria="GROUP_QUESTION_ID = ?param1">
        <CriteriaParameters>
            <asp:QueryStringParameter QueryStringField="groupId" Name="param1" />
        </CriteriaParameters>
    </dx:XpoDataSource>

    <dx:XpoDataSource runat="server" DefaultSorting="" TypeName="BI_EXAM.Models.EXAM_M_EXACT_QUESTIONS" ID="XpoDataSource2"></dx:XpoDataSource>

    <dx:XpoDataSource runat="server" DefaultSorting="" TypeName="BI_EXAM.Models.EXAM_Q_CATEGORY" ID="XpoDataSource3"></dx:XpoDataSource>


</asp:Content>
