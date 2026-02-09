<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="question-and-answer-stats.aspx.cs" Inherits="BIIS_PORTAL.exam.report.question_and_answer_stats" %>


<%@ Register Assembly="DevExpress.Web.ASPxPivotGrid.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.ASPxPivotGrid" TagPrefix="dx" %>

<%@ Register TagPrefix="dx" Namespace="DevExpress.Xpo" Assembly="DevExpress.Xpo.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">

   




 
    <div class="container">
        <div class="row">
             <div class="col s12">
                <dx:ASPxButton runat="server" ID="btnExportPdf" OnClick="btnExportPdf_Click" Text="Export Pdf"></dx:ASPxButton>
            </div>
        </div>
        <div class="row">

            <div class="col s12">

                <dx:ASPxPivotGrid ID="ASPxPivotGrid1" runat="server" ClientIDMode="AutoID" DataSourceID="XpoDataSource1" >
                    
                    <Fields>
                       <dx:PivotGridField FieldName="POINTS_GAINED" ID="fieldPOINTSGAINED"  Area="FilterArea" AreaIndex="0"></dx:PivotGridField>
						
                        <dx:PivotGridField FieldName="QUESTION_W" ID="fieldQUESTIONW" Area="RowArea" AreaIndex="0"></dx:PivotGridField>
						
                        <dx:PivotGridField FieldName="POINTS_GAINED" ID="fieldPOINTSGAINED1"  Area="ColumnArea" AreaIndex="0"></dx:PivotGridField>
						
                        <dx:PivotGridField FieldName="QUESTION_WORTH" ID="fieldQUESTIONWORTH"  Area="DataArea" AreaIndex="1"></dx:PivotGridField></Fields>
                    
                </dx:ASPxPivotGrid>


                <dx:ASPxPivotGridExporter ID="ASPxPivotGridExporter1" runat="server" ASPxPivotGridID="ASPxPivotGrid1" Visible="False" />


                <dx:XpoDataSource runat="server" DefaultSorting="" TypeName="BI_EXAM.Models.EXAM_ACTUAL_ANS" ID="XpoDataSource1" Criteria="EXAM_ID = ?examId">
                    <CriteriaParameters>
                        <asp:QueryStringParameter Name="examId" QueryStringField="examId" />
                    </CriteriaParameters>
                </dx:XpoDataSource>
                
            </div>
        </div>
    </div>


</asp:Content>
