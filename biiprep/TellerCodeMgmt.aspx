<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="TellerCodeMgmt.aspx.cs" Inherits="BIIS_PORTAL.biiprep.WebForm1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
    <script type="text/javascript">
        function onKeyPress(s,e) {
            s.SetText(s.GetText().toUpperCase());
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="row">
        <div class="col s12">
            
            <dx:ASPxGridView ID="grdvwTeller" runat="server" DataSourceID="datasrcTeller" EnableRowsCache="false" Width="100%" OnRowInserting="grdvwTeller_RowInserting" OnRowUpdating="grdvwTeller_RowUpdating" AutoGenerateColumns="False" KeyFieldName="TELLER_ID">
                <Images>
                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <SettingsLoadingPanel ImagePosition="Top" />
                <SettingsSearchPanel CustomEditorID="txtSearch" />
                <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AllowEllipsisInText="true"/>
                <Toolbars>
                    <dx:GridViewToolbar   Visible="true">
                        <Items>
                            <dx:GridViewToolbarItem>
                                <Template>
                                    <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                </Template>
                            </dx:GridViewToolbarItem>
                            <dx:GridViewToolbarItem Command="New" Text="New" BeginGroup="true" DisplayMode="ImageWithText" />
                            <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" DisplayMode="Image" />
                        </Items>
                    </dx:GridViewToolbar>
                </Toolbars>
                <Columns>
                    <dx:GridViewCommandColumn ShowNewButtonInHeader="false" ShowEditButton="true" ShowCancelButton="true" Width="150">
                    </dx:GridViewCommandColumn>
                    <dx:GridViewDataTextColumn FieldName="TELLER_ID" visible="false" >
                       
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="TELLERS_CODE" Caption="TELLERS CODE" SortOrder="Descending">
                        <EditFormSettings Visible="true"/>
                        
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="TELLER" Caption="TELLER">
                        <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true">

                        </PropertiesTextEdit>

                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="OR_SEQ" Caption="OR_SEQ">
                        <EditFormSettings Visible="true"/>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="ORMISC_SEQ" Caption="ORMISC_SEQ">
                        <EditFormSettings Visible="true"/>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="OREXPR_SEQ" Caption="OREXPR_SEQ">
                        <EditFormSettings Visible="true" />
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="OFF_RECEIPT_CODE" Caption="OFF_RECEIPT_CODE">
                        <EditFormSettings Visible="true" />
                    </dx:GridViewDataTextColumn>

                </Columns>
                <Settings VerticalScrollableHeight="594" />
                <SettingsEditing Mode="Batch" />
            </dx:ASPxGridView>
        </div>
        </div>
    <asp:SqlDataSource ID="datasrcTeller" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>'
        SelectCommand='SELECT * FROM "TELLERS_CODE"'
        InsertCommand='INSERT INTO "TELLERS_CODE" ("TELLERS_CODE", "TELLER", "OR_SEQ", "ORMISC_SEQ", "OREXPR_SEQ", "OFF_RECEIPT_CODE", "USER_ID", "DATE_CREATED", "FULLNAME", "UP_BY_FULLNAME", "UP_DATE") VALUES ((SELECT MAX(TELLERS_CODE) + 1 FROM TELLERS_CODE), UPPER(:TELLER), :OR_SEQ, :ORMISC_SEQ, :OREXPR_SEQ, :OFF_RECEIPT_CODE, :USER_ID, :DATE_CREATED, :FULLNAME, :UP_BY_FULLNAME, :UP_DATE)' 
        DeleteCommand='DELETE FROM "TELLERS_CODE" WHERE "TELLER_ID" = :TELLER_ID'
        UpdateCommand='UPDATE "TELLERS_CODE" SET "TELLERS_CODE" = :TELLERS_CODE, "TELLER" = UPPER(:TELLER), "OR_SEQ" = :OR_SEQ, "ORMISC_SEQ" = :ORMISC_SEQ, "OREXPR_SEQ" = :OREXPR_SEQ, "OFF_RECEIPT_CODE" = :OFF_RECEIPT_CODE, "USER_ID" = :USER_ID, "DATE_CREATED" = :DATE_CREATED, "FULLNAME" = :FULLNAME, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE WHERE "TELLER_ID" = :TELLER_ID'>
        <DeleteParameters>
            <asp:Parameter Name="TELLER_ID" Type="String"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <%--<asp:Parameter Name="TELLERS_CODE" Type="Decimal"></asp:Parameter>--%>
            <asp:Parameter Name="TELLER" Type="String"></asp:Parameter>
            <asp:Parameter Name="OR_SEQ" Type="String"></asp:Parameter>
            <asp:Parameter Name="ORMISC_SEQ" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="OREXPR_SEQ" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="OFF_RECEIPT_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="TELLERS_CODE" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="TELLER" Type="String"></asp:Parameter>
            <asp:Parameter Name="OR_SEQ" Type="String"></asp:Parameter>
            <asp:Parameter Name="ORMISC_SEQ" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="OREXPR_SEQ" Type="Decimal"></asp:Parameter>
            <asp:Parameter Name="OFF_RECEIPT_CODE" Type="String"></asp:Parameter>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="TELLER_ID" Type="String"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>
