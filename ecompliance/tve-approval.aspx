<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="tve-approval.aspx.cs" Inherits="BIIS_PORTAL.ecompliance.tve_approval" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link href="css/style.css" rel="stylesheet" />
    <link rel="stylesheet" href="<%= ResolveUrl("~/assets/sweetalert2/sweetalert2.min.css") %>"/>
    <script type="text/javascript" src="<%= ResolveUrl("~/assets/sweetalert/sweetalert.min.js") %>"></script>
    <script>
        function onClickDetails(s, e) {
            s.GetRowValues(s.GetFocusedRowIndex(), 'REFERENCE_NO;PASSPORT_NO;APPLICANT_NAME;DOB;SEX;CITZ;ID', onSetGridView)
        }

        function onClickViewImage(s, e) {
            popupImage.Show();
        }

        function onSetGridView(value) {
            document.getElementById('hiddenReferenceNo').value = value[0];
            document.getElementById('hiddenAppId').value = value[6];

            detailRefNo.SetText(value[0])
            detailPassportNo.SetText("Passport No.: " +value[1])
            detailFullName.SetText("Fullname: " + value[2])

            if (value[3] !== null) {
                var newDOB = new Date(value[3])
                detailDOB.SetText("DOB: " + newDOB.toLocaleDateString('en-GB'))
            }
            else {
                detailDOB.SetText("DOB: ")
            }

            detailGender.SetText("Gender: " + value[4])
            detailCitz.SetText("Citizenship: " + value[5])

            cbBinaryImage.PerformCallback(value[0]);
            gridViewFileDetail.Refresh();
            MainPageControl.GetTabByName('ListTab').SetVisible(false);
            MainPageControl.GetTabByName('DetailTab').SetVisible(true);
        }

        function onClickConfirm(s,e) {
            var isValid = ASPxClientEdit.ValidateGroup(s.validationGroup)
            if (isValid) {
                cbApproval.PerformCallback();
            }
        }
        function onClickSubmit(s,e) {
            var isValid = ASPxClientEdit.ValidateGroup(s.validationGroup)
            if (isValid) {
                popupPassword.Show();
            }
        }

        function onEndCallbackCbApproval(s, e) {
            debugger
            if (s.cpType) {
                if (s.cpType === 'DB') {
                    popupPassword.Hide();
                    var isSuccess = s.cpResponseStatus === 'SUCCESS'
                    swal(isSuccess ? 'Success!' : 'Failed!', s.cpResponseMessage, isSuccess ? 'success' : 'error')
                        .then(() => {
                            location.reload();
                        });
                }
                else if (s.cpType === 'VALIDATE') {
                    MainPageControl.GetTabByName('ListTab').SetVisible(false);
                    MainPageControl.GetTabByName('DetailTab').SetVisible(true);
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

        function onBackClick(s, e) {
            location.reload();
        }
    </script>
    <style>
        .dNone{
            display:none;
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

        .popupImageContainer {
            padding: 20px 0px 20px 20px !important;
        }

        .popupImage{
            width:100%;
        }

        .popupBtnCloseImage {
            text-align:center;
        }

        .actionLabel {
            float: left;
            text-align: left;
            font-size: 14px;
            font-weight: normal;
            color: black;
            letter-spacing: 0.8px;
            margin: 0px;
}

    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <h4 style="color: black; text-align: center">TOURIST VISA EXTENSION - FOR APPROVAL</h4>
    <dx:ASPxLabel ID="lblUserLocation" ClientInstanceName="lblUserLocation" runat="server" CssClass="lblUserLoc"></dx:ASPxLabel>
    <asp:HiddenField ID="hiddenReferenceNo" runat="server" ClientIDMode="Static" />
    <asp:HiddenField ID="hiddenAppId" runat="server" ClientIDMode="Static" />
    <dx:ASPxCallbackPanel runat="server" ID="cbApproval" ClientInstanceName="cbApproval" OnCallback="cbApproval_Callback">
        <ClientSideEvents EndCallback="onEndCallbackCbApproval" />
        <PanelCollection>
            <dx:PanelContent>
                
                <div class="container1" style="margin: 0px 50px;">
                    <dx:ASPxPageControl ID="MainPageControl" ClientInstanceName="MainPageControl" ActiveTabStyle-Font-Bold="true" ActiveTabStyle-BackColor="#e2e2e2" AutoPostBack="false" runat="server" Width="100%" ActiveTabIndex="0" EnableHierarchyRecreation="True" ShowTabs="false" EnableTabScrolling="true">
                        <TabPages>
                            <dx:TabPage Name="ListTab" ClientVisible="true">
                                <ContentCollection>
                                    <dx:ContentControl>
                                        
                                        <dx:ASPxGridView runat="server" ID="gridViewAppList" ClientInstanceName="gridViewAppList" AutoGenerateColumns="False" KeyFieldName="ID"
                                             DataSourceID="SqlDataSourceGridView">
                                            <ClientSideEvents CustomButtonClick="onClickDetails" />
                                            <SettingsLoadingPanel Mode="ShowOnStatusBar" ImagePosition="Top" Text="Loading Transaction....." />
                                            <SettingsBehavior AllowDragDrop="false" AllowSort="false" AllowFocusedRow="true" />
                                            <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                                            <Styles>
                                                <Header Font-Bold="false" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                                                <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                                                <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                                            </Styles>
                                            <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                                                <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                            </SettingsPager>
                                            <Columns>
                                                <dx:GridViewDataTextColumn Caption="ID" FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn Caption="REFERENCE NO" FieldName="REFERENCE_NO"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn Caption="PASSPORT NO" FieldName="PASSPORT_NO"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn Caption="APPLICANT NAME" FieldName="APPLICANT_NAME"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataDateColumn Caption="DOB" FieldName="DOB">
                                                    <PropertiesDateEdit DisplayFormatString="MMM dd, yyyy"></PropertiesDateEdit>
                                                </dx:GridViewDataDateColumn>
                                                <dx:GridViewDataTextColumn Caption="GENDER" FieldName="SEX"></dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn Caption="CITIZENSHIP" FieldName="CITZ"></dx:GridViewDataTextColumn>
                                                <dx:GridViewCommandColumn Caption="ACTION" Width="20%" HeaderStyle-HorizontalAlign="Center">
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
                            <dx:TabPage Name="DetailTab" ClientVisible="false">
                                <ContentCollection>
                                    <dx:ContentControl>

                                        <div class="row">
                                            <div class="row">
                                                <div class="detailTabHeader">
                                                    <div class="row">
                                                        <a href="#" onclick="onBackClick()" class="flow-text backLink"><i class="fa fa-arrow-left"></i>&nbsp;BACK |</a>
                                                        <dx:ASPxLabel ID="detailRefNo" ClientInstanceName="detailRefNo" runat="server" CssClass="head1"></dx:ASPxLabel>
                                                    </div>
                                                    <div class="row" style="padding-bottom: 10px; background: #eeeeee; padding-left: 97px;">
                                                        <dx:ASPxLabel ID="detailFullName" ClientInstanceName="detailFullName" runat="server" CssClass="sm11"></dx:ASPxLabel>
                                                        <dx:ASPxLabel ID="detailDOB" ClientInstanceName="detailDOB" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                                        <dx:ASPxLabel ID="detailCitz" ClientInstanceName="detailCitz" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                                        <dx:ASPxLabel ID="detailGender" ClientInstanceName="detailGender" runat="server" CssClass="sm12"></dx:ASPxLabel>
                                                        <dx:ASPxLabel ID="detailPassportNo" ClientInstanceName="detailPassportNo" runat="server" CssClass="sm12"></dx:ASPxLabel>

                                                    </div>
                                                </div>
                                            </div>
                                            <div class="row">
                                                <div class="col s6">
                                                    <div class="row">
                                                        <div class="row" style="margin-top:10px">
                                                            <dx:ASPxLabel ID="ASPxLabel1" ClientInstanceName="lblUploadHeader" runat="server" CssClass="title1" Text="UPLOADED VISA FILE"></dx:ASPxLabel>
                                                        <dx:ASPxGridView runat="server" ID="gridViewFileDetail" ClientInstanceName="gridViewFileDetail" AutoGenerateColumns="false"
                                                             DataSourceID="SqlDataSourceEformsFile">
                                                            <ClientSideEvents CustomButtonClick="onClickViewImage" />
                                                            <Columns>
                                                                <dx:GridViewDataTextColumn Caption="FILE NAME" FieldName="VISA_FILENAME"></dx:GridViewDataTextColumn>
                                                                <dx:GridViewDataTextColumn Caption="FILE TYPE" FieldName="VISA_FILETYPE"></dx:GridViewDataTextColumn>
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
                                                    </div>
                                                </div>
                                                <div class="col s6">
                                                    <dx:ASPxCallbackPanel runat="server" ID="cbSubmitCallback" ClientInstanceName="cbSubmitCallback">
                                                        <PanelCollection>
                                                            <dx:PanelContent>
                                                                <div class="row">
                                                                    <dx:ASPxComboBox runat="server" ID="Status" ClientInstanceName="Status" Width="250px" Caption="Action">
                                                                        <CaptionSettings Position="Top"></CaptionSettings>
                                                                        <CaptionStyle CssClass="actionLabel"></CaptionStyle>
                                                                        <Items>
                                                                            <dx:ListEditItem Text="APPROVED" Value="1" />
                                                                            <dx:ListEditItem Text="DISAPPROVED" Value="2" />
                                                                        </Items>
                                                                        <ValidationSettings ErrorTextPosition="Bottom" Display="Dynamic" SetFocusOnError="true" 
                                                                            ValidationGroup="ValidationAction" >
                                                                            <RequiredField IsRequired="True" ErrorText="Action field is required" />
                                                                        </ValidationSettings>
                                                                    </dx:ASPxComboBox>

                                                                    <dx:ASPxMemo runat="server" ID="Remarks" ClientInstanceName="Remarks" Rows="5" MaxLength="1000" Caption="Remarks" Style="width: 100%; margin-bottom: 5px;" CaptionSettings-Position="Top">
                                                                        <CaptionSettings Position="Top"></CaptionSettings>
                                                                        <CaptionStyle CssClass="actionLabel"></CaptionStyle>
                                                                        <ValidationSettings ErrorTextPosition="Bottom" Display="Dynamic" SetFocusOnError="true" 
                                                                            ValidationGroup="ValidationAction" >
                                                                            <RequiredField IsRequired="True" ErrorText="Remarks field is required" />
                                                                        </ValidationSettings>
                                                                    </dx:ASPxMemo>
                                                                </div>
                                                                <div class="row">
                                                                    <dx:ASPxButton runat="server" ID="btnSubmit" ClientInstanceName="btnSubmit" AutoPostBack="false" UseSubmitBehavior="false" Text="Submit" ValidationGroup="ValidationAction">
                                                                        <ClientSideEvents Click="onClickSubmit" />
                                                                    </dx:ASPxButton>
                                                                </div>
                                                            </dx:PanelContent>
                                                        </PanelCollection>
                                                    </dx:ASPxCallbackPanel>

                                                    <%-- POPUP IMAGE --%>
                                                    <dx:ASPxPopupControl ID="popupImage" ClientInstanceName="popupImage" runat="server" CloseAction="CloseButton" CloseOnEscape="true" Modal="true"
                                                        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ShowFooter="false" ShowHeader="false"
                                                        AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true" CssClass="popupImageContainer">
                                                        <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" HorizontalAlign="WindowCenter" MaxHeight="500px" MaxWidth="700px" />
                                                        <ContentCollection>
                                                            <dx:PopupControlContentControl runat="server">
                                                                <div>
                                                                    <div class="row">
                                                                        <dx:ASPxCallbackPanel runat="server" ID="cbBinaryImage" ClientInstanceName="cbBinaryImage" OnCallback="cbBinaryImage_Callback">
                                                                            <PanelCollection>
                                                                                <dx:PanelContent>
                                                                                    <dx:ASPxBinaryImage CssClass="popupImage" runat="server" ID="visaFile" ClientInstanceName="visaFile"></dx:ASPxBinaryImage>
                                                                                </dx:PanelContent>
                                                                            </PanelCollection>
                                                                        </dx:ASPxCallbackPanel>
                                                                    </div>
                                                                    <div class="row popupBtnCloseImage">
                                                                        <dx:ASPxButton ID="btnCloseImage" ClientInstanceName="btnCloseImage" runat="server" Text="Close" AutoPostBack="false" CssClass="btn red" UseSubmitBehavior="false" AllowFocus="false" ClientVisible="true">
                                                                            <ClientSideEvents Click="function(s,e){popupImage.Hide();}" />
                                                                        </dx:ASPxButton>
                                                                    </div>
                                                                </div>
                                                                    
                                                            </dx:PopupControlContentControl>
                                                        </ContentCollection>
                                                    </dx:ASPxPopupControl>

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
                                                                                <dx:ASPxTextBox ID="txtConfirmPW" ClientInstanceName="txtConfirmPW" runat="server" Width="100%" Password="true" NullText="&#xf084; &nbsp; Password" OnValidation="txtConfirmPW_Validation">
                                                                                    
                                                                                    <ValidationSettings EnableCustomValidation="true" ErrorTextPosition="Bottom" Display="Dynamic" SetFocusOnError="true" 
                                                                                        ValidationGroup="ValidationPassword" >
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
                                                                                    <ClientSideEvents Click="onClickConfirm" />
                                                                                </dx:ASPxButton>
                                                                            </div>
                                                                        </div>
                                                                    </dx:PopupControlContentControl>
                                                                </ContentCollection>
                                                            </dx:ASPxPopupControl>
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
        </PanelCollection>
    </dx:ASPxCallbackPanel>

    <asp:SqlDataSource runat="server" ID="SqlDataSourceGridView" ConnectionString='<%$ connectionstrings:BI_VAIS_2 %>' ProviderName='<%$ connectionstrings:BI_VAIS_2.ProviderName %>'
        SelectCommand="SELECT APPS.ID AS ID, APPS.REF_NO AS REFERENCE_NO, AP.PASSPORT_NO, AP.FIRSTNAME || ' ' || AP.MIDDLENAME || ' ' || AP.LASTNAME AS APPLICANT_NAME, 
    AP.DOB, AP.CITZ, AP.SEX FROM APPS INNER JOIN APP_PROFILES AP ON APPS.ID = AP.APP_ID WHERE APPS.OFFLOC_ID = :OFFLOC_ID AND APPS.STATUS = '52'">
        <SelectParameters>
            <asp:SessionParameter Name="OFFLOC_ID" SessionField="USER_LOC_CODE" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource runat="server" ID="SqlDataSourceEformsFile" ConnectionString='<%$ connectionstrings:BI_ESERVICES %>' ProviderName='<%$ connectionstrings:BI_ESERVICES.ProviderName %>'
    SelectCommand="SELECT VISA_FILENAME, VISA_FILE, VISA_FILETYPE FROM EFORMS_TVE WHERE REFERENCE_NO = :REFERENCE_NO">
        <SelectParameters>
            <asp:ControlParameter ControlID="hiddenReferenceNo" PropertyName="Value" Name="REFERENCE_NO" />
        </SelectParameters>
    </asp:SqlDataSource>
    
</asp:Content>


