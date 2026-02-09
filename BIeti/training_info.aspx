<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="training_info.aspx.cs" Inherits="BIIS_PORTAL.BIeti.training_info" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">

        function refreshgrid() {
            if (typeof training_grid !== "undefined" && ASPxClientUtils.IsExists(training_grid)) {
                if (!training_grid.InCallback()) {
                    training_grid.Refresh();
                }
            }
        }
        function ASPxGridView1_CustomButtonClick(s, e) {
            var i = e.visibleIndex;
            var btnImage = e.buttonID;
            training_grid.GetRowValues(i, 'ID', function OnGetRowValues(values) {
            });
            popup_image.Show();
        }
        function insert_image() {
            cb_image.PerformCallback();

        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12 m6 l4">
            <dx:ASPxComboBox runat="server" AutoPostBack="false" ID="search_txt" Width="100%" Caption="Employee Name" DataSourceID="name_employee" ValueField="USER_ID" TextField="USER_ID" TextFormatString="{0}" EnableCallbackMode="true">
                <LoadingPanelImage Height="120px" Url="../assets/images/rolling.svg"></LoadingPanelImage>
                <SettingsLoadingPanel ImagePosition="Top" />
                <LoadingPanelStyle BackColor="Transparent" Border-BorderWidth="0" CssClass="z-depth-0"></LoadingPanelStyle>
                <CaptionStyle Font-Bold="true" Font-Size="Medium"></CaptionStyle>
                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                <Columns>
                    <dx:ListBoxColumn FieldName="USER_ID" Visible="false" Width="100%" Caption="USER ID"></dx:ListBoxColumn>
                    <dx:ListBoxColumn FieldName="FULLNAME" Width="100%" Caption="FULLNAME"></dx:ListBoxColumn>
                </Columns>
                <CaptionSettings Position="Left" VerticalAlign="Middle" />
                <ClientSideEvents SelectedIndexChanged="function(s,e){  refreshgrid();}" GotFocus="function(s, e) { search_txt.SelectAll(); }" />
            </dx:ASPxComboBox>
        </div>
    </div>
    <div class="row">
        <div class="col s12">

            <dx:ASPxCallbackPanel runat="server" ID="cb_image" ClientInstanceName="cb_image" OnCallback="cb_image_Callback">
                <PanelCollection>
                    <dx:PanelContent>

                        <dx:ASPxGridView runat="server" ID="training_grid" Width="100%" DataSourceID="emp_training_info" KeyFieldName="ID" ClientInstanceName="training_grid" AutoGenerateColumns="False" OnRowInserting="training_grid_RowInserting" OnRowUpdating="training_grid_RowUpdating">
                            <ClientSideEvents CustomButtonClick="function(s,e) { ASPxGridView1_CustomButtonClick(s,e)  }" />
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
                            <SettingsEditing EditFormColumnCount="4"></SettingsEditing>
                            <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager">
                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                            </SettingsPager>
                            <SettingsSearchPanel CustomEditorID="txtSearch" />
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
                                    </Items>
                                </dx:GridViewToolbar>
                            </Toolbars>
                            <Columns>
                                <dx:GridViewCommandColumn Visible="false" SelectAllCheckboxMode="AllPages" ShowSelectCheckbox="true" VisibleIndex="0"></dx:GridViewCommandColumn>
                                <dx:GridViewDataTextColumn FieldName="ID" Visible="false" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="TITLE" Caption="Title" VisibleIndex="2">
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="TRAINING_TYPE" Caption="Training Type" VisibleIndex="3">
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="LEARNING_DEVELOPMENT_TYPE" Caption="LEARNING AND DEVELOPMENT TYPE" VisibleIndex="4">
                                    <EditFormSettings />
                                    <PropertiesTextEdit>
                                        <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" SetFocusOnError="true">
                                            <RequiredField IsRequired="True" ErrorText="Required" />
                                        </ValidationSettings>
                                    </PropertiesTextEdit>
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="TOPIC_SUBJECT" Caption="Topic/ Subject" VisibleIndex="5">
                                    <EditFormSettings />
                                    <PropertiesTextEdit>
                                    </PropertiesTextEdit>
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="DATE_FROM" Caption="Date From" VisibleIndex="6">
                                   <EditFormSettings />
                                            <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" AllowMouseWheel="false" NullText="DD/MM/YYYY">
                                            </PropertiesDateEdit>
                                </dx:GridViewDataDateColumn>
                                <dx:GridViewDataDateColumn FieldName="DATE_TO" Caption="Date To" VisibleIndex="7">
                                     <EditFormSettings />
                                            <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" AllowMouseWheel="false" NullText="DD/MM/YYYY">
                                            </PropertiesDateEdit>
                                </dx:GridViewDataDateColumn>
                                <dx:GridViewDataTextColumn FieldName="NO_OF_HOURS" Caption="NO. of Hours" VisibleIndex="8">
                                    <EditFormSettings />
                                    <PropertiesTextEdit>
                                    </PropertiesTextEdit>
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="VENUE" Caption="Venue" VisibleIndex="9">
                                    <EditFormSettings />
                                    <PropertiesTextEdit>
                                    </PropertiesTextEdit>
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn FieldName="CONDUCTED_SPONSORED" Caption="Conducted/ Sponsored Training" VisibleIndex="10">
                                    <EditFormSettings />
                                    <PropertiesTextEdit>
                                    </PropertiesTextEdit>
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataComboBoxColumn FieldName="LOCAL_OR_INTERNATIONAL" Caption="Local or International" VisibleIndex="11">
                                    <PropertiesComboBox>
                                        <Items>
                                            <dx:ListEditItem Text="LOCAL" Value="LOCAL" />
                                            <dx:ListEditItem Text="INTERNATIONAL" Value="INTERNATIONAL" />
                                        </Items>
                                    </PropertiesComboBox>
                                </dx:GridViewDataComboBoxColumn>
                                <dx:GridViewDataComboBoxColumn FieldName="INTERNAL_OR_EXTERNAL" Caption="Internal or External" VisibleIndex="12">
                                    <PropertiesComboBox>
                                        <Items>
                                            <dx:ListEditItem Text="INTERNAL" Value="INTERNAL" />
                                            <dx:ListEditItem Text="EXTERNAL" Value="EXTERNAL" />
                                        </Items>
                                    </PropertiesComboBox>
                                </dx:GridViewDataComboBoxColumn>
                                <dx:GridViewDataTextColumn FieldName="CERT_NO" Caption="Cert. NO" VisibleIndex="13">
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataDateColumn FieldName="CERT_DATE" Caption="Cert. Date" VisibleIndex="14">
                                    <EditFormSettings />
                                            <PropertiesDateEdit DisplayFormatString="dd MMM yyyy" AllowMouseWheel="false" NullText="DD/MM/YYYY">
                                            </PropertiesDateEdit>
                                </dx:GridViewDataDateColumn>
                                <dx:GridViewDataTextColumn Visible="false" FieldName="DATE_CREATED" Caption="DATE_CREATED" VisibleIndex="15">
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewDataTextColumn Visible="false" FieldName="CREATED_BY" Caption="CREATED_BY" VisibleIndex="16">
                                </dx:GridViewDataTextColumn>
                                <dx:GridViewCommandColumn Caption="Action" VisibleIndex="17">
                                    <CustomButtons>
                                        <dx:GridViewCommandColumnCustomButton ID="btnImage" Text="&#xf1c5;"></dx:GridViewCommandColumnCustomButton>
                                    </CustomButtons>
                                </dx:GridViewCommandColumn>
                            </Columns>
                        </dx:ASPxGridView>
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>
        </div>
    </div>

    <dx:ASPxPopupControl ID="popup_image" runat="server" Modal="True" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="popup_image" EnableViewState="False" HeaderText="Employee Cert." HeaderStyle-Font-Size="25px" HeaderStyle-HorizontalAlign="Center" Height="100%" Width="400px" ShowHeader="True"  AutoUpdatePosition="True" CloseAction="OuterMouseClick" ShowCloseButton="False" EnableCallbackAnimation="True" ShowOnPageLoad="False" CssClass="popup-panel" ModalBackgroundStyle-Opacity="-1">
        <HeaderStyle CssClass="popup-header" />

        <ContentCollection>
            <dx:PopupControlContentControl runat="server">

                <dx:ASPxFormLayout ID="sg_info_view" ClientInstanceName="sg_info_view" Font-Size="15px" Font-Bold="true" Width="100%" runat="server" Theme="MetropolisBlue">
                    <SettingsItemCaptions VerticalAlign="Middle" />
                    <Items>
                        <dx:LayoutItem Caption="" CaptionSettings-Location="Left">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer Width="100%" runat="server">
                                    <dx:ASPxComboBox ID="iameg_type" ClientInstanceName="iameg_type" Width="100%" NullText="SELECT IMAGE TYPE" NullTextStyle-Font-Bold="true" AutoPostBack="false" runat="server">
                                        <Items>
                                            <dx:ListEditItem Text="Certificate" Value="Certificate" />
                                            <dx:ListEditItem Text="Letter Directive" Value="Letter Directive" />
                                            <dx:ListEditItem Text="After Activity Report" Value="After Activity Report" />
                                            <dx:ListEditItem Text="Seminar Photo" Value="Seminar Photo" />
                                        </Items>
                                    </dx:ASPxComboBox>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem Caption="" CaptionSettings-Location="Left">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer Width="100%" runat="server">
                                    <dx:ASPxBinaryImage runat="server" ID="biProfileImg" Width="100%">
                                        <EditingSettings Enabled="true">
                                            <ButtonPanelSettings Visibility="OnMouseOver" />
                                            <UploadSettings UploadMode="Advanced" TempFileExpirationTime="120">
                                                <UploadValidationSettings MaxFileSize="4194304" MaxFileCount="1"></UploadValidationSettings>
                                            </UploadSettings>
                                        </EditingSettings>
                                    </dx:ASPxBinaryImage>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem Caption=" " CaptionSettings-Location="Left">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">

                                    <dx:ASPxTextBox runat="server" ID="image_desc" ClientInstanceName="image_desc" NullText="File Name" Width="100%"></dx:ASPxTextBox>

                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem Caption="" CaptionSettings-Location="Left">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <div class="centered" style="margin-top: 10px;">
                                        <dx:ASPxButton ID="btn_submit" runat="server" Width="49%" AutoPostBack="false" CssClass="btn btn-black " Text="Submit">
                                            <ClientSideEvents Click="insert_image" />
                                        </dx:ASPxButton>
                                        <dx:ASPxButton ID="btn_cancel" runat="server" Width="49%" Text="Cancel" AutoPostBack="False" CssClass="btn btn-black ">
                                            <ClientSideEvents Click="function(s,e) {popup_image.Hide();}" />
                                        </dx:ASPxButton>
                                    </div>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                    </Items>
                </dx:ASPxFormLayout>

            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
    <asp:SqlDataSource runat="server" ID="name_employee" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT "USER_ID", "FULLNAME" FROM "EMP_INFO" ORDER BY FULLNAME'></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="emp_training_info" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand='SELECT * FROM CTR_TRAINING_INFO WHERE EMP_USER_ID = :EMP_USER_ID' InsertCommand="INSERT INTO CTR_TRAINING_INFO (TITLE, TRAINING_TYPE, LEARNING_DEVELOPMENT_TYPE, TOPIC_SUBJECT, DATE_FROM, DATE_TO, NO_OF_HOURS, VENUE, CONDUCTED_SPONSORED, LOCAL_OR_INTERNATIONAL, INTERNAL_OR_EXTERNAL, CERT_NO, CERT_DATE, DATE_CREATED, CREATED_BY, EMP_USER_ID ) VALUES (:TITLE, :TRAINING_TYPE, :LEARNING_DEVELOPMENT_TYPE, :TOPIC_SUBJECT, :DATE_FROM, :DATE_TO, :NO_OF_HOURS, :VENUE, :CONDUCTED_SPONSORED, :LOCAL_OR_INTERNATIONAL, :INTERNAL_OR_EXTERNAL, :CERT_NO, :CERT_DATE, :DATE_CREATED, :CREATED_BY, :EMP_USER_ID) " UpdateCommand="UPDATE CTR_TRAINING_INFO SET TITLE = :TITLE, TRAINING_TYPE = :TRAINING_TYPE, LEARNING_DEVELOPMENT_TYPE = :LEARNING_DEVELOPMENT_TYPE, TOPIC_SUBJECT = :TOPIC_SUBJECT, DATE_FROM = :DATE_FROM, DATE_TO = :DATE_TO, NO_OF_HOURS = :NO_OF_HOURS, VENUE = :VENUE, CONDUCTED_SPONSORED = :CONDUCTED_SPONSORED, LOCAL_OR_INTERNATIONAL = :LOCAL_OR_INTERNATIONAL, INTERNAL_OR_EXTERNAL = :INTERNAL_OR_EXTERNAL, CERT_NO = :CERT_NO , CERT_DATE = :CERT_DATE WHERE ID = :ID">
        <InsertParameters>
            <asp:Parameter Name="TITLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="TRAINING_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="LEARNING_DEVELOPMENT_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="TOPIC_SUBJECT" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_FROM" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_TO" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="NO_OF_HOURS" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="VENUE" Type="String"></asp:Parameter>
            <asp:Parameter Name="CONDUCTED_SPONSORED" Type="String"></asp:Parameter>
            <asp:Parameter Name="LOCAL_OR_INTERNATIONAL" Type="String"></asp:Parameter>
            <asp:Parameter Name="INTERNAL_OR_EXTERNAL" Type="String"></asp:Parameter>
            <asp:Parameter Name="CERT_NO" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="CERT_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="CREATED_BY" Type="String"></asp:Parameter>
            <asp:ControlParameter ControlID="search_txt" PropertyName="Value" Name="EMP_USER_ID" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="TITLE" Type="String"></asp:Parameter>
            <asp:Parameter Name="TRAINING_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="LEARNING_DEVELOPMENT_TYPE" Type="String"></asp:Parameter>
            <asp:Parameter Name="TOPIC_SUBJECT" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_FROM" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_TO" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="NO_OF_HOURS" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="VENUE" Type="String"></asp:Parameter>
            <asp:Parameter Name="CONDUCTED_SPONSORED" Type="String"></asp:Parameter>
            <asp:Parameter Name="LOCAL_OR_INTERNATIONAL" Type="String"></asp:Parameter>
            <asp:Parameter Name="INTERNAL_OR_EXTERNAL" Type="String"></asp:Parameter>
            <asp:Parameter Name="CERT_NO" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="CERT_DATE" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="search_txt" PropertyName="Value" Name="EMP_USER_ID" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>

</asp:Content>
