using System;
using System.Drawing;
using System.Collections;
using System.ComponentModel;
using DevExpress.XtraReports.UI;

/// <summary>
/// Summary description for ActivityReport
/// </summary>
public class ActivityReport : DevExpress.XtraReports.UI.XtraReport
{
    private DetailBand Detail;
    private XRTable detailTable;
    private XRTableRow detailTableRow1;
    private XRTableCell productName;
    private XRTableCell quantity;
    private XRTableCell unitPrice;
    private XRTableRow detailTableRow2;
    private XRTableCell productDescription;
    private XRTableCell detailTableCell1;
    private XRTableCell detailTableCell2;
    private TopMarginBand TopMargin;
    private BottomMarginBand BottomMargin;
    private GroupFooterBand GroupFooter1;
    private DevExpress.DataAccess.Sql.SqlDataSource sqlDataSource1;
    private XRControlStyle baseControlStyle;
    private XRControlStyle evenDetailStyle;
    private XRControlStyle oddDetailStyle;
    private DevExpress.XtraReports.Parameters.Parameter parameter2;
    private XRLabel xrLabel2;
    private XRLabel xrLabel3;
    private XRPictureBox xrPictureBox1;
    private GroupHeaderBand GroupHeader2;
    private XRTable xrTable2;
    private XRTableRow xrTableRow2;
    private XRTableCell xrTableCell2;
    private XRTable xrTable3;
    private XRTableRow xrTableRow3;
    private XRTableCell xrTableCell3;
    private XRTable customerTable;
    private XRTableRow xrTableRow9;
    private XRTableCell billToLabel;
    private XRTableRow customerNameRow;
    private XRTableCell customerName;
    private XRTableRow customerAddressRow;
    private XRTableCell customerAddress;
    private DevExpress.XtraReports.Parameters.Parameter XCourseID;
    private XRTable xrTable1;
    private XRTableRow xrTableRow1;
    private XRTableCell xrTableCell5;
    private DevExpress.XtraReports.Parameters.Parameter XCourseName;
    private XRChart xrChart1;
    private DevExpress.DataAccess.Sql.SqlDataSource sqlDataSource2;
    private XRChart xrChart8;
    private XRChart xrChart7;
    private XRChart xrChart6;
    private XRChart xrChart5;
    private XRChart xrChart4;
    private XRChart xrChart3;
    private XRChart xrChart2;
    private DevExpress.XtraReports.Parameters.Parameter XGenerate;
    private DevExpress.XtraReports.Parameters.Parameter XDate;
    private XRTable xrTable4;
    private XRTableRow xrTableRow4;
    private XRTableCell xrTableCell6;
    private XRTable headerTable;
    private XRTableRow headerTableRow;
    private XRTableCell productDesctiptionCaption;
    private XRTableCell xrTableCell1;
    private XRTableCell xrTableCell4;

    /// <summary>
    /// Required designer variable.
    /// </summary>
    private System.ComponentModel.IContainer components = null;

    public ActivityReport()
    {
        InitializeComponent();
        //
        // TODO: Add constructor logic here
        
        //
    }

    /// <summary> 
    /// Clean up any resources being used.
    /// </summary>
    /// <param name="disposing">true if managed resources should be disposed; otherwise, false.</param>
    protected override void Dispose(bool disposing)
    {
        if (disposing && (components != null))
        {
            components.Dispose();
        }
        base.Dispose(disposing);
    }

    #region Designer generated code

