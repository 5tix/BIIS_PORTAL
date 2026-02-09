<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="BIIS_PORTAL.msrsv3.WebForm1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row container">

            <div class="col s12">
                <dx:ASPxGridView runat="server" ID="gvmain" ClientInstanceName="gvmain" DataSourceID="sqlmainlist">
                    <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
                    <Toolbars>
                        <dx:GridViewToolbar Visible="true">
                            <Items>
                                <dx:GridViewToolbarItem BeginGroup="true" Command="ExportToXls" />
                            </Items>
                        </dx:GridViewToolbar>
                    </Toolbars>
                    <Columns>
                        <dx:GridViewDataTextColumn FieldName="LASTNAME" SortIndex="2" SortOrder="Ascending"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="GIVENNAME"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="MIDDLENAME"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="CTRY_CITZ"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataDateColumn FieldName="BDATE"></dx:GridViewDataDateColumn>
                        <dx:GridViewDataTextColumn FieldName="GENDER"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataDateColumn FieldName="TRAVEL_DATE" SortIndex="0" SortOrder="Ascending"></dx:GridViewDataDateColumn>
                        <dx:GridViewDataTextColumn FieldName="TRAVEL_DAT" Caption="TRAVEL_TIME" SortIndex="1" SortOrder="Ascending"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="TRAVEL_PORT"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="TRAVEL_TYPE"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="FLIGHT_NO"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="ADMIT_STATUS"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="PASSPORTNO"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="PRIMARY_ACTION_TYPE"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="LAST_ACTION_TYPE"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="WORKSTATION_NAME"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="PRIMARY_OFFICER"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="PRIMARY_NOTES"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataBinaryImageColumn FieldName="BIOPAGE"></dx:GridViewDataBinaryImageColumn>
                        <dx:GridViewDataBinaryImageColumn FieldName="FACIAL2"></dx:GridViewDataBinaryImageColumn>
                    </Columns>
                </dx:ASPxGridView>
    </div>
    <asp:SqlDataSource ID="sqlmainlist" runat="server" ConnectionString='<%$ ConnectionStrings:TESTESTDB152 %>' ProviderName='<%$ ConnectionStrings:TESTESTDB152.ProviderName %>'
        SelectCommand="SELECT LASTNAME, GIVENNAME, MIDDLENAME, CTRY_CITZ, BDATE, GENDER, TRAVEL_DATE, TRAVEL_DAT, A.TRAVEL_PORT, TRAVEL_TYPE, FLIGHT_NO, ADMIT_STATUS, PASSPORTNO, PRIMARY_ACTION_TYPE, LAST_ACTION_TYPE, WORKSTATION_NAME, PRIMARY_OFFICER, PRIMARY_NOTES, BIOPAGE, FACIAL2 
FROM JULY_PAKISTAN A
INNER JOIN BCIS_IMAGE_MSTR B ON A.TRAVEL_ID = B.TRAVEL_ID
WHERE TRUNC(A.TRAVEL_DATE) BETWEEN TRUNC(TO_DATE('01/01/2023', 'mm/dd/yyyy')) AND TRUNC(TO_DATE('01/31/2023', 'mm/dd/yyyy'))
"></asp:SqlDataSource>

    <%--<asp:SqlDataSource ID="sqlmainlist" runat="server" ConnectionString='<%$ ConnectionStrings:TESTESTDB152 %>' ProviderName='<%$ ConnectionStrings:TESTESTDB152.ProviderName %>'
        SelectCommand="SELECT A.APPLICATION_ID, A.LASTNAME, A.FIRSTNAME, A.MIDDLENAME, A.BIRTHDATE, A.GENDER, A.CITZ, A.APPLICATION_DESCRIPTION, A.PETITIONER_NAME, A.LOCATION_NAME, IMG_STREAM AS IMAGE
FROM IMAGE_HONG_XING A
LEFT JOIN (SELECT * FROM IMAGE_MSTR WHERE APPLIC_ID NOT IN ('W010553228', 'W010553228')) D ON A.APPLICATION_ID = D.APPLIC_ID"></asp:SqlDataSource>--%>


</asp:Content>
