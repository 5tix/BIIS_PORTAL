<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="biometric-identification.aspx.cs" Inherits="BIIS_PORTAL.IntelDivision.OutOnBail.biometric_identification" %>

<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

      <script>




        function ReloadData() {
            // this will refresh the grid
           // GridviewRecords.Refresh();
        }


      </script>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">


    <div class="container">
        <h5>Office: <%=  Session["USER_LOC_NAME"]  %> ( <%= Session["USER_LOC_CODE"] %> )</h5>
        <h5>User: <%= Session["FULLNAME"] %></h5>
        <br />
        <h5>Out on Bail - Reporting Biometric Identification</h5>


          <dx:ASPxGridView Width="100%" runat="server" ID="gridFingerIdentification" ClientInstanceName="gridFingerIdentification" AutoGenerateColumns="False" KeyFieldName="ProfileId" OnCustomCallback="gridFingerIdentification_CustomCallback" OnHtmlDataCellPrepared="gridFingerIdentification_HtmlDataCellPrepared" OnHtmlRowPrepared="gridFingerIdentification_HtmlRowPrepared">
        <ClientSideEvents Init="function(s,e){ s.PerformCallback(); }" />


        <Images>
            <LoadingPanel Url="../../assets/images/rolling.svg"></LoadingPanel>
        </Images>
        <SettingsLoadingPanel ImagePosition="Top" />
        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
        <SettingsBehavior AllowAutoFilter="true" AllowHeaderFilter="true" AllowDragDrop="false" ConfirmDelete="true" AllowFocusedRow="false" />
        <SettingsPager Position="TopAndBottom" AlwaysShowPager="true" Mode="ShowPager" PageSize="10">
            <PageSizeItemSettings Position="Right" Visible="true" ShowAllItem="true"></PageSizeItemSettings>
        </SettingsPager>
        <Styles>
            <Header Font-Bold="true" HorizontalAlign="Center"></Header>
            <SearchPanel CssClass="col l4 s12"></SearchPanel>
        </Styles>

        <Columns>
              <dx:GridViewDataHyperLinkColumn FieldName="ACTION" VisibleIndex="0">
                    <DataItemTemplate>
                        <a class=" blue-text" rel="opener" target="_blank" href="profile-reporting.aspx?ID=<%# Eval("ID") %>&ProfileId=<%# Eval("PROFILE_ID") %>&finger=<%# FingerTmp %>">View Report</a>
                    </DataItemTemplate>
                </dx:GridViewDataHyperLinkColumn>
            <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="PROFILE_ID"></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="FullName"></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Alias"></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="F1TMatched" Caption="F1"></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="F2TMatched" Caption="F2"></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="F3TMatched" Caption="F3"></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="F4TMatched" Caption="F4"></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="F5TMatched" Caption="F5"></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="F6TMatched" Caption="F6"></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="F7TMatched" Caption="F7"></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="F8TMatched" Caption="F8"></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="F9TMatched" Caption="F9"></dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="F10TMatched" Caption="F10"></dx:GridViewDataTextColumn>
        </Columns>
    </dx:ASPxGridView>
    </div>

  





</asp:Content>
