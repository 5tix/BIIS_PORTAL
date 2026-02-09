<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="view-exam-result.aspx.cs" Inherits="BIIS_PORTAL.exam.report.view_exam_result" %>

<%@ Register Assembly="DevExpress.Xpo.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Xpo" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

   <script>

        function ASPxGridView1_ToolbarItemClick(s, e) {
            if (e.item.name == 'btnView') {
                ASPxGridView1.GetSelectedFieldValues('EMP_ID', onSelectedFieldValues);
            }
        }

       var selectedEmpId;

       function onSelectedFieldValues(value) {
           if (value.length < 1 || value == null)
               return;

           selectedEmpId = value;
           cbGetEmpName.PerformCallback(value);
       }


       function cbGetEmpName(s, e) {
            var x = new URLSearchParams(location.search);
            window.open('../take-examination.aspx?examId=' + x.get('examId') + '&empId=' + selectedEmpId + '&empName=' + e.result, '_blank');
       }
    </script>



</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

    <dx:ASPxCallback runat="server" ID="cbGetEmpName" ClientInstanceName="cbGetEmpName" OnCallback="cbGetEmpName_Callback">
        <ClientSideEvents CallbackComplete="cbGetEmpName" />
    </dx:ASPxCallback>
    
    <div class="container">
        <div class="row">
            <div class="col s12">

                <dx:ASPxButton runat="server" AutoPostBack="false" Text="Go Back">
                    <ClientSideEvents Click="function(s,e){ window.location.replace('../manage-examination.aspx'); }" />
                </dx:ASPxButton>

                <h3><%= Examination.COURSE_ID.COURSE_NAME + " - " +  Examination.EXAM_NAME %> (<%= Examination.EXAM_DATE.ToString("yyyy/MM/dd") %> )</h3>
                <h4>Results</h4>

                <dx:ASPxGridView ID="ASPxGridView1" runat="server" Width="100%" ClientInstanceName="ASPxGridView1" DataSourceID="XpoDataSource1" AutoGenerateColumns="False" KeyFieldName="ID">
                    <ClientSideEvents CallbackError="function(s,e) { alert(e.message); e.handled = true; }" />
                    <ClientSideEvents ToolbarItemClick="function(s,e) { ASPxGridView1_ToolbarItemClick(s,e); }" />
                    <Images>
                        <LoadingPanel Url="../assets/images/rolling.svg"></LoadingPanel>
                    </Images>
                    <SettingsBehavior AllowSelectSingleRowOnly="true" AllowSelectByRowClick="true" EnableRowHotTrack="true" AllowFocusedRow="true" />
                    <SettingsLoadingPanel ImagePosition="Top" />
                    <SettingsAdaptivity AdaptivityMode="HideDataCells" HideDataCellsAtWindowInnerWidth="1000"></SettingsAdaptivity>
                    <SettingsBehavior AllowDragDrop="false" ColumnResizeMode="Disabled" ConfirmDelete="true" />
                    <Settings ColumnMinWidth="90" />
                    <SettingsDataSecurity AllowDelete="false" AllowEdit="true" AllowInsert="false" />
                    <SettingsPager Mode="ShowAllRecords"></SettingsPager>
                    <SettingsSearchPanel CustomEditorID="txtSearch" />
                    <SettingsExport EnableClientSideExportAPI="true" />
                    <Settings ShowTitlePanel="true" />
                    <SettingsEditing Mode="Batch">
                        <BatchEditSettings />
                    </SettingsEditing>
                    <SettingsExport FileName="Examination Results">
                        <PageHeader></PageHeader>
                    </SettingsExport>
                    <Columns>

                        <dx:GridViewDataTextColumn FieldName="ID" Visible="false"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataComboBoxColumn FieldName="EMP_ID" EditFormSettings-Visible="false" CellStyle-HorizontalAlign="Center" >
                            <PropertiesComboBox DataSourceID="XpoDataSource2" ValueField="EMP_ID" TextField="FULLNAME"></PropertiesComboBox>
                        </dx:GridViewDataComboBoxColumn>
                        <dx:GridViewDataTextColumn FieldName="NO_OF_ITEMS" ReadOnly="True" EditFormSettings-Visible="false" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="SCORE" ReadOnly="True" EditFormSettings-Visible="false" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="RATING" ReadOnly="True" EditFormSettings-Visible="false" CellStyle-HorizontalAlign="Center"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="RATING_STATUS" EditFormSettings-Visible="false" ReadOnly="true"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataDateColumn FieldName="ELAPSED_DATE" EditFormSettings-Visible="false" Visible="false" CellStyle-HorizontalAlign="Center" PropertiesDateEdit-DisplayFormatString=" hh:mm:ss tt | yyyy/MM/dd"></dx:GridViewDataDateColumn>
                        <dx:GridViewDataTextColumn FieldName="REMARKS"></dx:GridViewDataTextColumn>
                    </Columns>
                    <Styles>
                        <Header Font-Bold="true" HorizontalAlign="Center"></Header>
                    </Styles>
                    <Toolbars>
                        <dx:GridViewToolbar  Visible="true">
                            <Items>
                                <dx:GridViewToolbarItem>
                                    <Template>
                                        <dx:ASPxButtonEdit ID="txtSearch" runat="server" NullTextDisplayMode="UnfocusedAndFocused" NullText="&#xf002; Search..."></dx:ASPxButtonEdit>
                                    </Template>
                                </dx:GridViewToolbarItem>
                                <dx:GridViewToolbarItem Command="ExportToPdf" Text=" " BeginGroup="true"></dx:GridViewToolbarItem>
                                <dx:GridViewToolbarItem Command="ExportToXlsx" Text=" " BeginGroup="true"></dx:GridViewToolbarItem>
                                <dx:GridViewToolbarItem Command="Custom" Name="btnView" Text="View Exam" BeginGroup="true"></dx:GridViewToolbarItem>
                            </Items>
                        </dx:GridViewToolbar>
                    </Toolbars>
                </dx:ASPxGridView>
            </div>
        </div>
    </div>




    <dx:XpoDataSource runat="server" DefaultSorting="RATING DESC" TypeName="BI_EXAM.Models.EXAM_ACTUAL_RESULTS" ID="XpoDataSource1" Criteria="EXAM_ID = ?param1">
        <CriteriaParameters>
            <asp:QueryStringParameter Name="param1" QueryStringField="examId" />
        </CriteriaParameters>
    </dx:XpoDataSource>

    <dx:XpoDataSource runat="server" ID="XpoDataSource2" TypeName="BI_EXAM.Models.EXAM_EXAMINEE" Criteria="EXAM_ID = ?param1">
        <CriteriaParameters>
            <asp:QueryStringParameter QueryStringField="examId" Name="param1" />
        </CriteriaParameters>
    </dx:XpoDataSource>


</asp:Content>
