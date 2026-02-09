<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="cancelops.aspx.cs" Inherits="BIIS_PORTAL.annualreport.CancelOR" Async="true" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

    <script type="text/javascript">
        function onDetailsClick(s, e) {
            if (e.buttonID == 'DETAILS') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'ID;REF_NO;OPS_NO;ICARD_NO;APPTYPE_ID;ARIS_REG_ID;OL_TRANS_ID', OnDetailsValues);
            }
        }

        function OnDetailsValues(values) {

            $("#hidApplicID").val(values[0]);
            $("#hidRefNo").val(values[1]);
            $("#hidOPSno").val(values[2]);
            $("#hidICardNo").val(values[3]);
            $("#hidAppTypeID").val(values[4]);
            $("#hidArisRegId").val(values[5]);
            $("#hidOLTransId").val(values[6]);

            cbpGetDetails.PerformCallback();

            var indexTab = (MainPageControl.GetActiveTab()).index;
            MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab + 1));
        }

        function onBackClick() {
            var indexTab = (MainPageControl.GetActiveTab()).index;
            MainPageControl.SetActiveTab(MainPageControl.GetTab(indexTab - 1));
            location.reload();
        }

        function cbpGetDetailsEndCB() {

        }

        function onCancelOPS_Confirm() {
            popupConfirmCancelOPS.Show();
        }

        function SaveCancelOPS() {
            cbpStartAction.PerformCallback();
        }

        function Action_EndCallback() {

            var result = $("#cbActionResult").val();
            if (result == "success") {
                btnNextApplication.SetText("NEXT TRANSACTION");
            }
            
            popupConfirmCancelOPS.Hide();
        }

    </script>
    <link href="css/style.css" rel="stylesheet" />

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <dx:ASPxPageControl ID="MainPageControl" ClientInstanceName="MainPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
        <TabPages>
            <dx:TabPage Text="Main">
                <ContentCollection>
                    <dx:ContentControl>
                        <div class="container1" style="margin:0px 50px;">
                            <div class="row">
                                <div class="col s12">
                                    <h5 class="lblPageTitleHead">Annual Report OPS Cancellation</h5>
                                    <dx:ASPxLabel ID="lblUserLocation" ClientInstanceName="lblUserLocation" runat="server" CssClass="lblUserLoc"></dx:ASPxLabel>
                
                                    <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnDataBinding="MainGrid_DataBinding">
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
                                            <dx:GridViewDataTextColumn FieldName="ID" Caption="APPLICATION ID" ReadOnly="True" VisibleIndex="1" Visible="true">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="REF_NO" Caption="REFERENCE NO" VisibleIndex="2">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="APPLICANT_NAME" Caption="APPLICANT NAME" ReadOnly="True" VisibleIndex="3">
                                                <CellStyle HorizontalAlign="Left"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ICARD_NO" Caption="ICARD NO" VisibleIndex="4">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="OPS_NO" Caption="OPS NO" VisibleIndex="5">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="OPS_BY_USERNAME" Caption="OPS BY" VisibleIndex="6">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ARIS_REG_ID" Caption="ARIS_REG_ID" VisibleIndex="10" Visible="false">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                             <dx:GridViewDataTextColumn FieldName="OL_TRANS_ID" Caption="ARIS_REG_ID" VisibleIndex="10" Visible="false">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="OPS_DATE" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" SortOrder="Descending" Caption="OPS DATE" VisibleIndex="6">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="APPTYPE_ID" Caption="APPTYPE_ID" VisibleIndex="7" Visible="false"></dx:GridViewDataTextColumn>
                                            
                                            <dx:GridViewCommandColumn Caption="ACTION" VisibleIndex="7">
                                                <HeaderStyle HorizontalAlign="Center" />
                                                <CustomButtons>
                                                    <dx:GridViewCommandColumnCustomButton ID="DETAILS" Text="DETAILS" Visibility="AllDataRows">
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

            <dx:TabPage Text="Det">
                <ContentCollection>
                    <dx:ContentControl>

                        <div class="container1" style="margin:0px 50px;">

                            <dx:ASPxCallbackPanel runat="server" ID="cbpGetDetails" ClientInstanceName="cbpGetDetails" OnCallback="cbpGetDetails_Callback">
                                <ClientSideEvents EndCallback="cbpGetDetailsEndCB" />
                                <PanelCollection>
                                    <dx:PanelContent>

                                        <asp:HiddenField ID="cbPanelAction" ClientIDMode="Static" runat="server" />
                                        <asp:HiddenField ID="hidApplicID" ClientIDMode="Static" runat="server" />
                                        <asp:HiddenField ID="hidRefNo" ClientIDMode="Static" runat="server" />
                                        <asp:HiddenField ID="hidOPSno" ClientIDMode="Static" runat="server" />
                                        <asp:HiddenField ID="hidICardNo" ClientIDMode="Static" runat="server" />
                                        <asp:HiddenField ID="hidAppTypeID" ClientIDMode="Static" runat="server" />
                                        <asp:HiddenField ID="hidArisRegId" ClientIDMode="Static" runat="server" />
                                        <asp:HiddenField ID="hidOLTransId" ClientIDMode="Static" runat="server" />

                                        <div style="padding-top:20px; margin-bottom:20px;">
                                            <div class="row">
                                                <a href="#" onclick="onBackClick()" class="flow-text" style="float:left; color: #D0D0D0; margin-left:20px;"><i class="fa fa-arrow-left"></i>&nbsp;BACK |</a>
                                            
                                                <dx:ASPxLabel ID="lblSelOPSNo" ClientInstanceName="lblSelICardNo" runat="server" CssClass="head1"></dx:ASPxLabel>
                                                <dx:ASPxLabel ID="lblSelApplicID" ClientInstanceName="lblSelApplicID" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                                <dx:ASPxLabel ID="lblSelRefNo" ClientInstanceName="lblSelRefNo" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                                <dx:ASPxLabel ID="lblSelICardNo" ClientInstanceName="lblSelICardNo" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                            
                                                <dx:ASPxLabel ID="lblUser_Location" ClientInstanceName="lblUser_Location" runat="server" CssClass="sm13" Style="margin-right:40px;"></dx:ASPxLabel>
                                                <dx:ASPxLabel ID="lblUser_Name" ClientInstanceName="lblUser_Name" runat="server" CssClass="sm13"></dx:ASPxLabel>
                                            </div>
                                        </div>

                                        <div class="iprofile">
                                            <div class="row">
                                                <div class="col s12 m12 l5 xl5">

                                                    <div class="card" style="padding:20px;">
                                                        <div class="card-header">
                                                            <p class="title1">I-Card Profile Details</p>
                                                        </div>
                                                        <div class="card-body1">
                                                            <dx:ASPxBinaryImage ID="ProfileImage" runat="server" ShowLoadingImage="true" CssClass="profile_img1" AlternateText="IMG"></dx:ASPxBinaryImage>
                                                            <table id="tb_icarddetails">
                                                                <tr>
                                                                <th>ACR I-Card No. :</th>
                                                                <td><dx:ASPxLabel ID="lblICard" ClientInstanceName="lblICard" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel></td>
                                                                </tr>
                                                                <tr>
                                                                <th>SSRN :</th>
                                                                <td><dx:ASPxLabel ID="lblICSSRN" ClientInstanceName="lblICSSRN" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel></td>
                                                                </tr>
                                                                <tr>
                                                                <th>Fullname :</th>
                                                                <td><dx:ASPxLabel ID="lblICFullname" ClientInstanceName="lblICFullname" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel></td>
                                                                </tr>
                                                                <tr>
                                                                <th>DOB :</th>
                                                                <td><dx:ASPxLabel ID="lblICDOB" ClientInstanceName="lblICDOB" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel></td>
                                                                </tr>
                                                                <tr>
                                                                <th>Citizenship :</th>
                                                                <td><dx:ASPxLabel ID="lblICCitz" ClientInstanceName="lblICCitz" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel></td>
                                                                </tr>
                                                                <tr>
                                                                <th>Gender :</th>
                                                                <td><dx:ASPxLabel ID="lblICGender" ClientInstanceName="lblICGender" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel></td>
                                                                </tr>
                                                            </table>
                                                                    
                                                        </div>
                                                    </div>

                                                </div>
                                                <div class="col s12 m12 l7 xl7">
                                                    <div class="card">
                                                        <div class="card-header">
                                                            <p class="title1">OPS Details</p>
                                                        </div>

                                                        <dx:ASPxCallbackPanel runat="server" ID="cbpStartAction" ClientInstanceName="cbpStartAction" OnCallback="cbpStartAction_Callback">
                                                            <ClientSideEvents EndCallback="Action_EndCallback" />
                                                            <PanelCollection>
                                                                <dx:PanelContent>

                                                                    <asp:HiddenField ID="cbActionResult" ClientIDMode="Static" runat="server" />

                                                                    <div class="row" style="padding:0px;">
                                                                        <dx:ASPxGridView ID="gridAssessment" ClientInstanceName="gridAssessment" runat="server" AutoGenerateColumns="false" Width="100%" OnDataBinding="gridAssessment_DataBinding">
                                                                            <SettingsLoadingPanel ImagePosition="Top" />
                                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                            <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                            <Settings ColumnMinWidth="90" />
                                                                            <TotalSummary>
                                                                                <dx:ASPxSummaryItem FieldName="TOTAL" ShowInColumn="TOTAL" SummaryType="Sum" DisplayFormat="TOTAL = #,###" />
                                                                            </TotalSummary>
                                                                            <Settings ShowFooter="true" />                          
                                                                            <Styles>
                                                                                <Footer Font-Size="Large" ForeColor="Black" Font-Bold="true"></Footer>
                                                                            </Styles>
                                                                            <Columns>
                                                                                <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" ReadOnly="True" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="NAME" Caption="DESCRIPTION" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="PRICE" Caption="ITEM FEE" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="QTY" Caption="QTY" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                                                                <dx:GridViewDataTextColumn FieldName="TOTAL" Caption="TOTAL" VisibleIndex="4" EditFormSettings-Visible="False"></dx:GridViewDataTextColumn>
                                                                            </Columns>
                                                                            <Styles>
                                                                                <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                            </Styles>

                                                                        </dx:ASPxGridView>
                                                                    </div>
                                                                    <div class="row">
                                                                        <dx:ASPxMemo runat="server" ID="txtRemarks" ClientInstanceName="txtRemarks" Rows="5" MaxLength="1000" Caption="Remarks" style="width:100%; margin-bottom:5px;" CaptionSettings-Position="Top">
                                                                            <CaptionSettings Position="Top"></CaptionSettings>
                                                                            <CaptionStyle CssClass="lbl124"></CaptionStyle>
                                                                        </dx:ASPxMemo>
                                                                    </div>
                                                                    <div class="row" style="padding:5px">
                                                                        <dx:ASPxButton runat="server" ID="btnCancelOPS" ClientInstanceName="btnCancelOPS" AutoPostBack="false" CssClass="btn pull-right green" Visible="true" Text="CANCEL OPS" Style="margin-top: 10px;">
                                                                            <ClientSideEvents Click="onCancelOPS_Confirm" />
                                                                        </dx:ASPxButton>
                                                                    </div>

                                                                    <div class="row" style="padding:0px 15px;">
                                                                        <dx:ASPxLabel ID="lblMsg" ClientInstanceName="lblMsg" runat="server" Text="" style="text-transform:none; float:right; font-size:16px; margin:2px 5px !important; width:auto; text-align:left; font-weight:bold; letter-spacing:0.5px; color:#26580F;"></dx:ASPxLabel>
                                                                    </div>

                                                                </dx:PanelContent>
                                                            </PanelCollection>
                                                        </dx:ASPxCallbackPanel>

                                                        

                                                    </div>

                                                    <div class="row right-align">
                                                        <dx:ASPxButton runat="server" ID="btnNextApplication" ClientInstanceName="btnNextApplication" AutoPostBack="false" CssClass="btn red" Visible="true" Text="BACK" Style="margin: 20px 10px;">
                                                            <ClientSideEvents Click="onBackClick" />
                                                        </dx:ASPxButton>
                                                    </div>
                                                </div>
                                            </div>
                                        
                                        </div>
                                        <%--POPUP--%>
                                        <dx:ASPxPopupControl ID="popupConfirmCancelOPS" ClientInstanceName="popupConfirmCancelOPS" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
                                            PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="false" ShowHeader="false"
                                            AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
                                            <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="450px" />
                                            <ContentCollection>
                                                <dx:PopupControlContentControl runat="server">
                                                    <div class="container1" style="padding:40px;">
                                                        <div class="row">
                                                            <h4 style="text-align:center;">Confirm Cancel OPS</h4>
                                                            <label style="text-align:center; float:left; width:100%; font-size:16px; margin-bottom:30px; color:#000000; font-weight:500;">Are you sure you want to <b>CANCEL OPS</b> for this application?</label>
                                                        </div>
                                                        <div class="row center-align">
                                                            <dx:ASPxButton ID="btnClosePopup" ClientInstanceName="btnClosePopup" runat="server" Text="No, Close!" AutoPostBack="false" CssClass="btn red" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                                <ClientSideEvents Click="function(s,e){popupConfirmCancelOPS.Hide();}" />
                                                            </dx:ASPxButton>
                                                            <dx:ASPxButton ID="btnCancelSaveOPS" ClientInstanceName="btnCancelSaveOPS" runat="server" Text="Yes, Cancel It!" AutoPostBack="false" CssClass="btn green" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                                <ClientSideEvents Click="SaveCancelOPS" />
                                                            </dx:ASPxButton>
                                                        </div>
                                                    </div>
                                                </dx:PopupControlContentControl>
                                            </ContentCollection>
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
