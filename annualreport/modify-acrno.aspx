<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="modify-acrno.aspx.cs" Inherits="BIIS_PORTAL.annualreport.modify_acrno" Async="true" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link href="css/style.css" rel="stylesheet" />
    <script src="js/modifyicard.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <dx:ASPxCallbackPanel runat="server" ID="cbpAction" ClientInstanceName="cbpAction" OnCallback="cbpAction_Callback">
        <ClientSideEvents EndCallback="cbpActionEndCB" />
        <PanelCollection>
            <dx:PanelContent>

                <asp:HiddenField ID="cbPanelAction" ClientIDMode="Static" runat="server" />

                <asp:HiddenField runat="server" ID="hidArisRegIdId" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidAppTypeId" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidAppTypeName" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidRefNo" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidIcardNo" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidACRPaperBased" ClientIDMode="Static" />

                <div class="container">
                    <div class="row">
                        <div class="col s12">

                            <h5 class="lblPageTitleHead">Annual Report Modify Registration Details</h5>
                            <dx:ASPxLabel ID="lblUserLocation" ClientInstanceName="lblUserLocation" runat="server" CssClass="lblUserLoc"></dx:ASPxLabel>
                       
                            
                            <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnDataBinding="MainGrid_DataBinding" OnHtmlDataCellPrepared="MainGrid_HtmlDataCellPrepared">
                                <ClientSideEvents CustomButtonClick="onDetailsClick" />
                                <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />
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
                                    <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="REF_NO" Caption="REFERENCE NO" VisibleIndex="1">
                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="APPTYPE" Caption="APPLICATION TYPE" VisibleIndex="3" Visible="false"></dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="APPTYPE_ID" Caption="APPTYPEID" Visible="false" ReadOnly="True" VisibleIndex="2">
                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="APPLICANT" Caption="APPLICANT NAME" ReadOnly="True" VisibleIndex="3">
                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="ICARD_NO" Caption="ICARD NO" VisibleIndex="4">
                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataTextColumn FieldName="APB" Caption="PAPER BASED" VisibleIndex="5" Visible="true">
                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                    </dx:GridViewDataTextColumn>
                                    <dx:GridViewDataDateColumn FieldName="APPOINTMENT_DATE" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" SortOrder="Ascending" Caption="APPOINTMENT DATE" VisibleIndex="6" Visible="false"><PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy"></PropertiesDateEdit>
                                        <CellStyle HorizontalAlign="Center"></CellStyle>
                                    </dx:GridViewDataDateColumn>
                                            
                                    <dx:GridViewCommandColumn Caption=" " VisibleIndex="5">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <CustomButtons>
                                            <dx:GridViewCommandColumnCustomButton ID="MODIFYACR" Text="ACR I-Card" Image-IconID="view_card_16x16devav" Visibility="AllDataRows">
                                                <Styles Style-ForeColor="#333333"></Styles>
                                            </dx:GridViewCommandColumnCustomButton>
                                            <dx:GridViewCommandColumnCustomButton ID="MODIFYPB" Text="Paper Based" Image-IconID="edit_edit_16x16office2013" Visibility="AllDataRows">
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
                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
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

                            <a href="evaluation.aspx" target="_parent" id="lnkModAcrNo" class="btn blue pull-right">GO TO Annual Report Assessment</a>
                        </div>
                    </div>
                </div>

                <%--UPDATE ACR--%>
                <dx:ASPxPopupControl ID="popup_modify_acr" ClientInstanceName="popup_modify_acr" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
                    PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="true" ShowCloseButton="true" CloseButtonImage-IconID="actions_close_16x16office2013"
                    HeaderText="Update ACR I-Card Number" HeaderStyle-Paddings-PaddingBottom="15px" HeaderStyle-Paddings-PaddingTop="15px" HeaderStyle-Wrap="True"
                    HeaderStyle-BackColor="#194569" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular"
                    AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
                    <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="500px" />
                    <ContentCollection>
                        <dx:PopupControlContentControl runat="server">
                            <div class="container1" style="padding:0px 40px;">
                                <div class="row" style="padding:20px;">
                                
                                    <div class="col s12">
                                        <dx:ASPxTextBox ID="txtOldNum" ClientInstanceName="txtOldNum" runat="server" Caption="Current I-Card No. :" style="width:100%; margin-bottom:5px;" ClientEnabled="false" ReadOnly="true">
                                            <CaptionStyle CssClass="lbl123"></CaptionStyle>
                                        </dx:ASPxTextBox>

                                        <dx:ASPxTextBox ID="txtNewNum" ClientInstanceName="txtNewNum" runat="server" Caption="New I-Card No. :" style="width:100%; margin-bottom:5px;">
                                            <CaptionStyle CssClass="lbl123"></CaptionStyle>
                                        </dx:ASPxTextBox>
                                    </div>
                                    <div class="col s12 center-align" style="padding:0px 15px;">
                                        <dx:ASPxLabel ID="lblMsg" ClientInstanceName="lblMsg" runat="server" Text="" style="text-transform:none; float:right; font-size:16px; margin:2px 5px !important; width:auto; text-align:left; font-weight:bold; letter-spacing:0.5px; color:#26580F;"></dx:ASPxLabel>
                                    </div>
 
                                </div>
                            </div>
                        </dx:PopupControlContentControl>
                    </ContentCollection>
                    <FooterTemplate>
                        <div class="row" style="padding:20px; background-color:#eeeeee;">
                            <div class="col s12">
                                <dx:ASPxButton ID="btnSaveAcr" ClientInstanceName="btnSaveAcr" runat="server" Text="Save" AutoPostBack="false" CssClass="btn green pull-right" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" Style="margin-left:5px;">
                                    <ClientSideEvents Click="saveNewACR" />
                                </dx:ASPxButton>
                                <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="ASPxButton1" runat="server" Text="Close" AutoPostBack="false" CssClass="btn red pull-right" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                    <ClientSideEvents Click="function(s,e){popup_modify_acr.Hide();}" />
                                </dx:ASPxButton>
                            </div>
                        </div>
                    </FooterTemplate>
                </dx:ASPxPopupControl>


                <%--UPDATE PB--%>
                <dx:ASPxPopupControl ID="popup_modify_pb" ClientInstanceName="popup_modify_pb" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
                    PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="true" ShowCloseButton="true" CloseButtonImage-IconID="actions_close_16x16office2013"
                    HeaderText="Update Paper Based Value" HeaderStyle-Paddings-PaddingBottom="15px" HeaderStyle-Paddings-PaddingTop="15px" HeaderStyle-Wrap="True"
                    HeaderStyle-BackColor="#194569" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular"
                    AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
                    <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="500px" />
                    <ContentCollection>
                        <dx:PopupControlContentControl runat="server">
                            <div class="container1" style="padding:0px 40px;">
                                <div class="row" style="padding:20px;">
                                
                                    <div class="col s12">
                                        <dx:ASPxTextBox ID="txtOldPBValue" ClientInstanceName="txtOldPBValue" runat="server" Caption="Current Value :" style="width:100%; margin-bottom:5px;" ClientEnabled="false" ReadOnly="true">
                                            <CaptionStyle CssClass="lbl123"></CaptionStyle>
                                        </dx:ASPxTextBox>

                                        <dx:ASPxComboBox Width="100%" runat="server" ID="cmbPBVal" ClientInstanceName="cmbPBVal" Caption="New Value" CaptionSettings-Position="Left">
                                            <CaptionStyle CssClass="lbl123"></CaptionStyle>
                                            <Items>
                                                <dx:ListEditItem Text="YES" Value="1" />
                                                <dx:ListEditItem Text="NO" Value="0" />
                                            </Items>
                                        </dx:ASPxComboBox>
                                    </div>
                                    <div class="col s12 center-align" style="padding:0px 15px;">
                                        <dx:ASPxLabel ID="lblMsg1" ClientInstanceName="lblMsg1" runat="server" Text="" style="text-transform:none; float:right; font-size:16px; margin:2px 5px !important; width:auto; text-align:left; font-weight:bold; letter-spacing:0.5px; color:#26580F;"></dx:ASPxLabel>
                                    </div>
 
                                </div>
                            </div>
                        </dx:PopupControlContentControl>
                    </ContentCollection>
                    <FooterTemplate>
                        <div class="row" style="padding:20px; background-color:#eeeeee;">
                            <div class="col s12">
                                <dx:ASPxButton ID="btnSavePb" ClientInstanceName="btnSavePb" runat="server" Text="Save" AutoPostBack="false" CssClass="btn green pull-right" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true" Style="margin-left:5px;">
                                    <ClientSideEvents Click="saveNewPB" />
                                </dx:ASPxButton>
                                <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="ASPxButton1" runat="server" Text="Close" AutoPostBack="false" CssClass="btn red pull-right" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                    <ClientSideEvents Click="function(s,e){popup_modify_pb.Hide();}" />
                                </dx:ASPxButton>
                            </div>
                        </div>
                    </FooterTemplate>
                </dx:ASPxPopupControl>



            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
</asp:Content>
