<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="weg-approval.aspx.cs" Inherits="BIIS_PORTAL.ecompliance.weg_approval" %>

<%@ Register TagPrefix="pdfviewerTag" TagName="PdfViewer" Src="~/ASCX/PdfViewer.ascx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link href="css/style.css" rel="stylesheet" />
    <link rel="stylesheet" href="<%= ResolveUrl("~/assets/sweetalert2/sweetalert2.min.css") %>" />
    <script type="text/javascript" src="<%= ResolveUrl("~/assets/sweetalert/sweetalert.min.js") %>"></script>
    <script type="text/javascript">
    function onClickDetails(s, e) {
        s.GetRowValues(s.GetFocusedRowIndex(), 'REFERENCE_NO;ID;PASSPORT_NO;APPLICANT_NAME;DOB;GENDER;CITIZENSHIP;ESTIMATED_ARRIVAL_DATE;CREATED_AT', onSetListGridView)
    }

    function onSetListGridView(value) {
        document.getElementById('hiddenReferenceNo').value = value[0];
        document.getElementById('hiddenAppId').value = value[1];

        detailRefNo.SetText(value[0])
        detailPassportNo.SetText("Passport No.: " + value[2])
        detailFullName.SetText("Fullname: " + value[3])

        if (value[3] !== null) {
            var newDOB = new Date(value[4])
            detailDOB.SetText("DOB: " + newDOB.toLocaleDateString('en-GB'))
        }
        else {
            detailDOB.SetText("DOB: ")
        }

        detailGender.SetText("Gender: " + value[5])
        detailCitz.SetText("Citizenship: " + value[6])

        

        if (value[7] !== null) {
            var newDt = new Date(value[7])
            detailArrivalDate.SetText("Estimated Arrival Date: " + newDt.toLocaleDateString('en-GB'))
        }
        else {
            detailArrivalDate.SetText("Estimated Arrival Date: ")
        }

        if (value[8] !== null) {
            var newDt = new Date(value[8])
            detailCreatedAt.SetText("Created Date: " + newDt.toLocaleDateString('en-GB'))
        }
        else {
            detailCreatedAt.SetText("Created Date: ")
        }

        gridViewFileDetail.Refresh();
        cbCompanion.PerformCallback(value[0]);
        MainPageControl.GetTabByName('ListTab').SetVisible(false);
        MainPageControl.GetTabByName('DetailTab').SetVisible(true);
    }

    function onBackClick(s, e) {
        location.reload();
    }

    function onClickGridViewPdf(s, e) {
        s.GetRowValues(s.GetFocusedRowIndex(), 'ID', onSetDetailGridView);
    }

        function onSetDetailGridView(value) {
            document.getElementById('hiddenPdfId').value = value;
        cbPdfViewer.PerformCallback(value);
        }

        function onValidateRemarks(s, e) {
            var selectedAction = Status.GetText();
            var value = e.value;
            if (selectedAction == 'DISAPPROVED') {
                e.isValid = value == "" || value == null ? false : true;
                e.errorText = "Remarks field is required"
            }
        }

        function onClickSubmitApproval(s, e) {
        var isValid = ASPxClientEdit.ValidateGroup(s.validationGroup)
        if (isValid) {
            popupPassword.Show();
            }

           
    }

    function onClickConfirmPassword(s, e) {
        var isValid = ASPxClientEdit.ValidateGroup(s.validationGroup)
        if (isValid) {
            cbApproval.PerformCallback();
        }
    }

    function onEndCallbackCbApproval(s, e) {
        if (s.cpType) {
            if (s.cpType === 'DB') {
                popupPassword.Hide();
                var isSuccess = s.cpResponseStatus === 'SUCCESS'
                swal(isSuccess ? 'Success!' : 'Failed!', s.cpResponseMessage, isSuccess ? 'success' : 'error')
                    .then(() => {
                        location.reload();
                    });
            }
            else {
                popupPassword.Show();
                ASPxClientEdit.GetErrorText()
            }
        }
        else {
            popupPassword.Hide();
            swal('Failed!', "Something went wrong. Please try again later", 'error')
                .then(() => {
                    location.reload();
                });
        }
    }

    
    </script>
    <style>
        .dNone {
            display: none;
        }

        .marginTop {
            margin-top: 50px;
        }

        .detailTabHeader {
            margin-top: 20px;
            margin-bottom: 20px;
        }

        .backLink {
            float: left;
            color: #D0D0D0;
            margin-left: 20px;
        }

        .submitCaptions {
            font-size: 20px !important;
            font-weight: bold;
        }
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <h4 style="color: black; text-align: center">WEG - FOR APPROVAL</h4>
    <dx:ASPxLabel ID="lblUserLocation" ClientInstanceName="lblUserLocation" runat="server" CssClass="lblUserLoc"></dx:ASPxLabel>
    <asp:HiddenField ID="hiddenReferenceNo" runat="server" ClientIDMode="Static" />
    <asp:HiddenField ID="hiddenAppId" runat="server" ClientIDMode="Static" />
    <asp:HiddenField ID="hiddenPdfId" runat="server" ClientIDMode="Static" />

    <dx:ASPxCallbackPanel runat="server" ID="cbApproval" ClientInstanceName="cbApproval" OnCallback="cbApproval_OnCallback">
        <ClientSideEvents EndCallback="onEndCallbackCbApproval" />
        <PanelCollection>
            <dx:PanelContent>
                <%-- POPUP PASSWORD --%>
                <dx:ASPxPopupControl ID="popupPassword" ClientInstanceName="popupPassword" runat="server" CloseAction="CloseButton" CloseOnEscape="false" Modal="true"
                    PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="false" ShowHeader="false"
                    AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">
                    <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="250px" MaxWidth="450px" />
                    <ContentCollection>
                        <dx:PopupControlContentControl runat="server">
                            <div class="container1" style="padding: 40px;">
                                <div class="row">
                                    <h4 style="text-align: center;">Confirm Saving Action</h4>
                                    <label style="text-align: center; float: left; width: 100%; font-size: 16px; margin-bottom: 30px; color: #000000; font-weight: 500;">Input your Account Password to continue saving action.</label>
                                </div>
                                <div class="row center-align">
                                    <dx:ASPxTextBox ID="txtConfirmPW" ClientInstanceName="txtConfirmPW" runat="server" Width="100%" Password="true" NullText="&#xf084; &nbsp; Password" OnValidation="txtConfirmPW_OnValidation">

                                        <ValidationSettings EnableCustomValidation="true" ErrorTextPosition="Bottom" Display="Dynamic" SetFocusOnError="true"
                                            ValidationGroup="ValidationPassword">
                                            <RequiredField IsRequired="True" ErrorText="Password field is required" />
                                        </ValidationSettings>
                                    </dx:ASPxTextBox>
                                </div>
                                <div class="row center-align">
                                    <dx:ASPxLabel ID="lblMsg" ClientInstanceName="lblMsg" runat="server" Text="" Style="text-transform: none; float: left; font-size: 16px; margin: 2px 5px !important; width: auto; text-align: center; font-weight: bold; letter-spacing: 0.5px; color: red;"></dx:ASPxLabel>
                                </div>
                                <div class="row center-align">

                                    <dx:ASPxButton ID="btnCancel" ClientInstanceName="btnCancel" runat="server" Text="Cancel" AutoPostBack="false" CssClass="btn red" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                        <ClientSideEvents Click="function(s,e){popupPassword.Hide();}" />
                                    </dx:ASPxButton>
                                    <dx:ASPxButton ID="btnConfirm" ClientInstanceName="btnConfirm" runat="server" Text="Confirm" AutoPostBack="false" CssClass="btn green" UseSubmitBehavior="false" AllowFocus="false" ValidationGroup="ValidationPassword">
                                        <ClientSideEvents Click="onClickConfirmPassword" />
                                    </dx:ASPxButton>
                                </div>
                            </div>
                        </dx:PopupControlContentControl>
                    </ContentCollection>
                </dx:ASPxPopupControl>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>

    <panelcollection>
        <dx:PanelContent>
            <div class="container1" style="margin: 0px 50px;">
                <dx:ASPxPageControl runat="server" ID="MainPageControl" ClientInstanceName="MainPageControl" Width="100%" ShowTabs="false">
                    <TabPages>
                        <dx:TabPage Name="ListTab">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:ASPxGridView runat="server" ID="gvListPage" ClientInstanceName="gvListPage" DataSourceID="sqlGvListPage" AutoGenerateColumns="False" KeyFieldName="ID">
                                        <ClientSideEvents CustomButtonClick="onClickDetails" />
                                        <Paddings Padding="19" />
                                        <Images>
                                            <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                        </Images>
                                        <SettingsLoadingPanel ImagePosition="Top" Mode="ShowOnStatusBar" />
                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                        <SettingsBehavior AllowDragDrop="false" AllowFocusedRow="true" EnableRowHotTrack="true" />
                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10" ShowEmptyDataRows="false"></SettingsPager>
                                        <SettingsSearchPanel CustomEditorID="txtSearch" />
                                        <SettingsText SearchPanelEditorNullText="&#xf002; Search here..." />
                                        <Styles>
                                            <Header Font-Bold="false" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                                            <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                            <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                                        </Styles>
                                        <Toolbars>
                                            <dx:GridViewToolbar Visible="true">
                                                <Items>
                                                    <dx:GridViewToolbarItem>
                                                        <Template>
                                                            <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search using Reference Number" Width="300px"></dx:ASPxButtonEdit>
                                                        </Template>
                                                    </dx:GridViewToolbarItem>
                                                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                                                </Items>
                                            </dx:GridViewToolbar>
                                        </Toolbars>
                                        <Columns>
                                            <dx:GridViewDataTextColumn Caption="ID" FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn Caption="REFERENCE NO" FieldName="REFERENCE_NO"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn Caption="PASSPORT NO" FieldName="PASSPORT_NO"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn Caption="APPLICANT NAME" FieldName="APPLICANT_NAME"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataDateColumn Caption="DOB" FieldName="DOB">
                                                <PropertiesDateEdit DisplayFormatString="MMM dd, yyyy"></PropertiesDateEdit>
                                            </dx:GridViewDataDateColumn>
                                            <dx:GridViewDataTextColumn Caption="GENDER" FieldName="GENDER"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn Caption="CITIZENSHIP" FieldName="CITIZENSHIP"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn Caption="ESTIMATED ARRIVAL DATE" FieldName="ESTIMATED_ARRIVAL_DATE"></dx:GridViewDataTextColumn>
                                            <dx:GridViewDataTextColumn Caption="CREATED DATE" FieldName="CREATED_AT"></dx:GridViewDataTextColumn>
                                            <dx:GridViewCommandColumn Caption="ACTION" HeaderStyle-HorizontalAlign="Center">
                                                <CustomButtons>
                                                    <dx:GridViewCommandColumnCustomButton ID="DETAIL" Text="Details" Image-IconID="view_card_16x16devav" Visibility="AllDataRows">
                                                        <Styles Style-ForeColor="#333333"></Styles>
                                                    </dx:GridViewCommandColumnCustomButton>
                                                </CustomButtons>
                                            </dx:GridViewCommandColumn>
                                        </Columns>
                                    </dx:ASPxGridView>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>

                        <dx:TabPage Name="DetailTab" ClientVisible="False">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <div class="row">
                                        <div class="row">
                                            <div class="detailTabHeader">
                                                <div class="row">
                                                    <a href="#" onclick="onBackClick()" class="flow-text backLink"><i class="fa fa-arrow-left"></i>&nbsp;BACK |</a>
                                                    <dx:ASPxLabel ID="detailRefNo" ClientInstanceName="detailRefNo" runat="server" CssClass="head1"></dx:ASPxLabel>
                                                    <label class="sm12">WEG Approval</label>
                                                    <dx:ASPxLabel ID="detailUserLocation" ClientInstanceName="detailUserLocation" runat="server" CssClass="sm13"></dx:ASPxLabel>
                                                    <dx:ASPxLabel ID="detailUser" ClientInstanceName="detailUser" runat="server" CssClass="sm13"></dx:ASPxLabel>
                                                </div>
                                                <div class="row" style="padding-bottom: 10px; background: #eeeeee; padding-left: 97px;">
                                                    <dx:ASPxLabel ID="detailFullName" ClientInstanceName="detailFullName" runat="server" CssClass="sm11"></dx:ASPxLabel>
                                                    <dx:ASPxLabel ID="detailDOB" ClientInstanceName="detailDOB" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                                    <dx:ASPxLabel ID="detailCitz" ClientInstanceName="detailCitz" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                                    <dx:ASPxLabel ID="detailGender" ClientInstanceName="detailGender" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                                    <dx:ASPxLabel ID="detailPassportNo" ClientInstanceName="detailPassportNo" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                                    <dx:ASPxLabel ID="detailArrivalDate" ClientInstanceName="detailArrivalDate" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                                        <dx:ASPxLabel ID="detailCreatedAt" ClientInstanceName="detailCreatedAt" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                                </div>
                                                
                                                <dx:ASPxCallbackPanel runat="server" ID="cbCompanion" ClientInstanceName="cbCompanion" OnCallback="cbCompanion_OnCallback">
                                                    <PanelCollection>
                                                    <dx:PanelContent>
                                                    <div class="row" style="padding-bottom: 10px; background: #eeeeee; padding-left: 97px;">
                                                        <dx:ASPxLabel ID="companionFullName" ClientInstanceName="companionFullName" runat="server" CssClass="sm11"></dx:ASPxLabel>
                                                        <dx:ASPxLabel ID="companionRelationship" ClientInstanceName="companionRelationship" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                                        <dx:ASPxLabel ID="companionPassportNo" ClientInstanceName="companionPassportNo" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                                        <dx:ASPxLabel ID="companionPlaceOfIssuance" ClientInstanceName="companionPlaceOfIssuance" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                                        <dx:ASPxLabel ID="companionPassportExpiry" ClientInstanceName="companionPassportExpiry" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                                        
                                                    </div>
                                                    </dx:PanelContent>
                                                    </PanelCollection>
                                                </dx:ASPxCallbackPanel>
                                            </div>
                                        </div>
                                        <div class="row">
                                            <div class="col s6">
                                                <div class="row">
                                                    <div class="row" style="margin-top: 10px">
                                                        <dx:ASPxLabel ID="ASPxLabel1" ClientInstanceName="lblUploadHeader" runat="server" CssClass="title1" Text="UPLOADED FILES"></dx:ASPxLabel>
                                                        <dx:ASPxGridView runat="server" ID="gridViewFileDetail" ClientInstanceName="gridViewFileDetail" AutoGenerateColumns="false" DataSourceID="sqlGvDetailPage" KeyFieldName="ID">
                                                            <ClientSideEvents CustomButtonClick="onClickGridViewPdf" />
                                                            <SettingsLoadingPanel ImagePosition="Top" Mode="ShowOnStatusBar" />
                                                            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                            <SettingsBehavior AllowDragDrop="false" AllowSort="false" AllowFocusedRow="true" />
                                                            <Images>
                                                                <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                                                            </Images>
                                                            <Columns>
                                                                <dx:GridViewDataTextColumn Caption="ID" FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn Caption="NAME" FieldName="NAME"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn Caption="FILE NAME" FieldName="ATTACHMENT_FILENAME"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewCommandColumn Caption="ACTION" Width="20%" HeaderStyle-HorizontalAlign="Center">
                                                                    <CustomButtons>
                                                                        <dx:GridViewCommandColumnCustomButton ID="VIEW" Text="View Image" Image-IconID="view_card_16x16devav" Visibility="AllDataRows">
                                                                            <Styles Style-ForeColor="#333333"></Styles>
                                                                        </dx:GridViewCommandColumnCustomButton>
                                                                    </CustomButtons>
                                                                </dx:GridViewCommandColumn>
                                                            </Columns>
                                                        </dx:ASPxGridView>
                                                    </div>
                                                    <div class="row">
                                                        <dx:ASPxCallbackPanel runat="server" ID="cbSubmitCallback" ClientInstanceName="cbSubmitCallback">
                                                            <PanelCollection>
                                                                <dx:PanelContent>
                                                                    <div class="row">
                                                                        <dx:ASPxComboBox runat="server" ID="Status" ClientInstanceName="Status" Width="250px" Caption="Action">
                                                                            <CaptionSettings Position="Top"></CaptionSettings>
                                                                            <CaptionStyle CssClass="actionLabel submitCaptions"></CaptionStyle>
                                                                            <Items>
                                                                                <dx:ListEditItem Text="APPROVED" Value="9" />
                                                                                <dx:ListEditItem Text="DISAPPROVED" Value="102" />
                                                                            </Items>
                                                                            <ValidationSettings ErrorTextPosition="Bottom" Display="Dynamic" SetFocusOnError="false"
                                                                                ValidationGroup="ValidationAction">
                                                                                <RequiredField IsRequired="True" ErrorText="Action field is required" />
                                                                            </ValidationSettings>
                                                                        </dx:ASPxComboBox>

                                                                        <dx:ASPxMemo runat="server" ID="Remarks" ClientInstanceName="Remarks" Rows="5" MaxLength="1000" Caption="Remarks" Style="width: 100%; margin-bottom: 5px;" CaptionSettings-Position="Top">
                                                                            <ClientSideEvents Validation="onValidateRemarks"></ClientSideEvents>
                                                                            <CaptionSettings Position="Top"></CaptionSettings>
                                                                            <CaptionStyle CssClass="actionLabel submitCaptions"></CaptionStyle>
                                                                            <ValidationSettings ErrorTextPosition="Bottom" Display="Dynamic" SetFocusOnError="false" ValidateOnLeave="False"
                                                                                ValidationGroup="ValidationAction" EnableCustomValidation="True">
                                                                            </ValidationSettings>
                                                                        </dx:ASPxMemo>
                                                                    </div>
                                                                    <div class="row">
                                                                        <dx:ASPxButton runat="server" ID="btnSubmit" ClientInstanceName="btnSubmit" AutoPostBack="false" UseSubmitBehavior="false" Text="Submit" ValidationGroup="ValidationAction">
                                                                            <ClientSideEvents Click="onClickSubmitApproval" />
                                                                        </dx:ASPxButton>
                                                                    </div>
                                                                </dx:PanelContent>
                                                            </PanelCollection>
                                                        </dx:ASPxCallbackPanel>
                                                    </div>
                                                </div>


                                            </div>
                                            <div class="col s6">
                                                <div class="row">
                                                    <div class="row">
                                                        <dx:ASPxCallbackPanel runat="server" ID="cbPdfViewer" ClientInstanceName="cbPdfViewer" OnCallback="cbPdfViewer_OnCallback">
                                                            <PanelCollection>
                                                                <dx:PanelContent>
                                                                    <pdfviewerTag:PdfViewer ID="pdfViewer" runat="server" />
                                                                </dx:PanelContent>
                                                            </PanelCollection>
                                                        </dx:ASPxCallbackPanel>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:TabPage>
                    </TabPages>
                </dx:ASPxPageControl>
            </div>
        </dx:PanelContent>
    </panelcollection>

    <asp:SqlDataSource runat="server" ID="sqlGvListPage" ConnectionString='<%$ connectionstrings:BI_VAIS_2 %>' ProviderName='<%$ connectionstrings:BI_VAIS_2.ProviderName %>'
        SelectCommand="SELECT APPS.ID AS ID, EW.REFERENCE_NO, EW.PASSPORT_NO, EW.FIRST_NAME || ' ' || EW.MIDDLE_NAME || ' ' || EW.LAST_NAME AS APPLICANT_NAME, 
    EW.DOB, EW.CITIZENSHIP, EW.GENDER, EW.ESTIMATED_ARRIVAL_DATE, EW.CREATED_AT FROM BI_VAIS_2.APPS INNER JOIN BI_VAIS_2.EFORMS_WEG EW ON APPS.REF_NO = EW.REFERENCE_NO WHERE APPS.APPTYPE_ID = '014' AND APPS.STATUS = '8'"></asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="sqlGvDetailPage" ConnectionString='<%$ connectionstrings:BI_VAIS_2 %>' ProviderName='<%$ connectionstrings:BI_VAIS_2.ProviderName %>'
        SelectCommand="SELECT EWR.ID, EWR.NAME, EWR.ATTACHMENT_FILENAME FROM EFORMS_WEG_REQUIREMENTS EWR
        INNER JOIN EFORMS_WEG EW ON EW.ID = EWR.EFORMS_WEG_ID WHERE EW.REFERENCE_NO = :REFERENCE_NO">
        <SelectParameters>
            <asp:ControlParameter ControlID="hiddenReferenceNo" PropertyName="Value" Name="REFERENCE_NO" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
