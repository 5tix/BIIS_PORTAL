<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="manage-questionaires.aspx.cs" Inherits="BIIS_PORTAL.exam.manage_questionaires" %>

<%@ Register Assembly="DevExpress.Xpo.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Xpo" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <style>
        #ctl00_navTop, .page-footer {
            display: none;
        }

        body {
            background: transparent;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <script>

        var module;

        function ToolbarClick(s, e) {

            if (e.item.name != 'ManageQuestions')
                return;

            ASPxGridView1.GetSelectedFieldValues('ID;GROUP_NAME;GROUP_TYPE', OnGetSelectedFieldValues);
        }


        function OnGetSelectedFieldValues(values) {

            if (values.length == 0) {
                alert('Select Group');
                return;
            }

            module = values;

            var tab = AspxPageControl1.GetTab(1);
            tab.SetVisible(true);
            tab.SetText(module[0][1] + ' (' + module[0][2] + ')');
            AspxPageControl1.SetActiveTabIndex(1);
            OpenPageInSplitter(values[0][0]);
        }

        function AspxPageControl1_ActiveTabChanged(s, e) {
            var index = e.tab.index;

            if (index == 0) {
                AspxPageControl1.GetTab(1).SetVisible(false);
                ClearSplitter();
                return;
            }
        }

        function OpenPageInSplitter(id) {

            var splitterPane = ASPxSplitter1.GetPaneByName('SplitterPane1');
            var groupType = module[0][2];

            if (groupType == "MULTIPLE CHOICE") {
                splitterPane.SetContentUrl('manage-exam-add-mc.aspx?groupId=' + id);
            } else if (groupType == "EXACT") {
                splitterPane.SetContentUrl('manage-exam-add-exact.aspx?groupId=' + id);
            } else if (groupType == "ESSAY") {
                splitterPane.SetContentUrl('manage-exam-add-essay.aspx?groupId=' + id);
            }

            splitterPane.RefreshContentUrl();
        }

        function ClearSplitter() {
            var splitterPane = ASPxSplitter1.GetPaneByName('SplitterPane1');
            splitterPane.SetContentUrl(null);
            splitterPane.RefreshContentUrl();
        }


    </script>
    <div class="container">
        <div class="row">
            <div class="col s12">
                <dx:ASPxPageControl runat="server" ID="AspxPageControl1" ClientInstanceName="AspxPageControl1" Width="100%">
                    <ClientSideEvents ActiveTabChanged="function(s,e) { AspxPageControl1_ActiveTabChanged(s,e);  }" />
                    <TabPages>
                        <dx:TabPage Text="Group">
                            <ContentCollection>
                                <dx:ContentControl>

                                    <dx:ASPxGridView ID="ASPxGridView1" runat="server" Width="100%" ClientInstanceName="ASPxGridView1" DataSourceID="XpoDataSource1" AutoGenerateColumns="False" KeyFieldName="ID" SettingsBehavior-AllowSelectByRowClick="true" OnRowInserting="ASPxGridView1_RowInserting" OnCellEditorInitialize="ASPxGridView1_CellEditorInitialize">
                                        <ClientSideEvents CallbackError="function(s,e) { alert(e.message); e.handled = true; }" />
                                        <ClientSideEvents ToolbarItemClick="function(s,e){ ToolbarClick(s,e); }" />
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
                                            <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="EXAM_ID!Key" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="GROUP_NAME" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="GROUP_DESC" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataComboBoxColumn FieldName="GROUP_TYPE" VisibleIndex="3">
                                                <PropertiesComboBox>
                                                    <Items>
                                                        <dx:ListEditItem Value="ESSAY" Text="ESSAY" />
                                                        <dx:ListEditItem Value="EXACT" Text="EXACT" />
                                                        <dx:ListEditItem Value="MULTIPLE CHOICE" Text="MULTIPLE CHOICE" />
                                                    </Items>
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
                                            <dx:GridViewToolbar   Visible="true">
                                                <Items>
                                                    <dx:GridViewToolbarItem>
                                                        <Template>
                                                            <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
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
                        <dx:TabPage Text="Modules" ClientVisible="false">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxSplitter ID="ASPxSplitter1" runat="server" Width="100%" Height="800" ClientInstanceName="ASPxSplitter1" BackColor="Transparent">
                                        <Panes>
                                            <dx:SplitterPane AutoWidth="true" AutoHeight="false" Name="SplitterPane1" ContentUrl="about:blank" ScrollBars="Auto">
                                                <PaneStyle Border-BorderWidth="0" BackColor="Transparent"></PaneStyle>
                                            </dx:SplitterPane>
                                        </Panes>
                                    </dx:ASPxSplitter>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                    </TabPages>
                </dx:ASPxPageControl>
            </div>
        </div>
    </div>














    <dx:XpoDataSource runat="server" DefaultSorting="" TypeName="BI_EXAM.Models.EXAM_Q_GROUP" ID="XpoDataSource1" Criteria="EXAM_ID = ?param1">
        <CriteriaParameters>
            <asp:QueryStringParameter Name="param1" QueryStringField="id" />
        </CriteriaParameters>
    </dx:XpoDataSource>


</asp:Content>
