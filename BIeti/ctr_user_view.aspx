<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="ctr_user_view.aspx.cs" Inherits="BIIS_PORTAL.BIeti.ctr_user_view" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function ASPxGridView1_CustomButtonClick(s, e) {
            var i = e.visibleIndex;
            var btnImage = e.buttonID;
            user_training_grid.GetRowValues(i, 'ID', function OnGetRowValues(values) {
            });

            popup_imageslider.Show();
            {
                cb_view_image.PerformCallback();
            }

        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            <dx:ASPxGridView runat="server" ID="user_training_grid" Width="100%" KeyFieldName="ID" ClientInstanceName="user_training_grid" AutoGenerateColumns="False">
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
                            <%--  <dx:GridViewToolbarItem Command="New" BeginGroup="true" DisplayMode="ImageWithText" />
                            <dx:GridViewToolbarItem Command="Edit" Text="Edit" BeginGroup="true" DisplayMode="ImageWithText" />
                            <dx:GridViewToolbarItem Command="Delete" Text="Delete" BeginGroup="true" DisplayMode="ImageWithText" />--%>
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
        </div>
    </div>
       <dx:ASPxPopupControl ID="popup_imageslider" runat="server" Modal="True" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="popup_imageslider" EnableViewState="False" HeaderText="Employee Cert." HeaderStyle-Font-Size="25px" HeaderStyle-HorizontalAlign="Center" Height="100%" Width="400px" ShowHeader="True" AutoUpdatePosition="True" CloseAction="OuterMouseClick" ShowCloseButton="true" EnableCallbackAnimation="True" ShowOnPageLoad="False" CssClass="popup-panel" ModalBackgroundStyle-Opacity="-1">

                <HeaderStyle CssClass="popup-header" />
                <ContentCollection>
                    <dx:PopupControlContentControl runat="server">
                        <dx:ASPxCallbackPanel runat="server" ID="cb_view_image" ClientInstanceName="cb_view_image" OnCallback="cb_view_image_Callback">
                            <PanelCollection>
                                <dx:PanelContent>
                                    <dx:ASPxFormLayout ID="sg_info_view" ClientInstanceName="sg_info_view" Font-Size="15px" Font-Bold="true" Width="100%" runat="server">
                                        <SettingsItemCaptions VerticalAlign="Middle" />
                                        <Items>
                                            <dx:LayoutItem Caption="">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxImageSlider runat="server" ID="imageslider_view" ShowItemText="true" SettingsBehavior-AllowMouseWheel="true" ItemTextVisibility="None" SettingsImageArea-ItemTextVisibility="Always" ClientInstanceName="imageslider_view" ImageContentBytesField="CERT_IMAGE" TextField="IMAGE_TYPE">
                                                            <SettingsNavigationBar  Position="Right" PagingMode="Page" ThumbnailsNavigationButtonPosition="Outside" />
                                                            <SettingsNavigationBar ThumbnailsModeNavigationButtonVisibility="OnMouseOver" />
                                                            <SettingsAutoGeneratedImages ImageCacheFolder="~\Thumb\" />
                                                        </dx:ASPxImageSlider>
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:ASPxFormLayout>
                                </dx:PanelContent>
                            </PanelCollection>
                        </dx:ASPxCallbackPanel>
                    </dx:PopupControlContentControl>
                </ContentCollection>
            </dx:ASPxPopupControl>
    <asp:SqlDataSource runat="server" ID="data_employee" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand=''></asp:SqlDataSource>
    <asp:SqlDataSource runat="server" ID="sql_image" ConnectionString='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_ASIS_OracleDataAccessClient.ProviderName %>' SelectCommand=''></asp:SqlDataSource>
</asp:Content>
