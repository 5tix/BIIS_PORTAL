<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="icard-search.aspx.cs" Inherits="BIIS_PORTAL.onlinepayment.icard_search" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <h3 style="text-align: center">Inquire Status</h3>
    <div class="row container">
        <div class="row">
            <div class="col m6 offset-m3 s12">
                <dx:ASPxButtonEdit runat="server" ID="txtSearchBox" ClientInstanceName="txtSearchBox" NullTextDisplayMode="UnfocusedAndFocused" NullText="Reference Number" Width="100%" AutoPostBack="false">
                    <ValidationSettings ErrorDisplayMode="Text" Display="Dynamic">
                        <RequiredField IsRequired="true" ErrorText="Required." />
                    </ValidationSettings>
                    <Buttons>
                        <dx:EditButton Text="&#xf002;" />
                    </Buttons>
                    <ButtonStyle BackColor="#35B86B" Font-Size="X-Large" ForeColor="White"></ButtonStyle>
                    <ClientSideEvents ButtonClick="function(s, e) { gridResult.Refresh(); }" />
                    <ClientSideEvents KeyPress="function(s,e){ if (event.keyCode === 13) { gridResult.Refresh(); } }" />
                </dx:ASPxButtonEdit>
            </div>
        </div>
        <div class="row">
            <div class="col m12">
                <dx:ASPxVerticalGrid runat="server" ID="gridResult" ClientInstanceName="gridResult" AutoGenerateColumns="true">
                    <Rows>
                        <dx:VerticalGridTextRow FieldName="ACRNUMBER" RecordStyle-Font-Bold="true"></dx:VerticalGridTextRow>
                        <dx:VerticalGridTextRow FieldName="LASTNAME" RecordStyle-Font-Bold="true"></dx:VerticalGridTextRow>
                        <dx:VerticalGridTextRow FieldName="GIVENNAME" RecordStyle-Font-Bold="true"></dx:VerticalGridTextRow>
                        <dx:VerticalGridTextRow FieldName="MIDDLENAME" RecordStyle-Font-Bold="true"></dx:VerticalGridTextRow>
                        <dx:VerticalGridTextRow FieldName="ALIASNAME" RecordStyle-Font-Bold="true"></dx:VerticalGridTextRow>
                        <dx:VerticalGridTextRow FieldName="CIVILSTATUS" RecordStyle-Font-Bold="true"></dx:VerticalGridTextRow>
                        <dx:VerticalGridTextRow FieldName="FULLNAME" RecordStyle-Font-Bold="true"></dx:VerticalGridTextRow>
                        <dx:VerticalGridTextRow FieldName="NATIONALITY" RecordStyle-Font-Bold="true"></dx:VerticalGridTextRow>
                        <dx:VerticalGridDateRow FieldName="BIRTHDATE" RecordStyle-Font-Bold="true"></dx:VerticalGridDateRow>
                        <dx:VerticalGridTextRow FieldName="GENDER" RecordStyle-Font-Bold="true"></dx:VerticalGridTextRow>
                        <dx:VerticalGridTextRow FieldName="PASSPORT_NUM" RecordStyle-Font-Bold="true"></dx:VerticalGridTextRow>
                        <dx:VerticalGridTextRow FieldName="VISA_TYPE" RecordStyle-Font-Bold="true"></dx:VerticalGridTextRow>
                        <dx:VerticalGridTextRow FieldName="COUNTRYNAME" RecordStyle-Font-Bold="true"></dx:VerticalGridTextRow>
                        <dx:VerticalGridTextRow FieldName="COUNTRYCODE" RecordStyle-Font-Bold="true"></dx:VerticalGridTextRow>
                        <dx:VerticalGridTextRow FieldName="ACTIVE_STATUS_DESC" RecordStyle-Font-Bold="true"></dx:VerticalGridTextRow>
                    </Rows>
                </dx:ASPxVerticalGrid>
            </div>
        </div>
    </div>
</asp:Content>
