<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="eval-specificyear.aspx.cs" Inherits="BIIS_PORTAL.annualreport.eval_specificyear" Async="true" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link href="css/style.css" rel="stylesheet" />
    <script src="js/evaljs.js"></script>
    <script src="js/webcam.js"></script>
    <script src="js/cam.js"></script>
    <script>
        function startSearching() {
            cbpGetDetails.PerformCallback("SearchRef");
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <iframe id="FrameToPrint" name="PrintingFrame" style="position: center; display: none; height: 500px; width: 1000px"></iframe>

    <dx:ASPxCallbackPanel runat="server" ID="cbpGetDetails" ClientInstanceName="cbpGetDetails" OnCallback="cbpGetDetails_Callback">
        <ClientSideEvents EndCallback="cbpGetDetailsEndCB" />
        <PanelCollection>
            <dx:PanelContent>

                <asp:HiddenField ID="cbPanelAction" ClientIDMode="Static" runat="server" />

                <asp:HiddenField runat="server" ID="hidSSRNID" ClientIDMode="Static" />

                <asp:HiddenField runat="server" ID="hidCapturedImg" ClientIDMode="Static" />

                <asp:HiddenField runat="server" ID="hidArisRegIdId" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidAppTypeId" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidAppTypeName" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidRefNo" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidIcardNo" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidActiveIcardNo" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidACRPaperBased" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidOLTransId" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hidAge" ClientIDMode="Static" />

                <asp:HiddenField runat="server" ID="hidApplicId" ClientIDMode="Static" />

                <dx:ASPxPageControl ID="MainPageControl" ClientInstanceName="MainPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                    <TabPages>
                        <%--GRID LISTS--%>
                        <dx:TabPage Text="Main">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <div class="container1" style="margin: 0px 150px;">
                                        <div class="row">
                                            <div class="col s12 m12 l12 xl12">
                                                <h5 class="lblPageTitleHead" style="color:red;">Annual Report Assessment Other OPS</h5>
                                                <dx:ASPxLabel ID="lblUserLocation" ClientInstanceName="lblUserLocation" runat="server" CssClass="lblUserLoc"></dx:ASPxLabel>

                                                <div class="row" style="padding:30px;">
                                                    <h5 style="text-align: center">Note: Kindly Input the <b>EXACT REFERENCE NUMBER or ACR I-CARD NUMBER</b> as your search parameters. </h5>
                                                    <br />
                                                    <div class="col s6 offset-s3">
                                                        <dx:ASPxButtonEdit runat="server" ID="txtSearchBox" ClientInstanceName="txtSearchBox" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search your Reference Number or ACR I-Card Number..." Width="100%" Style="padding:10px; text-transform:uppercase !important;" AutoPostBack="false">
                                                            <ValidationSettings ErrorDisplayMode="Text" Display="Dynamic">
                                                                <RequiredField IsRequired="true" ErrorText="Required." />
                                                            </ValidationSettings>
                                                            <Buttons>
                                                                <dx:EditButton Text="&#xf002;" />
                                                            </Buttons>
                                                            <ButtonStyle BackColor="#507dc1" Font-Size="X-Large" ForeColor="White"></ButtonStyle>
                                                            <ClientSideEvents ButtonClick="function(s, e) { startSearching(); }" />
                                                            <ClientSideEvents KeyPress="function(s,e){ if (event.keyCode === 13) { return false; } }" />
                                                        </dx:ASPxButtonEdit>
                                                    </div>
                                                </div>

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

                                                    <%--<SettingsSearchPanel CustomEditorID="txtSearch" Delay="1000" />--%>
                                                    <Columns>
                                                        <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        
                                                        <dx:GridViewDataTextColumn FieldName="OLTID" Caption="OL TRANS ID" VisibleIndex="6" Visible="false">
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
                                                        <dx:GridViewDataTextColumn FieldName="APB" Caption="PAPER BASED" VisibleIndex="5" Visible="false">
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        </dx:GridViewDataTextColumn>
                                                        <%--<dx:GridViewDataDateColumn FieldName="APPOINTMENT_DATE" PropertiesDateEdit-DisplayFormatString="MMM dd, yyyy" SortOrder="Ascending" Caption="APPOINTMENT DATE" VisibleIndex="5">
                                                            <PropertiesDateEdit DisplayFormatString="MMM dd, yyyy"></PropertiesDateEdit>
                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                        </dx:GridViewDataDateColumn>--%>

                                                        <dx:GridViewCommandColumn Caption=" " VisibleIndex="5">
                                                            <HeaderStyle HorizontalAlign="Center" />
                                                            <CustomButtons>
                                                                <dx:GridViewCommandColumnCustomButton ID="DETAILS" Text="Assess" Image-IconID="view_card_16x16devav" Visibility="AllDataRows">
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
                                                    <%--<Toolbars>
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
                                                    </Toolbars>--%>
                                                </dx:ASPxGridView>

                                                <a href="modify-acrno.aspx" target="_parent" id="lnkModReg1" class="btn blue pull-right">MODIFY REGISTRATION DETAILS</a>
                                            </div>
                                        </div>
                                    </div>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                        <%--CLIENT DETAILS--%>
                        <dx:TabPage Text="sub">
                            <ContentCollection>
                                <dx:ContentControl>


                                    <%--SELECTED DETAILS--%>
                                    <div style="padding-top: 20px;">
                                        <div class="row">
                                            <a href="#" onclick="onBackClick()" class="flow-text" style="float: left; color: #D0D0D0; margin-left: 20px;"><i class="fa fa-arrow-left"></i>&nbsp;BACK |</a>
                                            <dx:ASPxLabel ID="lblSelRefNo" ClientInstanceName="lblSelRefNo" runat="server" CssClass="head1"></dx:ASPxLabel>
                                            <dx:ASPxLabel ID="lblSelAppTypeName" ClientInstanceName="lblSelAppTypeName" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                            <dx:ASPxLabel ID="lblSelICardNo" ClientInstanceName="lblSelICardNo" runat="server" CssClass="sm12"></dx:ASPxLabel>

                                            <dx:ASPxLabel ID="lblUser_Location" ClientInstanceName="lblUser_Location" runat="server" CssClass="sm13" Style="margin-right: 40px;"></dx:ASPxLabel>
                                            <dx:ASPxLabel ID="lblUser_Name" ClientInstanceName="lblUser_Name" runat="server" CssClass="sm13"></dx:ASPxLabel>
                                        </div>
                                    </div>

                                    <%--PROFILE DETAILS--%>
                                    <div class="iprofile">
                                        <div class="container1">
                                            <div class="row">
                                                <div class="col s12 m12 l3 xl3">
                                                    <%--ICARD PHOTO--%>
                                                    <div class="card">
                                                        <div class="card-header center-align">

                                                            <div class="row">
                                                                <div class="col s6" style="padding: 0px !important;">
                                                                    <dx:ASPxBinaryImage ID="ProfileImage" runat="server" ShowLoadingImage="true" CssClass="profile_img"></dx:ASPxBinaryImage>
                                                                </div>
                                                                <div class="col s6" style="padding: 0px !important;">
                                                                    <%--<dx:ASPxBinaryImage ID="CapturedImage" runat="server" ShowLoadingImage="true" CssClass="profile_img"></dx:ASPxBinaryImage>--%>
                                                                    <dx:ASPxImage ID="ImageCaptured" ClientInstanceName="ImageCaptured" runat="server" CssClass="profile_img"></dx:ASPxImage>
                                                                </div>
                                                                <div class="col s12" style="padding: 0px !important;">
                                                                    <dx:ASPxButton ID="btnCapturePhoto" ClientInstanceName="btnCapturePhoto" runat="server" Text="Capture Photo" CssClass="btn" AutoPostBack="false" UseSubmitBehavior="false" AllowFocus="false" Style="height: 24px !important; width: 100% !important; margin-bottom: 20px;">
                                                                        <ClientSideEvents Click="AddTakePhotoClick" />
                                                                    </dx:ASPxButton>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div class="card-body center-align">
                                                            <dx:ASPxLabel ID="lblICFullname" ClientInstanceName="lblICFullname" runat="server" Text="..." CssClass="fname"></dx:ASPxLabel>
                                                            <dx:ASPxLabel ID="lblICDOBG" ClientInstanceName="lblICDOBG" runat="server" Text="..." CssClass="cbody" Style="color: #800000; font-weight: bold;"></dx:ASPxLabel>

                                                            <dx:ASPxLabel ID="lblICGender" ClientInstanceName="lblICGender" runat="server" Text="..." CssClass="cbody"></dx:ASPxLabel>
                                                            <dx:ASPxLabel ID="lblICSSRN" ClientInstanceName="lblICSSRN" runat="server" Text="..." CssClass="cbody"></dx:ASPxLabel>
                                                        </div>
                                                    </div>
                                                    <%--LINKS--%>
                                                    <div class="card">
                                                        <div class="card-header" style="margin: 0px 10px;">
                                                            <p class="title1">Other Links</p>
                                                        </div>
                                                        <dx:ASPxHyperLink ID="lnk1" runat="server" Text="ACR Information (Logs)" CssClass="lnk1">
                                                            <ClientSideEvents Click="OnPopUp_ACRInfo_CLick" />
                                                        </dx:ASPxHyperLink>

                                                        <dx:ASPxHyperLink ID="ASPxHyperLink1" runat="server" Text="Online Registration Details" CssClass="lnk1">
                                                            <ClientSideEvents Click="OnPopUp_OnlineApp_CLick" />
                                                        </dx:ASPxHyperLink>

                                                        <dx:ASPxHyperLink ID="ASPxHyperLink2" runat="server" Text="Annual Report Payment Update" CssClass="lnk1">
                                                            <ClientSideEvents Click="OnPopUp_ARPaymentUpdate_CLick" />
                                                        </dx:ASPxHyperLink>

                                                        <dx:ASPxHyperLink ID="ASPxHyperLink3" runat="server" Text="Annual Report Payment Verification" CssClass="lnk1" Style="border: none !important;">
                                                            <ClientSideEvents Click="OnPopUp_ARPaymentVerification_CLick" />
                                                        </dx:ASPxHyperLink>
                                                    </div>
                                                </div>


                                                <%--RIGHT CONTAINER--%>
                                                <div class="col s12 m12 l9 xl9">
                                                    <div class="card">
                                                        <div class="row">
                                                            <%--ICARD DETAILS--%>
                                                            <div class="col s12 m12 l8 xl8" style="padding: 5px;">
                                                                <div class="card-header">
                                                                    <p class="title1">ACR I-Card Details</p>
                                                                </div>
                                                                <div class="card-body1">

                                                                    <table id="tb_icarddetails">
                                                                        <tr>
                                                                            <th>ACR I-Card No. :</th>
                                                                            <td>
                                                                                <dx:ASPxLabel ID="lblICard" ClientInstanceName="lblICard" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                                                            </td>
                                                                        </tr>
                                                                        <%--<tr>
                                                                            <th>SSRN :</th>
                                                                            <td>
                                                                                
                                                                            </td>
                                                                        </tr>--%>
                                                                        <tr>
                                                                            <th>Authorized Stay :</th>
                                                                            <td>
                                                                                <dx:ASPxLabel ID="lblICAuthStay" ClientInstanceName="lblICAuthStay" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <th>Citizenship :</th>
                                                                            <td>
                                                                                <dx:ASPxLabel ID="lblICCitz" ClientInstanceName="lblICCitz" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <th>Address :</th>
                                                                            <td>
                                                                                <dx:ASPxLabel ID="lblICAddress" ClientInstanceName="lblICAddress" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <th>Card Issued :</th>
                                                                            <td>
                                                                                <dx:ASPxLabel ID="lblICIssuedAt" ClientInstanceName="lblICIssuedAt" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                                                            </td>
                                                                        </tr>
                                                                        <%--<tr>
                                                                        <th>Card Date Issued</th>
                                                                        <td><dx:ASPxLabel ID="lblICDateIssued" ClientInstanceName="lblICDateIssued" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel></td>
                                                                        </tr>--%>
                                                                        <tr>
                                                                            <th>Status :</th>
                                                                            <td>
                                                                                <dx:ASPxLabel ID="lblICStatus" ClientInstanceName="lblICStatus" runat="server" Text="..." CssClass="cbody2"></dx:ASPxLabel>
                                                                            </td>
                                                                        </tr>
                                                                    </table>

                                                                </div>
                                                            </div>

                                                            <%--AR PAYMENTS--%>
                                                            <div class="col s12 m12 l4 xl4" style="padding: 5px;">
                                                                <div class="card-header">
                                                                    <p class="title1">Annual Report Payments</p>
                                                                </div>
                                                                <div class="row" style="padding: 0px 5px;">

                                                                    <dx:ASPxCallbackPanel runat="server" ID="cbpGetPaymentLists" ClientInstanceName="cbpGetPaymentLists" OnCallback="cbpGetPaymentLists_Callback">
                                                                        <PanelCollection>
                                                                            <dx:PanelContent>

                                                                                <dx:ASPxGridView ID="gridARpayments" ClientInstanceName="gridARpayments" runat="server" AutoGenerateColumns="false" Width="100%" OnDataBinding="gridARpayments_DataBinding" OnHtmlDataCellPrepared="gridARpayments_HtmlDataCellPrepared" OnHtmlRowPrepared="gridARpayments_HtmlRowPrepared">
                                                                                    <Settings ShowFooter="false" />
                                                                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                    <SettingsPager Position="Bottom" AlwaysShowPager="false" Mode="ShowPager" PageSize="5">
                                                                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                    </SettingsPager>
                                                                                    <Settings ColumnMinWidth="90" />
                                                                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                    <SettingsLoadingPanel ImagePosition="Top" />
                                                                                    <Columns>
                                                                                        <dx:GridViewDataTextColumn FieldName="YEAR" Caption="AR Year" VisibleIndex="1">
                                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                        </dx:GridViewDataTextColumn>
                                                                                        <dx:GridViewDataTextColumn FieldName="ORNUMBER" Caption="OR Number" VisibleIndex="2">
                                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                        </dx:GridViewDataTextColumn>
                                                                                        <dx:GridViewDataTextColumn FieldName="OFFICER" Caption="Reg. Officer" VisibleIndex="3">
                                                                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                                                                        </dx:GridViewDataTextColumn>
                                                                                        <dx:GridViewDataTextColumn FieldName="STATUS_DESC" Caption="Status Desc" VisibleIndex="4" Visible="false"></dx:GridViewDataTextColumn>
                                                                                        <dx:GridViewDataTextColumn FieldName="REPDATE" Caption="Date Reported" VisibleIndex="5" Visible="false"></dx:GridViewDataTextColumn>
                                                                                        <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="Remarks" VisibleIndex="6" Visible="false"></dx:GridViewDataTextColumn>
                                                                                    </Columns>
                                                                                    <Styles>
                                                                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                        <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                                                                                    </Styles>

                                                                                </dx:ASPxGridView>



                                                                            </dx:PanelContent>
                                                                        </PanelCollection>
                                                                    </dx:ASPxCallbackPanel>

                                                                </div>

                                                            </div>
                                                        </div>
                                                    </div>

                                                    <%--ASSESSMENT OF FEES--%>
                                                    <div class="card">
                                                        <div class="card-header">
                                                            <p class="title1">Assessment of Fees</p>
                                                        </div>
                                                        <div class="card-body">

                                                            <dx:ASPxCallbackPanel runat="server" ID="cbpAssessmentAction" ClientInstanceName="cbpAssessmentAction" OnCallback="cbpAssessmentAction_Callback">
                                                                <ClientSideEvents EndCallback="AssessmentAction_EndCallback" />
                                                                <PanelCollection>
                                                                    <dx:PanelContent>

                                                                        <asp:HiddenField ID="hidAssessmentAction" ClientIDMode="Static" runat="server" />
                                                                        <asp:HiddenField ID="hidAssessmentActionEndCalllback" ClientIDMode="Static" runat="server" />
                                                                        <asp:HiddenField ID="hidTransMsg" ClientIDMode="Static" runat="server" />

                                                                        <asp:HiddenField ID="hidExemptedSaveDatatrail" ClientIDMode="Static" runat="server" Value="1" />

                                                                        <div class="row" style="padding: 0px;">

                                                                            <%--ASSESSMENT TRANS AND FINE--%>
                                                                            <div class="col s12 m12 l5 xl5" style="background-color: #FAFAFA; border-radius: 5px; border: 1px solid #EEEEEE;">
                                                                                <div class="row" style="padding: 5px 15px;">
                                                                                    <p style="font-size: 16px;">Select Transaction Type</p>
                                                                                    <dx:ASPxComboBox runat="server" ID="cmbFeesTempAnnualReport" ClientInstanceName="cmbFeesTempAnnualReport" Width="100%" TextField="NAME" ValueField="ID">
                                                                                        <ClientSideEvents SelectedIndexChanged="onOPS_CMBChange" />
                                                                                    </dx:ASPxComboBox>
                                                                                    <asp:SqlDataSource ID="sqlFeesTempAnnualReport" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>'></asp:SqlDataSource>
                                                                                </div>
                                                                                <hr />
                                                                                <dx:ASPxPanel ID="pnlARYear" runat="server" Visible="false">
                                                                                    <PanelCollection>
                                                                                        <dx:PanelContent>
                                                                                            <div class="row" style="padding: 5px 15px;">
                                                                                                <p style="font-size: 16px;">
                                                                                                    Add Annual Report Year Payment
                                                                                                    <br />
                                                                                                    <b style="color: #730000">(FOR ANNUAL REPORT FINE ONLY)</b>
                                                                                                </p>
                                                                                                <div class="row" style="padding: 5px 15px;">
                                                                                                    <dx:ASPxComboBox runat="server" ID="cmbYears" ClientInstanceName="cmbYears" Style="float: left; width: 30%; height: auto;"></dx:ASPxComboBox>
                                                                                                    <dx:ASPxButton runat="server" ID="btnAddARYear" ClientInstanceName="btnAddARYear" AutoPostBack="false" CssClass="btn" Text="+" Style="float: left; padding: 5px 1px !important; width: 15%; height: auto; margin: 2px 2px;">
                                                                                                        <ClientSideEvents Click="addARYear" />
                                                                                                    </dx:ASPxButton>
                                                                                                    <dx:ASPxTextBox runat="server" ID="txtAddedYear" ClientInstanceName="txtAddedYear" ClientReadOnly="true" Style="float: left; width: 53.5%; height: auto;" BackColor="#f2fbff"></dx:ASPxTextBox>
                                                                                                </div>
                                                                                                <div class="row" style="padding: 0px;">
                                                                                                    <p style="float: left; font-size: 16px; margin: 12px 5px !important; width: 120px; text-align: right;">Annual Report</p>
                                                                                                    <dx:ASPxTextBox runat="server" ID="txtAddedARQty" ClientInstanceName="txtAddedARQty" MaskSettings-Mask="<0..999>" ClientReadOnly="true" Style="float: right; width: 55%; height: auto;" BackColor="#f2fbff">
                                                                                                        <MaskSettings Mask="&lt;0..999&gt;"></MaskSettings>
                                                                                                    </dx:ASPxTextBox>

                                                                                                    <p style="float: left; font-size: 16px; margin: 12px 5px !important; width: 120px; text-align: right;">Annual Report Fine</p>
                                                                                                    <dx:ASPxTextBox runat="server" ID="txtAddedARFineQty" ClientInstanceName="txtAddedARFineQty" MaskSettings-Mask="<0..999>" ClientReadOnly="true" Style="float: right; width: 55%; height: auto;" BackColor="#f2fbff">
                                                                                                        <MaskSettings Mask="&lt;0..999&gt;"></MaskSettings>
                                                                                                    </dx:ASPxTextBox>
                                                                                                </div>
                                                                                                <div class="row" style="padding: 10px 15px;">

                                                                                                    <dx:ASPxButton runat="server" ID="btnResetARF" ClientInstanceName="btnResetARF" AutoPostBack="false" CssClass="btn" Text="Reset" Style="float: right; padding: 5px 1px !important; width: 30%; height: auto; margin: 2px 2px;">
                                                                                                        <ClientSideEvents Click="resetARF" />
                                                                                                    </dx:ASPxButton>

                                                                                                    <dx:ASPxButton runat="server" ID="btnEditARF" ClientInstanceName="btnEditARF" AutoPostBack="false" CssClass="btn" Text="Edit" Style="float: right; padding: 5px 1px !important; width: 30%; height: auto; margin: 2px 2px;">
                                                                                                        <ClientSideEvents Click="editARF" />
                                                                                                    </dx:ASPxButton>

                                                                                                    <dx:ASPxButton runat="server" ID="btnAddARF" ClientInstanceName="btnAddARF" AutoPostBack="false" CssClass="btn" Text="Add/Update" Style="float: right; padding: 5px 1px !important; width: 31%; height: auto; margin: 2px 2px;">
                                                                                                        <ClientSideEvents Click="addARF" />
                                                                                                    </dx:ASPxButton>

                                                                                                </div>

                                                                                            </div>
                                                                                        </dx:PanelContent>
                                                                                    </PanelCollection>
                                                                                </dx:ASPxPanel>
                                                                            </div>

                                                                            <%--ASSESSMENT GRID--%>
                                                                            <div class="col s12 m12 l7 xl7" style="">
                                                                                <div class="row" style="padding: 0px;">
                                                                                    <dx:ASPxGridView ID="gridAssessment" ClientInstanceName="gridAssessment" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID">
                                                                                        <Settings ShowFooter="true" />
                                                                                        <Styles>
                                                                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                        </Styles>

                                                                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                                        <Settings ColumnMinWidth="90" />
                                                                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                                        <SettingsLoadingPanel ImagePosition="Top" />
                                                                                        <Columns>
                                                                                            <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" ReadOnly="True" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                                            <dx:GridViewDataTextColumn FieldName="NAME" Caption="DESCRIPTION" VisibleIndex="1" Settings-AllowSort="False">
                                                                                                <Settings AllowSort="False"></Settings>
                                                                                            </dx:GridViewDataTextColumn>
                                                                                            <dx:GridViewDataTextColumn FieldName="PRICE" Caption="ITEM FEE" VisibleIndex="2" Settings-AllowSort="False">
                                                                                                <Settings AllowSort="False"></Settings>
                                                                                            </dx:GridViewDataTextColumn>
                                                                                            <dx:GridViewDataTextColumn FieldName="QTY" Caption="QTY" VisibleIndex="3" Settings-AllowSort="False">
                                                                                                <Settings AllowSort="False"></Settings>
                                                                                            </dx:GridViewDataTextColumn>
                                                                                            <dx:GridViewDataTextColumn FieldName="TOTAL" Caption="TOTAL" VisibleIndex="4" Settings-AllowSort="False">
                                                                                                <Settings AllowSort="False"></Settings>
                                                                                            </dx:GridViewDataTextColumn>
                                                                                        </Columns>
                                                                                        <TotalSummary>
                                                                                            <dx:ASPxSummaryItem FieldName="TOTAL" ShowInColumn="TOTAL" SummaryType="Sum" DisplayFormat="Total = #,###" />
                                                                                        </TotalSummary>
                                                                                        <Styles>
                                                                                            <Header HorizontalAlign="Center" Font-Bold="True"></Header>
                                                                                            <Footer Font-Size="Large" ForeColor="Black" Font-Bold="true"></Footer>
                                                                                        </Styles>
                                                                                    </dx:ASPxGridView>
                                                                                </div>
                                                                                <div class="row">
                                                                                    <dx:ASPxMemo runat="server" ID="txtRemarks" ClientInstanceName="txtRemarks" Rows="5" MaxLength="1000" Caption="Remarks" Style="width: 100%; margin-bottom: 5px;" CaptionSettings-Position="Top">
                                                                                        <CaptionSettings Position="Top"></CaptionSettings>
                                                                                        <CaptionStyle CssClass="lbl124"></CaptionStyle>
                                                                                    </dx:ASPxMemo>
                                                                                </div>
                                                                                <div class="row" style="padding: 5px">
                                                                                    <dx:ASPxButton runat="server" ID="btnSubmitOPS" ClientInstanceName="btnSubmitOPS" AutoPostBack="false" CssClass="btn pull-right blue" Visible="false" Text="SAVE ASSESSMENT" Style="margin-top: 10px;">
                                                                                        <ClientSideEvents Click="onSavingOPS_Confirm" />
                                                                                    </dx:ASPxButton>

                                                                                    <dx:ASPxButton runat="server" ID="btnPrintOPS" ClientInstanceName="btnPrintOPS" AutoPostBack="false" CssClass="btn pull-right blue" Visible="false" Text="PRINT OPS" Style="margin-top: 10px;">
                                                                                        <ClientSideEvents Click="printOPSDetails" />
                                                                                    </dx:ASPxButton>
                                                                                </div>
                                                                                <div class="row" style="padding: 0px 15px;">
                                                                                    <dx:ASPxLabel ID="lblMsg" ClientInstanceName="lblMsg" runat="server" Text="" Style="text-transform: none; float: right; font-size: 16px; margin: 2px 5px !important; width: auto; text-align: left; font-weight: bold; letter-spacing: 0.5px; color: #26580F;"></dx:ASPxLabel>
                                                                                </div>
                                                                            </div>

                                                                        </div>

                                                                        <%-- POPUP CONFIRMATION MESSAGE --%>
                                                                        <dx:ASPxPopupControl ID="popupConfirmSavingOPS" ClientInstanceName="popupConfirmSavingOPS" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
                                                                            PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="false" ShowHeader="false"
                                                                            AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
                                                                            <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="450px" />
                                                                            <ContentCollection>
                                                                                <dx:PopupControlContentControl runat="server">
                                                                                    <div class="container1" style="padding: 40px;">
                                                                                        <div class="row">
                                                                                            <h4 style="text-align: center;">Confirm Saving OPS</h4>
                                                                                            <label style="text-align: center; float: left; width: 100%; font-size: 16px; margin-bottom: 30px; color: #000000; font-weight: 500;">Are you sure you want to <b>SAVE OPS</b> for this application?</label>
                                                                                        </div>
                                                                                        <div class="row center-align">
                                                                                            <dx:ASPxButton ID="btnCloseConfirmOPS" ClientInstanceName="btnCloseConfirmOPS" runat="server" Text="No, Close!" AutoPostBack="false" CssClass="btn red" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                                                                <ClientSideEvents Click="function(s,e){popupConfirmSavingOPS.Hide();}" />
                                                                                            </dx:ASPxButton>
                                                                                            <dx:ASPxButton ID="btnConfirmSaveOPS" ClientInstanceName="btnConfirmSaveOPS" runat="server" Text="Yes, Save It!" AutoPostBack="false" CssClass="btn green" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                                                                <ClientSideEvents Click="saveOPSDetails" />
                                                                                            </dx:ASPxButton>
                                                                                        </div>
                                                                                    </div>
                                                                                </dx:PopupControlContentControl>
                                                                            </ContentCollection>
                                                                        </dx:ASPxPopupControl>

                                                                        <%-- CAPTURE PHOTO --%>
                                                                        <dx:ASPxPopupControl ID="popupCapturePhoto" ClientInstanceName="popupCapturePhoto" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="true"
                                                                            PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="false" ShowCloseButton="true" CloseButtonImage-IconID="actions_close_16x16office2013"
                                                                            HeaderText="Photo Capturing" HeaderStyle-Paddings-PaddingBottom="15px" HeaderStyle-Paddings-PaddingTop="15px" HeaderStyle-Wrap="True"
                                                                            HeaderStyle-BackColor="#194569" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular"
                                                                            AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
                                                                            <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="80%" MaxWidth="700px" />
                                                                            <%--<ClientSideEvents Closing="closeCapturePhotoPopup" />--%>
                                                                            <ContentCollection>
                                                                                <dx:PopupControlContentControl runat="server">
                                                                                    <div class="row" style="padding: 20px; padding-top:5px;">

                                                                                        <div class="container1">
                                                                                            <div class="row">
                                                                                                <dx:ASPxLabel ID="lblWebcamStatus" ClientInstanceName="lblWebcamStatus" runat="server" Style="margin-left:10px; text-transform:uppercase;"></dx:ASPxLabel>
                                                                                            </div>
                                                                                            <div class="row">
                                                                                                <div class="col s6">
                                                                                                    <div id="CamImage" style="float:left; width: 320px; height: 240px;"></div>
                                                                                                    <%--<script>
                                                                                                        Webcam.set({
                                                                                                            width: 320,
                                                                                                            height: 240,
                                                                                                            dest_width: 320,
                                                                                                            dest_height: 240,
                                                                                                            image_format: 'jpeg',
                                                                                                            jpeg_quality: 90,
                                                                                                            force_flash: false,
                                                                                                            flip_horiz: true,
                                                                                                            fps: 60
                                                                                                        });
                                                                                                        Webcam.attach('#CamImage');

                                                                                                    </script>--%>
                                                                                                </div>
                                                                                                <div class="col s6">
                                                                                                    <div id="camCaptured" style="width: 320px; height: 240px; background-color:#eee;"></div>
                                                                                                </div>
                                                                                            </div>

                                                                                            <div id="Snapshot" runat="server" class="center-align" style="margin-top:20px;">
                                                                                                <a href="javascript:void(SnapShot())" class="btn blue" id="TP">Take Photo</a>

                                                                                                <a href="javascript:void(SaveShot())" class="btn green" id="SS">Confirm Photo</a>
                                                                                            </div>
                                                                                        </div>

                                                                                    </div>
                                                                                </dx:PopupControlContentControl>
                                                                            </ContentCollection>
                                                                            <FooterTemplate>
                                                                                <div class="row" style="padding: 20px; background-color: #eeeeee;">
                                                                                    <div class="col s12">
                                                                                        <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="ASPxButton1" runat="server" Text="Close" AutoPostBack="false" CssClass="red pull-right" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                                                            <ClientSideEvents Click="closeCapturePhotoPopup" />
                                                                                        </dx:ASPxButton>
                                                                                        <a href="javascript:void(Reset())" class="pull-left" id="RS">Reset Camera</a>
                                                                                    </div>
                                                                                </div>
                                                                            </FooterTemplate>
                                                                        </dx:ASPxPopupControl>

                                                                    </dx:PanelContent>
                                                                </PanelCollection>
                                                            </dx:ASPxCallbackPanel>

                                                        </div>
                                                    </div>

                                                    <div class="row right-align">
                                                        <dx:ASPxButton runat="server" ID="btnNextApplication" ClientInstanceName="btnNextApplication" AutoPostBack="false" CssClass="btn red" Visible="true" Text="BACK" Style="margin: 20px 10px;">
                                                            <ClientSideEvents Click="onBackClick" />
                                                        </dx:ASPxButton>
                                                    </div>

                                                </div>
                                            </div>
                                        </div>
                                    </div>



                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                    </TabPages>

                    <ActiveTabStyle BackColor="#E2E2E2" Font-Bold="True"></ActiveTabStyle>
                </dx:ASPxPageControl>


                <%-- POPUP CONFIRMATION MESSAGE --%>
                <dx:ASPxPopupControl ID="popupMessage" ClientInstanceName="popupMessage" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
                    PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="false" ShowHeader="false"
                    AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
                    <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="700px" />
                    <ContentCollection>
                        <dx:PopupControlContentControl runat="server">
                            <div class="container1" style="padding: 40px;">
                                <div class="row">
                                    <%--<label style="float:left; text-align:center; color:#333333; letter-spacing:1px; width:100%; font-size:34px;">Oops, something went wrong. Please</label>--%>
                                    <dx:ASPxLabel ID="lblPopupMessageHead" ClientInstanceName="lblPopupMessageHead" runat="server" Text="" Style="float: left; text-align: center; color: #333333; letter-spacing: 1px; width: 100%; font-size: 28px; margin-bottom: 20px;"></dx:ASPxLabel>
                                    <dx:ASPxLabel ID="lblPopupMessage" ClientInstanceName="lblPopupMessage" runat="server" Text="" Style="float: left; text-align: center; color: #9d2626; letter-spacing: 1px; width: 100%; font-size: 28px;"></dx:ASPxLabel>
                                </div>
                                <div class="row center-align" style="margin-top: 20px;">
                                    <a href="modify-acrno.aspx" target="_parent" id="lnkModAcrNo" style="color: #507dc1; font-size: 18px; letter-spacing: 0.5px; text-decoration: underline;">Modify ACR I-Card Number</a>
                                </div>
                                <div class="row center-align" style="margin-top: 50px;">
                                    <dx:ASPxButton ID="ASPxButton2" ClientInstanceName="ASPxButton2" runat="server" Text="Close" AutoPostBack="false" CssClass="btn red" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                        <ClientSideEvents Click="function(s,e){popupMessage.Hide();}" />
                                    </dx:ASPxButton>
                                </div>
                            </div>
                        </dx:PopupControlContentControl>
                    </ContentCollection>
                </dx:ASPxPopupControl>





            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>


    <dx:ASPxCallbackPanel runat="server" ID="cbpPopupAction" ClientInstanceName="cbpPopupAction" OnCallback="cbpPopupAction_Callback">
        <ClientSideEvents EndCallback="cbpPopup_EndCallback" />
        <PanelCollection>
            <dx:PanelContent>
                <asp:HiddenField ID="hidPopupAction" ClientIDMode="Static" runat="server" />

                <%--ACR INFO (LOGS)--%>
                <dx:ASPxPopupControl ID="PopupACRInfo" ClientInstanceName="PopupACRInfo" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
                    PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="true" ShowCloseButton="true" CloseButtonImage-IconID="actions_close_16x16office2013"
                    HeaderText="ACR Information" HeaderStyle-Paddings-PaddingBottom="15px" HeaderStyle-Paddings-PaddingTop="15px" HeaderStyle-Wrap="True"
                    HeaderStyle-BackColor="#194569" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular"
                    AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
                    <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="80%" MaxWidth="80%" />
                    <ContentCollection>
                        <dx:PopupControlContentControl runat="server">
                            <div class="row" style="padding: 20px;">
                                <dx:ASPxGridView ID="gridARNotes" ClientInstanceName="gridARNotes" runat="server" AutoGenerateColumns="false" Width="100%" OnDataBinding="gridARNotes_DataBinding">
                                    <SettingsLoadingPanel ImagePosition="Top" />
                                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                    <Settings ColumnMinWidth="90" />
                                    <Settings ShowFooter="true" />
                                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                    </SettingsPager>
                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="NOTEDATE" Caption="Date" VisibleIndex="1">
                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="OFFICER" Caption="Officer" VisibleIndex="2">
                                            <CellStyle HorizontalAlign="Center"></CellStyle>
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="Remarks" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                    </Columns>
                                    <Styles>
                                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                    </Styles>

                                </dx:ASPxGridView>
                            </div>
                        </dx:PopupControlContentControl>
                    </ContentCollection>
                    <FooterTemplate>
                        <div class="row" style="padding: 20px; background-color: #eeeeee;">
                            <div class="col s12">
                                <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="ASPxButton1" runat="server" Text="Close" AutoPostBack="false" CssClass="red pull-right" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                    <ClientSideEvents Click="function(s,e){PopupACRInfo.Hide();}" />
                                </dx:ASPxButton>
                            </div>
                        </div>
                    </FooterTemplate>
                </dx:ASPxPopupControl>

                <%--ONLINE APPOINTMENT--%>
                <dx:ASPxPopupControl ID="PopupOnlineApp" ClientInstanceName="PopupOnlineApp" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
                    PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="true" ShowCloseButton="true" CloseButtonImage-IconID="actions_close_16x16office2013"
                    HeaderText="Online Appointment Details" HeaderStyle-Paddings-PaddingBottom="15px" HeaderStyle-Paddings-PaddingTop="15px" HeaderStyle-Wrap="True"
                    HeaderStyle-BackColor="#194569" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular"
                    AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
                    <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="90%" MaxWidth="90%" />
                    <ContentCollection>
                        <dx:PopupControlContentControl runat="server">
                            <div class="row" style="padding: 20px;">
                                <%--OL DETAILS--%>
                                <div class="col s4">
                                    <p class="title1">Application & Personal Details</p>
                                    <dx:ASPxVerticalGrid ID="vGridOLAppDetails" ClientInstanceName="vGridOLAppDetails" runat="server" OnDataBinding="vGridOLAppDetails_DataBinding">
                                        <Rows>
                                            <dx:VerticalGridTextRow FieldName="ID" Visible="false"></dx:VerticalGridTextRow>
                                            <dx:VerticalGridTextRow FieldName="FULLNAME" Caption="Fullname"></dx:VerticalGridTextRow>
                                            <dx:VerticalGridTextRow FieldName="OTHER_NAME" Caption="Other Name(s)"></dx:VerticalGridTextRow>
                                            <dx:VerticalGridDateRow FieldName="DOB" Caption="Birthdate" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" SortOrder="Descending">
                                                <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy"></PropertiesDateEdit>
                                            </dx:VerticalGridDateRow>
                                            <dx:VerticalGridTextRow FieldName="GENDER" Caption="Gender"></dx:VerticalGridTextRow>
                                            <dx:VerticalGridTextRow FieldName="CIVIL_STATUS" Caption="Civil Status"></dx:VerticalGridTextRow>
                                            <dx:VerticalGridTextRow FieldName="VISA_TYPE" Caption="Visa Type"></dx:VerticalGridTextRow>
                                            <dx:VerticalGridTextRow FieldName="COUNTRY_CITIZENSHIP" Caption="Citizenship"></dx:VerticalGridTextRow>
                                        </Rows>

                                        <SettingsPager Mode="ShowPager"></SettingsPager>
                                    </dx:ASPxVerticalGrid>
                                    <br />
                                    <p class="title1">Passport Details</p>
                                    <dx:ASPxVerticalGrid ID="vGridOLPassportDet" ClientInstanceName="vGridOLPassportDet" runat="server" OnDataBinding="vGridOLPassportDet_DataBinding">

                                        <SettingsPager Mode="ShowPager"></SettingsPager>

                                        <SettingsPopup>
                                            <HeaderFilter MinHeight="140px"></HeaderFilter>
                                        </SettingsPopup>
                                        <Rows>
                                            <dx:VerticalGridTextRow FieldName="ID" Visible="false"></dx:VerticalGridTextRow>
                                            <dx:VerticalGridTextRow FieldName="PASSPORT_NO" Caption="Passport No."></dx:VerticalGridTextRow>
                                            <dx:VerticalGridDateRow FieldName="DATE_ISSUED" Caption="Date Issued" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" SortOrder="Descending">
                                                <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy"></PropertiesDateEdit>
                                            </dx:VerticalGridDateRow>
                                            <dx:VerticalGridDateRow FieldName="DATE_VALID" Caption="Valid Until" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" SortOrder="Descending">
                                                <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy"></PropertiesDateEdit>
                                            </dx:VerticalGridDateRow>
                                            <dx:VerticalGridTextRow FieldName="PLACE_ISSUED" Caption="Place Issued"></dx:VerticalGridTextRow>
                                        </Rows>
                                    </dx:ASPxVerticalGrid>
                                </div>

                                <%--OL DETAILS TAB--%>
                                <div class="col s8">

                                    <dx:ASPxPageControl ID="recordsIcardTab" ClientInstanceName="recordsIcardTab" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="true">
                                        <TabPages>
                                            <%--ADDRESS DETAILS--%>
                                            <dx:TabPage Text="Address Information">
                                                <ContentCollection>
                                                    <dx:ContentControl>
                                                        <div class="row">
                                                            <dx:ASPxVerticalGrid ID="vGridOLAddress" ClientInstanceName="vGridOLAddress" runat="server" OnDataBinding="vGridOLAddress_DataBinding">
                                                                <Rows>
                                                                    <dx:VerticalGridTextRow FieldName="ID" Visible="false"></dx:VerticalGridTextRow>
                                                                    <dx:VerticalGridTextRow FieldName="REGION" Caption="Region"></dx:VerticalGridTextRow>
                                                                    <dx:VerticalGridTextRow FieldName="PROVINCE" Caption="Province"></dx:VerticalGridTextRow>
                                                                    <dx:VerticalGridTextRow FieldName="MUNICIPALITY" Caption="City/Municipality"></dx:VerticalGridTextRow>
                                                                    <dx:VerticalGridTextRow FieldName="BARANGAY" Caption="Barangay"></dx:VerticalGridTextRow>
                                                                    <dx:VerticalGridTextRow FieldName="RESIDENTIAL_ADDRESS" Caption="Address"></dx:VerticalGridTextRow>
                                                                    <dx:VerticalGridTextRow FieldName="ZIP_CODE" Caption="Zip Code"></dx:VerticalGridTextRow>
                                                                </Rows>
                                                                <SettingsPager Mode="ShowPager"></SettingsPager>
                                                            </dx:ASPxVerticalGrid>
                                                        </div>
                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:TabPage>

                                            <%--SPOUSE INFO--%>
                                            <dx:TabPage Text="Spouse Info">
                                                <ContentCollection>
                                                    <dx:ContentControl>
                                                        <div class="row">
                                                            <dx:ASPxVerticalGrid ID="vGridOLSpouse" ClientInstanceName="vGridOLSpouse" runat="server" OnDataBinding="vGridOLSpouse_DataBinding">
                                                                <Rows>
                                                                    <dx:VerticalGridTextRow FieldName="ID" Visible="false"></dx:VerticalGridTextRow>
                                                                    <dx:VerticalGridTextRow FieldName="FULLNAME" Caption="Fullname"></dx:VerticalGridTextRow>
                                                                    <dx:VerticalGridTextRow FieldName="OTHER_NAME" Caption="Other Name"></dx:VerticalGridTextRow>
                                                                    <dx:VerticalGridDateRow FieldName="DOB" Caption="Birthdate" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" SortOrder="Descending">
                                                                        <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy"></PropertiesDateEdit>
                                                                    </dx:VerticalGridDateRow>
                                                                    <dx:VerticalGridTextRow FieldName="GENDER" Caption="Gender"></dx:VerticalGridTextRow>
                                                                    <dx:VerticalGridTextRow FieldName="CIVIL_STATUS" Caption="Civil Status"></dx:VerticalGridTextRow>
                                                                    <dx:VerticalGridTextRow FieldName="COUNTRY_CITIZENSHIP" Caption="Citizenship"></dx:VerticalGridTextRow>
                                                                    <dx:VerticalGridTextRow FieldName="PASSPORT_NO" Caption="Passport No."></dx:VerticalGridTextRow>
                                                                    <dx:VerticalGridDateRow FieldName="DATE_ISSUED" Caption="Date Issued" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" SortOrder="Descending">
                                                                        <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy"></PropertiesDateEdit>
                                                                    </dx:VerticalGridDateRow>
                                                                    <dx:VerticalGridTextRow FieldName="VISA_TYPE" Caption="Visa Type"></dx:VerticalGridTextRow>
                                                                    <dx:VerticalGridTextRow FieldName="ACR_ICARD_NO" Caption="I-Card No."></dx:VerticalGridTextRow>
                                                                    <dx:VerticalGridTextRow FieldName="ICR_NO" Caption="ICR No."></dx:VerticalGridTextRow>
                                                                </Rows>
                                                                <SettingsPager Mode="ShowPager"></SettingsPager>
                                                            </dx:ASPxVerticalGrid>
                                                        </div>
                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:TabPage>

                                            <%--PETITIONER INFO--%>
                                            <dx:TabPage Text="Petitioner Info">
                                                <ContentCollection>
                                                    <dx:ContentControl>
                                                        <div class="row">
                                                            <div class="col s6">
                                                                <dx:ASPxVerticalGrid ID="vGridOLPetitioner1" ClientInstanceName="vGridOLPetitioner1" runat="server" OnDataBinding="vGridOLPetitioner1_DataBinding">
                                                                    <Rows>
                                                                        <dx:VerticalGridTextRow FieldName="ID" Visible="false"></dx:VerticalGridTextRow>
                                                                        <dx:VerticalGridTextRow FieldName="PETITIONER" Caption="Petitioner"></dx:VerticalGridTextRow>
                                                                        <dx:VerticalGridTextRow FieldName="PETITIONER_NO" Caption="Petitioner No"></dx:VerticalGridTextRow>
                                                                        <dx:VerticalGridTextRow FieldName="PURPOSE" Caption="Purpose"></dx:VerticalGridTextRow>
                                                                        <dx:VerticalGridTextRow FieldName="CONTACT_NO" Caption="Contact No"></dx:VerticalGridTextRow>
                                                                        <dx:VerticalGridTextRow FieldName="REPRESENTATIVE" Caption="Representative"></dx:VerticalGridTextRow>
                                                                        <dx:VerticalGridTextRow FieldName="PETITIONER_POSITION" Caption="Position"></dx:VerticalGridTextRow>
                                                                        <dx:VerticalGridTextRow FieldName="PETITIONER_ADDRESS" Caption="Address"></dx:VerticalGridTextRow>
                                                                    </Rows>
                                                                    <SettingsPager Mode="ShowPager"></SettingsPager>
                                                                </dx:ASPxVerticalGrid>
                                                            </div>
                                                            <div class="col s6">
                                                                <dx:ASPxVerticalGrid ID="vGridOLPetitioner2" ClientInstanceName="vGridOLPetitioner2" runat="server" OnDataBinding="vGridOLPetitioner2_DataBinding">
                                                                    <Rows>
                                                                        <dx:VerticalGridTextRow FieldName="ID" Visible="false"></dx:VerticalGridTextRow>
                                                                        <dx:VerticalGridTextRow FieldName="VISA_TYPE" Caption="Visa Type"></dx:VerticalGridTextRow>
                                                                        <dx:VerticalGridTextRow FieldName="ACR_ICARD_NO" Caption="ACR I-Card No"></dx:VerticalGridTextRow>
                                                                        <dx:VerticalGridTextRow FieldName="RELATION" Caption="Relation"></dx:VerticalGridTextRow>
                                                                        <dx:VerticalGridTextRow FieldName="FULLNAME" Caption="Fullname"></dx:VerticalGridTextRow>
                                                                        <dx:VerticalGridTextRow FieldName="OTHER_NAME" Caption="Other Name"></dx:VerticalGridTextRow>
                                                                        <dx:VerticalGridTextRow FieldName="COUNTRY_CITIZENSHIP" Caption="Citizenship"></dx:VerticalGridTextRow>
                                                                        <dx:VerticalGridTextRow FieldName="POSITION" Caption="Position"></dx:VerticalGridTextRow>
                                                                        <dx:VerticalGridDateRow FieldName="CONTRACT_EXPIRY" Caption="Contract Expiry" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" SortOrder="Descending">
                                                                            <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy"></PropertiesDateEdit>
                                                                        </dx:VerticalGridDateRow>
                                                                        <dx:VerticalGridTextRow FieldName="MONTHLY_GROSS" Caption="Monthly Gross"></dx:VerticalGridTextRow>
                                                                        <dx:VerticalGridTextRow FieldName="AEP_NO" Caption="Visa AEP No"></dx:VerticalGridTextRow>
                                                                        <dx:VerticalGridDateRow FieldName="EXPIRY_DATE" Caption="Date Expiry" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" SortOrder="Descending">
                                                                            <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy"></PropertiesDateEdit>
                                                                        </dx:VerticalGridDateRow>
                                                                        <dx:VerticalGridTextRow FieldName="ADDRESS" Caption="Address"></dx:VerticalGridTextRow>
                                                                    </Rows>
                                                                    <SettingsPager Mode="ShowPager"></SettingsPager>
                                                                </dx:ASPxVerticalGrid>
                                                            </div>
                                                        </div>
                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:TabPage>

                                            <%--DEPENDENT INFO--%>
                                            <dx:TabPage Text="Dependent Info">
                                                <ContentCollection>
                                                    <dx:ContentControl>
                                                        <div class="row">
                                                            <dx:ASPxGridView ID="gridOLDependents" ClientInstanceName="gridOLDependents" runat="server" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID" OnDataBinding="gridOLDependents_DataBinding">
                                                                <SettingsLoadingPanel ImagePosition="Top" />
                                                                <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                                                <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                                                <Settings ColumnMinWidth="90" />
                                                                <Columns>
                                                                    <dx:GridViewDataTextColumn FieldName="ID" Caption="ID" ReadOnly="True" Visible="false" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="RELATION" Caption="Relation" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="VISA_TYPE" Caption="Visa Type" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="LAST_NAME" Caption="Last Name" VisibleIndex="4"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="FIRST_NAME" Caption="First Name" VisibleIndex="5"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="OTHER_NAME" Caption="Other Name" VisibleIndex="7"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataDateColumn FieldName="DOB" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" SortOrder="Descending" Caption="DOB" VisibleIndex="8">
                                                                        <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy"></PropertiesDateEdit>
                                                                    </dx:GridViewDataDateColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="GENDER" Caption="Gender" VisibleIndex="9"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="CIVIL_STATUS" Caption="Civil Status" VisibleIndex="10"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="COUNTRY_CITIZENSHIP" Caption="Citizenship" VisibleIndex="11"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="SPOUSE_NAME" Caption="Spouse Name" VisibleIndex="12"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="PASSPORT_NO" Caption="Passport Number" VisibleIndex="13"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataDateColumn FieldName="DATE_ISSUED" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" SortOrder="Descending" Caption="Date Issued" VisibleIndex="14">
                                                                        <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy"></PropertiesDateEdit>
                                                                    </dx:GridViewDataDateColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="ACR_ICARD_NO" Caption="ACR ICard No" VisibleIndex="15"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="ICR_NO" Caption="ICR No" VisibleIndex="16"></dx:GridViewDataTextColumn>
                                                                    <dx:GridViewDataTextColumn FieldName="EMAIL_ADDRESS" Caption="Email Address" VisibleIndex="17"></dx:GridViewDataTextColumn>
                                                                </Columns>
                                                                <Styles>
                                                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                </Styles>
                                                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                </SettingsPager>

                                                            </dx:ASPxGridView>
                                                        </div>
                                                    </dx:ContentControl>
                                                </ContentCollection>
                                            </dx:TabPage>

                                        </TabPages>

                                        <ActiveTabStyle BackColor="#E2E2E2" Font-Bold="True"></ActiveTabStyle>
                                    </dx:ASPxPageControl>

                                </div>
                            </div>
                        </dx:PopupControlContentControl>
                    </ContentCollection>
                    <FooterTemplate>
                        <div class="row" style="padding: 20px; background-color: #eeeeee;">
                            <div class="col s12">
                                <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="ASPxButton1" runat="server" Text="Close" AutoPostBack="false" CssClass="red pull-right" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                    <ClientSideEvents Click="function(s,e){PopupOnlineApp.Hide();}" />
                                </dx:ASPxButton>
                            </div>
                        </div>
                    </FooterTemplate>
                </dx:ASPxPopupControl>

                <%--UPDATE PAYMENT--%>
                <dx:ASPxPopupControl ID="PopupUpdatePayment" ClientInstanceName="PopupUpdatePayment" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
                    PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="true" ShowCloseButton="true" CloseButtonImage-IconID="actions_close_16x16office2013"
                    HeaderText="Annual Report Payment Update" HeaderStyle-Paddings-PaddingBottom="15px" HeaderStyle-Paddings-PaddingTop="15px" HeaderStyle-Wrap="True"
                    HeaderStyle-BackColor="#194569" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular"
                    AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
                    <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="80%" MaxWidth="80%" />
                    <ContentCollection>
                        <dx:PopupControlContentControl runat="server">
                            <div class="container1" style="padding: 0px 40px;">
                                <div class="row" style="padding: 20px;">

                                    <div class="col s6">
                                        <dx:ASPxComboBox ID="upPaymentCategory" ClientInstanceName="upPaymentCategory" runat="server" Caption="Annual Category" Style="width: 70%; margin-bottom: 5px;">
                                            <CaptionStyle CssClass="lbl123"></CaptionStyle>
                                            <Items>
                                                <dx:ListEditItem Text="NORMAL" Value="NORMAL" />
                                                <dx:ListEditItem Text="EXEMPTED" Value="EXEMPTED" />
                                            </Items>
                                        </dx:ASPxComboBox>

                                        <dx:ASPxTextBox ID="upPaymentORMisc" ClientInstanceName="upPaymentORMisc" runat="server" Caption="OR Number (Misc)" Style="width: 100%; margin-bottom: 5px;">
                                            <CaptionStyle CssClass="lbl123"></CaptionStyle>
                                        </dx:ASPxTextBox>

                                        <dx:ASPxTextBox ID="upPaymentORExpr" ClientInstanceName="upPaymentORExpr" runat="server" Caption="OR Number (Expr)" Style="width: 100%; margin-bottom: 5px;">
                                            <CaptionStyle CssClass="lbl123"></CaptionStyle>
                                        </dx:ASPxTextBox>
                                    </div>
                                    <div class="col s6">
                                        <div class="row" style="padding: 0px;">
                                            <dx:ASPxComboBox runat="server" ID="upPaymentYear" ClientInstanceName="upPaymentYear" Caption="AR Year" Style="float: left; width: 50%; height: auto;">
                                                <CaptionStyle CssClass="lbl123"></CaptionStyle>
                                            </dx:ASPxComboBox>
                                            <dx:ASPxButton runat="server" ID="upARAddYear" ClientInstanceName="upARAddYear" AutoPostBack="false" CssClass="btn" Text="+" Style="float: left; padding: 5px 1px !important; width: 10%; height: auto; margin: 2px 2px;">
                                                <ClientSideEvents Click="addARYear_UP" />
                                            </dx:ASPxButton>
                                            <dx:ASPxTextBox runat="server" ID="upARAddedYear" ClientInstanceName="upARAddedYear" ClientReadOnly="true" Style="float: left; width: 39%; height: auto;" BackColor="#f2fbff"></dx:ASPxTextBox>
                                        </div>
                                        <dx:ASPxMemo runat="server" ID="upPaymentRemarks" ClientInstanceName="upPaymentRemarks" Rows="5" MaxLength="1000" Caption="Remarks" Style="width: 100%; margin-bottom: 5px;">
                                            <CaptionStyle CssClass="lbl123"></CaptionStyle>
                                        </dx:ASPxMemo>
                                        <dx:ASPxButton runat="server" ID="btnUpdatePayment" ClientInstanceName="btnUpdatePayment" AutoPostBack="false" CssClass="btn pull-right blue" Text="UPDATE" Style="margin-top: 0px;">
                                            <ClientSideEvents Click="updateARPayment" />
                                        </dx:ASPxButton>

                                        <dx:ASPxLabel ID="lblUpMsg" ClientInstanceName="lblUpMsg" runat="server" Text="" Style="text-transform: none; float: right; font-size: 16px; padding: 5px; margin: 2px 5px !important; width: auto; text-align: left; font-weight: bold; letter-spacing: 0.5px; color: #000;"></dx:ASPxLabel>
                                    </div>

                                </div>
                            </div>
                        </dx:PopupControlContentControl>
                    </ContentCollection>
                    <FooterTemplate>
                        <div class="row" style="padding: 20px; background-color: #eeeeee;">
                            <div class="col s12">
                                <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="ASPxButton1" runat="server" Text="Close" AutoPostBack="false" CssClass="red pull-right" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                    <ClientSideEvents Click="function(s,e){PopupUpdatePayment.Hide();}" />
                                </dx:ASPxButton>
                            </div>
                        </div>
                    </FooterTemplate>
                </dx:ASPxPopupControl>

                <%--PAYMENT VERIFICATION (LOGS)--%>
                <dx:ASPxPopupControl ID="PopupPaymentVerification" ClientInstanceName="PopupPaymentVerification" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
                    PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="true" ShowCloseButton="true"
                    HeaderText="Payment Verification" HeaderStyle-Paddings-PaddingBottom="15px" HeaderStyle-Paddings-PaddingTop="15px" HeaderStyle-Wrap="True"
                    HeaderStyle-BackColor="#194569" HeaderStyle-ForeColor="White" HeaderStyle-Font-Names="Roboto Regular"
                    AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
                    <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="90%" MaxWidth="90%" />
                    <ContentCollection>
                        <dx:PopupControlContentControl runat="server">
                            <div class="row" style="padding: 20px;">

                                <div class="col s3">

                                    <dx:ASPxComboBox Width="100%" runat="server" ID="prSearchBy" ClientInstanceName="prSearchBy" Caption="Search By" CaptionSettings-Position="Top">
                                        <ClientSideEvents SelectedIndexChanged="onprSearchBy_CMBChange" />
                                        <CaptionSettings Position="Top"></CaptionSettings>
                                        <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                        <Items>
                                            <dx:ListEditItem Text="Applic ID" Value="Applic ID" />
                                            <dx:ListEditItem Text="OR Number" Value="OR Number" />
                                            <dx:ListEditItem Text="Applicant Details" Value="Details" />
                                        </Items>
                                    </dx:ASPxComboBox>
                                    <br />
                                    <dx:ASPxTextBox Width="100%" runat="server" ID="prSearchExact" ClientInstanceName="prSearchExact" Caption="Text" CaptionSettings-Position="Top" Visible="false" Style="text-transform: uppercase;">
                                        <CaptionSettings Position="Top"></CaptionSettings>
                                        <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                    </dx:ASPxTextBox>

                                    <dx:ASPxPanel ID="pnlPRSearchBy_Details" ClientInstanceName="pnlPRSearchBy_Details" runat="server" Visible="false">
                                        <PanelCollection>
                                            <dx:PanelContent>
                                                <dx:ASPxTextBox Width="100%" runat="server" ID="prSearch_Lastname" ClientInstanceName="prSearch_Lastname" Caption="Lastname" CaptionSettings-Position="Top">
                                                    <CaptionSettings Position="Top"></CaptionSettings>
                                                    <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                </dx:ASPxTextBox>

                                                <dx:ASPxTextBox Width="100%" runat="server" ID="prSearch_Firstname" ClientInstanceName="prSearch_Firstname" Caption="Firstname" CaptionSettings-Position="Top">
                                                    <CaptionSettings Position="Top"></CaptionSettings>
                                                    <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                </dx:ASPxTextBox>

                                                <dx:ASPxDateEdit runat="server" ID="prDOB" ClientInstanceName="prDOB" Width="100%" AllowNull="true" Caption="DOB" CaptionSettings-Position="Top">
                                                    <CaptionSettings Position="Top"></CaptionSettings>
                                                    <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                </dx:ASPxDateEdit>

                                                <dx:ASPxComboBox Width="100%" runat="server" ID="prCitz" ClientInstanceName="prCitz" DataSourceID="dtcmd_prCitz" TextField="COUNTRY_NAME" ValueField="ALPHA_CODE_3" Caption="Citizenship" CaptionSettings-Position="Top">
                                                    <CaptionSettings Position="Top"></CaptionSettings>
                                                    <CaptionStyle CssClass="inputCustom"></CaptionStyle>
                                                </dx:ASPxComboBox>
                                                <asp:SqlDataSource ID="dtcmd_prCitz" runat="server" ConnectionString='<%$ ConnectionStrings:BI_eServices %>' ProviderName='<%$ ConnectionStrings:BI_eServices.ProviderName %>' SelectCommand="SELECT * FROM COUNTRIES ORDER BY COUNTRY_NAME ASC"></asp:SqlDataSource>

                                            </dx:PanelContent>
                                        </PanelCollection>
                                    </dx:ASPxPanel>

                                    <br />
                                    <dx:ASPxButton runat="server" ID="btnPRSearch" ClientInstanceName="btnPRSearch" AutoPostBack="false" CssClass="btn pull-right blue" Text="Search" Style="margin-top: 0px;">
                                        <ClientSideEvents Click="prStartSearch" />
                                    </dx:ASPxButton>

                                </div>
                                <div class="col s9">
                                    <dx:ASPxGridView ID="gridPaymentVer" ClientInstanceName="gridPaymentVer" runat="server" AutoGenerateColumns="false" Width="100%" OnDataBinding="gridPaymentVer_DataBinding">
                                        <SettingsLoadingPanel ImagePosition="Top" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                        <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                                        <Settings ColumnMinWidth="90" />
                                        <Settings ShowFooter="true" />
                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                        </SettingsPager>
                                        <Columns>
                                            <dx:GridViewDataTextColumn FieldName="APPLIC_ID" Caption="Application ID" VisibleIndex="1">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="Fullname" VisibleIndex="2">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="BDATE" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" SortOrder="Descending" Caption="DOB" VisibleIndex="3">
                                                <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy"></PropertiesDateEdit>
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn FieldName="CTRY_CITZ" Caption="Citizenship" VisibleIndex="4">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="APPLIC_DESC" Caption="Applic Type" VisibleIndex="5">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn FieldName="ORNO" Caption="OR Number" VisibleIndex="6">
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn FieldName="ORDATE" PropertiesDateEdit-DisplayFormatString="MMMM dd, yyyy" SortOrder="Descending" Caption="OR DATE" VisibleIndex="7">
                                                <PropertiesDateEdit DisplayFormatString="MMMM dd, yyyy"></PropertiesDateEdit>
                                                <CellStyle HorizontalAlign="Center"></CellStyle>
                                            </dx:GridViewDataDateColumn>
                                        </Columns>
                                        <Styles>
                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                        </Styles>

                                    </dx:ASPxGridView>
                                </div>
                            </div>
                        </dx:PopupControlContentControl>
                    </ContentCollection>
                    <FooterTemplate>
                        <div class="row" style="padding: 20px; background-color: #eeeeee;">
                            <div class="col s12">
                                <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="ASPxButton1" runat="server" Text="Close" AutoPostBack="false" CssClass="red pull-right" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                    <ClientSideEvents Click="function(s,e){PopupPaymentVerification.Hide();}" />
                                </dx:ASPxButton>
                            </div>
                        </div>
                    </FooterTemplate>
                </dx:ASPxPopupControl>

            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>

</asp:Content>
