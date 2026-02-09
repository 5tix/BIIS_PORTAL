<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="view-exam-result.aspx.cs" Inherits="BIIS_PORTAL.exam.view_exam_result" %>

<%@ Register Assembly="DevExpress.Xpo.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Xpo" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">
    <div class="container">
        <div class="row">
            <div class="col s12">

                <dx:ASPxButton runat="server" AutoPostBack="false" Text="Go Back">
                    <ClientSideEvents Click="function(s,e){ window.location.replace('my-examination.aspx'); }" />
                </dx:ASPxButton>

                <h3><%= ExamName %></h3>



                <br />
                <br />
                <dx:ASPxGridView ID="ASPxGridView1" runat="server" Width="100%" ClientInstanceName="ASPxGridView1"  AutoGenerateColumns="False" KeyFieldName="EMP_ID">
                    <ClientSideEvents CallbackError="function(s,e) { alert(e.message); e.handled = true; }" />

                    <Images>
                        <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                    </Images>
                    <SettingsLoadingPanel ImagePosition="Top" />
                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                    <SettingsPager Mode="ShowAllRecords"></SettingsPager>
                    <SettingsBehavior   AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" EnableRowHotTrack="true" AllowFocusedRow="false" />
                    <Settings ShowHeaderFilterButton="true" ColumnMinWidth="90" />
                    <SettingsDataSecurity AllowDelete="false" AllowEdit="false" AllowInsert="false" />
                    <Columns>
                         <dx:GridViewDataTextColumn Visible="false" FieldName="EMP_ID" ReadOnly="True">
                            
                         </dx:GridViewDataTextColumn>
                         <dx:GridViewDataTextColumn SortOrder="0" FieldName="NAME" ReadOnly="True">
                              <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                         </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="NO_OF_ITEMS" ReadOnly="True"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="SCORE"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="RATING"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="ACTION" VisibleIndex="9" Caption ="&#xf085;">
                            <DataItemTemplate> 
                                <a href="take-examination.aspx?empId=<%#  Container.KeyValue %>&examId=<%# Eval("EXAM_ID") %>&empName=<%# Eval("NAME") %>" target="_blank" >Review</a>
                            </DataItemTemplate>
                        </dx:GridViewDataTextColumn>
                    </Columns>
                    <Styles>
                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                    </Styles>

                </dx:ASPxGridView>
            </div>
        </div>
        
    </div>


    <dx:XpoDataSource runat="server" DefaultSorting="" TypeName="BI_EXAM.Models.EXAM_ACTUAL_RESULTS" ID="XpoDataSource1" Criteria="EXAM_ID = ?param1">
        <CriteriaParameters>
            <asp:QueryStringParameter QueryStringField="examId" Name="param1" />
            <asp:SessionParameter Name="param2" Type="String" SessionField="USER_ID" />
        </CriteriaParameters>
    </dx:XpoDataSource>


</asp:Content>
