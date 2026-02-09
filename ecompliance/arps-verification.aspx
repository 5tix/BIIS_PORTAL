<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="arps-verification.aspx.cs" Inherits="BIIS_PORTAL.ecompliance.arps_verification" Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link href="css/style.css" rel="stylesheet" />
    <script src="js/arps-ver.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <dx:ASPxPageControl ID="MainPageControl" ClientInstanceName="MainPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
        <TabPages>
            <%--GRID VIEW LISTS--%>
            <dx:TabPage Text="Main">
                <ContentCollection>
                    <dx:ContentControl>
                        <div class="container1" style="margin: 0px 50px;">
                            <div class="row">
                                <div class="col s12">
                                    <h5 class="lblPageTitleHead">E-Services Transactions</h5>
                                    <label class="lblUserLoc" style="letter-spacing: 2px!important;">Profile Verification</label>

                                    <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnDataBinding="MainGrid_DataBinding">
                                        <ClientSideEvents CustomButtonClick="onDetailsClick" />
                                        <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading ARPS....." />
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
                                            <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" VisibleIndex="1" Visible="false">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>

                                            <dx:GridViewDataTextColumn FieldName="REF_NO" Caption="REFERENCE NO" VisibleIndex="1">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>

                                            <%-- <dx:GridViewDataTextColumn FieldName="ARPS_ID" Caption="ARPS_ID" VisibleIndex="2" Visible="false">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>--%>
                                            <dx:GridViewDataTextColumn FieldName="SSRN" Caption="SSRN" VisibleIndex="0">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>

                                            <%--<dx:GridViewDataTextColumn FieldName="APPLICANT_PROFILE_ID" Caption="APPLICANT_PROFILE_ID" VisibleIndex="3" Visible="false">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>--%>
                                            <dx:GridViewDataTextColumn FieldName="APPLICANT_NAME" Caption="APPLICANT NAME" VisibleIndex="3">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="APP_NAME" Caption="APPLICATION" VisibleIndex="3" Visible="true">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="APPTYPE_ID" Caption="APPTYPE_ID" VisibleIndex="3" Visible="false">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>

                                            <dx:GridViewDataDateColumn FieldName="CREATED" PropertiesDateEdit-DisplayFormatString="MMM dd, yyyy" SortOrder="Descending" Caption="TRANSACTION DATE" VisibleIndex="4">
                                                <PropertiesDateEdit DisplayFormatString="MMM dd, yyyy"></PropertiesDateEdit>
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataDateColumn>

                                            <dx:GridViewCommandColumn Caption="ACTION" VisibleIndex="5">
                                                <HeaderStyle HorizontalAlign="Center" />
                                                <CustomButtons>
                                                    <dx:GridViewCommandColumnCustomButton ID="DETAILS" Text="DETAILS" Image-IconID="view_card_16x16devav" Visibility="AllDataRows">
                                                        <Styles Style-ForeColor="#333333"></Styles>
                                                    </dx:GridViewCommandColumnCustomButton>
                                                </CustomButtons>
                                            </dx:GridViewCommandColumn>
                                        </Columns>
                                        <Styles>
                                            <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                                            <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                            <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                                        </Styles>
                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <Toolbars>
                                            <dx:GridViewToolbar Visible="true">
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

                                </div>
                            </div>
                        </div>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <%--DETAILS--%>
            <dx:TabPage Text="Details">
                <ContentCollection>
                    <dx:ContentControl>
                        <div class="container1" style="margin: 0px 10px;">
                            <dx:ASPxCallbackPanel runat="server" ID="cbpGetDetails" ClientInstanceName="cbpGetDetails" OnCallback="cbpGetDetails_Callback">
                                <ClientSideEvents EndCallback="cbpGetDetailsEndCB" />
                                <PanelCollection>
                                    <dx:PanelContent>
                                        <asp:HiddenField ID="cbGetDetailsAction" ClientIDMode="Static" runat="server" />

                                        <dx:ASPxHiddenField runat="server" ID="hidDetails" ClientInstanceName="hidDetails"></dx:ASPxHiddenField>
                                        <div style="padding-top: 20px; margin-bottom: 20px;">
                                            <div class="row">
                                                <a href="#" onclick="onBackClick()" class="flow-text" style="float: left; color: #D0D0D0; margin-left: 20px;"><i class="fa fa-arrow-left"></i>&nbsp;BACK |</a>

                                                <dx:ASPxLabel ID="lblSelRefNo" ClientInstanceName="lblSelRefNo" runat="server" CssClass="head1"></dx:ASPxLabel>
                                                <dx:ASPxLabel ID="lblSelServiceName" ClientInstanceName="lblSelServiceName" runat="server" CssClass="sm12"></dx:ASPxLabel>

                                                <dx:ASPxLabel ID="lblUser_Location" ClientInstanceName="lblUser_Location" runat="server" CssClass="sm13" Style="margin-right: 40px;"></dx:ASPxLabel>
                                                <dx:ASPxLabel ID="lblUser_Name" ClientInstanceName="lblUser_Name" runat="server" CssClass="sm13"></dx:ASPxLabel>
                                            </div>
                                        </div>

                                        <div class="row">
                                            <div class="col s12 m12 l4 xl4">
                                                <div class="card">
                                                    <div class="card-content">
                                                        <span class="card-title">Registration Details</span>
                                                        <table id="tb_icarddetails">
                                                            <tr>
                                                                <th>SSRN :</th>
                                                                <td>
                                                                    <dx:ASPxLabel ID="lblRegSSRN" ClientInstanceName="lblSSRN" runat="server" Style="font-weight: bold;"></dx:ASPxLabel>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <th>Firstname :</th>
                                                                <td>
                                                                    <dx:ASPxTextBox ID="txtRegFirstname" ClientInstanceName="txtRegFirstname" runat="server" Width="100%"></dx:ASPxTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <th style="background-color: #ffffff;">Lastname :</th>
                                                                <td style="background-color: #ffffff;">
                                                                    <dx:ASPxTextBox ID="txtRegLastname" ClientInstanceName="txtRegLastname" runat="server" Width="100%"></dx:ASPxTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <th>Middlename :</th>
                                                                <td>
                                                                    <dx:ASPxLabel ID="lblRegMiddlename" ClientInstanceName="lblRegMiddlename" runat="server" Text="..." Style="font-weight: bold;"></dx:ASPxLabel>
                                                                </td>
                                                            </tr>
                                                            <%--<tr>
                                                                <th>Suffix :</th>
                                                                <td>
                                                                    <dx:ASPxLabel ID="lblRegSuffix" ClientInstanceName="lblRegSuffix" runat="server" Style="font-weight: bold;"></dx:ASPxLabel>
                                                                </td>
                                                            </tr>--%>
                                                            <tr>
                                                                <th>Date of Birth :</th>
                                                                <td>
                                                                    <dx:ASPxLabel ID="lblRegDOB" ClientInstanceName="lblRegDOB" runat="server" Style="font-weight: bold;"></dx:ASPxLabel>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <th>Gender :</th>
                                                                <td>
                                                                    <dx:ASPxLabel ID="lblRegGender" ClientInstanceName="lblRegGender" runat="server" Style="font-weight: bold;"></dx:ASPxLabel>
                                                                </td>
                                                            </tr>
                                                            <%--<tr>
                                                                <th>Civil Status :</th>
                                                                <td>
                                                                    <dx:ASPxLabel ID="lblRegCivilStatus" ClientInstanceName="lblRegCivilStatus" runat="server" Style="font-weight: bold;"></dx:ASPxLabel>
                                                                </td>
                                                            </tr>--%>
                                                            <tr>
                                                                <th>Citizenship :</th>
                                                                <td>
                                                                    <dx:ASPxLabel ID="lblRegCitz" ClientInstanceName="lblRegCitz" runat="server" Style="font-weight: bold;"></dx:ASPxLabel>
                                                                </td>
                                                            </tr>

                                                        </table>

                                                    </div>
                                                </div>
                                            </div>

                                            <div class="col s12 m12 l8 xl8">
                                                <div class="card">
                                                    <div class="card-content">

                                                        <dx:ASPxCallbackPanel runat="server" ID="cbpAction" ClientInstanceName="cbpAction" OnCallback="cbpAction_Callback">
                                                            <ClientSideEvents EndCallback="cbpActionEndCallback" />
                                                            <PanelCollection>
                                                                <dx:PanelContent>

                                                                    <asp:HiddenField ID="hidcbpAction" ClientIDMode="Static" runat="server" />
                                                                    <dx:ASPxHiddenField runat="server" ID="hidSelARPS" ClientInstanceName="hidSelARPS"></dx:ASPxHiddenField>

                                                                    <span class="card-title">ARPS List(s)</span>
                                                                    <dx:ASPxGridView ID="gridARPS" ClientInstanceName="gridARPS" runat="server" AutoGenerateColumns="false" KeyFieldName="Id" OnHtmlDataCellPrepared="gridARPS_HtmlDataCellPrepared" OnDataBound="gridARPS_DataBound" OnPageIndexChanged="gridARPS_PageIndexChanged">
                                                                        <ClientSideEvents CustomButtonClick="gridARPSAction" />
                                                                        <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />
                                                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                        <Settings ColumnMinWidth="90" />
                                                                        <Columns>
                                                                            <dx:GridViewDataTextColumn FieldName="Id" Caption="Id" VisibleIndex="1" Visible="false"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="SSRN" Caption="SSRN" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="FullName" Caption="FullName" VisibleIndex="3" Visible="false"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="LastName" Caption="Last Name" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="FirstName" Caption="First Name" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="MiddleName" Caption="Middle Name" VisibleIndex="6"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="Suffix" Caption="Suffix" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataDateColumn FieldName="BirthDate" Caption="DOB" VisibleIndex="8"></dx:GridViewDataDateColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="Sex" Caption="Gender" VisibleIndex="9"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="Citizenship" Caption="Citizenship" VisibleIndex="10"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataTextColumn FieldName="CivilStatus" Caption="Civil Status" VisibleIndex="11"></dx:GridViewDataTextColumn>
                                                                            <dx:GridViewDataBinaryImageColumn FieldName="Face" VisibleIndex="12">
                                                                                <PropertiesBinaryImage ImageHeight="60" ImageWidth="60" EnableServerResize="true"></PropertiesBinaryImage>
                                                                            </dx:GridViewDataBinaryImageColumn>
                                                                            <dx:GridViewCommandColumn Caption="Action" VisibleIndex="13">
                                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                                <CustomButtons>
                                                                                    <dx:GridViewCommandColumnCustomButton ID="VERIFY" Text="VERIFY" Visibility="AllDataRows">
                                                                                        <Styles Style-ForeColor="#333333"></Styles>
                                                                                    </dx:GridViewCommandColumnCustomButton>
                                                                                </CustomButtons>
                                                                            </dx:GridViewCommandColumn>
                                                                        </Columns>
                                                                        <Styles>
                                                                            <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                                                                            <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                                                            <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                                                                        </Styles>
                                                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                        </SettingsPager>

                                                                    </dx:ASPxGridView>

                                                                    <div class="row" style="padding: 0px 15px;">
                                                                        <dx:ASPxLabel ID="lblMsg" ClientInstanceName="lblMsg" runat="server" Text="" CssClass="lMsg2"></dx:ASPxLabel>
                                                                    </div>

                                                                    <%--<dx:ASPxPanel ID="pnlRemarks" ClientInstanceName="pnlRemarks" runat="server" ClientVisible="false">
                                                                        <PanelCollection>
                                                                            <dx:PanelContent>
                                                                                <div class="row">
                                                                                    <dx:ASPxMemo runat="server" ID="txtRemarks" ClientInstanceName="txtRemarks" Rows="5" MaxLength="1000" Caption="Remarks" Style="width: 100%; margin-bottom: 5px;" CaptionSettings-Position="Top">
                                                                                        <CaptionSettings Position="Top"></CaptionSettings>
                                                                                        <CaptionStyle CssClass="lbl124"></CaptionStyle>
                                                                                    </dx:ASPxMemo>
                                                                                </div>
                                                                                <div class="row">
                                                                                    <dx:ASPxButton runat="server" ID="btnStartApplication" AutoPostBack="false" CssClass="btn pull-right blue" ClientVisible="true" UseSubmitBehavior="false" Text="BEGIN TRANSACTION" Style="right: 5px;">
                                                                                        <ClientSideEvents Click="start_new_app" />
                                                                                    </dx:ASPxButton>
                                                                                </div>
                                                                            </dx:PanelContent>
                                                                        </PanelCollection>
                                                                    </dx:ASPxPanel>--%>

                                                                </dx:PanelContent>
                                                            </PanelCollection>
                                                        </dx:ASPxCallbackPanel>

                                                    </div>
                                                </div>
                                            </div>

                                            <div class="row right-align">
                                                <dx:ASPxButton runat="server" ID="btnNextApplication" ClientInstanceName="btnNextApplication" UseSubmitBehavior="false" AutoPostBack="false" CssClass="btn red" Visible="true" Text="BACK" Style="margin: 20px 10px;">
                                                    <ClientSideEvents Click="onBackClick" />
                                                </dx:ASPxButton>
                                            </div>

                                        </div>

                                        <%-- POPUP ACTIONS --%>
                                        <dx:ASPxPopupControl ID="PopupActions" ClientInstanceName="PopupActions" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
                                            PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="true" ShowCloseButton="true" CloseButtonImage-IconID="actions_close_16x16office2013"
                                            HeaderText="System Meesage" HeaderStyle-Paddings-PaddingBottom="15px" HeaderStyle-Paddings-PaddingTop="15px" HeaderStyle-Wrap="True"
                                            HeaderStyle-BackColor="#194569" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular"
                                            AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
                                            <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="500px" MaxWidth="500px" />
                                            <ContentCollection>
                                                <dx:PopupControlContentControl runat="server">
                                                    <div class="container1" style="padding: 0px 10px;">
                                                        <div class="row" style="padding: 20px;">
                                                            <dx:ASPxLabel ID="lblPopupMessageHead" ClientInstanceName="lblPopupMessageHead" runat="server" CssClass="popupMsgHead"></dx:ASPxLabel>
                                                            <dx:ASPxLabel ID="lblPopupMessage" ClientInstanceName="lblPopupMessage" runat="server" CssClass="popupMsgBody"></dx:ASPxLabel>
                                                        </div>
                                                    </div>
                                                </dx:PopupControlContentControl>
                                            </ContentCollection>
                                            <FooterTemplate>
                                                <div class="row" style="padding: 20px; background-color: #eeeeee;">
                                                    <div class="col s12">
                                                        <dx:ASPxButton ID="btnPopupActionSave" ClientInstanceName="btnPopupActionSave" runat="server" Text="Confirm" AutoPostBack="false" CssClass="blue pull-right" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="false">
                                                            <ClientSideEvents Click="SavePopupAction" />
                                                        </dx:ASPxButton>

                                                        <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="ASPxButton1" runat="server" Text="Close" AutoPostBack="false" CssClass="red pull-right" UseSubmitBehavior="false" AllowFocus="false" Style="margin-right: 5px;">
                                                            <ClientSideEvents Click="function(s,e){PopupActions.Hide();}" />
                                                        </dx:ASPxButton>
                                                    </div>
                                                </div>
                                            </FooterTemplate>
                                        </dx:ASPxPopupControl>

                                    </dx:PanelContent>
                                </PanelCollection>
                            </dx:ASPxCallbackPanel>
                        </div>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>

        </TabPages>
    </dx:ASPxPageControl>
</asp:Content>
