<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="WorkstationRecordsMgmt.aspx.cs" Inherits="BIIS_PORTAL.biiprep.ip_repo" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <div class="row">
        <div class="col s12">
            <dx:ASPxGridView ID="gridviewIPRep" runat="server" DataSourceID="datasrcIPRepo" KeyFieldName="ID" EnableRowsCache="false" Width="100%" OnRowInserting="gridviewIPRep_RowInserting" OnRowUpdating="gridviewIPRep_RowUpdating" OnRowDeleting="gridviewIPRep_RowDeleting" OnRowDeleted="gridviewIPRep_RowDeleted">
                <Images>
                    <LoadingPanel Height="120px" Url="../assets/images/rolling.svg"></LoadingPanel>
                </Images>
                <SettingsLoadingPanel ImagePosition="Top" />
                <SettingsSearchPanel CustomEditorID="txtSearch" />
                <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="true" EnableRowHotTrack="true" AllowEllipsisInText="true" />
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
                    <dx:GridViewCommandColumn ShowNewButtonInHeader="false" ShowDeleteButton="true" ShowCancelButton="true"  Width="150" >
                    </dx:GridViewCommandColumn>
                    <dx:GridViewDataTextColumn FieldName="ID" Visible="false">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="SUBPORT" Caption="SUBPORT">
                        <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true">
                        </PropertiesTextEdit>
                        <Settings AllowHeaderFilter="True" />
                        <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>

                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="IP_ADDRESS" Caption="IP ADDRESS">
                        <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true">
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="PROG_INSTALLED" Caption="Programs Installed">
                        <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true">
                        </PropertiesTextEdit>
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="DESCRIPTION" Caption="Description">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="PERSONNEL" Caption="Personnel">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="CONTACT" Caption="Contact No." />
                    <dx:GridViewDataTextColumn FieldName="REMARKS" Caption="Remarks" />
                </Columns>
                <Settings VerticalScrollableHeight="594" />
                <SettingsEditing Mode="Batch" />
            </dx:ASPxGridView>
        </div>
        </div>
    <asp:SqlDataSource ID="datasrcIPRepo" runat="server" ConnectionString='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient %>' ProviderName='<%$ ConnectionStrings:BI_MSRS_OracleDataAccessClient.ProviderName %>'
        DeleteCommand='UPDATE "IP_REPOSITORY" SET "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE, "GCOBJECT" = :GCOBJECT WHERE ID = :ID'
        InsertCommand='INSERT INTO IP_REPOSITORY (SUBPORT, IP_ADDRESS, PROG_INSTALLED, DESCRIPTION, PERSONNEL, CONTACT, REMARKS, USER_ID, FULLNAME, DATE_CREATED) VALUES (:SUBPORT, :IP_ADDRESS, :PROG_INSTALLED, :DESCRIPTION, :PERSONNEL, :CONTACT, :REMARKS, :USER_ID, :FULLNAME, :DATE_CREATED)' 
        SelectCommand='SELECT * FROM IP_REPOSITORY WHERE GCOBJECT IS NULL ORDER BY SUBPORT'
        UpdateCommand='UPDATE "IP_REPOSITORY" SET "SUBPORT" = :SUBPORT, "IP_ADDRESS" = :IP_ADDRESS, "PROG_INSTALLED" = :PROG_INSTALLED, "DESCRIPTION" = :DESCRIPTION, "PERSONNEL" = :PERSONNEL, "CONTACT" = :CONTACT, "REMARKS" = :REMARKS , "USER_ID" = :USER_ID, "FULLNAME" = :FULLNAME, "UP_BY_USER_ID" = :UP_BY_USER_ID, "UP_BY_FULLNAME" = :UP_BY_FULLNAME, "UP_DATE" = :UP_DATE, "DATE_CREATED" = :DATE_CREATED WHERE "ID" = :ID'>
        <DeleteParameters>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
             <asp:Parameter Name="GCOBJECT" Type="Int64"></asp:Parameter>
            <asp:Parameter Name="ID" Type="String"></asp:Parameter>
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="SUBPORT" Type="String"></asp:Parameter>
            <asp:Parameter Name="IP_ADDRESS" Type="String"></asp:Parameter>
            <asp:Parameter Name="PROG_INSTALLED" Type="String"></asp:Parameter>
            <asp:Parameter Name="DESCRIPTION" Type="String"></asp:Parameter>
            <asp:Parameter Name="PERSONNEL" Type="String"></asp:Parameter>
            <asp:Parameter Name="CONTACT" Type="String"></asp:Parameter>
            <asp:Parameter Name="REMARKS" Type="String"></asp:Parameter>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="SUBPORT" Type="String"></asp:Parameter>
            <asp:Parameter Name="IP_ADDRESS" Type="String"></asp:Parameter>
            <asp:Parameter Name="PROG_INSTALLED" Type="String"></asp:Parameter>
            <asp:Parameter Name="DESCRIPTION" Type="String"></asp:Parameter>
            <asp:Parameter Name="PERSONNEL" Type="String"></asp:Parameter>
            <asp:Parameter Name="CONTACT" Type="String"></asp:Parameter>
            <asp:Parameter Name="REMARKS" Type="String"></asp:Parameter>
            <asp:Parameter Name="USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_USER_ID" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_BY_FULLNAME" Type="String"></asp:Parameter>
            <asp:Parameter Name="UP_DATE" Type="DateTime"></asp:Parameter>
            <asp:Parameter Name="DATE_CREATED" Type="DateTime"></asp:Parameter>
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>
