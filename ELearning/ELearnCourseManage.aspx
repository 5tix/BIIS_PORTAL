<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ELearnCourseManage.aspx.cs" Inherits="BIIS_PORTAL.ELearning.ELearnCourseManage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

    <script type="text/javascript">
        function OnCourseChange() {
            _CourseDesignation.Refresh();
        }
        function OnCourseRequisiteChange() {
            _CourseRequisiteGrid.Refresh();
        }
        function OnCourseNatureChange() {
            _CourseNatureGrid.Refresh();
        }
        function OnCoursePresentChange() {
            _CoursePresentOffice.Refresh();
        }
        function onDivClusterInit(s, e) {
            s.InsertItem(0, 'NONE', 'NONE', 'NONE');
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container">
        <div class="row">
            <div class="col s12 m12 l12">
                <dx:ASPxPageControl ID="UserPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" TabPosition="Left" ActiveTabIndex="0" EnableHierarchyRecreation="True" Paddings-PaddingTop="33px" EnableTabScrolling="true">
                    <TabPages>
                        <dx:TabPage Text="DESIGNATION">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <div class="row">
                                        <div class="col s12 m12 l12">
                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout1" CssClass="formLayout">
                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
                                                <Items>

                                                    <dx:LayoutItem Caption="Course List" CaptionStyle-Font-Size="Medium" Width="30%" CaptionSettings-Location="Top">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxComboBox ID="_CourseSearch" ClientInstanceName="_CourseSearch" runat="server" TextField="COURSE_NAME" ValueField="COURSE_NAME" DataSourceID="_CourseSearchSQL" OnTextChanged="_CourseSearch_TextChanged">
                                                                    <ClientSideEvents SelectedIndexChanged="OnCourseChange" />
                                                                </dx:ASPxComboBox>

                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>

                                                        <Paddings PaddingBottom="10px"></Paddings>

                                                        <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxGridView Width="100%" ID="_CourseDesignation" ClientInstanceName="_CourseDesignation" runat="server" DataSourceID="_CoursePlantillaSQL" KeyFieldName="ID" OnBeforePerformDataSelect="_CourseRequirement_BeforePerformDataSelect" OnRowInserting="_CourseRequirement_RowInserting" AutoGenerateColumns="False">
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
                                                                        <dx:GridViewCommandColumn Caption="ACTION" ShowEditButton="True" VisibleIndex="10" ShowDeleteButton="True" Width="20%"></dx:GridViewCommandColumn>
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
                                                                                <dx:GridViewToolbarItem Command="New" Text="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" ConfirmDelete="true" />
                                                                    <Columns>

                                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="1">
                                                                        </dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataComboBoxColumn FieldName="PLANTILLA" Caption="DESIGNATION" VisibleIndex="0" PropertiesComboBox-DataSourceID="_PlantillaSQL" PropertiesComboBox-TextField="PLANTILLA" PropertiesComboBox-ValueField="PLANTILLA">
                                                                            <EditFormSettings Visible="true" />
                                                                            <PropertiesComboBox ValidationSettings-RequiredField-IsRequired="true" ValidationSettings-RequiredField-ErrorText="Activity Designation Required" ClientSideEvents-Init="onDivClusterInit"></PropertiesComboBox>
                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                        </dx:GridViewDataComboBoxColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="COURSE_PLANTILLA_ID" Visible="false" VisibleIndex="3"></dx:GridViewDataTextColumn>

                                                                        <dx:GridViewDataTextColumn FieldName="COURSE_ID" Visible="false" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="UPLOADER_NAME" Visible="false" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="UPLOADER_ID" Visible="false" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="UPLOAD_DATE" Visible="false" VisibleIndex="5"></dx:GridViewDataTextColumn>

                                                                    </Columns>
                                                                </dx:ASPxGridView>

                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>

                                                        <Paddings PaddingBottom="10px"></Paddings>

                                                        <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                    </dx:LayoutItem>


                                                </Items>
                                            </dx:ASPxFormLayout>
                                        </div>


                                    </div>


                                </dx:ContentControl>
                            </ContentCollection>

                        </dx:TabPage>

                        <dx:TabPage Text="PRESENT OFFICE">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <div class="row">
                                        <div class="col s12 m12 l12">
                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout4" CssClass="formLayout">
                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />

                                                <Items>
                                                    <dx:LayoutItem Caption="Course List" CaptionStyle-Font-Size="Medium" Width="30%" CaptionSettings-Location="Top">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxComboBox ID="_CoursePresent" ClientInstanceName="_CoursePresent" runat="server" TextField="COURSE_NAME" ValueField="COURSE_NAME" DataSourceID="_CourseSearchSQL">
                                                                    <ClientSideEvents SelectedIndexChanged="OnCoursePresentChange" />
                                                                </dx:ASPxComboBox>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>

                                                        <Paddings PaddingBottom="10px"></Paddings>

                                                        <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxGridView Width="100%" ID="_CoursePresentOffice" ClientInstanceName="_CoursePresentOffice" runat="server" AutoGenerateColumns="false" DataSourceID="_learnPresentofficeSQL" OnBeforePerformDataSelect="_CoursePresentOffice_BeforePerformDataSelect" KeyFieldName="ID" OnRowInserting="_CoursePresentOffice_RowInserting">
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

                                                                    <SettingsSearchPanel CustomEditorID="txtSearchRequisite" Delay="1000" />




                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="COURSE_ID" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="DIV_CLUSID" Visible="false" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataComboBoxColumn FieldName="DIV_CLUS_NAME" Caption="DIVISION CLUSTER" VisibleIndex="1" PropertiesComboBox-DataSourceID="_DivisionSQL" PropertiesComboBox-TextField="CLUSTER_NAME" PropertiesComboBox-ValueField="CLUSTER_NAME">
                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                            <PropertiesComboBox ValidationSettings-RequiredField-IsRequired="true" ValidationSettings-RequiredField-ErrorText="Activity Devision Required"></PropertiesComboBox>
                                                                        </dx:GridViewDataComboBoxColumn>


                                                                        <dx:GridViewDataTextColumn FieldName="UPLOADER_NAME" Visible="false" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="UPLOADER_ID" Visible="false" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="UPLOAD_DATE" Visible="false" VisibleIndex="6"></dx:GridViewDataDateColumn>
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
                                                                                        <dx:ASPxButtonEdit ID="txtSearchRequisite" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                        </dx:ASPxButtonEdit>
                                                                                    </Template>

                                                                                </dx:GridViewToolbarItem>
                                                                                <dx:GridViewToolbarItem Command="New" Text="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" ConfirmDelete="true" />

                                                                    <Columns>
                                                                        <dx:GridViewCommandColumn Caption="ACTION" ShowEditButton="True" VisibleIndex="10" ShowDeleteButton="True" Width="20%"></dx:GridViewCommandColumn>
                                                                    </Columns>


                                                                </dx:ASPxGridView>

                                                                <asp:SqlDataSource runat="server" ID="_DivisionSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand='SELECT "ID", "CLUSTER_NAME", "CLUSTER_ABBR" FROM "DIVISION_CLUSTER"'></asp:SqlDataSource>


                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>

                                                        <Paddings PaddingBottom="10px"></Paddings>

                                                        <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                    </dx:LayoutItem>


                                                </Items>
                                            </dx:ASPxFormLayout>

                                        </div>
                                    </div>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="NATURE OF APPOINTMENT">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <div class="row">
                                        <div class="col s12 m12 l12">
                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout3" CssClass="formLayout">
                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />

                                                <Items>
                                                    <dx:LayoutItem Caption="Course List" CaptionStyle-Font-Size="Medium" Width="30%" CaptionSettings-Location="Top">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxComboBox ID="_CourseNature" ClientInstanceName="_CourseNature" runat="server" TextField="COURSE_NAME" ValueField="COURSE_NAME" DataSourceID="_CourseSearchSQL">
                                                                    <ClientSideEvents SelectedIndexChanged="OnCourseNatureChange" />
                                                                </dx:ASPxComboBox>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>

                                                        <Paddings PaddingBottom="10px"></Paddings>

                                                        <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxGridView Width="100%" ID="_CourseNatureGrid" ClientInstanceName="_CourseNatureGrid" runat="server" AutoGenerateColumns="false" DataSourceID="_learnNatureSQL" KeyFieldName="ID" OnBeforePerformDataSelect="_CourseNatureGrid_BeforePerformDataSelect" OnRowInserting="_CourseNatureGrid_RowInserting">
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

                                                                    <SettingsSearchPanel CustomEditorID="txtSearchNature" Delay="1000" />




                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="COURSE_ID" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="NATURE_ID" Visible="false" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataComboBoxColumn FieldName="NATURE_NAME" Caption="NATURE OF APPOINTMENT" VisibleIndex="1" PropertiesComboBox-DataSourceID="_NatureSQL" PropertiesComboBox-TextField="NATURE_APPOINT" PropertiesComboBox-ValueField="NATURE_APPOINT">
                                                                            <PropertiesComboBox ValidationSettings-RequiredField-IsRequired="true" ValidationSettings-RequiredField-ErrorText="Nature Of Appointment Required" ClientSideEvents-Init="onDivClusterInit"></PropertiesComboBox>
                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                        </dx:GridViewDataComboBoxColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="UPLOADER_NAME" Visible="false" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="UPLOADER_ID" Visible="false" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="UPLOAD_DATE" Visible="false" VisibleIndex="6"></dx:GridViewDataTextColumn>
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
                                                                                        <dx:ASPxButtonEdit ID="txtSearchNature" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                        </dx:ASPxButtonEdit>
                                                                                    </Template>

                                                                                </dx:GridViewToolbarItem>
                                                                                <dx:GridViewToolbarItem Command="New" Text="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" ConfirmDelete="true" />

                                                                    <Columns>
                                                                        <dx:GridViewCommandColumn Caption="ACTION" ShowEditButton="True" VisibleIndex="10" ShowDeleteButton="True" Width="20%"></dx:GridViewCommandColumn>
                                                                    </Columns>


                                                                </dx:ASPxGridView>

                                                                <asp:SqlDataSource runat="server" ID="_NatureSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand='SELECT "ID", "NATURE_APPOINT" FROM "LK_NATURE_APPOINT"'></asp:SqlDataSource>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>

                                                        <Paddings PaddingBottom="10px"></Paddings>

                                                        <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                    </dx:LayoutItem>


                                                </Items>
                                            </dx:ASPxFormLayout>

                                        </div>
                                    </div>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="PRE-REQUISITE">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <div class="row">
                                        <div class="col s12 m12 l12">
                                            <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout2" CssClass="formLayout">
                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />

                                                <Items>
                                                    <dx:LayoutItem Caption="Requisite Course" CaptionStyle-Font-Size="Medium" Width="30%" CaptionSettings-Location="Top">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxComboBox ID="_CourseRequisite" ClientInstanceName="_CourseRequisite" runat="server" TextField="COURSE_NAME" ValueField="COURSE_NAME" DataSourceID="_CourseSearchSQL" OnTextChanged="_CourseRequisite_TextChanged">
                                                                    <ClientSideEvents SelectedIndexChanged="OnCourseRequisiteChange" />
                                                                </dx:ASPxComboBox>

                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>

                                                        <Paddings PaddingBottom="10px"></Paddings>

                                                        <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxGridView Width="100%" ID="_CourseRequisiteGrid" ClientInstanceName="_CourseRequisiteGrid" runat="server" DataSourceID="_CourseRequisiteSQL" AutoGenerateColumns="false" KeyFieldName="ID" OnBeforePerformDataSelect="_CourseRequisiteGrid_BeforePerformDataSelect" OnRowInserting="_CourseRequisiteGrid_RowInserting" OnHtmlDataCellPrepared="_CourseRequisiteGrid_HtmlDataCellPrepared" OnRowUpdating="_CourseRequisiteGrid_RowUpdating">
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

                                                                    <SettingsSearchPanel CustomEditorID="txtSearchRequisite1" Delay="1000" />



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
                                                                                        <dx:ASPxButtonEdit ID="txtSearchRequisite1" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                        </dx:ASPxButtonEdit>
                                                                                    </Template>

                                                                                </dx:GridViewToolbarItem>
                                                                                <dx:GridViewToolbarItem Command="New" Text="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                                <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                            </Items>
                                                                        </dx:GridViewToolbar>
                                                                    </Toolbars>
                                                                    <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" ConfirmDelete="true" />

                                                                    <Columns>
                                                                        <dx:GridViewCommandColumn Caption="ACTION" ShowEditButton="True" VisibleIndex="10" ShowDeleteButton="True" Width="20%"></dx:GridViewCommandColumn>
                                                                    </Columns>
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="0" Visible="false"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="COURSE_REQUISITE_ID" VisibleIndex="1" Visible="false"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataComboBoxColumn FieldName="COURSE_NAME" Caption="COURSE PRE-REQUISITES" VisibleIndex="2" PropertiesComboBox-DataSourceID="_CourseRequisiteGridSQl" PropertiesComboBox-TextField="COURSE_NAME" PropertiesComboBox-ValueField="COURSE_NAME">
                                                                            <PropertiesComboBox ValidationSettings-RequiredField-IsRequired="true" ValidationSettings-RequiredField-ErrorText="Activity Pre-Requisite Required"></PropertiesComboBox>
                                                                        </dx:GridViewDataComboBoxColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="COURSE_ID" VisibleIndex="3" Visible="false"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="UPLOADER_NAME" VisibleIndex="3" Visible="false"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="UPLOADER_ID" VisibleIndex="4" Visible="false"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataDateColumn FieldName="UPLOAD_DATE" VisibleIndex="5" Visible="false"></dx:GridViewDataDateColumn>

                                                                    </Columns>

                                                                </dx:ASPxGridView>


                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>

                                                        <Paddings PaddingBottom="10px"></Paddings>

                                                        <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                    </dx:LayoutItem>


                                                </Items>
                                            </dx:ASPxFormLayout>

                                        </div>
                                    </div>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>

                    </TabPages>
                </dx:ASPxPageControl>

            </div>
        </div>
    </div>

    <asp:SqlDataSource runat="server" ID="_CoursePlantillaSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'
        InsertCommand='INSERT INTO "COURSE_DESIGNATION" ("ID", "COURSE_ID","COURSE_PLANTILLA_ID","PLANTILLA","PLANTILLA_ID","UPLOADER_NAME","UPLOADER_ID","UPLOAD_DATE") VALUES (:ID,:COURSE_ID,:COURSE_PLANTILLA_ID,:PLANTILLA,:PLANTILLA_ID,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)'
        UpdateCommand='UPDATE "COURSE_DESIGNATION" SET "PLANTILLA" = :PLANTILLA WHERE "ID" = :ID'
        SelectCommand='SELECT * FROM "COURSE_DESIGNATION" WHERE ("COURSE_ID" = :COURSE_ID)' DeleteCommand="DELETE FROM COURSE_DESIGNATION WHERE (ID = :ID)">
        <DeleteParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </DeleteParameters>
        <SelectParameters>
            <asp:SessionParameter SessionField="COURSE_ID" Name="COURSE_ID" Type="String"></asp:SessionParameter>
        </SelectParameters>
        <InsertParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSE_PLANTILLA_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="PLANTILLA" Type="String"></asp:Parameter>
            <asp:Parameter Name="PLANTILLA_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOADER_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOADER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOAD_DATE" Type="DateTime"></asp:Parameter>
        </InsertParameters>

        <UpdateParameters>
            <asp:Parameter Name="PLANTILLA" Type="String"></asp:Parameter>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="_PlantillaSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>'
        ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'
        SelectCommand="SELECT PLANTILLA, ID FROM LK_PLANTILLA WHERE (NOT EXISTS (SELECT PLANTILLA FROM COURSE_DESIGNATION WHERE (LK_PLANTILLA.ID = PLANTILLA_ID) AND (COURSE_ID = :COURSE_ID_PLANTILLA)))">

        <SelectParameters>
            <asp:SessionParameter SessionField="COURSE_ID_PLANTILLA" Name="COURSE_ID_PLANTILLA"></asp:SessionParameter>
        </SelectParameters>

    </asp:SqlDataSource>


    <asp:SqlDataSource runat="server" ID="_CourseSearchSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>'
        ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'
        SelectCommand='SELECT "COURSE_NAME", "ID" FROM "ELEARNING_MAIN"'></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="_CourseRequisiteSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'
        UpdateCommand='UPDATE "COURSE_REQUISITE" SET "COURSE_NAME" = :COURSE_NAME WHERE "ID" = :ID'
        SelectCommand='SELECT * FROM "COURSE_REQUISITE" WHERE ("COURSE_REQUISITE_ID" = :COURSE_REQUISITE)'
        InsertCommand='INSERT INTO "COURSE_REQUISITE" ("ID", "COURSE_REQUISITE_ID","COURSE_NAME","COURSE_ID","UPLOADER_NAME","UPLOADER_ID","UPLOAD_DATE") VALUES (:ID,:COURSE_REQUISITE_ID,:COURSE_NAME,:COURSE_ID,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)'
        DeleteCommand="DELETE FROM COURSE_REQUISITE WHERE (ID = :ID)">

        <DeleteParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </DeleteParameters>
        <SelectParameters>
            <asp:SessionParameter SessionField="COURSE_REQUISITE" Name="COURSE_REQUISITE" Type="String"></asp:SessionParameter>
        </SelectParameters>

        <InsertParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSE_REQUISITE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSE_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOADER_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOADER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOAD_DATE" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="COURSE_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="_learnNatureSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'
        UpdateCommand='UPDATE "COURSE_NATURE" SET "NATURE_NAME" = :NATURE_NAME WHERE "ID" = :ID'
        InsertCommand='INSERT INTO "COURSE_NATURE" ("ID", "COURSE_ID","NATURE_ID","NATURE_NAME","UPLOADER_NAME","UPLOADER_ID","UPLOAD_DATE") VALUES (:ID,:COURSE_ID,:NATURE_ID,:NATURE_NAME,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)'
        SelectCommand="SELECT * FROM COURSE_NATURE WHERE (COURSE_ID = :COURSE_ID)" DeleteCommand="DELETE FROM COURSE_NATURE WHERE (ID = :ID)">

        <DeleteParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </DeleteParameters>
        <SelectParameters>
            <asp:SessionParameter SessionField="NATURE_COURSE_ID" Name="COURSE_ID"></asp:SessionParameter>
        </SelectParameters>
        <InsertParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="NATURE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="NATURE_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOADER_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOADER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOAD_DATE" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="NATURE_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="_learnPresentofficeSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'
        InsertCommand='INSERT INTO "COURSE_DIV_CLUS" ("ID", "COURSE_ID","DIV_CLUSID","DIV_CLUS_NAME","UPLOADER_NAME","UPLOADER_ID","UPLOAD_DATE") VALUES (:ID,:COURSE_ID,:DIV_CLUSID,:DIV_CLUS_NAME,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)'
        SelectCommand="SELECT * FROM COURSE_DIV_CLUS WHERE (COURSE_ID = :COURSE_ID)" DeleteCommand="DELETE FROM COURSE_DIV_CLUS WHERE (ID = :ID)">
        <DeleteParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </DeleteParameters>
        <SelectParameters>
            <asp:SessionParameter SessionField="DIV_CLUSID" Name="COURSE_ID"></asp:SessionParameter>
        </SelectParameters>
        <InsertParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="DIV_CLUSID" Type="String"></asp:Parameter>
            <asp:Parameter Name="DIV_CLUS_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOADER_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOADER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOAD_DATE" Type="DateTime"></asp:Parameter>
        </InsertParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="_CourseRequisiteGridSQl" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'
        SelectCommand="SELECT ID, COURSE_NAME, COURSE_DESC, COURSE_CODE, DESIGNATION, COURSE_PLANTILLA, COURSE_REQUISITE, UPLOADER_ID, UPLOAD_DATE, UPLOADER_NAME FROM ELEARNING_MAIN WHERE (COURSE_NAME <> :COURSE_NAME) AND (NOT EXISTS (SELECT ELEARNING_MAIN_1.ID, COURSE_REQUISITE.ID AS EXPR2, COURSE_REQUISITE.COURSE_REQUISITE_ID AS EXPR1 FROM ELEARNING_MAIN ELEARNING_MAIN_1, COURSE_REQUISITE WHERE (ELEARNING_MAIN.ID = COURSE_REQUISITE.COURSE_ID) AND (COURSE_REQUISITE.COURSE_REQUISITE_ID = :COURSE_REQUISITE)))">
        <SelectParameters>
            <asp:SessionParameter SessionField="COURSE_NAME" Name="COURSE_NAME" Type="String"></asp:SessionParameter>
            <asp:SessionParameter SessionField="COURSE_REQUISITEGRID_ID" Name="COURSE_REQUISITE"></asp:SessionParameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <%--<script type="text/javascript" src="/ELearning/js/materialize.min.js"></script>--%>
</asp:Content>
