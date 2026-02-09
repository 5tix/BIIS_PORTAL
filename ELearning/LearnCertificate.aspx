<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="LearnCertificate.aspx.cs" Inherits="BIIS_PORTAL.ELearning.LearngCertificate" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        var CertificateID;
        function OnResendEmailCLick(s, e) {
            if (e.buttonID == 'emailResend') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID', OnsendRowvalues);
            }
        }
        function OnsendRowvalues(values) {
            var r = confirm("Press OK to Send Email");
            if (r == true) {
                CertificateID = values;
                userEmailpopup.Show();
            } else { }

        }
        function onResendClick() {
            ResendEmail.PerformCallback(CertificateID)
        }
        function onResendPopUp() {
            userEmailCallback.PerformCallback(CertificateID);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container">
        <div class="row">
            <div class="col s12">
                <h4 style="color: black">Activity Certificate</h4>
                <dx:ASPxGridView ID="_CertificateSearch" ClientInstanceName="_CertificateSearch" runat="server" DataSourceID="LearnCertificateSQl" AutoGenerateColumns="false" KeyFieldName="ID" Width="100%">
                    <ClientSideEvents CustomButtonClick="OnResendEmailCLick" />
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

                    <SettingsPopup>
                        <HeaderFilter Height="350" Width="250" />
                    </SettingsPopup>

                    <SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />
                    <Columns>
                        <dx:GridViewDataTextColumn FieldName="ID" VisibleIndex="0"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="COURSE_NAME" Caption="COURSE NAME" VisibleIndex="1"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="EMP_NAME" AdaptivePriority="1" Caption="EMPLOYEE NAME" VisibleIndex="2"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataDateColumn FieldName="CERT_DATE" Caption="CERTIFICATE ISSUED DATE" VisibleIndex="3">
                            <PropertiesDateEdit DisplayFormatString="ddd, MMMM dd, yyyy hh:mm tt"></PropertiesDateEdit>
                        </dx:GridViewDataDateColumn>
                        <dx:GridViewCommandColumn Caption="SECTION ACTION" VisibleIndex="5" AdaptivePriority="0">
                            <HeaderStyle HorizontalAlign="Center" />
                            <CustomButtons>
                                <dx:GridViewCommandColumnCustomButton ID="emailResend" Text="RESEND EMAIL" Visibility="AllDataRows">
                                </dx:GridViewCommandColumnCustomButton>

                            </CustomButtons>
                        </dx:GridViewCommandColumn>

                        <dx:GridViewDataTextColumn FieldName="UPLOADER_ID" Visible="false" VisibleIndex="4"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="UPLOADER_NAME" Visible="false" VisibleIndex="5"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataDateColumn FieldName="UPLOAD_DATE" Visible="false" VisibleIndex="6"></dx:GridViewDataDateColumn>

                    </Columns>
                    <Styles>
                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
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

                                <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                            </Items>
                        </dx:GridViewToolbar>
                    </Toolbars>
                </dx:ASPxGridView>
                <asp:SqlDataSource runat="server" ID="LearnCertificateSQl" ConnectionString='<%$ ConnectionStrings:_ELearningConnection_Local %>' ProviderName='<%$ ConnectionStrings:_ELearningConnection_Local.ProviderName %>' SelectCommand='SELECT * FROM "USER_CERTIFICATE"'></asp:SqlDataSource>
            </div>
        </div>
    </div>
    <dx:ASPxCallback ID="ResendEmail" ClientInstanceName="ResendEmail" runat="server" OnCallback="ResendEmail_Callback">
        <ClientSideEvents EndCallback="function(s, e) {userEmailpopup.Hide();}"></ClientSideEvents>
    </dx:ASPxCallback>

    <dx:ASPxPopupControl ID="userEmailpopup" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="true"
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="userEmailpopup"
        HeaderText="Participants Email" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
        <ClientSideEvents PopUp="onResendPopUp" />
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <dx:ASPxFormLayout ID="ASPxFormLayout3" runat="server" Width="100%" Height="100%" ColumnCount="2">
                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="500" />
                    <Items>
                        <dx:LayoutItem ShowCaption="False" Width="100%" ColumnSpan="2">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer>
                                    <dx:ASPxCallbackPanel ID="userEmailCallback" ClientInstanceName="userEmailCallback" runat="server" OnCallback="userEmailCallback_Callback" EnableCallbackAnimation="false">
                                        <SettingsLoadingPanel Enabled="false" />
                                        <PanelCollection>
                                            <dx:PanelContent>
                                                <dx:ASPxTextBox ID="userEmail" runat="server" Caption="Participant Email" Width="200px">
                                                    <CaptionStyle Font-Size="Medium" Font-Bold="true"></CaptionStyle>
                                                </dx:ASPxTextBox>
                                            </dx:PanelContent>
                                        </PanelCollection>
                                    </dx:ASPxCallbackPanel>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>

                        <dx:LayoutItem ShowCaption="False" HorizontalAlign="right" Width="100%">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer>
                                    <table>
                                        <tr>
                                            <td style="padding-right: 10px; padding-top: 10px">

                                                <dx:ASPxButton ID="emailSend" ClientInstanceName="emailSend" runat="server" Text="SEND" Width="80" AutoPostBack="false" Image-IconID="outlookinspired_markcomplete_svg_white_16x16">
                                                    <ClientSideEvents Click="onResendClick" />
                                                </dx:ASPxButton>
                                            </td>
                                            <td style="padding-top: 10px">
                                                <dx:ASPxButton ID="cancel" ClientInstanceName="cancel" runat="server" Text="CANCEL" Width="80px" AutoPostBack="false" Image-IconID="snap_snapdeletelist_svg_white_16x16">
                                                    <ClientSideEvents Click="function(s, e) {userEmailpopup.Hide();}"></ClientSideEvents>
                                                </dx:ASPxButton>
                                            </td>
                                        </tr>
                                    </table>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                    </Items>
                </dx:ASPxFormLayout>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>

</asp:Content>