    /// <summary>
    /// Required method for Designer support - do not modify
    /// the contents of this method with the code editor.
    /// </summary>
    private void InitializeComponent()
    {
            this.components = new System.ComponentModel.Container();
            System.ComponentModel.ComponentResourceManager resources = new System.ComponentModel.ComponentResourceManager(typeof(ActivityReport));
            DevExpress.XtraCharts.Series series1 = new DevExpress.XtraCharts.Series();
            DevExpress.XtraCharts.DoughnutSeriesLabel doughnutSeriesLabel1 = new DevExpress.XtraCharts.DoughnutSeriesLabel();
            DevExpress.XtraCharts.SeriesPoint seriesPoint1 = new DevExpress.XtraCharts.SeriesPoint("Strongly Agree", new object[] {
            ((object)(17D))}, 0);
            DevExpress.XtraCharts.SeriesPoint seriesPoint2 = new DevExpress.XtraCharts.SeriesPoint("Agree", new object[] {
            ((object)(5D))}, 1);
            DevExpress.XtraCharts.SeriesPoint seriesPoint3 = new DevExpress.XtraCharts.SeriesPoint("Neutral", new object[] {
            ((object)(1D))}, 2);
            DevExpress.XtraCharts.SeriesPoint seriesPoint4 = new DevExpress.XtraCharts.SeriesPoint("Disagree", new object[] {
            ((object)(5D))}, 3);
            DevExpress.XtraCharts.SeriesPoint seriesPoint5 = new DevExpress.XtraCharts.SeriesPoint("Strongly disagree", new object[] {
            ((object)(1D))}, 4);
            DevExpress.XtraCharts.DoughnutSeriesView doughnutSeriesView1 = new DevExpress.XtraCharts.DoughnutSeriesView();
            DevExpress.XtraCharts.SeriesTitle seriesTitle1 = new DevExpress.XtraCharts.SeriesTitle();
            DevExpress.XtraCharts.Series series2 = new DevExpress.XtraCharts.Series();
            DevExpress.XtraCharts.DoughnutSeriesView doughnutSeriesView2 = new DevExpress.XtraCharts.DoughnutSeriesView();
            DevExpress.DataAccess.Sql.CustomSqlQuery customSqlQuery1 = new DevExpress.DataAccess.Sql.CustomSqlQuery();
            DevExpress.XtraCharts.Series series3 = new DevExpress.XtraCharts.Series();
            DevExpress.XtraCharts.DoughnutSeriesLabel doughnutSeriesLabel2 = new DevExpress.XtraCharts.DoughnutSeriesLabel();
            DevExpress.XtraCharts.SeriesPoint seriesPoint6 = new DevExpress.XtraCharts.SeriesPoint("Strongly Agree", new object[] {
            ((object)(20D))}, 0);
            DevExpress.XtraCharts.SeriesPoint seriesPoint7 = new DevExpress.XtraCharts.SeriesPoint("Agree", new object[] {
            ((object)(5D))}, 1);
            DevExpress.XtraCharts.SeriesPoint seriesPoint8 = new DevExpress.XtraCharts.SeriesPoint("Neutral", new object[] {
            ((object)(2D))}, 2);
            DevExpress.XtraCharts.SeriesPoint seriesPoint9 = new DevExpress.XtraCharts.SeriesPoint("Disagree", new object[] {
            ((object)(3D))}, 3);
            DevExpress.XtraCharts.SeriesPoint seriesPoint10 = new DevExpress.XtraCharts.SeriesPoint("Strongly disagree", new object[] {
            ((object)(4D))}, 4);
            DevExpress.XtraCharts.DoughnutSeriesView doughnutSeriesView3 = new DevExpress.XtraCharts.DoughnutSeriesView();
            DevExpress.XtraCharts.SeriesTitle seriesTitle2 = new DevExpress.XtraCharts.SeriesTitle();
            DevExpress.XtraCharts.Series series4 = new DevExpress.XtraCharts.Series();
            DevExpress.XtraCharts.DoughnutSeriesView doughnutSeriesView4 = new DevExpress.XtraCharts.DoughnutSeriesView();
            DevExpress.XtraCharts.Series series5 = new DevExpress.XtraCharts.Series();
            DevExpress.XtraCharts.DoughnutSeriesLabel doughnutSeriesLabel3 = new DevExpress.XtraCharts.DoughnutSeriesLabel();
            DevExpress.XtraCharts.SeriesPoint seriesPoint11 = new DevExpress.XtraCharts.SeriesPoint("Strongly Agree", new object[] {
            ((object)(17D))}, 0);
            DevExpress.XtraCharts.SeriesPoint seriesPoint12 = new DevExpress.XtraCharts.SeriesPoint("Agree", new object[] {
            ((object)(5D))}, 1);
            DevExpress.XtraCharts.SeriesPoint seriesPoint13 = new DevExpress.XtraCharts.SeriesPoint("Neutral", new object[] {
            ((object)(2D))}, 2);
            DevExpress.XtraCharts.SeriesPoint seriesPoint14 = new DevExpress.XtraCharts.SeriesPoint("Disagree", new object[] {
            ((object)(3D))}, 3);
            DevExpress.XtraCharts.SeriesPoint seriesPoint15 = new DevExpress.XtraCharts.SeriesPoint("Strongly disagree", new object[] {
            ((object)(4D))}, 4);
            DevExpress.XtraCharts.DoughnutSeriesView doughnutSeriesView5 = new DevExpress.XtraCharts.DoughnutSeriesView();
            DevExpress.XtraCharts.SeriesTitle seriesTitle3 = new DevExpress.XtraCharts.SeriesTitle();
            DevExpress.XtraCharts.Series series6 = new DevExpress.XtraCharts.Series();
            DevExpress.XtraCharts.DoughnutSeriesView doughnutSeriesView6 = new DevExpress.XtraCharts.DoughnutSeriesView();
            DevExpress.XtraCharts.Series series7 = new DevExpress.XtraCharts.Series();
            DevExpress.XtraCharts.DoughnutSeriesLabel doughnutSeriesLabel4 = new DevExpress.XtraCharts.DoughnutSeriesLabel();
            DevExpress.XtraCharts.SeriesPoint seriesPoint16 = new DevExpress.XtraCharts.SeriesPoint("Strongly Agree", new object[] {
            ((object)(10D))}, 0);
            DevExpress.XtraCharts.SeriesPoint seriesPoint17 = new DevExpress.XtraCharts.SeriesPoint("Agree", new object[] {
            ((object)(12D))}, 1);
            DevExpress.XtraCharts.SeriesPoint seriesPoint18 = new DevExpress.XtraCharts.SeriesPoint("Neutral", new object[] {
            ((object)(2D))}, 2);
            DevExpress.XtraCharts.SeriesPoint seriesPoint19 = new DevExpress.XtraCharts.SeriesPoint("Disagree", new object[] {
            ((object)(1D))}, 3);
            DevExpress.XtraCharts.SeriesPoint seriesPoint20 = new DevExpress.XtraCharts.SeriesPoint("Strongly disagree", new object[] {
            ((object)(1D))}, 4);
            DevExpress.XtraCharts.DoughnutSeriesView doughnutSeriesView7 = new DevExpress.XtraCharts.DoughnutSeriesView();
            DevExpress.XtraCharts.SeriesTitle seriesTitle4 = new DevExpress.XtraCharts.SeriesTitle();
            DevExpress.XtraCharts.Series series8 = new DevExpress.XtraCharts.Series();
            DevExpress.XtraCharts.DoughnutSeriesView doughnutSeriesView8 = new DevExpress.XtraCharts.DoughnutSeriesView();
            DevExpress.XtraCharts.Series series9 = new DevExpress.XtraCharts.Series();
            DevExpress.XtraCharts.DoughnutSeriesLabel doughnutSeriesLabel5 = new DevExpress.XtraCharts.DoughnutSeriesLabel();
            DevExpress.XtraCharts.SeriesPoint seriesPoint21 = new DevExpress.XtraCharts.SeriesPoint("Strongly Agree", new object[] {
            ((object)(15D))}, 0);
            DevExpress.XtraCharts.SeriesPoint seriesPoint22 = new DevExpress.XtraCharts.SeriesPoint("Agree", new object[] {
            ((object)(2D))}, 1);
            DevExpress.XtraCharts.SeriesPoint seriesPoint23 = new DevExpress.XtraCharts.SeriesPoint("Neutral", new object[] {
            ((object)(1D))}, 2);
            DevExpress.XtraCharts.SeriesPoint seriesPoint24 = new DevExpress.XtraCharts.SeriesPoint("Disagree", new object[] {
            ((object)(1D))}, 3);
            DevExpress.XtraCharts.SeriesPoint seriesPoint25 = new DevExpress.XtraCharts.SeriesPoint("Strongly disagree", new object[] {
            ((object)(1D))}, 4);
            DevExpress.XtraCharts.DoughnutSeriesView doughnutSeriesView9 = new DevExpress.XtraCharts.DoughnutSeriesView();
            DevExpress.XtraCharts.SeriesTitle seriesTitle5 = new DevExpress.XtraCharts.SeriesTitle();
            DevExpress.XtraCharts.Series series10 = new DevExpress.XtraCharts.Series();
            DevExpress.XtraCharts.DoughnutSeriesView doughnutSeriesView10 = new DevExpress.XtraCharts.DoughnutSeriesView();
            DevExpress.XtraCharts.Series series11 = new DevExpress.XtraCharts.Series();
            DevExpress.XtraCharts.DoughnutSeriesLabel doughnutSeriesLabel6 = new DevExpress.XtraCharts.DoughnutSeriesLabel();
            DevExpress.XtraCharts.SeriesPoint seriesPoint26 = new DevExpress.XtraCharts.SeriesPoint("Strongly Agree", new object[] {
            ((object)(10D))}, 0);
            DevExpress.XtraCharts.SeriesPoint seriesPoint27 = new DevExpress.XtraCharts.SeriesPoint("Agree", new object[] {
            ((object)(2D))}, 1);
            DevExpress.XtraCharts.SeriesPoint seriesPoint28 = new DevExpress.XtraCharts.SeriesPoint("Neutral", new object[] {
            ((object)(5D))}, 2);
            DevExpress.XtraCharts.SeriesPoint seriesPoint29 = new DevExpress.XtraCharts.SeriesPoint("Disagree", new object[] {
            ((object)(3D))}, 3);
            DevExpress.XtraCharts.SeriesPoint seriesPoint30 = new DevExpress.XtraCharts.SeriesPoint("Strongly disagree", new object[] {
            ((object)(1D))}, 4);
            DevExpress.XtraCharts.DoughnutSeriesView doughnutSeriesView11 = new DevExpress.XtraCharts.DoughnutSeriesView();
            DevExpress.XtraCharts.SeriesTitle seriesTitle6 = new DevExpress.XtraCharts.SeriesTitle();
            DevExpress.XtraCharts.Series series12 = new DevExpress.XtraCharts.Series();
            DevExpress.XtraCharts.DoughnutSeriesLabel doughnutSeriesLabel7 = new DevExpress.XtraCharts.DoughnutSeriesLabel();
            DevExpress.XtraCharts.SeriesPoint seriesPoint31 = new DevExpress.XtraCharts.SeriesPoint("Strongly Agree", new object[] {
            ((object)(5D))}, 0);
            DevExpress.XtraCharts.SeriesPoint seriesPoint32 = new DevExpress.XtraCharts.SeriesPoint("Agree", new object[] {
            ((object)(6D))}, 1);
            DevExpress.XtraCharts.SeriesPoint seriesPoint33 = new DevExpress.XtraCharts.SeriesPoint("Neutral", new object[] {
            ((object)(8D))}, 2);
            DevExpress.XtraCharts.SeriesPoint seriesPoint34 = new DevExpress.XtraCharts.SeriesPoint("Disagree", new object[] {
            ((object)(3D))}, 3);
            DevExpress.XtraCharts.SeriesPoint seriesPoint35 = new DevExpress.XtraCharts.SeriesPoint("Strongly disagree", new object[] {
            ((object)(1D))}, 4);
            DevExpress.XtraCharts.DoughnutSeriesView doughnutSeriesView12 = new DevExpress.XtraCharts.DoughnutSeriesView();
            DevExpress.XtraCharts.SeriesTitle seriesTitle7 = new DevExpress.XtraCharts.SeriesTitle();
            DevExpress.XtraCharts.Series series13 = new DevExpress.XtraCharts.Series();
            DevExpress.XtraCharts.DoughnutSeriesView doughnutSeriesView13 = new DevExpress.XtraCharts.DoughnutSeriesView();
            DevExpress.XtraCharts.Series series14 = new DevExpress.XtraCharts.Series();
            DevExpress.XtraCharts.DoughnutSeriesLabel doughnutSeriesLabel8 = new DevExpress.XtraCharts.DoughnutSeriesLabel();
            DevExpress.XtraCharts.SeriesPoint seriesPoint36 = new DevExpress.XtraCharts.SeriesPoint("Strongly Agree", new object[] {
            ((object)(5D))}, 0);
            DevExpress.XtraCharts.SeriesPoint seriesPoint37 = new DevExpress.XtraCharts.SeriesPoint("Agree", new object[] {
            ((object)(5D))}, 1);
            DevExpress.XtraCharts.SeriesPoint seriesPoint38 = new DevExpress.XtraCharts.SeriesPoint("Neutral", new object[] {
            ((object)(2D))}, 2);
            DevExpress.XtraCharts.SeriesPoint seriesPoint39 = new DevExpress.XtraCharts.SeriesPoint("Disagree", new object[] {
            ((object)(3D))}, 3);
            DevExpress.XtraCharts.SeriesPoint seriesPoint40 = new DevExpress.XtraCharts.SeriesPoint("Strongly disagree", new object[] {
            ((object)(4D))}, 4);
            DevExpress.XtraCharts.DoughnutSeriesView doughnutSeriesView14 = new DevExpress.XtraCharts.DoughnutSeriesView();
            DevExpress.XtraCharts.SeriesTitle seriesTitle8 = new DevExpress.XtraCharts.SeriesTitle();
            DevExpress.DataAccess.Sql.SelectQuery selectQuery1 = new DevExpress.DataAccess.Sql.SelectQuery();
            DevExpress.DataAccess.Sql.Column column1 = new DevExpress.DataAccess.Sql.Column();
            DevExpress.DataAccess.Sql.ColumnExpression columnExpression1 = new DevExpress.DataAccess.Sql.ColumnExpression();
            DevExpress.DataAccess.Sql.Table table1 = new DevExpress.DataAccess.Sql.Table();
            DevExpress.DataAccess.Sql.Column column2 = new DevExpress.DataAccess.Sql.Column();
            DevExpress.DataAccess.Sql.ColumnExpression columnExpression2 = new DevExpress.DataAccess.Sql.ColumnExpression();
            DevExpress.DataAccess.Sql.Column column3 = new DevExpress.DataAccess.Sql.Column();
            DevExpress.DataAccess.Sql.ColumnExpression columnExpression3 = new DevExpress.DataAccess.Sql.ColumnExpression();
            DevExpress.DataAccess.Sql.Column column4 = new DevExpress.DataAccess.Sql.Column();
            DevExpress.DataAccess.Sql.ColumnExpression columnExpression4 = new DevExpress.DataAccess.Sql.ColumnExpression();
            DevExpress.DataAccess.Sql.Column column5 = new DevExpress.DataAccess.Sql.Column();
            DevExpress.DataAccess.Sql.ColumnExpression columnExpression5 = new DevExpress.DataAccess.Sql.ColumnExpression();
            DevExpress.DataAccess.Sql.Column column6 = new DevExpress.DataAccess.Sql.Column();
            DevExpress.DataAccess.Sql.ColumnExpression columnExpression6 = new DevExpress.DataAccess.Sql.ColumnExpression();
            DevExpress.DataAccess.Sql.Column column7 = new DevExpress.DataAccess.Sql.Column();
            DevExpress.DataAccess.Sql.ColumnExpression columnExpression7 = new DevExpress.DataAccess.Sql.ColumnExpression();
            DevExpress.DataAccess.Sql.QueryParameter queryParameter1 = new DevExpress.DataAccess.Sql.QueryParameter();
            DevExpress.DataAccess.Sql.QueryParameter queryParameter2 = new DevExpress.DataAccess.Sql.QueryParameter();
            this.Detail = new DevExpress.XtraReports.UI.DetailBand();
            this.detailTable = new DevExpress.XtraReports.UI.XRTable();
            this.detailTableRow1 = new DevExpress.XtraReports.UI.XRTableRow();
            this.productName = new DevExpress.XtraReports.UI.XRTableCell();
            this.quantity = new DevExpress.XtraReports.UI.XRTableCell();
            this.unitPrice = new DevExpress.XtraReports.UI.XRTableCell();
            this.detailTableRow2 = new DevExpress.XtraReports.UI.XRTableRow();
            this.productDescription = new DevExpress.XtraReports.UI.XRTableCell();
            this.detailTableCell1 = new DevExpress.XtraReports.UI.XRTableCell();
            this.detailTableCell2 = new DevExpress.XtraReports.UI.XRTableCell();
            this.TopMargin = new DevExpress.XtraReports.UI.TopMarginBand();
            this.xrPictureBox1 = new DevExpress.XtraReports.UI.XRPictureBox();
            this.xrLabel2 = new DevExpress.XtraReports.UI.XRLabel();
            this.xrLabel3 = new DevExpress.XtraReports.UI.XRLabel();
            this.BottomMargin = new DevExpress.XtraReports.UI.BottomMarginBand();
            this.customerTable = new DevExpress.XtraReports.UI.XRTable();
            this.xrTableRow9 = new DevExpress.XtraReports.UI.XRTableRow();
            this.billToLabel = new DevExpress.XtraReports.UI.XRTableCell();
            this.customerNameRow = new DevExpress.XtraReports.UI.XRTableRow();
            this.customerName = new DevExpress.XtraReports.UI.XRTableCell();
            this.customerAddressRow = new DevExpress.XtraReports.UI.XRTableRow();
            this.customerAddress = new DevExpress.XtraReports.UI.XRTableCell();
            this.GroupFooter1 = new DevExpress.XtraReports.UI.GroupFooterBand();
            this.xrTable4 = new DevExpress.XtraReports.UI.XRTable();
            this.xrTableRow4 = new DevExpress.XtraReports.UI.XRTableRow();
            this.xrTableCell6 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrChart8 = new DevExpress.XtraReports.UI.XRChart();
            this.sqlDataSource2 = new DevExpress.DataAccess.Sql.SqlDataSource(this.components);
            this.xrChart7 = new DevExpress.XtraReports.UI.XRChart();
            this.xrChart6 = new DevExpress.XtraReports.UI.XRChart();
            this.xrChart5 = new DevExpress.XtraReports.UI.XRChart();
            this.xrChart4 = new DevExpress.XtraReports.UI.XRChart();
            this.xrChart3 = new DevExpress.XtraReports.UI.XRChart();
            this.xrChart2 = new DevExpress.XtraReports.UI.XRChart();
            this.xrChart1 = new DevExpress.XtraReports.UI.XRChart();
            this.sqlDataSource1 = new DevExpress.DataAccess.Sql.SqlDataSource(this.components);
            this.baseControlStyle = new DevExpress.XtraReports.UI.XRControlStyle();
            this.evenDetailStyle = new DevExpress.XtraReports.UI.XRControlStyle();
            this.oddDetailStyle = new DevExpress.XtraReports.UI.XRControlStyle();
            this.parameter2 = new DevExpress.XtraReports.Parameters.Parameter();
            this.GroupHeader2 = new DevExpress.XtraReports.UI.GroupHeaderBand();
            this.headerTable = new DevExpress.XtraReports.UI.XRTable();
            this.headerTableRow = new DevExpress.XtraReports.UI.XRTableRow();
            this.productDesctiptionCaption = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTableCell1 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTableCell4 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTable1 = new DevExpress.XtraReports.UI.XRTable();
            this.xrTableRow1 = new DevExpress.XtraReports.UI.XRTableRow();
            this.xrTableCell5 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTable2 = new DevExpress.XtraReports.UI.XRTable();
            this.xrTableRow2 = new DevExpress.XtraReports.UI.XRTableRow();
            this.xrTableCell2 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTable3 = new DevExpress.XtraReports.UI.XRTable();
            this.xrTableRow3 = new DevExpress.XtraReports.UI.XRTableRow();
            this.xrTableCell3 = new DevExpress.XtraReports.UI.XRTableCell();
            this.XCourseID = new DevExpress.XtraReports.Parameters.Parameter();
            this.XCourseName = new DevExpress.XtraReports.Parameters.Parameter();
            this.XGenerate = new DevExpress.XtraReports.Parameters.Parameter();
            this.XDate = new DevExpress.XtraReports.Parameters.Parameter();
            ((System.ComponentModel.ISupportInitialize)(this.detailTable)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.customerTable)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrTable4)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrChart8)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(series1)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesLabel1)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView1)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(series2)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView2)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrChart7)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(series3)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesLabel2)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView3)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(series4)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView4)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrChart6)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(series5)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesLabel3)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView5)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(series6)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView6)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrChart5)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(series7)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesLabel4)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView7)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(series8)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView8)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrChart4)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(series9)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesLabel5)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView9)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(series10)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView10)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrChart3)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(series11)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesLabel6)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView11)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrChart2)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(series12)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesLabel7)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView12)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(series13)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView13)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrChart1)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(series14)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesLabel8)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView14)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.headerTable)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrTable1)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrTable2)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrTable3)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this)).BeginInit();
            // 
            // Detail
            // 
            this.Detail.Controls.AddRange(new DevExpress.XtraReports.UI.XRControl[] {
            this.detailTable});
            this.Detail.HeightF = 50F;
            this.Detail.KeepTogether = true;
            this.Detail.Name = "Detail";
            this.Detail.Padding = new DevExpress.XtraPrinting.PaddingInfo(0, 0, 0, 0, 100F);
            this.Detail.StyleName = "baseControlStyle";
            this.Detail.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft;
            // 
            // detailTable
            // 
            this.detailTable.BackColor = System.Drawing.Color.Transparent;
            this.detailTable.EvenStyleName = "evenDetailStyle";
            this.detailTable.LocationFloat = new DevExpress.Utils.PointFloat(10.00025F, 0F);
            this.detailTable.Name = "detailTable";
            this.detailTable.OddStyleName = "oddDetailStyle";
            this.detailTable.Rows.AddRange(new DevExpress.XtraReports.UI.XRTableRow[] {
            this.detailTableRow1,
            this.detailTableRow2});
            this.detailTable.SizeF = new System.Drawing.SizeF(730.0001F, 50F);
            this.detailTable.StyleName = "evenDetailStyle";
            this.detailTable.StylePriority.UseBackColor = false;
            this.detailTable.StylePriority.UseBorderColor = false;
            this.detailTable.StylePriority.UseBorders = false;
            this.detailTable.StylePriority.UseFont = false;
            // 
            // detailTableRow1
            // 
            this.detailTableRow1.Cells.AddRange(new DevExpress.XtraReports.UI.XRTableCell[] {
            this.productName,
            this.quantity,
            this.unitPrice});
            this.detailTableRow1.Name = "detailTableRow1";
            this.detailTableRow1.Weight = 7.4675601980203563D;
            // 
            // productName
            // 
            this.productName.BorderColor = System.Drawing.Color.White;
            this.productName.Borders = DevExpress.XtraPrinting.BorderSide.Top;
            this.productName.BorderWidth = 5F;
            this.productName.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[FULLNAME]")});
            this.productName.Font = new DevExpress.Drawing.DXFont("Segoe UI", 9.75F, DevExpress.Drawing.DXFontStyle.Bold);
            this.productName.Name = "productName";
            this.productName.Padding = new DevExpress.XtraPrinting.PaddingInfo(5, 5, 5, 0, 100F);
            this.productName.StylePriority.UseBackColor = false;
            this.productName.StylePriority.UseBorderColor = false;
            this.productName.StylePriority.UseBorders = false;
            this.productName.StylePriority.UseBorderWidth = false;
            this.productName.StylePriority.UseFont = false;
            this.productName.StylePriority.UsePadding = false;
            this.productName.StylePriority.UseTextAlignment = false;
            this.productName.Text = "Product1";
            this.productName.TextAlignment = DevExpress.XtraPrinting.TextAlignment.BottomLeft;
            this.productName.Weight = 0.99463650870825571D;
            // 
            // quantity
            // 
            this.quantity.BorderColor = System.Drawing.Color.White;
            this.quantity.Borders = DevExpress.XtraPrinting.BorderSide.Top;
            this.quantity.BorderWidth = 5F;
            this.quantity.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[LOGINTIME]")});
            this.quantity.Name = "quantity";
            this.quantity.Padding = new DevExpress.XtraPrinting.PaddingInfo(10, 2, 0, 0, 100F);
            this.quantity.RowSpan = 2;
            this.quantity.StylePriority.UseBackColor = false;
            this.quantity.StylePriority.UseBorderColor = false;
            this.quantity.StylePriority.UseBorders = false;
            this.quantity.StylePriority.UseBorderWidth = false;
            this.quantity.StylePriority.UseFont = false;
            this.quantity.StylePriority.UsePadding = false;
            this.quantity.StylePriority.UseTextAlignment = false;
            this.quantity.Text = "1";
            this.quantity.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            this.quantity.TextFormatString = "{0:d MMM yyyy HH:mm:ss}";
            this.quantity.Weight = 0.55994757979660092D;
            // 
            // unitPrice
            // 
            this.unitPrice.BorderColor = System.Drawing.Color.White;
            this.unitPrice.Borders = DevExpress.XtraPrinting.BorderSide.Top;
            this.unitPrice.BorderWidth = 5F;
            this.unitPrice.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[TRAININGID]")});
            this.unitPrice.Name = "unitPrice";
            this.unitPrice.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.unitPrice.RowSpan = 2;
            this.unitPrice.StylePriority.UseBackColor = false;
            this.unitPrice.StylePriority.UseBorderColor = false;
            this.unitPrice.StylePriority.UseBorders = false;
            this.unitPrice.StylePriority.UseBorderWidth = false;
            this.unitPrice.StylePriority.UseFont = false;
            this.unitPrice.StylePriority.UsePadding = false;
            this.unitPrice.StylePriority.UseTextAlignment = false;
            this.unitPrice.Text = "₱0.00";
            this.unitPrice.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.unitPrice.TextFormatString = "{0:$0.00}";
            this.unitPrice.Weight = 0.484925362341283D;
            // 
            // detailTableRow2
            // 
            this.detailTableRow2.Cells.AddRange(new DevExpress.XtraReports.UI.XRTableCell[] {
            this.productDescription,
            this.detailTableCell1,
            this.detailTableCell2});
            this.detailTableRow2.Name = "detailTableRow2";
            this.detailTableRow2.Weight = 7.4675601980203572D;
            // 
            // productDescription
            // 
            this.productDescription.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[DESIGNATION]")});
            this.productDescription.Font = new DevExpress.Drawing.DXFont("Segoe UI", 8.75F);
            this.productDescription.Name = "productDescription";
            this.productDescription.Padding = new DevExpress.XtraPrinting.PaddingInfo(5, 5, 0, 0, 100F);
            this.productDescription.StylePriority.UseBackColor = false;
            this.productDescription.StylePriority.UseBorders = false;
            this.productDescription.StylePriority.UseFont = false;
            this.productDescription.StylePriority.UseForeColor = false;
            this.productDescription.StylePriority.UsePadding = false;
            this.productDescription.Text = "Product1 description";
            this.productDescription.Weight = 0.99463644041201715D;
            // 
            // detailTableCell1
            // 
            this.detailTableCell1.Name = "detailTableCell1";
            this.detailTableCell1.Padding = new DevExpress.XtraPrinting.PaddingInfo(0, 0, 5, 0, 100F);
            this.detailTableCell1.StylePriority.UsePadding = false;
            this.detailTableCell1.StylePriority.UseTextAlignment = false;
            this.detailTableCell1.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopRight;
            this.detailTableCell1.Weight = 0.55994764027103794D;
            // 
            // detailTableCell2
            // 
            this.detailTableCell2.Name = "detailTableCell2";
            this.detailTableCell2.Padding = new DevExpress.XtraPrinting.PaddingInfo(0, 0, 5, 0, 100F);
            this.detailTableCell2.StylePriority.UsePadding = false;
            this.detailTableCell2.StylePriority.UseTextAlignment = false;
            this.detailTableCell2.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopRight;
            this.detailTableCell2.Weight = 0.48492524314091734D;
            // 
            // TopMargin
            // 
            this.TopMargin.Controls.AddRange(new DevExpress.XtraReports.UI.XRControl[] {
            this.xrPictureBox1,
            this.xrLabel2,
            this.xrLabel3});
            this.TopMargin.HeightF = 100.8333F;
            this.TopMargin.Name = "TopMargin";
            this.TopMargin.Padding = new DevExpress.XtraPrinting.PaddingInfo(0, 0, 0, 0, 100F);
            this.TopMargin.StylePriority.UseBackColor = false;
            this.TopMargin.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft;
            // 
            // xrPictureBox1
            // 
            this.xrPictureBox1.ImageSource = new DevExpress.XtraPrinting.Drawing.ImageSource("img", resources.GetString("xrPictureBox1.ImageSource"));
            this.xrPictureBox1.LocationFloat = new DevExpress.Utils.PointFloat(209.8912F, 10F);
            this.xrPictureBox1.Name = "xrPictureBox1";
            this.xrPictureBox1.SizeF = new System.Drawing.SizeF(92.00061F, 78.45892F);
            this.xrPictureBox1.Sizing = DevExpress.XtraPrinting.ImageSizeMode.Squeeze;
            // 
            // xrLabel2
            // 
            this.xrLabel2.Font = new DevExpress.Drawing.DXFont("Tahoma", 11.25F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.xrLabel2.LocationFloat = new DevExpress.Utils.PointFloat(301.8918F, 10F);
            this.xrLabel2.Multiline = true;
            this.xrLabel2.Name = "xrLabel2";
            this.xrLabel2.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.xrLabel2.SizeF = new System.Drawing.SizeF(252.0833F, 39.66668F);
            this.xrLabel2.StylePriority.UseFont = false;
            this.xrLabel2.StylePriority.UseTextAlignment = false;
            this.xrLabel2.Text = "Republic of the Philippines\r\nDepartment of Justice";
            this.xrLabel2.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter;
            // 
            // xrLabel3
            // 
            this.xrLabel3.Font = new DevExpress.Drawing.DXFont("Tahoma", 11.25F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.xrLabel3.LocationFloat = new DevExpress.Utils.PointFloat(301.8918F, 49.66667F);
            this.xrLabel3.Multiline = true;
            this.xrLabel3.Name = "xrLabel3";
            this.xrLabel3.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.xrLabel3.SizeF = new System.Drawing.SizeF(252.0833F, 19.87502F);
            this.xrLabel3.StylePriority.UseFont = false;
            this.xrLabel3.StylePriority.UseTextAlignment = false;
            this.xrLabel3.Text = "BUREAU OF IMMIGRATION";
            this.xrLabel3.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            // 
            // BottomMargin
            // 
            this.BottomMargin.Controls.AddRange(new DevExpress.XtraReports.UI.XRControl[] {
            this.customerTable});
            this.BottomMargin.HeightF = 140F;
            this.BottomMargin.Name = "BottomMargin";
            this.BottomMargin.Padding = new DevExpress.XtraPrinting.PaddingInfo(0, 0, 0, 0, 100F);
            this.BottomMargin.StyleName = "baseControlStyle";
            this.BottomMargin.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopLeft;
            // 
            // customerTable
            // 
            this.customerTable.Font = new DevExpress.Drawing.DXFont("Segoe UI", 8.75F);
            this.customerTable.LocationFloat = new DevExpress.Utils.PointFloat(10.00023F, 37.23923F);
            this.customerTable.Name = "customerTable";
            this.customerTable.Padding = new DevExpress.XtraPrinting.PaddingInfo(5, 0, 0, 0, 100F);
            this.customerTable.Rows.AddRange(new DevExpress.XtraReports.UI.XRTableRow[] {
            this.xrTableRow9,
            this.customerNameRow,
            this.customerAddressRow});
            this.customerTable.SizeF = new System.Drawing.SizeF(250F, 75.2906F);
            this.customerTable.StylePriority.UseBorderColor = false;
            this.customerTable.StylePriority.UseBorders = false;
            this.customerTable.StylePriority.UseFont = false;
            this.customerTable.StylePriority.UsePadding = false;
            // 
            // xrTableRow9
            // 
            this.xrTableRow9.Cells.AddRange(new DevExpress.XtraReports.UI.XRTableCell[] {
            this.billToLabel});
            this.xrTableRow9.Name = "xrTableRow9";
            this.xrTableRow9.StylePriority.UseTextAlignment = false;
            this.xrTableRow9.TextAlignment = DevExpress.XtraPrinting.TextAlignment.BottomLeft;
            this.xrTableRow9.Weight = 1.57098007849591D;
            // 
            // billToLabel
            // 
            this.billToLabel.Font = new DevExpress.Drawing.DXFont("Segoe UI", 8.25F);
            this.billToLabel.ForeColor = System.Drawing.Color.Gray;
            this.billToLabel.Name = "billToLabel";
            this.billToLabel.StylePriority.UseFont = false;
            this.billToLabel.StylePriority.UseForeColor = false;
            this.billToLabel.Text = "Generated By:";
            this.billToLabel.Weight = 3D;
            // 
            // customerNameRow
            // 
            this.customerNameRow.Cells.AddRange(new DevExpress.XtraReports.UI.XRTableCell[] {
            this.customerName});
            this.customerNameRow.Name = "customerNameRow";
            this.customerNameRow.Weight = 1.1434108833544583D;
            // 
            // customerName
            // 
            this.customerName.CanShrink = true;
            this.customerName.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "?XGenerate")});
            this.customerName.Font = new DevExpress.Drawing.DXFont("Segoe UI", 8.75F, DevExpress.Drawing.DXFontStyle.Bold);
            this.customerName.Name = "customerName";
            this.customerName.Padding = new DevExpress.XtraPrinting.PaddingInfo(5, 0, 5, 0, 100F);
            this.customerName.StylePriority.UseFont = false;
            this.customerName.StylePriority.UsePadding = false;
            this.customerName.StylePriority.UseTextAlignment = false;
            this.customerName.Text = "JULIUS JOHN BOLA";
            this.customerName.Weight = 3D;
            // 
            // customerAddressRow
            // 
            this.customerAddressRow.Cells.AddRange(new DevExpress.XtraReports.UI.XRTableCell[] {
            this.customerAddress});
            this.customerAddressRow.Name = "customerAddressRow";
            this.customerAddressRow.Weight = 0.98186388967424D;
            // 
            // customerAddress
            // 
            this.customerAddress.CanShrink = true;
            this.customerAddress.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "?XDate")});
            this.customerAddress.Font = new DevExpress.Drawing.DXFont("Segoe UI", 8.25F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.customerAddress.Name = "customerAddress";
            this.customerAddress.StylePriority.UseFont = false;
            this.customerAddress.Text = "10/9/2020 12:17 pm";
            this.customerAddress.TextFormatString = "{0:d MMMM yyyy h:mm tt}";
            this.customerAddress.Weight = 3D;
            // 
            // GroupFooter1
            // 
            this.GroupFooter1.Controls.AddRange(new DevExpress.XtraReports.UI.XRControl[] {
            this.xrTable4,
            this.xrChart8,
            this.xrChart7,
            this.xrChart6,
            this.xrChart5,
            this.xrChart4,
            this.xrChart3,
            this.xrChart2,
            this.xrChart1});
            this.GroupFooter1.GroupUnion = DevExpress.XtraReports.UI.GroupFooterUnion.WithLastDetail;
            this.GroupFooter1.HeightF = 2093.108F;
            this.GroupFooter1.Name = "GroupFooter1";
            this.GroupFooter1.PageBreak = DevExpress.XtraReports.UI.PageBreak.AfterBandExceptLastEntry;
            this.GroupFooter1.StyleName = "baseControlStyle";
            // 
            // xrTable4
            // 
            this.xrTable4.BackColor = System.Drawing.Color.Gainsboro;
            this.xrTable4.Font = new DevExpress.Drawing.DXFont("Segoe UI", 8.25F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.xrTable4.LocationFloat = new DevExpress.Utils.PointFloat(9.999644F, 0F);
            this.xrTable4.Name = "xrTable4";
            this.xrTable4.Rows.AddRange(new DevExpress.XtraReports.UI.XRTableRow[] {
            this.xrTableRow4});
            this.xrTable4.SizeF = new System.Drawing.SizeF(730.0002F, 58.33333F);
            this.xrTable4.StylePriority.UseBackColor = false;
            this.xrTable4.StylePriority.UseFont = false;
            this.xrTable4.StylePriority.UsePadding = false;
            // 
            // xrTableRow4
            // 
            this.xrTableRow4.Cells.AddRange(new DevExpress.XtraReports.UI.XRTableCell[] {
            this.xrTableCell6});
            this.xrTableRow4.Font = new DevExpress.Drawing.DXFont("Segoe UI", 9F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableRow4.Name = "xrTableRow4";
            this.xrTableRow4.StylePriority.UseFont = false;
            this.xrTableRow4.Weight = 6.8299491460003461D;
            // 
            // xrTableCell6
            // 
            this.xrTableCell6.Font = new DevExpress.Drawing.DXFont("Segoe UI", 20F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableCell6.Name = "xrTableCell6";
            this.xrTableCell6.Padding = new DevExpress.XtraPrinting.PaddingInfo(5, 0, 0, 0, 100F);
            this.xrTableCell6.StylePriority.UseBackColor = false;
            this.xrTableCell6.StylePriority.UseFont = false;
            this.xrTableCell6.StylePriority.UseForeColor = false;
            this.xrTableCell6.StylePriority.UsePadding = false;
            this.xrTableCell6.StylePriority.UseTextAlignment = false;
            this.xrTableCell6.Text = "FEEDBACK RESULT";
            this.xrTableCell6.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            this.xrTableCell6.Weight = 2.0851004723533522D;
            // 
            // xrChart8
            // 
            this.xrChart8.AutoLayout = true;
            this.xrChart8.BorderColor = System.Drawing.Color.Black;
            this.xrChart8.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrChart8.DataMember = "USER_FEEDBACK";
            this.xrChart8.DataSource = this.sqlDataSource2;
            this.xrChart8.Legend.Name = "Default Legend";
            this.xrChart8.Legend.Title.Text = "Rating";
            this.xrChart8.Legend.Title.Visible = true;
            this.xrChart8.Legend.Visibility = DevExpress.Utils.DefaultBoolean.True;
            this.xrChart8.LocationFloat = new DevExpress.Utils.PointFloat(118.5585F, 1865F);
            this.xrChart8.Name = "xrChart8";
            doughnutSeriesLabel1.TextAlignment = System.Drawing.StringAlignment.Far;
            series1.Label = doughnutSeriesLabel1;
            series1.LabelsVisibility = DevExpress.Utils.DefaultBoolean.True;
            series1.Name = "Series 1";
            series1.Points.AddRange(new DevExpress.XtraCharts.SeriesPoint[] {
            seriesPoint1,
            seriesPoint2,
            seriesPoint3,
            seriesPoint4,
            seriesPoint5});
            seriesTitle1.Text = "Overall, I am satisfied with the training presentation.";
            seriesTitle1.Visibility = DevExpress.Utils.DefaultBoolean.True;
            doughnutSeriesView1.Titles.AddRange(new DevExpress.XtraCharts.SeriesTitle[] {
            seriesTitle1});
            series1.View = doughnutSeriesView1;
            series2.Name = "Series 2";
            series2.View = doughnutSeriesView2;
            this.xrChart8.SeriesSerializable = new DevExpress.XtraCharts.Series[] {
        series1,
        series2};
            this.xrChart8.SizeF = new System.Drawing.SizeF(524.1667F, 228.1081F);
            // 
            // sqlDataSource2
            // 
            this.sqlDataSource2.ConnectionName = "Capstone_pierre";
            this.sqlDataSource2.Name = "sqlDataSource2";
            customSqlQuery1.Name = "USER_FEEDBACK";
            customSqlQuery1.Sql = "select COUNT(\"USER_FEEDBACK\".\"R1\")\r\n  from \"USER_FEEDBACK\" \"USER_FEEDBACK\"";
            this.sqlDataSource2.Queries.AddRange(new DevExpress.DataAccess.Sql.SqlQuery[] {
            customSqlQuery1});
            this.sqlDataSource2.ResultSchemaSerializable = resources.GetString("sqlDataSource2.ResultSchemaSerializable");
            // 
            // xrChart7
            // 
            this.xrChart7.AutoLayout = true;
            this.xrChart7.BorderColor = System.Drawing.Color.Black;
            this.xrChart7.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrChart7.DataMember = "USER_FEEDBACK";
            this.xrChart7.DataSource = this.sqlDataSource2;
            this.xrChart7.Legend.Name = "Default Legend";
            this.xrChart7.Legend.Title.Text = "Rating";
            this.xrChart7.Legend.Title.Visible = true;
            this.xrChart7.Legend.Visibility = DevExpress.Utils.DefaultBoolean.True;
            this.xrChart7.LocationFloat = new DevExpress.Utils.PointFloat(118.5585F, 1609.167F);
            this.xrChart7.Name = "xrChart7";
            doughnutSeriesLabel2.TextAlignment = System.Drawing.StringAlignment.Far;
            series3.Label = doughnutSeriesLabel2;
            series3.LabelsVisibility = DevExpress.Utils.DefaultBoolean.True;
            series3.Name = "Series 1";
            series3.Points.AddRange(new DevExpress.XtraCharts.SeriesPoint[] {
            seriesPoint6,
            seriesPoint7,
            seriesPoint8,
            seriesPoint9,
            seriesPoint10});
            seriesTitle2.Text = "The training facilitators were responsive in addressing concerns on the webinar.";
            seriesTitle2.Visibility = DevExpress.Utils.DefaultBoolean.True;
            seriesTitle2.WordWrap = true;
            doughnutSeriesView3.Titles.AddRange(new DevExpress.XtraCharts.SeriesTitle[] {
            seriesTitle2});
            series3.View = doughnutSeriesView3;
            series4.Name = "Series 2";
            series4.View = doughnutSeriesView4;
            this.xrChart7.SeriesSerializable = new DevExpress.XtraCharts.Series[] {
        series3,
        series4};
            this.xrChart7.SizeF = new System.Drawing.SizeF(524.1667F, 228.1081F);
            // 
            // xrChart6
            // 
            this.xrChart6.AutoLayout = true;
            this.xrChart6.BorderColor = System.Drawing.Color.Black;
            this.xrChart6.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrChart6.DataMember = "USER_FEEDBACK";
            this.xrChart6.DataSource = this.sqlDataSource2;
            this.xrChart6.Legend.Name = "Default Legend";
            this.xrChart6.Legend.Title.Text = "Rating";
            this.xrChart6.Legend.Title.Visible = true;
            this.xrChart6.Legend.Visibility = DevExpress.Utils.DefaultBoolean.True;
            this.xrChart6.LocationFloat = new DevExpress.Utils.PointFloat(118.5585F, 1356.667F);
            this.xrChart6.Name = "xrChart6";
            doughnutSeriesLabel3.TextAlignment = System.Drawing.StringAlignment.Far;
            series5.Label = doughnutSeriesLabel3;
            series5.LabelsVisibility = DevExpress.Utils.DefaultBoolean.True;
            series5.Name = "Series 1";
            series5.Points.AddRange(new DevExpress.XtraCharts.SeriesPoint[] {
            seriesPoint11,
            seriesPoint12,
            seriesPoint13,
            seriesPoint14,
            seriesPoint15});
            seriesTitle3.Text = "The visual aids used were effective for learning. ";
            seriesTitle3.Visibility = DevExpress.Utils.DefaultBoolean.True;
            doughnutSeriesView5.Titles.AddRange(new DevExpress.XtraCharts.SeriesTitle[] {
            seriesTitle3});
            series5.View = doughnutSeriesView5;
            series6.Name = "Series 2";
            series6.View = doughnutSeriesView6;
            this.xrChart6.SeriesSerializable = new DevExpress.XtraCharts.Series[] {
        series5,
        series6};
            this.xrChart6.SizeF = new System.Drawing.SizeF(524.1667F, 228.1081F);
            // 
            // xrChart5
            // 
            this.xrChart5.AutoLayout = true;
            this.xrChart5.BorderColor = System.Drawing.Color.Black;
            this.xrChart5.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrChart5.DataMember = "USER_FEEDBACK";
            this.xrChart5.DataSource = this.sqlDataSource2;
            this.xrChart5.Legend.Name = "Default Legend";
            this.xrChart5.Legend.Title.Text = "Rating";
            this.xrChart5.Legend.Title.Visible = true;
            this.xrChart5.Legend.Visibility = DevExpress.Utils.DefaultBoolean.True;
            this.xrChart5.LocationFloat = new DevExpress.Utils.PointFloat(118.5585F, 1103.333F);
            this.xrChart5.Name = "xrChart5";
            doughnutSeriesLabel4.TextAlignment = System.Drawing.StringAlignment.Far;
            series7.Label = doughnutSeriesLabel4;
            series7.LabelsVisibility = DevExpress.Utils.DefaultBoolean.True;
            series7.Name = "Series 1";
            series7.Points.AddRange(new DevExpress.XtraCharts.SeriesPoint[] {
            seriesPoint16,
            seriesPoint17,
            seriesPoint18,
            seriesPoint19,
            seriesPoint20});
            seriesTitle4.Text = "The presenter was knowledgeable about the course material.";
            seriesTitle4.Visibility = DevExpress.Utils.DefaultBoolean.True;
            seriesTitle4.WordWrap = true;
            doughnutSeriesView7.Titles.AddRange(new DevExpress.XtraCharts.SeriesTitle[] {
            seriesTitle4});
            series7.View = doughnutSeriesView7;
            series8.Name = "Series 2";
            series8.View = doughnutSeriesView8;
            this.xrChart5.SeriesSerializable = new DevExpress.XtraCharts.Series[] {
        series7,
        series8};
            this.xrChart5.SizeF = new System.Drawing.SizeF(524.1667F, 228.1081F);
            // 
            // xrChart4
            // 
            this.xrChart4.AutoLayout = true;
            this.xrChart4.BorderColor = System.Drawing.Color.Black;
            this.xrChart4.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrChart4.DataMember = "USER_FEEDBACK";
            this.xrChart4.DataSource = this.sqlDataSource2;
            this.xrChart4.Legend.Name = "Default Legend";
            this.xrChart4.Legend.Title.Text = "Rating";
            this.xrChart4.Legend.Title.Visible = true;
            this.xrChart4.Legend.Visibility = DevExpress.Utils.DefaultBoolean.True;
            this.xrChart4.LocationFloat = new DevExpress.Utils.PointFloat(118.5585F, 844.1667F);
            this.xrChart4.Name = "xrChart4";
            doughnutSeriesLabel5.TextAlignment = System.Drawing.StringAlignment.Far;
            series9.Label = doughnutSeriesLabel5;
            series9.LabelsVisibility = DevExpress.Utils.DefaultBoolean.True;
            series9.Name = "Series 1";
            series9.Points.AddRange(new DevExpress.XtraCharts.SeriesPoint[] {
            seriesPoint21,
            seriesPoint22,
            seriesPoint23,
            seriesPoint24,
            seriesPoint25});
            seriesTitle5.Text = "The presenter was prepared and well-organized. ";
            seriesTitle5.Visibility = DevExpress.Utils.DefaultBoolean.True;
            seriesTitle5.WordWrap = true;
            doughnutSeriesView9.Titles.AddRange(new DevExpress.XtraCharts.SeriesTitle[] {
            seriesTitle5});
            series9.View = doughnutSeriesView9;
            series10.Name = "Series 2";
            series10.View = doughnutSeriesView10;
            this.xrChart4.SeriesSerializable = new DevExpress.XtraCharts.Series[] {
        series9,
        series10};
            this.xrChart4.SizeF = new System.Drawing.SizeF(524.1667F, 228.1081F);
            // 
            // xrChart3
            // 
            this.xrChart3.AutoLayout = true;
            this.xrChart3.BorderColor = System.Drawing.Color.Black;
            this.xrChart3.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrChart3.DataMember = "USER_FEEDBACK";
            this.xrChart3.DataSource = this.sqlDataSource2;
            this.xrChart3.Legend.Name = "Default Legend";
            this.xrChart3.Legend.Title.Text = "Rating";
            this.xrChart3.Legend.Title.Visible = true;
            this.xrChart3.Legend.Visibility = DevExpress.Utils.DefaultBoolean.True;
            this.xrChart3.LocationFloat = new DevExpress.Utils.PointFloat(118.5585F, 587.5F);
            this.xrChart3.Name = "xrChart3";
            doughnutSeriesLabel6.TextAlignment = System.Drawing.StringAlignment.Far;
            series11.Label = doughnutSeriesLabel6;
            series11.LabelsVisibility = DevExpress.Utils.DefaultBoolean.True;
            series11.Name = "Series 1";
            series11.Points.AddRange(new DevExpress.XtraCharts.SeriesPoint[] {
            seriesPoint26,
            seriesPoint27,
            seriesPoint28,
            seriesPoint29,
            seriesPoint30});
            seriesTitle6.Text = "The duration of the webinar was";
            seriesTitle6.Visibility = DevExpress.Utils.DefaultBoolean.True;
            seriesTitle6.WordWrap = true;
            doughnutSeriesView11.Titles.AddRange(new DevExpress.XtraCharts.SeriesTitle[] {
            seriesTitle6});
            series11.View = doughnutSeriesView11;
            this.xrChart3.SeriesSerializable = new DevExpress.XtraCharts.Series[] {
        series11};
            this.xrChart3.SizeF = new System.Drawing.SizeF(524.1667F, 228.1081F);
            // 
            // xrChart2
            // 
            this.xrChart2.AutoLayout = true;
            this.xrChart2.BorderColor = System.Drawing.Color.Black;
            this.xrChart2.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrChart2.DataMember = "USER_FEEDBACK";
            this.xrChart2.DataSource = this.sqlDataSource2;
            this.xrChart2.Legend.Name = "Default Legend";
            this.xrChart2.Legend.Title.Text = "Rating";
            this.xrChart2.Legend.Title.Visible = true;
            this.xrChart2.Legend.Visibility = DevExpress.Utils.DefaultBoolean.True;
            this.xrChart2.LocationFloat = new DevExpress.Utils.PointFloat(118.5585F, 335F);
            this.xrChart2.Name = "xrChart2";
            doughnutSeriesLabel7.TextAlignment = System.Drawing.StringAlignment.Far;
            series12.Label = doughnutSeriesLabel7;
            series12.LabelsVisibility = DevExpress.Utils.DefaultBoolean.True;
            series12.Name = "Series 1";
            series12.Points.AddRange(new DevExpress.XtraCharts.SeriesPoint[] {
            seriesPoint31,
            seriesPoint32,
            seriesPoint33,
            seriesPoint34,
            seriesPoint35});
            seriesTitle7.Text = "The webinar helped me bridge the gap between \'what I do not know\' and \'what I sho" +
    "uld know\' ";
            seriesTitle7.Visibility = DevExpress.Utils.DefaultBoolean.True;
            seriesTitle7.WordWrap = true;
            doughnutSeriesView12.Titles.AddRange(new DevExpress.XtraCharts.SeriesTitle[] {
            seriesTitle7});
            series12.View = doughnutSeriesView12;
            series13.Name = "Series 2";
            series13.View = doughnutSeriesView13;
            this.xrChart2.SeriesSerializable = new DevExpress.XtraCharts.Series[] {
        series12,
        series13};
            this.xrChart2.SizeF = new System.Drawing.SizeF(524.1667F, 228.1081F);
            // 
            // xrChart1
            // 
            this.xrChart1.AutoLayout = true;
            this.xrChart1.BorderColor = System.Drawing.Color.Black;
            this.xrChart1.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrChart1.DataMember = "USER_FEEDBACK";
            this.xrChart1.DataSource = this.sqlDataSource2;
            this.xrChart1.Legend.Name = "Default Legend";
            this.xrChart1.Legend.Title.Text = "Rating";
            this.xrChart1.Legend.Title.Visible = true;
            this.xrChart1.Legend.Visibility = DevExpress.Utils.DefaultBoolean.True;
            this.xrChart1.LocationFloat = new DevExpress.Utils.PointFloat(118.5585F, 82.2917F);
            this.xrChart1.Name = "xrChart1";
            doughnutSeriesLabel8.TextAlignment = System.Drawing.StringAlignment.Far;
            series14.Label = doughnutSeriesLabel8;
            series14.LabelsVisibility = DevExpress.Utils.DefaultBoolean.True;
            series14.Name = "Series 1";
            series14.Points.AddRange(new DevExpress.XtraCharts.SeriesPoint[] {
            seriesPoint36,
            seriesPoint37,
            seriesPoint38,
            seriesPoint39,
            seriesPoint40});
            seriesTitle8.Text = "The topic for the webinar is useful in my line of work";
            seriesTitle8.Visibility = DevExpress.Utils.DefaultBoolean.True;
            doughnutSeriesView14.Titles.AddRange(new DevExpress.XtraCharts.SeriesTitle[] {
            seriesTitle8});
            series14.View = doughnutSeriesView14;
            this.xrChart1.SeriesSerializable = new DevExpress.XtraCharts.Series[] {
        series14};
            this.xrChart1.SizeF = new System.Drawing.SizeF(524.1667F, 228.1081F);
            // 
            // sqlDataSource1
            // 
            this.sqlDataSource1.ConnectionName = "Capstone_pierre";
            this.sqlDataSource1.Name = "sqlDataSource1";
            columnExpression1.ColumnName = "FULLNAME";
            table1.MetaSerializable = "<Meta X=\"30\" Y=\"30\" Width=\"125\" Height=\"362\" />";
            table1.Name = "LEARNING_EMP_COURSE";
            columnExpression1.Table = table1;
            column1.Expression = columnExpression1;
            columnExpression2.ColumnName = "LOGINTIME";
            columnExpression2.Table = table1;
            column2.Expression = columnExpression2;
            columnExpression3.ColumnName = "BATCHNUMBER";
            columnExpression3.Table = table1;
            column3.Expression = columnExpression3;
            columnExpression4.ColumnName = "TRAININGID";
            columnExpression4.Table = table1;
            column4.Expression = columnExpression4;
            columnExpression5.ColumnName = "DESIGNATION";
            columnExpression5.Table = table1;
            column5.Expression = columnExpression5;
            columnExpression6.ColumnName = "ISDELETED";
            columnExpression6.Table = table1;
            column6.Expression = columnExpression6;
            columnExpression7.ColumnName = "ID";
            columnExpression7.Table = table1;
            column7.Expression = columnExpression7;
            selectQuery1.Columns.Add(column1);
            selectQuery1.Columns.Add(column2);
            selectQuery1.Columns.Add(column3);
            selectQuery1.Columns.Add(column4);
            selectQuery1.Columns.Add(column5);
            selectQuery1.Columns.Add(column6);
            selectQuery1.Columns.Add(column7);
            selectQuery1.FilterString = "[LEARNING_EMP_COURSE.LOGINTIME] <> ?parameter2 And [LEARNING_EMP_COURSE.COURSE_ID" +
    "] = ?XCourseID And [LEARNING_EMP_COURSE.ISDELETED] = \'0\'";
            selectQuery1.GroupFilterString = "";
            selectQuery1.Name = "LEARNING_EMP_COURSE";
            queryParameter1.Name = "parameter2";
            queryParameter1.Type = typeof(DevExpress.DataAccess.Expression);
            queryParameter1.Value = new DevExpress.DataAccess.Expression("?parameter2", typeof(System.DateTime));
            queryParameter2.Name = "XCourseID";
            queryParameter2.Type = typeof(DevExpress.DataAccess.Expression);
            queryParameter2.Value = new DevExpress.DataAccess.Expression("?XCourseID", typeof(string));
            selectQuery1.Parameters.Add(queryParameter1);
            selectQuery1.Parameters.Add(queryParameter2);
            selectQuery1.Tables.Add(table1);
            this.sqlDataSource1.Queries.AddRange(new DevExpress.DataAccess.Sql.SqlQuery[] {
            selectQuery1});
            this.sqlDataSource1.ResultSchemaSerializable = resources.GetString("sqlDataSource1.ResultSchemaSerializable");
            // 
            // baseControlStyle
            // 
            this.baseControlStyle.Font = new DevExpress.Drawing.DXFont("Segoe UI", 9.75F);
            this.baseControlStyle.Name = "baseControlStyle";
            this.baseControlStyle.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            // 
            // evenDetailStyle
            // 
            this.evenDetailStyle.BackColor = System.Drawing.Color.FromArgb(((int)(((byte)(235)))), ((int)(((byte)(233)))), ((int)(((byte)(234)))));
            this.evenDetailStyle.Name = "evenDetailStyle";
            this.evenDetailStyle.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            // 
            // oddDetailStyle
            // 
            this.oddDetailStyle.BackColor = System.Drawing.Color.WhiteSmoke;
            this.oddDetailStyle.Name = "oddDetailStyle";
            this.oddDetailStyle.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            // 
            // parameter2
            // 
            this.parameter2.Name = "parameter2";
            this.parameter2.Type = typeof(System.DateTime);
            this.parameter2.ValueInfo = "2020-09-11";
            // 
            // GroupHeader2
            // 
            this.GroupHeader2.Controls.AddRange(new DevExpress.XtraReports.UI.XRControl[] {
            this.headerTable,
            this.xrTable1,
            this.xrTable2,
            this.xrTable3});
            this.GroupHeader2.HeightF = 111.0586F;
            this.GroupHeader2.Level = 1;
            this.GroupHeader2.Name = "GroupHeader2";
            // 
            // headerTable
            // 
            this.headerTable.BackColor = System.Drawing.Color.Gainsboro;
            this.headerTable.Font = new DevExpress.Drawing.DXFont("Segoe UI", 8.25F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.headerTable.LocationFloat = new DevExpress.Utils.PointFloat(10.00025F, 81.0586F);
            this.headerTable.Name = "headerTable";
            this.headerTable.Rows.AddRange(new DevExpress.XtraReports.UI.XRTableRow[] {
            this.headerTableRow});
            this.headerTable.SizeF = new System.Drawing.SizeF(729.9999F, 30F);
            this.headerTable.StylePriority.UseBackColor = false;
            this.headerTable.StylePriority.UseFont = false;
            this.headerTable.StylePriority.UsePadding = false;
            // 
            // headerTableRow
            // 
            this.headerTableRow.Cells.AddRange(new DevExpress.XtraReports.UI.XRTableCell[] {
            this.productDesctiptionCaption,
            this.xrTableCell1,
            this.xrTableCell4});
            this.headerTableRow.Font = new DevExpress.Drawing.DXFont("Segoe UI", 9F, DevExpress.Drawing.DXFontStyle.Bold);
            this.headerTableRow.Name = "headerTableRow";
            this.headerTableRow.StylePriority.UseFont = false;
            this.headerTableRow.Weight = 6.8299491460003461D;
            // 
            // productDesctiptionCaption
            // 
            this.productDesctiptionCaption.Name = "productDesctiptionCaption";
            this.productDesctiptionCaption.Padding = new DevExpress.XtraPrinting.PaddingInfo(5, 0, 0, 0, 100F);
            this.productDesctiptionCaption.StylePriority.UseBackColor = false;
            this.productDesctiptionCaption.StylePriority.UseFont = false;
            this.productDesctiptionCaption.StylePriority.UseForeColor = false;
            this.productDesctiptionCaption.StylePriority.UsePadding = false;
            this.productDesctiptionCaption.StylePriority.UseTextAlignment = false;
            this.productDesctiptionCaption.Text = "FULLNAME";
            this.productDesctiptionCaption.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            this.productDesctiptionCaption.Weight = 1.6368241687484462D;
            // 
            // xrTableCell1
            // 
            this.xrTableCell1.Multiline = true;
            this.xrTableCell1.Name = "xrTableCell1";
            this.xrTableCell1.Padding = new DevExpress.XtraPrinting.PaddingInfo(5, 0, 0, 0, 100F);
            this.xrTableCell1.StylePriority.UseBackColor = false;
            this.xrTableCell1.StylePriority.UseFont = false;
            this.xrTableCell1.StylePriority.UseForeColor = false;
            this.xrTableCell1.StylePriority.UsePadding = false;
            this.xrTableCell1.StylePriority.UseTextAlignment = false;
            this.xrTableCell1.Text = "LOGINTIME";
            this.xrTableCell1.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            this.xrTableCell1.Weight = 0.92147964681083483D;
            // 
            // xrTableCell4
            // 
            this.xrTableCell4.Multiline = true;
            this.xrTableCell4.Name = "xrTableCell4";
            this.xrTableCell4.Padding = new DevExpress.XtraPrinting.PaddingInfo(5, 0, 0, 0, 100F);
            this.xrTableCell4.StylePriority.UseBackColor = false;
            this.xrTableCell4.StylePriority.UseFont = false;
            this.xrTableCell4.StylePriority.UseForeColor = false;
            this.xrTableCell4.StylePriority.UsePadding = false;
            this.xrTableCell4.StylePriority.UseTextAlignment = false;
            this.xrTableCell4.Text = "TRAINING ID";
            this.xrTableCell4.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.xrTableCell4.Weight = 0.79802076813664669D;
            // 
            // xrTable1
            // 
            this.xrTable1.Font = new DevExpress.Drawing.DXFont("Segoe UI", 8.25F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.xrTable1.LocationFloat = new DevExpress.Utils.PointFloat(287.4999F, 0F);
            this.xrTable1.Name = "xrTable1";
            this.xrTable1.Rows.AddRange(new DevExpress.XtraReports.UI.XRTableRow[] {
            this.xrTableRow1});
            this.xrTable1.SizeF = new System.Drawing.SizeF(452.5002F, 30F);
            this.xrTable1.StylePriority.UseFont = false;
            this.xrTable1.StylePriority.UsePadding = false;
            // 
            // xrTableRow1
            // 
            this.xrTableRow1.Cells.AddRange(new DevExpress.XtraReports.UI.XRTableCell[] {
            this.xrTableCell5});
            this.xrTableRow1.Font = new DevExpress.Drawing.DXFont("Segoe UI", 9F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableRow1.Name = "xrTableRow1";
            this.xrTableRow1.StylePriority.UseFont = false;
            this.xrTableRow1.Weight = 6.8299491460003461D;
            // 
            // xrTableCell5
            // 
            this.xrTableCell5.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "?XCourseName")});
            this.xrTableCell5.Name = "xrTableCell5";
            this.xrTableCell5.Padding = new DevExpress.XtraPrinting.PaddingInfo(5, 0, 0, 0, 100F);
            this.xrTableCell5.StylePriority.UseBackColor = false;
            this.xrTableCell5.StylePriority.UseFont = false;
            this.xrTableCell5.StylePriority.UseForeColor = false;
            this.xrTableCell5.StylePriority.UsePadding = false;
            this.xrTableCell5.StylePriority.UseTextAlignment = false;
            this.xrTableCell5.Text = "Attendance:";
            this.xrTableCell5.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            this.xrTableCell5.Weight = 1.1187748612319759D;
            // 
            // xrTable2
            // 
            this.xrTable2.Font = new DevExpress.Drawing.DXFont("Segoe UI", 8.25F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.xrTable2.LocationFloat = new DevExpress.Utils.PointFloat(9.999974F, 0F);
            this.xrTable2.Name = "xrTable2";
            this.xrTable2.Rows.AddRange(new DevExpress.XtraReports.UI.XRTableRow[] {
            this.xrTableRow2});
            this.xrTable2.SizeF = new System.Drawing.SizeF(474.5007F, 30F);
            this.xrTable2.StylePriority.UseFont = false;
            this.xrTable2.StylePriority.UsePadding = false;
            // 
            // xrTableRow2
            // 
            this.xrTableRow2.Cells.AddRange(new DevExpress.XtraReports.UI.XRTableCell[] {
            this.xrTableCell2});
            this.xrTableRow2.Font = new DevExpress.Drawing.DXFont("Segoe UI", 9F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableRow2.Name = "xrTableRow2";
            this.xrTableRow2.StylePriority.UseFont = false;
            this.xrTableRow2.Weight = 6.8299491460003461D;
            // 
            // xrTableCell2
            // 
            this.xrTableCell2.Name = "xrTableCell2";
            this.xrTableCell2.Padding = new DevExpress.XtraPrinting.PaddingInfo(5, 0, 0, 0, 100F);
            this.xrTableCell2.StylePriority.UseBackColor = false;
            this.xrTableCell2.StylePriority.UseFont = false;
            this.xrTableCell2.StylePriority.UseForeColor = false;
            this.xrTableCell2.StylePriority.UsePadding = false;
            this.xrTableCell2.StylePriority.UseTextAlignment = false;
            this.xrTableCell2.Text = "Attendance:";
            this.xrTableCell2.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.xrTableCell2.Weight = 1.1187748612319759D;
            // 
            // xrTable3
            // 
            this.xrTable3.Font = new DevExpress.Drawing.DXFont("Segoe UI", 8.25F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.xrTable3.LocationFloat = new DevExpress.Utils.PointFloat(9.999911F, 29.66665F);
            this.xrTable3.Name = "xrTable3";
            this.xrTable3.Rows.AddRange(new DevExpress.XtraReports.UI.XRTableRow[] {
            this.xrTableRow3});
            this.xrTable3.SizeF = new System.Drawing.SizeF(729.9998F, 30F);
            this.xrTable3.StylePriority.UseFont = false;
            this.xrTable3.StylePriority.UsePadding = false;
            // 
            // xrTableRow3
            // 
            this.xrTableRow3.Cells.AddRange(new DevExpress.XtraReports.UI.XRTableCell[] {
            this.xrTableCell3});
            this.xrTableRow3.Font = new DevExpress.Drawing.DXFont("Segoe UI", 9F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableRow3.Name = "xrTableRow3";
            this.xrTableRow3.StylePriority.UseFont = false;
            this.xrTableRow3.Weight = 6.8299491460003461D;
            // 
            // xrTableCell3
            // 
            this.xrTableCell3.Name = "xrTableCell3";
            this.xrTableCell3.Padding = new DevExpress.XtraPrinting.PaddingInfo(5, 0, 0, 0, 100F);
            this.xrTableCell3.StylePriority.UseBackColor = false;
            this.xrTableCell3.StylePriority.UseFont = false;
            this.xrTableCell3.StylePriority.UseForeColor = false;
            this.xrTableCell3.StylePriority.UsePadding = false;
            this.xrTableCell3.StylePriority.UseTextAlignment = false;
            this.xrTableCell3.Text = "09 OCTOBER 2021, 10H00-12H00 via ONLINE TRAINING";
            this.xrTableCell3.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.xrTableCell3.Weight = 1.1187748612319759D;
            // 
            // XCourseID
            // 
            this.XCourseID.Description = "COURSEID";
            this.XCourseID.Name = "XCourseID";
            // 
            // XCourseName
            // 
            this.XCourseName.Description = "CourseName";
            this.XCourseName.Name = "XCourseName";
            // 
            // XGenerate
            // 
            this.XGenerate.Description = "Parameter1";
            this.XGenerate.Name = "XGenerate";
            this.XGenerate.ValueInfo = "0";
            // 
            // XDate
            // 
            this.XDate.Description = "Parameter1";
            this.XDate.Name = "XDate";
            this.XDate.Type = typeof(System.DateTime);
            this.XDate.ValueInfo = "2020-09-12";
            // 
            // ActivityReport
            // 
            this.Bands.AddRange(new DevExpress.XtraReports.UI.Band[] {
            this.Detail,
            this.TopMargin,
            this.BottomMargin,
            this.GroupFooter1,
            this.GroupHeader2});
            this.ComponentStorage.AddRange(new System.ComponentModel.IComponent[] {
            this.sqlDataSource1,
            this.sqlDataSource2});
            this.DataMember = "LEARNING_EMP_COURSE";
            this.DataSource = this.sqlDataSource1;
            this.Font = new DevExpress.Drawing.DXFont("Arial", 9.75F);
            this.Margins = new DevExpress.Drawing.DXMargins(50, 50, 101, 140);
            this.Parameters.AddRange(new DevExpress.XtraReports.Parameters.Parameter[] {
            this.parameter2,
            this.XCourseID,
            this.XCourseName,
            this.XGenerate,
            this.XDate});
            this.StyleSheet.AddRange(new DevExpress.XtraReports.UI.XRControlStyle[] {
            this.baseControlStyle,
            this.evenDetailStyle,
            this.oddDetailStyle});
            this.Version = "20.2";
            ((System.ComponentModel.ISupportInitialize)(this.detailTable)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.customerTable)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrTable4)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesLabel1)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView1)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(series1)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView2)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(series2)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrChart8)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesLabel2)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView3)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(series3)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView4)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(series4)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrChart7)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesLabel3)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView5)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(series5)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView6)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(series6)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrChart6)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesLabel4)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView7)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(series7)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView8)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(series8)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrChart5)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesLabel5)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView9)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(series9)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView10)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(series10)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrChart4)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesLabel6)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView11)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(series11)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrChart3)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesLabel7)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView12)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(series12)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView13)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(series13)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrChart2)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesLabel8)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(doughnutSeriesView14)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(series14)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrChart1)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.headerTable)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrTable1)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrTable2)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrTable3)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this)).EndInit();

    }

    #endregion
}
