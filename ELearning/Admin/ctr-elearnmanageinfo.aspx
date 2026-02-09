<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ctr-elearnmanageinfo.aspx.cs" Inherits="BIIS_PORTAL.ELearning.Admin.ctr_elearnmanageinfo" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function OnCourseQuestionChange() {
            _CourseBatchGrid.Refresh();
        }
        function OnCourseChange() {
            _coursetopic.Refresh();
        }
        function OnFileUploadComplete() {
            M.toast({ html: 'UPLOAD COMPLETE', displayLength: 3000 });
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
                        <dx:TabPage Text="Activity Information">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout1" CssClass="formLayout">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
                                        <Items>
                                            <dx:LayoutItem Caption="Course List" CaptionStyle-Font-Size="Medium" Width="33%" CaptionSettings-Location="Top">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxComboBox ID="_CourseSearch" ClientInstanceName="_CourseSearch" runat="server" TextField="COURSE_NAME" ValueField="COURSE_NAME" DataSourceID="_CourseSearchSQL">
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
                                                        <dx:ASPxGridView ID="_coursetopic" ClientInstanceName="_coursetopic" runat="server" AutoGenerateColumns="False" DataSourceID="_learncourseinfoSQL" OnBeforePerformDataSelect="_coursetopic_BeforePerformDataSelect" KeyFieldName="ID" OnRowInserting="_coursetopic_RowInserting" OnRowUpdating="_coursetopic_RowUpdating" Width="100%">  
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

                                                            <SettingsSearchPanel CustomEditorID="txtTopicSearch" Delay="1000" />
                                                            <Columns>
                                                                <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="COURSE_ID" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>

                                                                <dx:GridViewDataTextColumn FieldName="SPEAKER" Caption="Resource Person" VisibleIndex="3">
                                                                    <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true">
                                                                    </PropertiesTextEdit>
                                                                </dx:GridViewDataTextColumn>

                                                                <dx:GridViewDataTextColumn FieldName="INFO" Caption="Instruction" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataComboBoxColumn FieldName="INTERACTIVITY" Caption="Interactivity" VisibleIndex="6">
                                                                    <EditFormSettings Visible="true" />
                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                    <PropertiesComboBox ValidationSettings-RequiredField-IsRequired="true">
                                                                        <Items>
                                                                            <dx:ListEditItem Text="INTERACTIVE" Value="1" />
                                                                            <dx:ListEditItem Text="NON-INTERACTIVE" Value="2" />
                                                                        </Items>
                                                                    </PropertiesComboBox>
                                                                </dx:GridViewDataComboBoxColumn>
                                                                <dx:GridViewDataTextColumn FieldName="VENUE" Caption="Venue" VisibleIndex="7">
                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn Visible="false" FieldName="FILE_ATTACHMENT" Caption="File Attactment">
                                                                    <EditFormSettings Visible="True" VisibleIndex="10" />
                                                                    <EditItemTemplate>
                                                                        <dx:ASPxUploadControl ID="Learninformation" ClientInstanceName="Learninformation" runat="server" AutoStartUpload="true" UploadMode="Auto" AdvancedModeSettings-EnableMultiSelect="false" Width="50%" ShowProgressPanel="true" OnFileUploadComplete="Learninformation_FileUploadComplete">
                                                                            <ClientSideEvents FileUploadComplete="OnFileUploadComplete" />
                                                                            <AdvancedModeSettings EnableMultiSelect="false" EnableFileList="false" EnableDragAndDrop="True" />
                                                                            <ValidationSettings
                                                                                AllowedFileExtensions=".mp4,.jpg,.jpeg,.png,.gif" NotAllowedFileExtensionErrorText="Please upload only PDF/MP4/MP3 file.">
                                                                            </ValidationSettings>
                                                                        </dx:ASPxUploadControl>
                                                                    </EditItemTemplate>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="UPLOADER_NAME" Visible="false" VisibleIndex="8"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="UPLOADER_ID" Visible="false" VisibleIndex="9"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataDateColumn FieldName="UPLOAD_DATE" Visible="false" VisibleIndex="9"></dx:GridViewDataDateColumn>
                                                            </Columns>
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
                                                            <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" ConfirmDelete="true" />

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
                        <dx:TabPage Text="Activity Batch">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout3" CssClass="formLayout">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
                                        <Items>
                                            <dx:LayoutItem Caption="Course List" CaptionStyle-Font-Size="Medium" Width="33%" CaptionSettings-Location="Top">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxComboBox ID="_CourseQuestion" ClientInstanceName="_CourseQuestion" runat="server" TextField="COURSE_NAME" ValueField="COURSE_NAME" DataSourceID="_CourseSearchSQL">
                                                            <ClientSideEvents SelectedIndexChanged="OnCourseQuestionChange" />
                                                        </dx:ASPxComboBox>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>

                                                <Paddings PaddingBottom="10px"></Paddings>

                                                <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem ShowCaption="False">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxGridView ID="_CourseBatchGrid" ClientInstanceName="_CourseBatchGrid" runat="server" DataSourceID="_CourseBatchSQl" AutoGenerateColumns="False" KeyFieldName="ID" OnBeforePerformDataSelect="_CourseBatchGrid_BeforePerformDataSelect" OnRowInserting="_CourseBatchGrid_RowInserting" OnRowUpdating="_CourseBatchGrid_RowUpdating" Width="100%">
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

                                                            <SettingsSearchPanel CustomEditorID="txtSearchQuestion" Delay="1000" />
                                                            <Columns>
                                                                <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="COURSEID" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="COURSENAME" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="BATCHNUMBER" Caption="BATCH NUMBER" VisibleIndex="2">
                                                                    <EditFormSettings Visible="False" />
                                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                </dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataDateColumn FieldName="COURSE_DATE" Caption="START DATE" VisibleIndex="3">
                                                                    <PropertiesDateEdit  EditFormat="DateTime" TimeSectionProperties-Visible="true"></PropertiesDateEdit>
                                                                    <PropertiesDateEdit EditFormatString="dd/MM/yyyy hh:mm:ss tt" ValidationSettings-RequiredField-IsRequired="true" ValidationSettings-RequiredField-ErrorText="Activity Start Date Required"></PropertiesDateEdit>
                                                                </dx:GridViewDataDateColumn>
                                                                <dx:GridViewDataDateColumn FieldName="COURSE_DATE_TO" Caption="END DATE" VisibleIndex="4">
                                                                    <PropertiesDateEdit ValidationSettings-RequiredField-IsRequired="true" ValidationSettings-RequiredField-ErrorText="Activity End Date Required"></PropertiesDateEdit>
                                                                     <PropertiesDateEdit  EditFormat="Date" EditFormatString="dd/MM/yyyy hh:mm:ss tt" TimeSectionProperties-Visible="true"></PropertiesDateEdit>
                                                                </dx:GridViewDataDateColumn>
                                                                <dx:GridViewDataTextColumn FieldName="UPLOADER_NAME" Visible="false" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn FieldName="UPLOADER_ID" Visible="false" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataDateColumn FieldName="UPLOAD_DATE" Visible="false" VisibleIndex="7"></dx:GridViewDataDateColumn>
                                                                <dx:GridViewDataTextColumn FieldName="DURATION" Caption="DURATION" VisibleIndex="8">
                                                                    <EditFormSettings Visible="False" />
                                                                </dx:GridViewDataTextColumn>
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
                                                                                <dx:ASPxButtonEdit ID="txtSearchQuestion" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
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

                                                            <Columns>
                                                                <dx:GridViewCommandColumn Caption="ACTION" ShowEditButton="True" VisibleIndex="10" ShowDeleteButton="True" Width="20%"></dx:GridViewCommandColumn>
                                                            </Columns>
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
    <asp:SqlDataSource runat="server" ID="_CourseBatchSQl" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'
        UpdateCommand='UPDATE "COURSE_BATCH" SET "COURSE_DATE" = :COURSE_DATE,"DURATION" = :DURATION, "COURSE_DATE_TO" = :COURSE_DATE_TO WHERE "ID" = :ID'
        InsertCommand='INSERT INTO "COURSE_BATCH" ("ID", "COURSEID","COURSENAME","BATCHNUMBER","COURSE_DATE","COURSE_DATE_TO","DURATION","UPLOADER_NAME","UPLOADER_ID","UPLOAD_DATE") VALUES (:ID,:COURSEID,:COURSENAME,:BATCHNUMBER,:COURSE_DATE,:COURSE_DATE_TO,:DURATION,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)'
        SelectCommand="SELECT ID, COURSEID, COURSENAME, BATCHNUMBER, COURSE_DATE, COURSE_DATE_TO, DURATION, UPLOADER_NAME, UPLOADER_ID, UPLOAD_DATE FROM COURSE_BATCH WHERE (COURSEID = :COURSEID) ORDER BY BATCHNUMBER">
        <SelectParameters>
            <asp:SessionParameter SessionField="BATCHCOURSEID" Name="COURSEID" Type="String"></asp:SessionParameter>
        </SelectParameters>
        <InsertParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSEID" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSENAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="BATCHNUMBER" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSE_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="COURSE_DATE_TO" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DURATION" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOADER_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOADER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOAD_DATE" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="DURATION" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSE_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="COURSE_DATE_TO" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="_CourseSearchSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>'
        ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'
        SelectCommand='SELECT "COURSE_NAME", "ID" FROM "ELEARNING_MAIN"'></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="_learncourseinfoSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'
        UpdateCommand='UPDATE "COURSE_INFORMATION" SET "SPEAKER" = :SPEAKER,"INFO" = :INFO, "INTERACTIVITY" = :INTERACTIVITY,"VENUE" = :VENUE WHERE "ID" = :ID'
        InsertCommand='INSERT INTO "COURSE_INFORMATION" ("ID", "COURSE_ID","SPEAKER","INFO","INTERACTIVITY","VENUE","UPLOADER_NAME","UPLOADER_ID","UPLOAD_DATE") VALUES (:ID,:COURSE_ID,:SPEAKER,:INFO,:INTERACTIVITY,:VENUE,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)'
        SelectCommand="SELECT ID, COURSE_ID, SPEAKER, INFO, INTERACTIVITY, VENUE, UPLOADER_NAME, UPLOADER_ID, UPLOAD_DATE FROM COURSE_INFORMATION WHERE (COURSE_ID = :COURSE_ID)"
        DeleteCommand="DELETE FROM COURSE_INFORMATION WHERE (ID = :ID)">
        <DeleteParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </DeleteParameters>
        <SelectParameters>
            <asp:SessionParameter SessionField="COURSE_ID" Name="COURSE_ID"></asp:SessionParameter>
        </SelectParameters>
        <InsertParameters>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="COURSE_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="SPEAKER" Type="String"></asp:Parameter>
            <asp:Parameter Name="INFO" Type="String"></asp:Parameter>
            <asp:Parameter Name="INTERACTIVITY" Type="String"></asp:Parameter>
            <asp:Parameter Name="VENUE" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOADER_NAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOADER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UPLOAD_DATE" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="SPEAKER" Type="String"></asp:Parameter>
            <asp:Parameter Name="INFO" Type="String"></asp:Parameter>
            <asp:Parameter Name="INTERACTIVITY" Type="String"></asp:Parameter>
            <asp:Parameter Name="VENUE" Type="String"></asp:Parameter>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </UpdateParameters>

    </asp:SqlDataSource>
    <script type="text/javascript" src="/ELearning/js/materialize.min.js"></script>
</asp:Content>
