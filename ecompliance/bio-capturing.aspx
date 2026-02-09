<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="bio-capturing.aspx.cs" Inherits="BIIS_PORTAL.ecompliance.bio_capturing" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <link href="css/style.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="container1" style="margin: 0px 150px;">
        <div class="row">
            <div class="col s12 m12 l12 xl12">
                <h5 class="lblPageTitleHead">E-Services - For Biometrics Capturing</h5>
                <dx:ASPxLabel ID="lblUserLocation" ClientInstanceName="lblUserLocation" runat="server" CssClass="lblUserLoc"></dx:ASPxLabel>

                <dx:ASPxGridView ID="MainGrid" ClientInstanceName="MainGrid" runat="server" DataSourceID="BIOCAPTURING" AutoGenerateColumns="false" Width="100%" KeyFieldName="ID">

                    <Columns>

                        <dx:GridViewDataTextColumn FieldName="APP_ID" Caption="ID" ReadOnly="True" VisibleIndex="0" Visible="false">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="REFERENCE_NO" Caption="REFERENCE NO" VisibleIndex="1" Visible="true">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="APP_NAME" Caption="APPLICATION NAME" VisibleIndex="2" Visible="true">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="PASSPORT_NO" Caption="PASSPORT NO" VisibleIndex="3" Visible="true">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="APPLICANT" Caption="APPLICANT NAME" VisibleIndex="4" Visible="true">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataDateColumn FieldName="DOB" PropertiesDateEdit-DisplayFormatString="MMM dd, yyyy" Settings-AllowSort="False" Caption="DOB" VisibleIndex="5">
                            <PropertiesDateEdit DisplayFormatString="MMM dd, yyyy"></PropertiesDateEdit>
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataDateColumn>
                        <dx:GridViewDataTextColumn FieldName="SEX" Caption="GENDER" VisibleIndex="6" Visible="true">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="CITZ" Caption="CITIZENSHIP" VisibleIndex="7" Visible="true">
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataTextColumn>

                        <dx:GridViewDataDateColumn FieldName="APPOINTMENT_DATE" PropertiesDateEdit-DisplayFormatString="MMM dd, yyyy" Settings-AllowSort="False" Caption="APPOINTMENT DATE" VisibleIndex="8">
                            <PropertiesDateEdit DisplayFormatString="MMM dd, yyyy"></PropertiesDateEdit>
                            <CellStyle HorizontalAlign="Center"></CellStyle>
                        </dx:GridViewDataDateColumn>




                    </Columns>
                    <Styles>
                        <Header Font-Bold="false" HorizontalAlign="Center" Border-BorderStyle="None" BackColor="#194569" ForeColor="#ffffff"></Header>
                        <Cell Border-BorderStyle="None" BorderBottom-BorderStyle="Solid"></Cell>
                        <FocusedRow BackColor="#F5F5F5" ForeColor="Black"></FocusedRow>
                    </Styles>
                    <SettingsPager Position="Bottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
                        <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
                    </SettingsPager>
                </dx:ASPxGridView>

            </div>
        </div>
    </div>

    <asp:SqlDataSource runat="server" ID="BIOCAPTURING" ConnectionString='<%$ ConnectionStrings:BIOCAPTURING %>' ProviderName='<%$ ConnectionStrings:BIOCAPTURING.ProviderName %>'
        SelectCommand="SELECT APP_PROFILES.APP_ID, TRANSACTIONS.REFERENCE_NO, APPS.APP_NAME, APP_PROFILES.PASSPORT_NO, APP_PROFILES.LASTNAME || ' ' || APP_PROFILES.FIRSTNAME || ' ' || APP_PROFILES.MIDDLENAME AS APPLICANT, APP_PROFILES.DOB, APP_PROFILES.SEX, APP_PROFILES.CITZ, TRANSACTIONS.APPOINTMENT_DATE FROM APP_PROFILES INNER JOIN APPS ON APP_PROFILES.APP_ID = APPS.ID INNER JOIN BI_ESERVICES.TRANSACTIONS ON APPS.REF_NO = BI_ESERVICES.TRANSACTIONS.REFERENCE_NO WHERE APPS.STATUS = 51 AND TRANSACTIONS.APPOINTMENT_DATE >= TRUNC(SYSDATE) AND OFFLOC_ID = :OFFLOC_ID">

        <SelectParameters>
            <asp:SessionParameter Name="OFFLOC_ID" SessionField="USER_LOC_CODE" />
        </SelectParameters>

    </asp:SqlDataSource>



</asp:Content>
