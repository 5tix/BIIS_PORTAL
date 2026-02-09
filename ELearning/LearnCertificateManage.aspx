<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="LearnCertificateManage.aspx.cs" Inherits="BIIS_PORTAL.ELearning.LearnCertificateManage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function OnCourseNameChange() {
            _CertificateManage.Refresh();
        }
        function OnSignitureChange() {
            _CertificateSignature.Refresh();
        }
        function OnFileUploadComplete() {
        }
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="1">
        <div class="row">
            <div class="col s12 m12 l12">
                <dx:ASPxPageControl ID="ASPxPageControl1" runat="server" TabAlign="Justify" ActiveTabIndex="0" EnableTabScrolling="true" Width="100%">
                    <TabPages>
                        <dx:TabPage Text="Certificate Message">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout1" CssClass="formLayout">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
                                        <Items>
                                            <dx:LayoutGroup Caption="" ColCount="1" GroupBoxDecoration="HeadingLine" UseDefaultPaddings="false" Paddings-PaddingTop="10">


                                                <Paddings PaddingTop="10px"></Paddings>


                                                <GroupBoxStyle>
                                                    <Caption Font-Bold="true" Font-Size="14" />
                                                </GroupBoxStyle>
                                                <Items>
                                                    <dx:LayoutItem Caption="Course List" CaptionStyle-Font-Size="Medium" Width="30%">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxComboBox ID="_CourseSearch" ClientInstanceName="_CourseSearch" runat="server" TextField="COURSE_NAME" ValueField="COURSE_NAME" DataSourceID="CertCourseSearch" OnTextChanged="_CourseSearch_TextChanged">
                                                                    <ClientSideEvents SelectedIndexChanged="OnCourseNameChange" />
                                                                </dx:ASPxComboBox>
                                                                <asp:SqlDataSource runat="server" ID="CertCourseSearch" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand='SELECT "COURSE_NAME" FROM "ELEARNING_MAIN"'></asp:SqlDataSource>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>

                                                        <Paddings PaddingBottom="10px"></Paddings>

                                                        <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxGridView ID="_CertificateManage" ClientInstanceName="_CertificateManage" runat="server" DataSourceID="_ManageCertificate" AutoGenerateColumns="false" KeyFieldName="ID" OnBeforePerformDataSelect="_CertificateManage_BeforePerformDataSelect" OnRowInserting="_CertificateManage_RowInserting">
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
                                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="COURSEID" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                       
                                                                        <dx:GridViewDataTextColumn FieldName="CERTDESC1" Caption="Certificate Description" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="CERTDESC" Caption="Certificate Message" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="ASSIGNATORY" Visible="false" VisibleIndex="3"></dx:GridViewDataTextColumn>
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
                                                                    <SettingsBehavior AllowFocusedRow="True" AllowEllipsisInText="True" />

                                                                </dx:ASPxGridView>

                                                                <asp:SqlDataSource runat="server" ID="_ManageCertificate" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>'
                                                                    ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'
                                                                    InsertCommand='INSERT INTO "COURSE_CERTIFICATE" ("ID", "COURSEID","CERTDESC1","CERTDESC","ASSIGNATORY","UPLOADER_NAME","UPLOADER_ID","UPLOAD_DATE") VALUES (:ID,:COURSEID,:CERTDESC1,:CERTDESC,:ASSIGNATORY,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)'
                                                                    SelectCommand="SELECT ID, COURSEID, CERTDESC1, CERTDESC, ASSIGNATORY FROM COURSE_CERTIFICATE WHERE (COURSEID = :COURSEID)">
                                                                    <SelectParameters>
                                                                        <asp:SessionParameter SessionField="CourseID" Name="COURSEID"></asp:SessionParameter>
                                                                    </SelectParameters>
                                                                    <InsertParameters>
                                                                        <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                                                        <asp:Parameter Name="COURSEID" Type="String"></asp:Parameter>
                                                                        <asp:Parameter Name="CERTDESC1" Type="String"></asp:Parameter>
                                                                        <asp:Parameter Name="CERTDESC" Type="String"></asp:Parameter>
                                                                        <asp:Parameter Name="ASSIGNATORY" Type="String"></asp:Parameter>
                                                                        <asp:Parameter Name="UPLOADER_NAME" Type="String"></asp:Parameter>
                                                                        <asp:Parameter Name="UPLOADER_ID" Type="String"></asp:Parameter>
                                                                        <asp:Parameter Name="UPLOAD_DATE" Type="DateTime"></asp:Parameter>
                                                                    </InsertParameters>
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
                        <dx:TabPage Text="Certificate Signiture">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout2" CssClass="formLayout">
                                        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="600" />
                                        <Items>
                                            <dx:LayoutGroup Caption="" ColCount="1" GroupBoxDecoration="HeadingLine" UseDefaultPaddings="false" Paddings-PaddingTop="10">


                                                <Paddings PaddingTop="10px"></Paddings>


                                                <GroupBoxStyle>
                                                    <Caption Font-Bold="true" Font-Size="14" />
                                                </GroupBoxStyle>
                                                <Items>
                                                    <dx:LayoutItem Caption="Course List" CaptionStyle-Font-Size="Medium" Width="30%">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxComboBox ID="_CertificateSig" ClientInstanceName="_CertificateSig" runat="server" TextField="COURSE_NAME" ValueField="COURSE_NAME" DataSourceID="SqlDataSource1" OnTextChanged="_CertificateSig_TextChanged">
                                                                    <ClientSideEvents SelectedIndexChanged="OnSignitureChange" />
                                                                </dx:ASPxComboBox>
                                                                <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand='SELECT "COURSE_NAME" FROM "ELEARNING_MAIN"'></asp:SqlDataSource>
                                                            </dx:LayoutItemNestedControlContainer>
                                                        </LayoutItemNestedControlCollection>

                                                        <Paddings PaddingBottom="10px"></Paddings>

                                                        <CaptionStyle Font-Size="Medium"></CaptionStyle>
                                                    </dx:LayoutItem>
                                                    <dx:LayoutItem ShowCaption="False">
                                                        <LayoutItemNestedControlCollection>
                                                            <dx:LayoutItemNestedControlContainer>
                                                                <dx:ASPxGridView ID="_CertificateSignature" ClientInstanceName="_CertificateSignature" runat="server" AutoGenerateColumns="false" DataSourceID="_CertSigSQL" OnBeforePerformDataSelect="_CertificateSignature_BeforePerformDataSelect" KeyFieldName="ID">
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

                                                                    <SettingsSearchPanel CustomEditorID="txtsigniture" Delay="1000" />
                                                                    <Columns>
                                                                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="CERTID" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="ASIGID" Visible="false" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn FieldName="ASSIGNATORYNAME" Caption="ASSIGNATORY NAME" Visible="true" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                        <dx:GridViewDataTextColumn Visible="false" FieldName="SIGNATURE" Caption="SIGNATURE" VisibleIndex="2">
                                                                            <EditFormSettings Visible="True" />
                                                                            <EditItemTemplate>
                                                                                <dx:ASPxUploadControl ID="CertSignitureUpload" runat="server" AutoStartUpload="true" UploadMode="Auto" AdvancedModeSettings-EnableMultiSelect="false">
                                                                                    <ClientSideEvents FileUploadComplete="OnFileUploadComplete" />
                                                                                    <AdvancedModeSettings EnableMultiSelect="false" EnableFileList="false" EnableDragAndDrop="True" />
                                                                                    <ValidationSettings
                                                                                        AllowedFileExtensions=".png" NotAllowedFileExtensionErrorText="Please upload only PNG file.">
                                                                                    </ValidationSettings>
                                                                                </dx:ASPxUploadControl>
                                                                            </EditItemTemplate>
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
                                                                                        <dx:ASPxButtonEdit ID="txtsigniture" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search...">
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


                                                                <asp:SqlDataSource runat="server" ID="_CertSigSQL" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>'
                                                                    InsertCommand='INSERT INTO "COURSE_CERT_ASSIGNATORY" ("ID", "CERTID","ASIGID","ASSIGNATORYNAME","SIGNATURE","UPLOADER_NAME","UPLOADER_ID","UPLOAD_DATE") VALUES (:ID,:CERTID,:ASIGID,:ASSIGNATORYNAME,:SIGNATURE,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)'
                                                                    SelectCommand="SELECT ID, CERTID, ASIGID, ASSIGNATORYNAME, SIGNATURE, UPLOADER_NAME, UPLOADER_ID, UPLOAD_DATE FROM COURSE_CERT_ASSIGNATORY WHERE (ASIGID = :ASIGID)">
                                                                    <SelectParameters>
                                                                        <asp:SessionParameter SessionField="CertSigniture" Name="ASIGID"></asp:SessionParameter>
                                                                    </SelectParameters>
                                                                    <InsertParameters>
                                                                        <asp:Parameter Name="ID" Type="String"></asp:Parameter>
                                                                        <asp:Parameter Name="CERTID" Type="String"></asp:Parameter>
                                                                        <asp:Parameter Name="ASIGID" Type="String"></asp:Parameter>
                                                                        <asp:Parameter Name="ASSIGNATORYNAME" Type="String"></asp:Parameter>
                                                                        <asp:Parameter Name="SIGNATURE" Type="Object"></asp:Parameter>
                                                                        <asp:Parameter Name="UPLOADER_NAME" Type="String"></asp:Parameter>
                                                                        <asp:Parameter Name="UPLOADER_ID" Type="String"></asp:Parameter>
                                                                        <asp:Parameter Name="UPLOAD_DATE" Type="DateTime"></asp:Parameter>
                                                                    </InsertParameters>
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
                    </TabPages>
                </dx:ASPxPageControl>

            </div>
        </div>
    </div>
    <%-- <script type="text/javascript" src="/ELearning/js/materialize.min.js"></script>--%>
</asp:Content>
