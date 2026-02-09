<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="inquire-status.aspx.cs" Inherits="BIIS_PORTAL.onlinepayment.inquire_status" %>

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
            <dx:ASPxVerticalGrid runat="server" ID="gridResult" ClientInstanceName="gridResult">
                <Rows>
                    <dx:VerticalGridTextRow FieldName="ErrorCode"></dx:VerticalGridTextRow>
                    <dx:VerticalGridTextRow FieldName="LBPErrorCode"></dx:VerticalGridTextRow>
                    <dx:VerticalGridTextRow FieldName="LBPReferenceNumber"></dx:VerticalGridTextRow>
                    <dx:VerticalGridTextRow FieldName="MerchantReferenceNumber"></dx:VerticalGridTextRow>
                    <dx:VerticalGridTextRow FieldName="LBPConfirmationNumber"></dx:VerticalGridTextRow>
                    <dx:VerticalGridTextRow FieldName="LBPConfirmationDate"></dx:VerticalGridTextRow>
                    <dx:VerticalGridTextRow FieldName="LBPConfirmationTime"></dx:VerticalGridTextRow>
                </Rows>
            </dx:ASPxVerticalGrid>
        </div>
    </div>
         </div>
</asp:Content>
