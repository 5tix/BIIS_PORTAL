<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="icard-printing.aspx.cs" Inherits="BIIS_PORTAL.icard.icard_list" %>

<%@ Register Src="~/common/PartialPopupPasswordControl.ascx" TagPrefix="WebControl" TagName="RecogPopupControl" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link href="css/style.css" rel="stylesheet" />
    <link href="css/style.css" rel="stylesheet" />
    <script src="<%= ResolveUrl("~/common/js/jsPopupPassword.js") %>"></script>
    <script src="<%= ResolveUrl("~/icard/js/jsICard.js") %>"></script>
    <link rel="stylesheet" href="<%= ResolveUrl("~/assets/sweetalert2/sweetalert2.min.css") %>" />
    <script type="text/javascript" src="<%= ResolveUrl("~/assets/sweetalert/sweetalert.min.js") %>"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <h4 style="color: black; text-align: center">I-CARD PRINTING</h4>
    <asp:HiddenField ID="hiddenReferenceNo" runat="server" ClientIDMode="Static" />
    <%-- <dx:ASPxLabel ID="lblUserLocation" ClientInstanceName="lblUserLocation" runat="server" CssClass="lblUserLoc"></dx:ASPxLabel>--%>

    <%-- POPUP PASSWORD --%>
    <WebControl:RecogPopupControl runat="server" ID="PopupControl" />

    <dx:ASPxCallback runat="server" ID="cbGvListPage" ClientInstanceName="cbGvListPage" OnCallback="cbGvListPage_Callback" ClientSideEvents-EndCallback="endCallbackGvListPage" />

    <div class="container1" style="margin: 0px 50px;">

        <dx:ASPxGridView runat="server" ID="gvListPage" ClientInstanceName="gvListPage" DataSourceID="sqlGvListPage" AutoGenerateColumns="False" KeyFieldName="ID">
            <ClientSideEvents CustomButtonClick="onCustomButtonClick" />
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
                        <dx:GridViewToolbarItem></dx:GridViewToolbarItem>
                    </Items>
                </dx:GridViewToolbar>
            </Toolbars>
            <Columns>
                <dx:GridViewDataTextColumn Caption="ID" FieldName="APP_ID" Visible="false"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn Caption="REFERENCE NO" FieldName="REF_NO"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn Caption="PASSPORT NO" FieldName="PASSPORT_NO"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn Caption="PASSPORT EXPIRY" FieldName="PASSPORT_EXP">
                    <PropertiesDateEdit DisplayFormatString="MMM dd, yyyy"></PropertiesDateEdit>
                </dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn Caption="PASSPORT ISSUED BY" FieldName="PASSPORT_ISSUED_BY"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn Caption="VISA TYPE" FieldName="VISA_TYPE"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn Caption="VISA CATEGORY" FieldName="VISA_CATEGORY"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn Caption="VISA VALIDITY" FieldName="VISA_VALIDITY">
                    <PropertiesDateEdit DisplayFormatString="MMM dd, yyyy"></PropertiesDateEdit>
                </dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn Caption="APPLICANT NAME" FieldName="APPLICANT_NAME"></dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn Caption="DOB" FieldName="DOB">
                    <PropertiesDateEdit DisplayFormatString="MMM dd, yyyy"></PropertiesDateEdit>
                </dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn Caption="GENDER" FieldName="GENDER"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn Caption="CITIZENSHIP" FieldName="CITIZENSHIP"></dx:GridViewDataTextColumn>
                <dx:GridViewCommandColumn Caption="ACTION" Width="5%" HeaderStyle-HorizontalAlign="Center">
                    <CustomButtons>
                        <dx:GridViewCommandColumnCustomButton ID="PRINT" Text="PRINT" Image-IconID="view_card_16x16devav" Visibility="AllDataRows">
                            <Styles Style-ForeColor="#333333"></Styles>
                        </dx:GridViewCommandColumnCustomButton>
                    </CustomButtons>
                </dx:GridViewCommandColumn>
            </Columns>
        </dx:ASPxGridView>
    </div>



    <asp:SqlDataSource runat="server" ID="sqlGvListPage" ConnectionString='<%$ connectionstrings:BI_VAIS_2 %>' ProviderName='<%$ connectionstrings:BI_VAIS_2.ProviderName %>'
        SelectCommand="SELECT APP_FEES.ITMFEE_ID, APP_FEES.ITEM_FEE, APP_FEES.STATUS, APPS.REF_NO,APPS.PROFILE_ID,APPS.CREATED,VISA_MAIN.FIRSTNAME || ' ' || VISA_MAIN.MIDDLENAME || ' ' || VISA_MAIN.LASTNAME AS APPLICANT_NAME, VISA_MAIN.DOB, VISA_MAIN.GENDER,VISA_MAIN.CITIZENSHIP,VISA_MAIN.PASSPORT_NO,VISA_MAIN.PASSPORT_EXP,VISA_MAIN.PASSPORT_ISSUED_BY,VISA_MAIN.VISA_TYPE,VISA_MAIN.VISA_CATEGORY,VISA_MAIN.VISA_VALIDITY FROM APP_FEES FULL OUTER JOIN APPS ON APP_FEES.APP_ID = APPS.ID FULL OUTER JOIN VISA_MAIN ON APPS.ID = VISA_MAIN.APP_ID WHERE APP_FEES.ITMFEE_ID = '0028' AND REF_NO NOT IN (SELECT REF_NO FROM APP_ICARD)"></asp:SqlDataSource>
</asp:Content>
