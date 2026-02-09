<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="cis-main.aspx.cs" Inherits="BIIS_PORTAL.cis.cis_main" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function print_cb_ra7919(s, e) {

            cb_print_RA7919.PerformCallback();
        }
        function print_RA7919(s, e) {
            var reportPath = 'print_RA7919.aspx'
            popup_print.Show();
            popup_print.SetContentUrl(reportPath);
           
        }
         function print_cb_ICARD(s, e) {

            cb_print_ICARD.PerformCallback();
        }
        function print_ICARD(s, e) {
            var reportPath = 'print_ICARD.aspx'
            popup_print.Show();
            popup_print.SetContentUrl(reportPath);
            //{
            //    popup_print.Hide();
            //}
        }
        function print_cb_ACR(s, e) {

            cb_print_ACR.PerformCallback();
        }
        function print_ACR(s, e) {
            var reportPath = 'print_ACR.aspx'
            popup_print.Show();
            popup_print.SetContentUrl(reportPath);
            //{
            //    popup_print.Hide();
            //}
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <%-- <div class="container">--%>


<%--    <dx:ASPxButton runat="server" Text="click mo" ID="sample" OnClick="sample_Click"></dx:ASPxButton>--%>


    <div class="row">
        <div class="col s12">
            <div class="row ">
                <div class="col l3 m4 s6">
                    <dx:ASPxTextBox runat="server" ID="txt_searchNumber" AutoPostBack="false" ClientInstanceName="txt_searchNumber" Font-Bold="true" Font-Size="Large" Width="100%">
                    </dx:ASPxTextBox>
                </div>
                <div class="col l3 m4 s6">
                    <dx:ASPxButton runat="server" ID="cmdSearch" ClientInstanceName="cmdSearch" Height="60px" Text="SEARCH" Width="30%" AutoPostBack="false">
                        <ClientSideEvents Click="function (s,e) { grid_value_hits.PerformCallback(); }" />
                    </dx:ASPxButton>
                </div>
            </div>
            <div class="pull-right" style="margin-right: 50px; margin-top: -20px; margin-bottom: 20px;">
                <dx:ASPxButton runat="server" Text="ASIO FILES" AutoPostBack="false">
                </dx:ASPxButton>
                <dx:ASPxButton runat="server" Text="RA 7919 CARD" AutoPostBack="false">
                    <ClientSideEvents Click="print_cb_ra7919" />
                </dx:ASPxButton>
                <dx:ASPxButton runat="server" Text="ICARD" AutoPostBack="false">
                    <ClientSideEvents Click="print_cb_ICARD" />
                </dx:ASPxButton>
                <dx:ASPxButton runat="server" Text="ACR" AutoPostBack="false">
                    <ClientSideEvents Click="print_cb_ACR" />
                </dx:ASPxButton>
                <dx:ASPxButton runat="server" Text="OFFICIAL NOTES" AutoPostBack="false">
                </dx:ASPxButton>
            </div>
            <dx:ASPxCallback ID="cb_print_RA7919" runat="server" ClientInstanceName="cb_print_RA7919" OnCallback="cb_print_RA7919_Callback">
                <ClientSideEvents CallbackComplete="print_RA7919" />
            </dx:ASPxCallback>

            <dx:ASPxCallback ID="cb_print_ICARD" runat="server" ClientInstanceName="cb_print_ICARD" OnCallback="cb_print_ICARD_Callback">
                <ClientSideEvents CallbackComplete="print_ICARD" />
            </dx:ASPxCallback>

             <dx:ASPxCallback ID="cb_print_ACR" runat="server" ClientInstanceName="cb_print_ACR" OnCallback="cb_print_ACR_Callback">
                <ClientSideEvents CallbackComplete="print_ACR" />
            </dx:ASPxCallback>

            <dx:ASPxPopupControl HeaderText="CERT PRINTING" Font-Names="NewsCycle" CssClass="popup-panel" ScrollBars="None" Width="1000" Height="700" AutoUpdatePosition="true" AllowResize="false" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" ID="popup_print" ClientInstanceName="popup_print" runat="server" CloseAction="OuterMouseClick" ShowHeader="false" CloseOnEscape="true">
                <HeaderStyle CssClass="popup-header" />
            </dx:ASPxPopupControl>

            <dx:ASPxCallbackPanel runat="server" ID="CB_GETINFO" ClientInstanceName="CB_GETINFO" OnCallback="CB_GETINFO_Callback">

                <ClientSideEvents EndCallback="function (s,e) { CB_TRAVEL_DERO.PerformCallback(); }" />
                <PanelCollection>
                    <dx:PanelContent>

                        <dx:ASPxFormLayout ID="form_personal_info" Width="100%" ColCount="3" Styles-LayoutItem-Caption-Font-Bold="true" DataSourceID="SQL_INFO" runat="server">
                            <SettingsItemCaptions Location="Top" />
                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                            <Items>
                                <dx:LayoutGroup Caption="PERSONAL Information" GroupBoxStyle-Caption-Font-Bold="true" SettingsItemCaptions-Location="Left" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxStyle-Caption-BackColor="Transparent" GroupBoxDecoration="HeadingLine" Width="40%">
                                    <Items>
                                        <dx:LayoutItem FieldName="LASTNAME" Caption="LASTNAME">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox runat="server" Font-Bold="true" Font-Size="Large" Width="100%" ID="txt_lastname"></dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem FieldName="GIVENNAME" Caption="FIRSTNAME">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox runat="server" Font-Bold="true" Font-Size="Large" Width="100%" ID="txt_firstname"></dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem FieldName="MIDDLENAME" Caption="MIDDLENAME" Width="50%">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox runat="server" Font-Bold="true" Font-Size="Large" Width="100%" ID="txt_middlename"></dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem FieldName="ALIASNAME" Caption="OTHER NAME" Width="50%">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox runat="server" Font-Bold="true" Font-Size="Large" Width="100%" ID="ASPxTextBox4"></dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem FieldName="TRAVELDOCUSED" Caption="PASSPORT NO">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox runat="server" Font-Bold="true" Font-Size="Large" Width="100%" ID="passport_no"></dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem FieldName="GENDER" Caption="GENDER">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox runat="server" Width="100%" ID="txt_gender"></dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem FieldName="BIRTHDATE" Caption="DATE OF BIRTH">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxDateEdit runat="server" ID="txt_bdate" NullText="MM/DD/YYYY" DisplayFormatString="dd MMM yyyy" NullTextDisplayMode="UnfocusedAndFocused"></dx:ASPxDateEdit>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem FieldName="CIVILSTATUS" Caption="CIVIL STATUS">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxComboBox runat="server" Width="100%" ID="txt_civilstatus">
                                                    </dx:ASPxComboBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem FieldName="" Caption="CONTACT NO.">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox runat="server" Width="100%" ID="txt_telnumber"></dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem FieldName="ADDRESS" Caption="ADDRESS">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox runat="server" Width="100%" ID="txt_address"></dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                    </Items>
                                </dx:LayoutGroup>
                                <dx:LayoutGroup Caption="SPOUSE DETAILS" GroupBoxStyle-Caption-Font-Bold="true" SettingsItemCaptions-Location="Left" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxStyle-Caption-BackColor="Transparent" GroupBoxDecoration="HeadingLine" Width="35%">
                                    <Items>
                                        <dx:LayoutItem FieldName="SPOUSENAME" Caption="NAME">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox runat="server" Width="100%" ID="spouse_name"></dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem FieldName="" Caption="ACR NO.">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox runat="server" Width="100%" ID="spouse_no"></dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem FieldName="" Caption="DATE ISSUED">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxDateEdit runat="server" ID="spouse_dateissue" NullText="MM/DD/YYYY" DisplayFormatString="dd MMM yyyy" NullTextDisplayMode="UnfocusedAndFocused"></dx:ASPxDateEdit>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem FieldName="" Caption="PLACE ISSUED">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox runat="server" Width="100%" ID="spouse_placeissued"></dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem FieldName="" Caption="CITIZENSHIP">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox runat="server" Width="100%" ID="spouse_citizenship"></dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem FieldName="" Caption="CONTACT NO">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox runat="server" Width="100%" ID="spouse_contactno"></dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                    </Items>
                                </dx:LayoutGroup>
                                <dx:LayoutGroup Caption="Image" GroupBoxStyle-Caption-Font-Bold="true" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxStyle-Caption-BackColor="Transparent" GroupBoxDecoration="HeadingLine" ColCount="2" Width="22%">
                                    <Items>
                                        <dx:LayoutItem Caption="SIDE IMAGE" FieldName="SIDEIMAGE">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxBinaryImage ID="image_side" EmptyImage-Url="../assets/images/ph-seal.png" Width="100%" runat="server"></dx:ASPxBinaryImage>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="FRONT IMAGE" FieldName="CLIPIMAGE">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxBinaryImage ID="image_front" EmptyImage-Url="../assets/images/ph-seal.png" Width="100%" runat="server"></dx:ASPxBinaryImage>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="LEFT THUMBMARK" FieldName="" CaptionSettings-Location="Top">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxBinaryImage ID="left_thumb" EmptyImage-Url="../assets/images/ph-seal.png" Width="100%" runat="server"></dx:ASPxBinaryImage>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="RIGHT THUMBMARK" FieldName="" CaptionSettings-Location="Top">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxBinaryImage ID="right_thumb" EmptyImage-Url="../assets/images/ph-seal.png" Width="100%" runat="server"></dx:ASPxBinaryImage>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="SIGNATURE" FieldName="SIGBMP" CaptionSettings-Location="Top" Width="100%">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxBinaryImage ID="image_signature" EmptyImage-Url="../assets/images/Untitled.png"  Width="100%" runat="server"></dx:ASPxBinaryImage>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                    </Items>
                                </dx:LayoutGroup>
                            </Items>
                        </dx:ASPxFormLayout>

                        <dx:ASPxRoundPanel runat="server" Width="100%" HeaderContent-BackColor="Transparent" ShowCollapseButton="true" HeaderText="Other Information" AllowCollapsingByHeaderClick="true">
                            <PanelCollection>
                                <dx:PanelContent>
                                    <div class="row">
                                        <div class="col l6 m4 s12">
                                            <dx:ASPxFormLayout ID="ASPxFormLayout1" Width="100%" ColCount="2" Styles-LayoutItem-Caption-Font-Bold="true" DataSourceID="SQL_INFO" runat="server">
                                                <SettingsItemCaptions Location="Top" />
                                                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                                                <Items>
                                                    <dx:LayoutGroup Caption="ASIO FILE" GroupBoxStyle-Caption-Font-Bold="true" SettingsItemCaptions-Location="Left" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxStyle-Caption-BackColor="Transparent" GroupBoxDecoration="HeadingLine">
                                                        <Items>
                                                            <dx:LayoutItem FieldName="ASIO_NO" Caption="ASIO FILE NO">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxTextBox runat="server" Width="100%" ID="asio_file_no"></dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="ASIO_DATE" Caption="DATE ISSUED">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxDateEdit runat="server" ID="asio_date_issued" NullText="MM/DD/YYYY" DisplayFormatString="dd MMM yyyy" NullTextDisplayMode="UnfocusedAndFocused"></dx:ASPxDateEdit>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                          
                                                        </Items>
                                                    </dx:LayoutGroup>
                                                    <dx:LayoutGroup Caption=" " GroupBoxStyle-Caption-Font-Bold="true" SettingsItemCaptions-Location="Left" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxStyle-Caption-BackColor="Transparent" GroupBoxDecoration="HeadingLine">
                                                        <Items>
                                                            <dx:LayoutItem FieldName="ATAP_NO" Caption="ATAP NO">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxTextBox runat="server" Width="100%" ID="atap_no"></dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="ATAP_DATE" Caption="DATE ISSUED">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxDateEdit runat="server" ID="atap_date_issued" NullText="MM/DD/YYYY" DisplayFormatString="dd MMM yyyy" NullTextDisplayMode="UnfocusedAndFocused"></dx:ASPxDateEdit>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                          
                                                        </Items>
                                                    </dx:LayoutGroup>
                                                    <dx:LayoutGroup Caption="ICR FILE" GroupBoxStyle-Caption-Font-Bold="true" SettingsItemCaptions-Location="Left" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxStyle-Caption-BackColor="Transparent" GroupBoxDecoration="HeadingLine">
                                                        <Items>
                                                            <dx:LayoutItem FieldName="RESIDENCECERTIFICATENUMBER" Caption="ICR NO">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxTextBox runat="server" Width="100%" ID="icr_no"></dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="RESIDENCECERTIFICATEISSUEDATE" Caption="DATE ISSUED">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxDateEdit runat="server" ID="icr_date_issued" NullText="MM/DD/YYYY" DisplayFormatString="dd MMM yyyy" NullTextDisplayMode="UnfocusedAndFocused"></dx:ASPxDateEdit>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <%-- <dx:LayoutItem FieldName="" Caption="PLACE ISSUED">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxTextBox runat="server" Width="100%" ID="icr_place_issued"></dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>--%>
                                                        </Items>
                                                    </dx:LayoutGroup>
                                                    <dx:LayoutGroup Caption="ACR FILE" GroupBoxStyle-Caption-Font-Bold="true" SettingsItemCaptions-Location="Left" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxStyle-Caption-BackColor="Transparent" GroupBoxDecoration="HeadingLine">
                                                        <Items>
                                                            <dx:LayoutItem FieldName="ACRNUMBER" Caption="ACR NO">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxTextBox runat="server" Width="100%" ID="acr_no"></dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="ACRISSUEDATE" Caption="DATE ISSUED">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxDateEdit runat="server" ID="acr_date_issued" NullText="MM/DD/YYYY" DisplayFormatString="dd MMM yyyy" NullTextDisplayMode="UnfocusedAndFocused"></dx:ASPxDateEdit>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <%-- <dx:LayoutItem FieldName="ACRISSUEPLACE" Caption="PLACE ISSUED">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxTextBox runat="server" Width="100%" ID="acr_place_issued"></dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>--%>
                                                        </Items>
                                                    </dx:LayoutGroup>
                                                    <dx:LayoutGroup Caption="STATUS" GroupBoxStyle-Caption-Font-Bold="true" Width="100%" SettingsItemCaptions-Location="Left" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxStyle-Caption-BackColor="Transparent" GroupBoxDecoration="HeadingLine">
                                                        <Items>
                                                            <dx:LayoutItem FieldName="ADMITSTATUSONLASTARRIVAL" Caption="VISA STATUS" Width="50%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server" Width="50%">
                                                                        <dx:ASPxTextBox runat="server" Width="100%" ID="ASPxTextBox1"></dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="DATE IMPLEMENTED" Width="50%">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server" Width="50%">
                                                                        <dx:ASPxDateEdit runat="server" ID="ASPxDateEdit2" NullText="MM/DD/YYYY" DisplayFormatString="dd MMM yyyy" NullTextDisplayMode="UnfocusedAndFocused"></dx:ASPxDateEdit>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="PROBSTAYLENGTH" Caption="VISA VALIDITY">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                         <dx:ASPxTextBox runat="server" Width="100%" ID="ASPxTextBox3"></dx:ASPxTextBox>
                                                                       <%-- <dx:ASPxDateEdit runat="server" ID="ASPxDateEdit1" NullText="MM/DD/YYYY" DisplayFormatString="dd MMM yyyy" NullTextDisplayMode="UnfocusedAndFocused"></dx:ASPxDateEdit>--%>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="" Caption="APPLICATION STATUS">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxTextBox runat="server" Width="100%" ID="ASPxTextBox2"></dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="ACRSTATUS" Caption="ACR ICARD STATUS">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer runat="server">
                                                                        <dx:ASPxTextBox runat="server" Width="100%" ID="ASPxTextBox9"></dx:ASPxTextBox>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                        </Items>
                                                    </dx:LayoutGroup>
                                                </Items>
                                            </dx:ASPxFormLayout>
                                        </div>

                                        <div class="col l6 m4 s12">
                                            <dx:ASPxCallbackPanel ID="CB_TRAVEL_DERO" ClientInstanceName="CB_TRAVEL_DERO" runat="server" OnCallback="CB_TRAVEL_DERO_Callback">
                                               <%-- <ClientSideEvents EndCallback="function (s, e) { gridview_HITS.Refresh(); }" />--%>
                                                <PanelCollection>
                                                    <dx:PanelContent>
                                                        <dx:ASPxFormLayout ID="ASPxFormLayout2" Width="100%" ColCount="1" Styles-LayoutItem-Caption-Font-Bold="true" runat="server">
                                                            <SettingsItemCaptions Location="Top" />
                                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="680" />
                                                            <Items>
                                                                <dx:LayoutGroup Caption="TRAVEL INFO" GroupBoxStyle-Caption-Font-Bold="true" SettingsItemCaptions-Location="Left" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxStyle-Caption-BackColor="Transparent" GroupBoxDecoration="HeadingLine">
                                                                    <Items>
                                                                        <dx:LayoutItem FieldName="" Caption=" ">
                                                                            <LayoutItemNestedControlCollection>
                                                                                <dx:LayoutItemNestedControlContainer runat="server">

                                                                                    <dx:ASPxGridView EnableRowsCache="true" OnPageIndexChanged="GRID_TRAVEL_PageIndexChanged" runat="server" Settings-GridLines="Horizontal" Caption=" " ID="GRID_TRAVEL" Width="100%" ClientInstanceName="GRID_TRAVEL" DataSourceID="SQL_travel_dero">
                                                                                        <Images>
                                                                                            <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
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
                                                                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" PageSize="5" Mode="ShowPager">
                                                                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                        </SettingsPager>
                                                                                        <SettingsSearchPanel CustomEditorID="expr_search" />
                                                                                        <Columns>
                                                                                            <dx:GridViewDataTextColumn FieldName="FULLNAME" Caption="FULLNAME" VisibleIndex="0"></dx:GridViewDataTextColumn>
                                                                                            <dx:GridViewDataTextColumn FieldName="BDATE" Caption="BIRTHDATE" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                                                                            <dx:GridViewDataDateColumn FieldName="TRAVEL_DATE" Caption="TRAVEL DATE" SortOrder="Descending" PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" VisibleIndex="2"></dx:GridViewDataDateColumn>
                                                                                            <dx:GridViewDataTextColumn FieldName="TRAVEL_TYPE" Caption="TRAVEL TYPE" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                                                                        </Columns>
                                                                                        <Styles>
                                                                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                            <Footer Font-Bold="true" Font-Names="Tahoma" Font-Size="Large"></Footer>
                                                                                        </Styles>
                                                                                    </dx:ASPxGridView>


                                                                                </dx:LayoutItemNestedControlContainer>
                                                                            </LayoutItemNestedControlCollection>
                                                                        </dx:LayoutItem>
                                                                    </Items>
                                                                </dx:LayoutGroup>
                                                                <dx:LayoutGroup Caption="DERO INFO" GroupBoxStyle-Caption-Font-Bold="true" SettingsItemCaptions-Location="Left" GroupBoxStyle-Caption-Font-Size="Large" GroupBoxStyle-Caption-BackColor="Transparent" GroupBoxDecoration="HeadingLine">
                                                                    <Items>
                                                                        <dx:LayoutItem FieldName="" Caption=" ">
                                                                            <LayoutItemNestedControlCollection>
                                                                                <dx:LayoutItemNestedControlContainer runat="server">


                                                                                    <dx:ASPxGridView runat="server" EnableRowsCache="true" Settings-GridLines="Horizontal" Caption=" " ID="GRID_DERO" Width="100%" ClientInstanceName="GRID_DERO">
                                                                                        <Images>
                                                                                            <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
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
                                                                                        <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager">
                                                                                            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                                                                        </SettingsPager>
                                                                                        <SettingsSearchPanel CustomEditorID="expr_search" />
                                                                                        <Columns>
                                                                                        </Columns>
                                                                                        <Styles>
                                                                                            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                                                                            <Footer Font-Bold="true" Font-Names="Tahoma" Font-Size="Large"></Footer>
                                                                                        </Styles>
                                                                                    </dx:ASPxGridView>


                                                                                </dx:LayoutItemNestedControlContainer>
                                                                            </LayoutItemNestedControlCollection>
                                                                        </dx:LayoutItem>
                                                                    </Items>
                                                                </dx:LayoutGroup>
                                                            </Items>
                                                        </dx:ASPxFormLayout>
                                                    </dx:PanelContent>
                                                </PanelCollection>
                                            </dx:ASPxCallbackPanel>
                                        </div>
                                    </div>
                                </dx:PanelContent>
                            </PanelCollection>
                        </dx:ASPxRoundPanel>

                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>
        </div>
    </div>

    <dx:ASPxCallbackPanel runat="server" ID="grid_value_hits" ClientInstanceName="grid_value_hits" OnCallback="grid_value_hits_Callback">
        <ClientSideEvents EndCallback="function (s,e) { popup_hits.Show(); }" />
        <PanelCollection>
            <dx:PanelContent>

                <dx:ASPxPopupControl ID="popup_hits" runat="server" Modal="True" Theme="Default" ClientInstanceName="popup_hits" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" HeaderStyle-Font-Size="25px" HeaderText="GRIDVIEW HITS" HeaderStyle-HorizontalAlign="Center" EnableViewState="False" Height="100%" Width="1000px" CloseAction="None" ShowCloseButton="false" ShowOnPageLoad="False" CssClass="popup-panel" ModalBackgroundStyle-Opacity="-1">
                    <HeaderStyle CssClass="popup-header" />
                    <ContentCollection>
                        <dx:PopupControlContentControl runat="server">

                            <dx:ASPxGridView EnableRowsCache="true" runat="server" Settings-GridLines="Horizontal" Caption=" " ID="gridview_HITS" DataSourceID="SqlDataSource1" Width="100%" ClientInstanceName="gridview_HITS" AutoGenerateColumns="true">
                                <ClientSideEvents RowDblClick=" function(s, e) { CB_GETINFO.PerformCallback();  popup_hits.Hide();} " />
                                <Images>
                                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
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
                                <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager">
                                    <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                                </SettingsPager>
                                <SettingsSearchPanel CustomEditorID="expr_search" />
                                <Columns>
                                </Columns>
                                <Styles>
                                    <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                                    <Footer Font-Bold="true" Font-Names="Tahoma" Font-Size="Large"></Footer>
                                </Styles>

                            </dx:ASPxGridView>

                            <div style="width: 100%">
                                <dx:ASPxButton ID="close_gr" runat="server" Text="Close" Width="100%" AutoPostBack="False" CssClass="btn btn-black ">
                                    <ClientSideEvents Click="function (s,e) { popup_hits.Hide();}" />
                                </dx:ASPxButton>
                            </div>
                        </dx:PopupControlContentControl>
                    </ContentCollection>
                </dx:ASPxPopupControl>

            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>


    <asp:SqlDataSource runat="server" ID="SQL_INFO" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:ICARDDB_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:ICARDDB_OracleDataAccessClient.ProviderName %>' SelectCommand="SELECT ICARDMSTR.*,  ICARDMSTR.ADDRESS1 || ' ' || ICARDMSTR.ADDRESS2 || ' ' || ICARDMSTR.ADDRESS3 AS ADDRESS, PICTURES.*, SIGNATURE.*, ASIOFILE_MSTR.* FROM ICARDMSTR INNER JOIN PICTURES ON ICARDMSTR.APPLICATIONID = PICTURES.APPLICATIONID INNER JOIN SIGNATURE ON PICTURES.APPLICATIONID = SIGNATURE.APPLICATIONID INNER JOIN ASIOFILE_MSTR ON ICARDMSTR.APPLICATIONID = ASIOFILE_MSTR.APPLICATIONID WHERE ICARDMSTR.APPLICATIONID = :TEXTSEARCH OR ICARDMSTR.ACRNUMBER = :TEXTSEARCH OR ORNUMBER = :TEXTSEARCH OR ASIOFILE_MSTR.ATAP_NO = :TEXTSEARCH">
        <SelectParameters>
            <asp:SessionParameter SessionField="grid_get_value" Name="TEXTSEARCH" DefaultValue="1122223" />
            <%-- <asp:ControlParameter ControlID="txt_searchNumber" PropertyName="Text" Name="TEXTSEARCH" Type="String"></asp:ControlParameter>--%>
        </SelectParameters>
    </asp:SqlDataSource>


    <asp:SqlDataSource runat="server" ID="SQL_travel_dero" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:CCS_GRATIS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:CCS_GRATIS_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>



    <asp:SqlDataSource runat="server" ID="SqlDataSource1" EnableCaching="true" ConnectionString='<%$ ConnectionStrings:ICARDDB_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:ICARDDB_OracleDataAccessClient.ProviderName %>' SelectCommand=""></asp:SqlDataSource>
    <%-- </div>--%>
</asp:Content>
