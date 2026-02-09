<%@ Page Title="" Language="C#" MasterPageFile="~/MasterRoot.Master" AutoEventWireup="true" CodeBehind="view-attendance-all.aspx.cs" Inherits="BIIS_PORTAL.IntelDivision.OutOnBail.view_attendance_all" %>

<%@ Register Assembly="DevExpress.Web.ASPxPivotGrid.v23.2, Version=23.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.ASPxPivotGrid" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="contentplaceholder_MasterRoot_Head" runat="server">

    <style>
        .x-scroller {
            overflow-x: scroll;
            overflow-y: hidden;
            height: 100px;
            width: 300px;
            display: inline-block;
            white-space: nowrap
        }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="contentplaceholder_MasterRoot_Content" runat="server">


    <div class="container">

        <h5>Office: <%=  Session["USER_LOC_NAME"]  %> ( <%= Session["USER_LOC_CODE"] %> )</h5>
        <h5>User: <%= Session["FULLNAME"] %></h5>
        <br />
        <h5>ATTENDANCE</h5>


     
        <h5>ALL</h5>

        <dx:ASPxButton ID="ASPxButton3" ClientInstanceName="buttonSaveAs" CssClass="right" runat="server" ToolTip="Export and Save"
            OnClick="ASPxButton3_Click" Text="Export" />

        <dx:ASPxPivotGridExporter runat="server" ID="pivotexporter" ASPxPivotGridID="ASPxPivotGrid1"></dx:ASPxPivotGridExporter>
        <br />
        <br />

        <dx:ASPxPivotGrid runat="server" ID="ASPxPivotGrid1" ClientInstanceName="pivot1" Width="100%" OptionsData-DataProcessingEngine="Optimized" OnCustomCellStyle="pivot1_CustomCellStyle">

            <OptionsFilter AutoFilterType="False" />

            <Filter Enabled="False" />

            <OptionsView HorizontalScrollBarMode="Auto" ShowColumnHeaders="False" ShowRowHeaders="False" ShowFilterHeaders="False" />




            <Fields>
                <dx:PivotGridField Area="DataArea" FieldName="TOTAL">
                    <ValueTotalStyle BackColor="Red"></ValueTotalStyle>
                    <CellFormat FormatString="{0:N1}" />
                </dx:PivotGridField>

                <dx:PivotGridField Area="FilterArea" Caption="Year" GroupInterval="DateYear" AreaIndex="0" FieldName="REPORTING_SCHED"></dx:PivotGridField>

                <dx:PivotGridField Area="FilterArea" Caption="Month" GroupInterval="DateMonth" FieldName="REPORTING_SCHED">
                   
                </dx:PivotGridField>

                <dx:PivotGridField Area="RowArea" Width="200" FieldName="LOC_NAME"></dx:PivotGridField>
                <dx:PivotGridField Area="RowArea" Width="200" FieldName="PROFILE"></dx:PivotGridField>

                <dx:PivotGridField Area="ColumnArea" Caption="Year" GroupInterval="DateYear" AreaIndex="0" FieldName="REPORTING_SCHED"></dx:PivotGridField>

                <dx:PivotGridField Area="ColumnArea" Caption="Month" GroupInterval="DateMonth" FieldName="REPORTING_SCHED"></dx:PivotGridField>

                <dx:PivotGridField Area="ColumnArea" Caption="Day" GroupInterval="DateDay" FieldName="REPORTING_SCHED"></dx:PivotGridField>
            </Fields>


        </dx:ASPxPivotGrid>


        <h5>WITH ABSENT</h5>

         <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="buttonSaveAs" CssClass="right" runat="server" ToolTip="Export and Save"
            OnClick="ASPxButton1_Click" Text="Export" />

        <dx:ASPxPivotGridExporter runat="server" ID="ASPxPivotGridExporter1" ASPxPivotGridID="ASPxPivotGrid2"></dx:ASPxPivotGridExporter>
        <br />
        <br />

        <dx:ASPxPivotGrid runat="server" ID="ASPxPivotGrid2" ClientInstanceName="pivot1" Width="100%" OptionsData-DataProcessingEngine="Optimized" OnCustomCellStyle="pivot1_CustomCellStyle">

            <OptionsFilter AutoFilterType="False" />

            <Filter Enabled="False" />

            <OptionsView HorizontalScrollBarMode="Auto" ShowColumnHeaders="False" ShowRowHeaders="False" ShowFilterHeaders="False" />




            <Fields>
                <dx:PivotGridField Area="DataArea" FieldName="TOTAL">
                    <ValueTotalStyle BackColor="Red"></ValueTotalStyle>
                    <CellFormat FormatString="{0:N1}" />
                </dx:PivotGridField>

                <dx:PivotGridField Area="FilterArea" Caption="Year" GroupInterval="DateYear" AreaIndex="0" FieldName="REPORTING_SCHED"></dx:PivotGridField>

                <dx:PivotGridField Area="FilterArea" Caption="Month" GroupInterval="DateMonth" FieldName="REPORTING_SCHED">
                   
                </dx:PivotGridField>

                <dx:PivotGridField Area="RowArea" Width="200" FieldName="LOC_NAME"></dx:PivotGridField>
                <dx:PivotGridField Area="RowArea" Width="200" FieldName="PROFILE"></dx:PivotGridField>

                <dx:PivotGridField Area="ColumnArea" Caption="Year" GroupInterval="DateYear" AreaIndex="0" FieldName="REPORTING_SCHED"></dx:PivotGridField>

                <dx:PivotGridField Area="ColumnArea" Caption="Month" GroupInterval="DateMonth" FieldName="REPORTING_SCHED"></dx:PivotGridField>

                <dx:PivotGridField Area="ColumnArea" Caption="Day" GroupInterval="DateDay" FieldName="REPORTING_SCHED"></dx:PivotGridField>
            </Fields>


        </dx:ASPxPivotGrid>


    </div>


















</asp:Content>
