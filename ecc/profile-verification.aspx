<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="profile-verification.aspx.cs" Inherits="BIIS_PORTAL.ecc.profile_verification1" %>

<%@ Register TagPrefix="dx" Namespace="DevExpress.Web" Assembly="DevExpress.Web.v23.2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

    <script type="text/javascript">
        function ShowLoginWindow() {
            pcDetails.Show();
        }

        function checkApplication() {
            cbpAction.PerformCallback();
        }

        function SaveProfileVerification(s, e) {
            if (e.buttonID == 'VERIFY') {
                s.GetRowValues(s.GetFocusedRowIndex(), 'Id;SSRN', selectedARPSValue);
            }
        }
        function selectedARPSValue(a) {
            var aId = a[0];
            var aSSRN = a[1];
            //alert(aId);
            //alert(aSSRN);
            $("#hiddenSelectedID").val(aId);
            $("#hiddenSelectedSSRN").val(aSSRN);

            cbpAction.PerformCallback("SaveProfileVerification");
        }

        function startNewApplication() {
            cbpAction.PerformCallback("SaveNewApplication");
        }

        function refreshArpsGrid() {
            cbpReCheckARPS.PerformCallback();
        }

        function cbpReCheckARPSEndCallBack() {
            var result = $("#hiddenOnLoadSSRN").val();

            if (result == "") {
                btnRefreshARPSGrid.SetEnabled(true);
            }
            else {
                btnRefreshARPSGrid.SetEnabled(false);
            }

        }
    </script>

    <link href="js/ecc.css" rel="stylesheet" />

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="container1">
        <div class="row">

             <div class="col s12" style="margin-top:10px; padding:0px 35px;">

                <div class="btnFloat">
                    <dx:ASPxTextBox runat="server" ID="txtReferenceNo" NullText="Reference Number" NullTextDisplayMode="UnfocusedAndFocused" ToolTip="Enter Reference Number" Width="250px" Font-Size="Medium" MaxLength="75">
                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="Text" SetFocusOnError="true">
                        <ErrorFrameStyle CssClass="flow-text"></ErrorFrameStyle>
                        <RequiredField IsRequired="true" ErrorText="&#xf06a;" />
                    </ValidationSettings>
                    </dx:ASPxTextBox>
                </div>
                <dx:ASPxButton runat="server" Text="&#xf002;" AutoPostBack="false" Width="40px"  CssClass="btn-floating btn-medium waves-effect waves-light blue" ToolTip="Click to Search Reference Number Details" TabIndex="2">
                    <ClientSideEvents Click="checkApplication" />
                </dx:ASPxButton>

            </div>

        </div>
    </div>

    <dx:ASPxCallbackPanel ID="cbpAction" ClientInstanceName="cbpAction" runat="server" OnCallback="cbpAction_Callback">
        <SettingsLoadingPanel Enabled="false" />
        <ClientSideEvents EndCallback="cbpReCheckARPSEndCallBack" />
        <PanelCollection>
            <dx:PanelContent>

                <asp:HiddenField runat="server" ID="hiddenSelectedID" ClientIDMode="Static" />
                <asp:HiddenField runat="server" ID="hiddenSelectedSSRN" ClientIDMode="Static" />
                <dx:ASPxHiddenField ID="hdfIDs" runat="server"></dx:ASPxHiddenField>

                <div class="container1">

                    <div class="row">

                        <div class="col s12" style="margin-top:15px;">

                            <div class="col s4">

                                <dx:ASPxFormLayout ID="frmOnlineData" ClientInstanceName="frmOnlineData" DataSourceID="dtsOnlineData" Width="100%" runat="server" colCount="1">
                                    <SettingsItemCaptions Location="Top" />
                                    <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                                    <Items>
                                        <dx:LayoutGroup  Width="100%" Caption="Online Transaction Details" ColumnCount="2" GroupBoxStyle-Caption-Font-Bold="false" GroupBoxStyle-Caption-Font-Size="medium" GroupBoxDecoration="Default">
                                            <GroupBoxStyle>
                                                <Caption Font-Bold="True" Font-Size="medium"></Caption>
                                            </GroupBoxStyle>
                                            <Items>

                                                <dx:LayoutItem Visible="false" FieldName="TRANSACTION_ID">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxLabel runat="server" ID="lblTransID" ClientInstanceName="lblTransID"></dx:ASPxLabel>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Visible="false" FieldName="USER_ID">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxLabel runat="server" ID="lblUserID" ClientInstanceName="lblUserID"></dx:ASPxLabel>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Visible="false" FieldName="OFFICE_ID">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxLabel runat="server" ID="lblOfficeID" ClientInstanceName="lblOfficeID"></dx:ASPxLabel>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Visible="false" FieldName="SERVICE_ID">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxLabel runat="server" ID="lblServiceID" ClientInstanceName="lblServiceID"></dx:ASPxLabel>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Visible="false" FieldName="OFFICE_NAME" Caption="Office">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxLabel runat="server" ClientInstanceName="lblOFFICE" Width="100%" ID="lblOFFICE" CssClass="lbl1"></dx:ASPxLabel>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem FieldName="SERVICE_NAME" Caption="Application Type" ColumnSpan="2">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="olApplicType" ClientInstanceName="olApplicType" ClientReadOnly="true"></dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem FieldName="FIRSTNAME" Caption="Firstname">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="olFNAME" ClientInstanceName="olFNAME" BackColor="#f2fbff"></dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem FieldName="LASTNAME" Caption="Lastname">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="olLNAME" ClientInstanceName="olLNAME" BackColor="#f2fbff"></dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem FieldName="MIDDLENAME" Caption="Middlename">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="olMNAME" ClientInstanceName="olMNAME" ClientReadOnly="true"></dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem FieldName="SUFFIX" Caption="Suffix">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="olSuffix" ClientInstanceName="olSuffix" ClientReadOnly="true"></dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem FieldName="BIRTH_DATE" Caption="DOB (dd/mm/yyyy)">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <%--<dx:ASPxTextBox runat="server" ID="olDOB" ClientInstanceName="olDOB" ClientReadOnly="true"></dx:ASPxTextBox>--%>
                                                            <dx:ASPxDateEdit runat="server" ID="olDOB1" ClientInstanceName="olDOB1" Width="100%" EditFormatString="dd/MM/yyyy" ClientReadOnly="false"></dx:ASPxDateEdit>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem FieldName="GENDER_ID" Caption="Gender">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="olGender" ClientInstanceName="olGender" ClientReadOnly="true"></dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                                
                                                <dx:LayoutItem FieldName="CIVIL_STATUS_ID" Caption="Civil Status">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="olCivil" ClientInstanceName="olCivil" ClientReadOnly="true"></dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem FieldName="COUNTRY_NAME" Caption="Country of Citizenship">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="olCountryName" ClientInstanceName="olCountryName" ClientReadOnly="true"></dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Visible="false" FieldName="ALPHA_CODE_3">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxLabel runat="server" ID="olCountry3" ClientInstanceName="olCountry3"></dx:ASPxLabel>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem FieldName="SSRN_NO" Caption="SSRN" ColumnSpan="2">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer runat="server">
                                                            <dx:ASPxTextBox runat="server" ID="olSSRN" ClientInstanceName="olSSRN" ClientReadOnly="true"></dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Caption="Pending On-going Application Status" ColumnSpan="2">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxTextBox runat="server" ID="txtApplicStatus" ClientInstanceName="txtApplicStatus" ClientReadOnly="true"></dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                                <dx:LayoutItem Caption="" ColumnSpan="2">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxHyperLink ID="lnkMoreDetails" runat="server" Text="More Details..." style="color:#507dc1;" AutoPostBack="False" UseSubmitBehavior="false">
                                                                    <ClientSideEvents Click="function(s, e) { ShowLoginWindow(); }" />
                                                            </dx:ASPxHyperLink>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>

                                            </Items>
                                        </dx:LayoutGroup>
                                    </Items>
                                </dx:ASPxFormLayout>

                                <dx:ASPxPopupControl ID="pcDetails" runat="server" Height="100%" Width="1500px" CloseAction="CloseButton" CloseOnEscape="true" Modal="True"
                                    PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ClientInstanceName="pcDetails"
                                    HeaderText="Online Transaction Details" AllowDragging="True" PopupAnimationType="None" EnableViewState="False" AutoUpdatePosition="true">

                                    <ContentCollection>
                                        <dx:PopupControlContentControl runat="server">
                                            <dx:ASPxPanel ID="Panel1" runat="server" DefaultButton="btOK">
                                                <PanelCollection>
                                                    <dx:PanelContent runat="server">
                                                        <dx:ASPxFormLayout runat="server" ID="ASPxFormLayout1" Width="100%" Height="100%" ColumnCount="3">
                                                            <Items>
                                                                <dx:LayoutItem Caption="">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>

                                                                            <dx:ASPxLabel ID="ASPxLabel1" runat="server" Text="PROFILE DETAILS" CssClass="pHead1"></dx:ASPxLabel>
                                                                            <dx:ASPxVerticalGrid ID="ASPxVerticalGrid1" DataSourceID="dtsOnlineData" runat="server">
                                                                                <SettingsPopup>
                                                                                    <HeaderFilter MinHeight="140px"></HeaderFilter>
                                                                                </SettingsPopup>
                                                                                <Rows>
                                                                                    <dx:VerticalGridTextRow FieldName="USER_ID" Visible="false"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="FIRSTNAME" Caption="Firstname"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="MIDDLENAME" Caption="Middlename"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="LASTNAME" Caption="Lastname"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="SUFFIX" Caption="Suffix"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="BIRTH_DATE" Caption="Birthdate"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="GENDER_ID" Caption="Gender"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="CIVIL_STATUS_ID" Caption="Civil Status"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="COUNTRY_NAME" Caption="Citizenship"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="MOBILE_NO" Caption="Mobile Number"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="SSRN_NO" Caption="SSRN"></dx:VerticalGridTextRow>

                                                                                </Rows>
                                                                            </dx:ASPxVerticalGrid>


                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem Caption="">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                        
                                                                            <dx:ASPxLabel ID="ASPxLabel2" runat="server" Text="PH RESIDENTIAL ADDRESS" CssClass="pHead1"></dx:ASPxLabel>
                                                                            <dx:ASPxVerticalGrid ID="ASPxVerticalGrid2" DataSourceID="dtsOLAddress" runat="server">
                                                                                <SettingsPopup>
                                                                                    <HeaderFilter MinHeight="140px"></HeaderFilter>
                                                                                </SettingsPopup>
                                                                                <Rows>
                                                                                    <dx:VerticalGridTextRow FieldName="REGION_NAME" Caption="Region"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="PROVINCE_NAME" Caption="Province"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="MUNICIPALITY_NAME" Caption="Municipality/City"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="BARANGAY_NAME" Caption="Barangay"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="FULL_ADDRESS" Caption="Address"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="ZIP_CODE" Caption="Zip Code"></dx:VerticalGridTextRow>
                                                                                </Rows>
                                                                            </dx:ASPxVerticalGrid>

                                                                             <dx:ASPxLabel ID="ASPxLabel4" runat="server" Text="PASSPORT DETAILS" CssClass="pHead1"></dx:ASPxLabel>
                                                                            <dx:ASPxVerticalGrid ID="ASPxVerticalGrid4" DataSourceID="dtsOLPassportDetails" runat="server">
                                                                                <SettingsPopup>
                                                                                    <HeaderFilter MinHeight="140px"></HeaderFilter>
                                                                                </SettingsPopup>
                                                                                <Rows>
                                                                                    <dx:VerticalGridTextRow FieldName="PASSPORT_NO" Caption="Passport Number"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="DATE_OF_EXPIRATION" Caption="Expiration Date"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="COUNTRY_NAME" Caption="Issuing Country"></dx:VerticalGridTextRow>
                                                                                </Rows>
                                                                            </dx:ASPxVerticalGrid>

                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem Caption="">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                        
                                                                            <dx:ASPxLabel ID="ASPxLabel3" runat="server" Text="TRAVEL INFORMATION" CssClass="pHead1"></dx:ASPxLabel>
                                                                            <dx:ASPxVerticalGrid ID="ASPxVerticalGrid3" DataSourceID="dtsOLTravelInfo" runat="server">
                                                                                <SettingsPopup>
                                                                                    <HeaderFilter MinHeight="140px"></HeaderFilter>
                                                                                </SettingsPopup>
                                                                                <Rows>
                                                                                    <dx:VerticalGridTextRow FieldName="DATE_ADMITTANCE" Caption="Admittance Date"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="DATE_DEPARTURE" Caption="Departure Date"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="REASON_FOR_LEAVING" Caption="Reason for Leaving"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="DESTINATION" Caption="Destination"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="LENGTH_OF_STAY" Caption="Lenght of Stay"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="IS_RETURNING" Caption="Is returning in the Philippines"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="PASSPORT_AFFIDAVIT_NO" Caption="Passport Affidavit Number"></dx:VerticalGridTextRow>
                                                                                </Rows>
                                                                            </dx:ASPxVerticalGrid>


                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <%--<dx:LayoutItem Caption="">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                        
                                                                       

                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem Caption="">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                        
                                                                            <dx:ASPxLabel ID="ASPxLabel5" runat="server" Text="ALIEN CERTIFICATE OF REGISTRATION (ACR)" CssClass="pHead1"></dx:ASPxLabel>
                                                                            <dx:ASPxVerticalGrid ID="ASPxVerticalGrid5" DataSourceID="dtsOLACR" runat="server">
                                                                                <SettingsPopup>
                                                                                    <HeaderFilter MinHeight="140px"></HeaderFilter>
                                                                                </SettingsPopup>
                                                                                <Rows>
                                                                                    <dx:VerticalGridTextRow FieldName="ACR_NO" Caption="Passport Number"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="PLACE_ISSUANCE" Caption="Expiraation Date"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="DATE_ISSUANCE" Caption="Issuing Country"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="DATE_EXPIRATION" Caption="Issuing Country"></dx:VerticalGridTextRow>
                                                                                </Rows>
                                                                            </dx:ASPxVerticalGrid>

                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>

                                                                <dx:LayoutItem Caption="">
                                                                    <LayoutItemNestedControlCollection>
                                                                        <dx:LayoutItemNestedControlContainer>
                                                                        
                                                                            <dx:ASPxLabel ID="ASPxLabel6" runat="server" Text="IMMIGRATION CERTIFICATE OF REGISTRATION (ICR)" CssClass="pHead1"></dx:ASPxLabel>
                                                                            <dx:ASPxVerticalGrid ID="ASPxVerticalGrid6" DataSourceID="dtsOLICR" runat="server">
                                                                                <SettingsPopup>
                                                                                    <HeaderFilter MinHeight="140px"></HeaderFilter>
                                                                                </SettingsPopup>
                                                                                <Rows>
                                                                                    <dx:VerticalGridTextRow FieldName="ICR_NO" Caption="Passport Number"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="PLACE_ISSUANCE" Caption="Expiraation Date"></dx:VerticalGridTextRow>
                                                                                    <dx:VerticalGridTextRow FieldName="DATE_ISSUANCE" Caption="Issuing Country"></dx:VerticalGridTextRow>
                                                                                </Rows>
                                                                            </dx:ASPxVerticalGrid>

                                                                        </dx:LayoutItemNestedControlContainer>
                                                                    </LayoutItemNestedControlCollection>
                                                                </dx:LayoutItem>--%>

                                                            </Items>
                                                        </dx:ASPxFormLayout>
                                                    </dx:PanelContent>
                                                </PanelCollection>
                                            </dx:ASPxPanel>

                                        </dx:PopupControlContentControl>
                                    </ContentCollection>
                                    <ContentStyle>
                                        <Paddings PaddingBottom="5px" />
                                    </ContentStyle>
                                </dx:ASPxPopupControl>

                            </div>


                            <div class="col s8">

                                <dx:ASPxFormLayout runat="server" Width="100%" colCount="1">
                                <SettingsItemCaptions Location="Top" />
                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                                <Items>

                                    <dx:LayoutGroup ColCount="4" Width="100%" Caption="ARPS LIST(S)" ColumnCount="1" GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="medium" GroupBoxDecoration="HeadingLine">
                                        <Items>
                                            <dx:LayoutItem Caption="" ColSpan="1">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>

                                                        <dx:ASPxCallbackPanel ID="cbpReCheckARPS" ClientInstanceName="cbpReCheckARPS" runat="server" OnCallback="cbpReCheckARPS_Callback">
                                                            <SettingsLoadingPanel Enabled="false" />
                                                            <ClientSideEvents EndCallback="cbpReCheckARPSEndCallBack" />
                                                            <PanelCollection>
                                                                <dx:PanelContent>

                                                                    <asp:HiddenField runat="server" ID="hiddenOnLoadSSRN" ClientIDMode="Static" />

                                                                    <dx:ASPxButton runat="server" ID="btnRefreshARPSGrid" ClientInstanceName="btnRefreshARPSGrid" AutoPostBack="false" CssClass="btn pull-right blue" Visible="true" Text="&#xf021;" Style="margin-left:5px; margin-bottom:10px;" ClientEnabled="false">
                                                                        <ClientSideEvents Click="refreshArpsGrid" />
                                                                    </dx:ASPxButton>
                                                                    <br />

                                                                    <dx:ASPxGridView ID="gridARPS" ClientInstanceName="gridARPS" runat="server" AutoGenerateColumns="false" KeyFieldName="Id" OnHtmlDataCellPrepared="gridARPS_HtmlDataCellPrepared" OnPageIndexChanged="gridARPS_PageIndexChanged" OnDataBound="gridARPS_DataBound">
                                                                        <ClientSideEvents CustomButtonClick="SaveProfileVerification" />
                                                                        <Images>
                                                                            <LoadingPanel Height="120px" Width="50%" Url="../assets/images/rolling.svg"></LoadingPanel>
                                                                        </Images>
                                                                        <EditFormLayoutProperties>
                                                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" />
                                                                            <SettingsItemCaptions VerticalAlign="Middle" />
                                                                        </EditFormLayoutProperties>
                                                                        <SettingsLoadingPanel ImagePosition="Top" />
                                                                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                                                                        <%--<ClientSideEvents RowDblClick="OnRbDBClick" CustomButtonClick="DownloadOnClick" />--%>
                                                                        <SettingsBehavior AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AutoExpandAllGroups="true" />
                                                                            
                                                                        <%--<SettingsEditing EditFormColumnCount="2" Mode="Batch"></SettingsEditing>--%>
                                                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="5">
                                                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                        </SettingsPager>
                                                                        <SettingsPopup>
                                                                            <HeaderFilter Height="350" Width="250" />
                                                                        </SettingsPopup>
                                                                        <SettingsSearchPanel CustomEditorID="txtSearch" Delay="99999" />
                                                                        <Styles>
                                                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                            <SearchPanel CssClass="col l4 s12"></SearchPanel>
                                                                            <GroupRow CssClass="teal lighten-3 black-text" Font-Bold="true"></GroupRow>
                                                                        </Styles>
                                                                        <%--<Toolbars>
                                                                            <dx:GridViewToolbar EnableAdaptivity="true" Visible="true">
                                                                                <Items>
                                                                                    <dx:GridViewToolbarItem>
                                                                                        <Template>
                                                                                            <dx:ASPxButtonEdit ID="txtSearch" ClientIDMode="Static" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                                                                        </Template>
                                                                                    </dx:GridViewToolbarItem>
                                
                                                                                </Items>
                                                                            </dx:GridViewToolbar>
                                                                        </Toolbars>--%>
                                                                        <Columns>

                                                                            <%--<dx:GridViewCommandColumn Visible="true" SelectAllCheckboxMode="Page" ShowSelectCheckbox="true" VisibleIndex="0"></dx:GridViewCommandColumn>--%>
                       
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
                                                                            <%--<dx:GridViewDataTextColumn FieldName="VisaStatus" Caption="Visa Status" VisibleIndex="12" Visible="false"></dx:GridViewDataTextColumn>--%>
                                                                            <dx:GridViewCommandColumn Caption="ACTION" VisibleIndex="13">
                                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                                <CustomButtons>
                                                                                    <dx:GridViewCommandColumnCustomButton ID="VERIFY" Text="VERIFY" Visibility="AllDataRows">
                                                                                    </dx:GridViewCommandColumnCustomButton>
                                                                                </CustomButtons>
                                                                            </dx:GridViewCommandColumn>
                                                                        </Columns>
                                                                    </dx:ASPxGridView>

                                                                    <asp:SqlDataSource ID="dtARPSLists" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>'
                                                                        SelectCommand='SELECT p."Id", p.SSRN, p."LastName", p."FirstName", p."MiddleName", p."Suffix", p."BirthDate", p."Sex", p."Citizenship", p."CivilStatus", pp."PassportNo", pp."IssuedAt", pp."Expiry", pfr."Face" FROM BI_ARP."Profile" p LEFT JOIN BI_ARP."ProfileFaceRecog" pfr ON pfr."ProfileId" = p."Id" LEFT JOIN BI_ARP."ProfilePassport" pp ON pp."ProfileId" = p."Id" WHERE CATSEARCH(p.CQ_SEARCH, :SRCHDATA, NULL) > 0'>
                                                                        <SelectParameters>
                                                                            <asp:Parameter Name="SRCHDATA" Type="String"></asp:Parameter>
                                                                        </SelectParameters>
                                                                    </asp:SqlDataSource>

                                                                    

                                                                </dx:PanelContent>
                                                            </PanelCollection>
                                                        </dx:ASPxCallbackPanel>

                                                        




                                                        <br />

                                                        <dx:ASPxLabel ID="lblMsg" CssClass="lbMsg" runat="server" Text=""></dx:ASPxLabel>
                                                                        
                                                        <div class="row" style="padding-top:15px;">

                                                            <dx:ASPxPanel ID="pnlFinalRemarks" ClientInstanceName="pnlFinalRemarks"  runat="server" Visible="false">
                                                                <PanelCollection>
                                                                    <dx:PanelContent>

                                                                        <asp:Label ID="Label3" runat="server" Text="REMARKS" CssClass="lab2"></asp:Label>
                                                                        <dx:ASPxMemo runat="server" ID="tbRemarks" ClientInstanceName="tbRemarks" Rows="6" MaxLength="1000" ToolTip="REMARKS">
                                                                            <ValidationSettings ErrorDisplayMode="None">
                                                                                <RequiredField IsRequired="false" />
                                                                            </ValidationSettings>
                                                                        </dx:ASPxMemo>

                                                                        <br />

                                                                        <dx:ASPxButton runat="server" ID="btnStartApplication" AutoPostBack="false" CssClass="btn pull-right blue" Visible="false" Text="BEGIN TRANSACTION" Style="margin-left:5px;">
                                                                            <ClientSideEvents Click="startNewApplication" />
                                                                        </dx:ASPxButton>

                                                                    </dx:PanelContent>
                                                                </PanelCollection>
                                                            </dx:ASPxPanel>

                                                            

                                                            <dx:ASPxButton runat="server" ID="btnNewApp" OnClick="btnNewApp_Click" AutoPostBack="false" CssClass="btn pull-right" Visible="false" Text="CLEAR"></dx:ASPxButton>

                                                        </div>

                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>

                                        </Items>
                                    </dx:LayoutGroup>

                                </Items>
                                </dx:ASPxFormLayout>

                            </div>



                        </div>

                    </div>

                </div>

            </dx:PanelContent>
        </PanelCollection>

    </dx:ASPxCallbackPanel>


    <asp:SqlDataSource ID="dtsOnlineData" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>' 
        SelectCommand="SELECT t.TRANSACTION_ID, t.USER_ID, t.OFFICE_ID, t.SERVICE_ID, o.OFFICE_NAME, s.SERVICE_NAME, p.FIRSTNAME, p.MIDDLENAME, p.LASTNAME, p.SUFFIX, p.BIRTH_DATE, p.GENDER_ID, p.CIVIL_STATUS_ID, c.COUNTRY_NAME, c.ALPHA_CODE_3, p.ARPS_ID, p.SSRN_NO, p.MOBILE_NO  FROM BI_ESERVICES.TRANSACTIONS t LEFT JOIN BI_ESERVICES.SERVICES s ON s.SERVICE_ID = t.SERVICE_ID LEFT JOIN BI_ESERVICES.OFFICES o ON o.OFFICE_ID = t.OFFICE_ID LEFT JOIN BI_ESERVICES.PROFILE_INFORMATION p ON p.USER_ID = t.USER_ID LEFT JOIN BI_ESERVICES.COUNTRIES c ON c.COUNTRY_ID = p.CITIZENSHIP_COUNTRY_ID WHERE t.REFERENCE_NO = :REFNO">
        <SelectParameters>
            <asp:Parameter Name="REFNO" Type="String"></asp:Parameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="dtsOLAddress" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>'  
        SelectCommand="SELECT r.REGION_NAME, p.PROVINCE_NAME, m.MUNICIPALITY_NAME, b.BARANGAY_NAME, ra.FULL_ADDRESS, ra.ZIP_CODE FROM BI_ESERVICES.RESIDENTIAL_ADDRESS ra LEFT JOIN BI_ESERVICES.REGIONS r ON r.REGION_ID = ra.REGION_ID LEFT JOIN BI_ESERVICES.PROVINCES p ON p.PROVINCE_ID = ra.PROVINCE_ID LEFT JOIN BI_ESERVICES.MUNICIPALITIES m ON m.MUNICIPALITY_ID = RA.MUNICIPALITY_ID LEFT JOIN BI_ESERVICES.BARANGAYS b ON b.BARANGAY_ID = ra.BARANGAY_ID WHERE USER_ID = :USER_ID">
        <SelectParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="dtsOLTravelInfo" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>'  
        SelectCommand="SELECT TRAVEL_ID, USER_ID, to_char(DATE_ADMITTANCE,'dd/mm/yyyy') AS DATE_ADMITTANCE, to_char(DATE_DEPARTURE,'dd/mm/yyyy') AS DATE_DEPARTURE, REASON_FOR_LEAVING, DESTINATION, LENGTH_OF_STAY, IS_RETURNING, PASSPORT_AFFIDAVIT_NO FROM BI_ESERVICES.TRAVEL_INFORMATION  WHERE USER_ID = :USER_ID">
        <SelectParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="dtsOLPassportDetails" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>'  
        SelectCommand="SELECT pd.PASSPORT_NO, to_char(pd.DATE_OF_EXPIRATION,'dd/mm/yyyy') AS DATE_OF_EXPIRATION, c.COUNTRY_NAME FROM BI_ESERVICES.PASSPORT_DETAILS pd LEFT JOIN BI_ESERVICES.COUNTRIES c ON c.COUNTRY_ID = pd.ISSUING_COUNTRY_ID WHERE USER_ID = :USER_ID">
        <SelectParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="dtsOLACR" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>'  
        SelectCommand="SELECT * FROM BI_ESERVICES.ALIEN_CERTIFICATE WHERE USER_ID = :USER_ID">
        <SelectParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="dtsOLICR" runat="server" ConnectionString='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_VAIS_2_OracleDataAccessClient.ProviderName %>'  
        SelectCommand="SELECT * FROM BI_ESERVICES.IMMIGRATION_CERTIFICATE WHERE USER_ID = :USER_ID">
        <SelectParameters>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
        </SelectParameters>
    </asp:SqlDataSource>

</asp:Content>
