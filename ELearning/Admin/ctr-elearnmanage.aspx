<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ctr-elearnmanage.aspx.cs" Inherits="BIIS_PORTAL.ELearning.Admin.ctr_elearnmanage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function ongridlearncallback() {
            _CourseSearch.PerformCallback();
        }
        function OnCourseChange() {
            _coursetopic.Refresh();
            _CourseModuleSearch.PerformCallback();
        }
        function OnModuleChange() {
            _coursemodule.Refresh();
        }
        function OnCourseModuleChange() {
            _TopicSearch.PerformCallback();
        }
        function OnFileUploadComplete(s, e) {
            M.toast({ html: 'UPLOAD COMPLETE', displayLength: 7000 });
            $('#success_message_File').html("FileUpLoad Complete");
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container">
        <div class="row">
            <div class="col s12">
                <dx:ASPxPageControl ID="UserPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" TabPosition="Left" ActiveTabIndex="0" EnableHierarchyRecreation="True" Paddings-PaddingTop="33px" EnableTabScrolling="true">
                    <TabPages>
                        <dx:TabPage Text="Activity Name">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView ID="_learnmain" ClientInstanceName="_learnmain" runat="server" AutoGenerateColumns="False" DataSourceID="_learnmainSQL" KeyFieldName="ID" OnRowInserting="_learnmain_RowInserting" OnRowUpdating="_learnmain_RowUpdating" Width="100%">
                                        <ClientSideEvents EndCallback="ongridlearncallback" />
                                        <SettingsPopup>
                                            <HeaderFilter Height="350" Width="250" />
                                        </SettingsPopup>
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                        <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="COURSE_NAME" Caption="Activity Name" VisibleIndex="1">
                                                <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true" ValidationSettings-RequiredField-ErrorText="Activity Name Required"></PropertiesTextEdit>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="COURSE_DESC" Caption="Activity Description" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="COURSE_CODE" Caption="Activity Code" VisibleIndex="3">
                                                <EditFormSettings Visible="False" />
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn Visible="false" FieldName="FILE_ATTACHMENT" Caption="File Attactment">
                                                <EditFormSettings Visible="True" VisibleIndex="4" />
                                                <EditItemTemplate>
                                                    <dx:ASPxUploadControl ID="ElearningMainFile" ClientInstanceName="ElearningMainFile" runat="server" AutoStartUpload="true" UploadMode="Auto" AdvancedModeSettings-EnableMultiSelect="false" Width="50%" ShowProgressPanel="true" OnFileUploadComplete="ElearningMainFile_FileUploadComplete">
                                                        <ClientSideEvents FileUploadComplete="OnFileUploadComplete" />
                                                        <AdvancedModeSettings EnableMultiSelect="false" EnableFileList="false" EnableDragAndDrop="True" />
                                                        <ValidationSettings
                                                            AllowedFileExtensions=".mp4,.jpg,.jpeg ,.png,.gif" NotAllowedFileExtensionErrorText="Please upload only PDF/MP4/MP3 file.">
                                                        </ValidationSettings>
                                                    </dx:ASPxUploadControl>

                                                </EditItemTemplate>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="COURSE_PLANTILLA" Visible="false" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="COURSE_REQUISITE" Visible="false" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="UPLOADER_ID" Visible="false" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="UPLOAD_DATE" Visible="false" VisibleIndex="8"></dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="UPLOADER_NAME" Visible="false" VisibleIndex="9"></dx:GridViewDataTextColumn>
                                        </Columns>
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
                                        <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />
                                    </dx:ASPxGridView>


                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="Activity Module">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout1" CssClass="formLayout">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
                                        <Items>
                                            <dx:LayoutItem Caption="Activity List" CaptionStyle-Font-Size="Medium" Width="33%" CaptionSettings-Location="Top">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxComboBox ID="_CourseSearch" ClientInstanceName="_CourseSearch" runat="server" TextField="COURSE_NAME" ValueField="COURSE_NAME" DataSourceID="_CourseNameSearchSQL" OnTextChanged="_CourseSearch_TextChanged" EnableCallbackMode="true" OnCallback="_CourseSearch_Callback">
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
                                                        <dx:ASPxGridView ID="_coursetopic" ClientInstanceName="_coursetopic" runat="server" DataSourceID="_learntopicSQL" AutoGenerateColumns="False" OnBeforePerformDataSelect="_coursetopic_BeforePerformDataSelect" KeyFieldName="ID" OnRowInserting="_coursetopic_RowInserting" Width="100%">
                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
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

                                                            <SettingsSearchPanel CustomEditorID="txtTopicSearch" Delay="1000" />
                                                            <Columns>
                                                                <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="COURSE_ID" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="TOPIC_NAME" Caption="Module Name" VisibleIndex="2">
                                                                    <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true" ValidationSettings-RequiredField-ErrorText="Activity Name Required"></PropertiesTextEdit>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="TOPIC_DESC" Caption="Module Description" VisibleIndex="3"></dx:GridViewDataTextColumn>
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
                                                                                <dx:ASPxButtonEdit ID="txtTopicSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                </dx:ASPxButtonEdit>
                                                                            </Template>

                                                                        </dx:GridViewToolbarItem>
                                                                        <dx:GridViewToolbarItem Command="New" Text="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                        <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                    </Items>
                                                                </dx:GridViewToolbar>
                                                            </Toolbars>
                                                            <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />

                                                        </dx:ASPxGridView>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                                <Paddings PaddingBottom="10px"></Paddings>
                                                <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:ASPxFormLayout>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <dx:TabPage Text="Activity Topic">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout2" CssClass="formLayout">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
                                        <Items>


                                            <dx:LayoutItem Caption="Activity List" CaptionStyle-Font-Size="Medium" Width="33%" CaptionSettings-Location="Top">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxComboBox ID="_CourseModuleSearch" ClientInstanceName="_CourseModuleSearch" runat="server" TextField="COURSE_NAME" ValueField="COURSE_NAME" DataSourceID="_CourseNameSearchSQL" OnTextChanged="_CourseSearch_TextChanged" EnableCallbackMode="true" OnCallback="_CourseModuleSearch_Callback" Width="100%">
                                                            <ClientSideEvents SelectedIndexChanged="OnCourseModuleChange" />
                                                        </dx:ASPxComboBox>

                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>

                                                <Paddings PaddingBottom="10px"></Paddings>

                                                <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Module List" CaptionStyle-Font-Size="Medium" Width="33%" CaptionSettings-Location="Top">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxComboBox ID="_TopicSearch" ClientInstanceName="_TopicSearch" runat="server" TextField="TOPIC_NAME" ValueField="TOPIC_NAME" DataSourceID="_TopicNameSearchSQL" OnTextChanged="_CourseSearch_TextChanged" OnCallback="_TopicSearch_Callback" EnableCallbackMode="true">
                                                            <ClientSideEvents SelectedIndexChanged="OnModuleChange" />
                                                        </dx:ASPxComboBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>

                                                <Paddings PaddingBottom="10px"></Paddings>

                                                <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem ShowCaption="False">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxGridView ID="_coursemodule" ClientInstanceName="_coursemodule" runat="server" DataSourceID="_learnmoduleSQL" AutoGenerateColumns="False" KeyFieldName="ID" OnBeforePerformDataSelect="_coursemodule_BeforePerformDataSelect" OnRowInserting="_coursemodule_RowInserting" OnRowUpdating="_coursemodule_RowUpdating">
                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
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

                                                            <SettingsSearchPanel CustomEditorID="txtModuleSearch" Delay="1000" />

                                                            <Columns>
                                                                <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="TOPIC_ID" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="TOPIC_DESC" Caption="Topic Name" VisibleIndex="2">
                                                                    <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true" ValidationSettings-RequiredField-ErrorText="Activity Name Required"></PropertiesTextEdit>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="TOPIC_DES" Caption="Topic Description" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn Visible="false" FieldName="FILE_ATTACHMENT" Caption="File Attactment">
                                                                    <EditFormSettings Visible="True" VisibleIndex="4" />
                                                                    <EditItemTemplate>
                                                                        <dx:ASPxUploadControl ID="ASPxUploadControl1" runat="server" AutoStartUpload="true" UploadMode="Auto" AdvancedModeSettings-EnableMultiSelect="false" Width="50%" OnFileUploadComplete="ASPxUploadControl1_FileUploadComplete" ShowProgressPanel="true">
                                                                            <ClientSideEvents FileUploadComplete="OnFileUploadComplete" />
                                                                            <AdvancedModeSettings EnableMultiSelect="false" EnableFileList="false" EnableDragAndDrop="True" />
                                                                            <ValidationSettings
                                                                                AllowedFileExtensions=".mp4, .pdf , .mp3" NotAllowedFileExtensionErrorText="Please upload only PDF/MP4/MP3 file.">
                                                                            </ValidationSettings>
                                                                        </dx:ASPxUploadControl>
                                                                    </EditItemTemplate>
                                                                </dx:GridViewDataTextColumn>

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
                                                                                <dx:ASPxButtonEdit ID="txtModuleSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
                                                                                </dx:ASPxButtonEdit>
                                                                            </Template>

                                                                        </dx:GridViewToolbarItem>
                                                                        <dx:GridViewToolbarItem Command="New" Text="New" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                        <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                                                                        <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                                    </Items>
                                                                </dx:GridViewToolbar>
                                                            </Toolbars>
                                                            <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />

                                                        </dx:ASPxGridView>

                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                                <Paddings PaddingBottom="10px"></Paddings>
                                                <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:ASPxFormLayout>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                    </TabPages>
                </dx:ASPxPageControl>
            </div>
        </div>
    </div>
    <asp:SqlDataSource runat="server" ID="_CourseNameSearchSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand='SELECT "COURSE_NAME" FROM "ELEARNING_MAIN"'></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="_TopicNameSearchSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand='SELECT "TOPIC_NAME", "COURSE_ID" FROM "LEARNING_SUB" WHERE ("COURSE_ID" = :COURSE_ID)'>
        <SelectParameters>
            <asp:SessionParameter SessionField="MODULE_ID" Name="COURSE_ID" Type="String"></asp:SessionParameter>
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="_learntopicSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'
        UpdateCommand='UPDATE "LEARNING_SUB" SET "TOPIC_NAME" = :TOPIC_NAME, "TOPIC_DESC" = :TOPIC_DESC WHERE "ID" = :ID'
        InsertCommand='INSERT INTO "LEARNING_SUB" ("ID", "COURSE_ID","TOPIC_NAME","TOPIC_DESC","UPLOADER_NAME","UPLOADER_ID","UPLOAD_DATE") VALUES (:ID,:COURSE_ID,:TOPIC_NAME,:TOPIC_DESC,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)'
        SelectCommand='SELECT * FROM "LEARNING_SUB" WHERE ("COURSE_ID" = :COURSE_ID)'>
        <SelectParameters>
            <asp:SessionParameter SessionField="COURSE_ID" Name="COURSE_ID" Type="String"></asp:SessionParameter>
        </SelectParameters>
        <InsertParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="TOPIC_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="TOPIC_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOADER_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOADER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOAD_DATE" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="TOPIC_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="TOPIC_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="_learnmainSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'
        UpdateCommand='UPDATE "ELEARNING_MAIN" SET "COURSE_NAME" = :COURSE_NAME, "COURSE_DESC" = :COURSE_DESC WHERE "ID" = :ID'
        InsertCommand='INSERT INTO "ELEARNING_MAIN" ("ID", "COURSE_NAME","COURSE_DESC","COURSE_CODE","COURSE_PLANTILLA","COURSE_REQUISITE","UPLOADER_ID","UPLOADER_NAME","UPLOAD_DATE") VALUES (:ID,:COURSE_NAME,:COURSE_DESC,:COURSE_CODE,:COURSE_PLANTILLA,:COURSE_REQUISITE,:UPLOADER_ID,:UPLOADER_NAME,:UPLOAD_DATE)'
        SelectCommand='SELECT * FROM "ELEARNING_MAIN"'>
        <InsertParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSE_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSE_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSE_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSE_PLANTILLA" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSE_REQUISITE" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOADER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOADER_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOAD_DATE" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="COURSE_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSE_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="_learnmoduleSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'
        UpdateCommand='UPDATE "LEARNING_SUB_TOPIC" SET "TOPIC_DESC" = :TOPIC_DESC, "TOPIC_DES" = :TOPIC_DES WHERE "ID" = :ID'
        InsertCommand='INSERT INTO "LEARNING_SUB_TOPIC" ("ID", "TOPIC_ID","TOPIC_DESC","TOPIC_DES","UPLOADER_NAME","UPLOADER_ID","UPLOAD_DATE") VALUES (:ID,:TOPIC_ID,:TOPIC_DESC,:TOPIC_DES,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)'
        SelectCommand="SELECT ID, TOPIC_ID, TOPIC_DESC, TOPIC_DES, UPLOADER_NAME, UPLOADER_ID, UPLOAD_DATE FROM LEARNING_SUB_TOPIC WHERE (TOPIC_ID = :TOPIC_ID)">
        <SelectParameters>
            <asp:SessionParameter SessionField="TOPIC_ID" Name="TOPIC_ID"></asp:SessionParameter>
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="TOPIC_DESC" Type="String"></asp:Parameter>
            <asp:Parameter Name="TOPIC_DES" Type="String"></asp:Parameter>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </UpdateParameters>
        <InsertParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="TOPIC_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="TOPIC_DESC" Type="String"></asp:Parameter>

            <asp:Parameter Name="TOPIC_DES" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOADER_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOADER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOAD_DATE" Type="DateTime"></asp:Parameter>
        </InsertParameters>
    </asp:SqlDataSource>
    <script type="text/javascript" src="/ELearning/js/materialize.min.js"></script>
</asp:Content>
