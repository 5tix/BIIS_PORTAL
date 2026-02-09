using System;
using System.Drawing;
using System.Collections;
using System.ComponentModel;
using DevExpress.XtraReports.UI;

/// <summary>
/// Summary description for Travel_Report
/// </summary>
public class Travel_Report : DevExpress.XtraReports.UI.XtraReport
{
    private TopMarginBand TopMargin;
    private BottomMarginBand BottomMargin;
    public DetailBand Detail;
    private ReportHeaderBand ReportHeader;
    internal XRLabel XrLabel4;
    internal XRPictureBox XrPictureBox2;
    internal XRLabel XrLabel3;
    internal XRLabel XrLabel1;
    internal XRLabel XrLabel2;
    internal XRTable XrTable1;
    internal XRTableRow XrTableRow3;
    internal XRTableCell XrTableCell7;
    internal XRTableCell XrTableCell9;
    internal XRTableCell XrTableCell15;
    internal XRTableCell XrTableCell17;
    internal XRTableCell XrTableCell19;
    internal XRTableCell XrTableCell23;
    internal XRTableCell XrTableCell25;
    internal XRTableCell XrTableCell31;
    internal XRTableCell XrTableCell35;
    internal XRLabel XrLabel46;
    internal XRLabel verified_by;
    internal XRLabel date_verify;
    internal XRLabel xrLabel5;
    internal XRLabel xrLabel6;
    internal XRLabel XrLabel49;
    internal XRLabel XrLabel47;
    private ReportFooterBand ReportFooter;
    internal XRLabel travel_count;
    public XRTable xrtravel;
    internal XRTableRow xrTableRow1;
    public XRTableCell xrTableCell1;
    internal XRTableCell xrTableCell2;
    internal XRTableCell xrTableCell3;
    internal XRTableCell xrTableCell4;
    internal XRTableCell xrTableCell5;
    internal XRTableCell xrTableCell6;
    internal XRTableCell xrTableCell8;
    internal XRTableCell xrTableCell10;
    internal XRTableCell xrTableCell11;
    public DevExpress.DataAccess.ObjectBinding.ObjectDataSource objectDataSource1;
    private PageFooterBand PageFooter;
    private XRPageInfo xrPageInfo1;

    /// <summary>
    /// Required designer variable.
    /// </summary>
    private System.ComponentModel.IContainer components = null;

    public Travel_Report()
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
            System.ComponentModel.ComponentResourceManager resources = new System.ComponentModel.ComponentResourceManager(typeof(Travel_Report));
            this.TopMargin = new DevExpress.XtraReports.UI.TopMarginBand();
            this.BottomMargin = new DevExpress.XtraReports.UI.BottomMarginBand();
            this.Detail = new DevExpress.XtraReports.UI.DetailBand();
            this.xrtravel = new DevExpress.XtraReports.UI.XRTable();
            this.xrTableRow1 = new DevExpress.XtraReports.UI.XRTableRow();
            this.xrTableCell1 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTableCell2 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTableCell3 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTableCell4 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTableCell5 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTableCell6 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTableCell8 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTableCell10 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTableCell11 = new DevExpress.XtraReports.UI.XRTableCell();
            this.XrTable1 = new DevExpress.XtraReports.UI.XRTable();
            this.XrTableRow3 = new DevExpress.XtraReports.UI.XRTableRow();
            this.XrTableCell7 = new DevExpress.XtraReports.UI.XRTableCell();
            this.XrTableCell9 = new DevExpress.XtraReports.UI.XRTableCell();
            this.XrTableCell15 = new DevExpress.XtraReports.UI.XRTableCell();
            this.XrTableCell17 = new DevExpress.XtraReports.UI.XRTableCell();
            this.XrTableCell19 = new DevExpress.XtraReports.UI.XRTableCell();
            this.XrTableCell23 = new DevExpress.XtraReports.UI.XRTableCell();
            this.XrTableCell25 = new DevExpress.XtraReports.UI.XRTableCell();
            this.XrTableCell31 = new DevExpress.XtraReports.UI.XRTableCell();
            this.XrTableCell35 = new DevExpress.XtraReports.UI.XRTableCell();
            this.ReportHeader = new DevExpress.XtraReports.UI.ReportHeaderBand();
            this.XrLabel4 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrPictureBox2 = new DevExpress.XtraReports.UI.XRPictureBox();
            this.XrLabel3 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel1 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel2 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel46 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel49 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel47 = new DevExpress.XtraReports.UI.XRLabel();
            this.xrLabel5 = new DevExpress.XtraReports.UI.XRLabel();
            this.xrLabel6 = new DevExpress.XtraReports.UI.XRLabel();
            this.verified_by = new DevExpress.XtraReports.UI.XRLabel();
            this.date_verify = new DevExpress.XtraReports.UI.XRLabel();
            this.ReportFooter = new DevExpress.XtraReports.UI.ReportFooterBand();
            this.travel_count = new DevExpress.XtraReports.UI.XRLabel();
            this.PageFooter = new DevExpress.XtraReports.UI.PageFooterBand();
            this.xrPageInfo1 = new DevExpress.XtraReports.UI.XRPageInfo();
            this.objectDataSource1 = new DevExpress.DataAccess.ObjectBinding.ObjectDataSource(this.components);
            ((System.ComponentModel.ISupportInitialize)(this.xrtravel)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.XrTable1)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.objectDataSource1)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this)).BeginInit();
            // 
            // TopMargin
            // 
            this.TopMargin.HeightF = 0F;
            this.TopMargin.Name = "TopMargin";
            // 
            // BottomMargin
            // 
            this.BottomMargin.HeightF = 50F;
            this.BottomMargin.Name = "BottomMargin";
            // 
            // Detail
            // 
            this.Detail.Controls.AddRange(new DevExpress.XtraReports.UI.XRControl[] {
            this.xrtravel});
            this.Detail.HeightF = 27.87506F;
            this.Detail.Name = "Detail";
            // 
            // xrtravel
            // 
            this.xrtravel.Font = new DevExpress.Drawing.DXFont("Times New Roman", 14.25F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.xrtravel.LocationFloat = new DevExpress.Utils.PointFloat(1.776218E-05F, 0F);
            this.xrtravel.Name = "xrtravel";
            this.xrtravel.Rows.AddRange(new DevExpress.XtraReports.UI.XRTableRow[] {
            this.xrTableRow1});
            this.xrtravel.SizeF = new System.Drawing.SizeF(1302F, 27.87506F);
            this.xrtravel.StylePriority.UseFont = false;
            this.xrtravel.StylePriority.UseTextAlignment = false;
            this.xrtravel.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            // 
            // xrTableRow1
            // 
            this.xrTableRow1.Cells.AddRange(new DevExpress.XtraReports.UI.XRTableCell[] {
            this.xrTableCell1,
            this.xrTableCell2,
            this.xrTableCell3,
            this.xrTableCell4,
            this.xrTableCell5,
            this.xrTableCell6,
            this.xrTableCell8,
            this.xrTableCell10,
            this.xrTableCell11});
            this.xrTableRow1.Name = "xrTableRow1";
            this.xrTableRow1.Weight = 1D;
            // 
            // xrTableCell1
            // 
            this.xrTableCell1.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrTableCell1.CanGrow = false;
            this.xrTableCell1.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[PLUSTNAME]")});
            this.xrTableCell1.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableCell1.ForeColor = System.Drawing.Color.Black;
            this.xrTableCell1.Name = "xrTableCell1";
            this.xrTableCell1.StylePriority.UseBorders = false;
            this.xrTableCell1.StylePriority.UseFont = false;
            this.xrTableCell1.StylePriority.UseForeColor = false;
            this.xrTableCell1.StylePriority.UseTextAlignment = false;
            this.xrTableCell1.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            this.xrTableCell1.Weight = 20.450633714362688D;
            // 
            // xrTableCell2
            // 
            this.xrTableCell2.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrTableCell2.CanGrow = false;
            this.xrTableCell2.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[BDATE]")});
            this.xrTableCell2.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableCell2.ForeColor = System.Drawing.Color.Black;
            this.xrTableCell2.Name = "xrTableCell2";
            this.xrTableCell2.StylePriority.UseBorders = false;
            this.xrTableCell2.StylePriority.UseFont = false;
            this.xrTableCell2.StylePriority.UseForeColor = false;
            this.xrTableCell2.StylePriority.UseTextAlignment = false;
            this.xrTableCell2.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.xrTableCell2.TextFormatString = "{0:d MMM yyyy}";
            this.xrTableCell2.Weight = 8.1587329286026637D;
            // 
            // xrTableCell3
            // 
            this.xrTableCell3.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrTableCell3.CanGrow = false;
            this.xrTableCell3.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[CTRY_CITZ]")});
            this.xrTableCell3.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableCell3.ForeColor = System.Drawing.Color.Black;
            this.xrTableCell3.Name = "xrTableCell3";
            this.xrTableCell3.StylePriority.UseBorders = false;
            this.xrTableCell3.StylePriority.UseFont = false;
            this.xrTableCell3.StylePriority.UseForeColor = false;
            this.xrTableCell3.StylePriority.UseTextAlignment = false;
            this.xrTableCell3.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.xrTableCell3.Weight = 4.6438790388760518D;
            // 
            // xrTableCell4
            // 
            this.xrTableCell4.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrTableCell4.CanGrow = false;
            this.xrTableCell4.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[TRAVEL_DOC_NUM]")});
            this.xrTableCell4.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableCell4.ForeColor = System.Drawing.Color.Black;
            this.xrTableCell4.Name = "xrTableCell4";
            this.xrTableCell4.StylePriority.UseBorders = false;
            this.xrTableCell4.StylePriority.UseFont = false;
            this.xrTableCell4.StylePriority.UseForeColor = false;
            this.xrTableCell4.StylePriority.UseTextAlignment = false;
            this.xrTableCell4.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.xrTableCell4.Weight = 9.0360579183113341D;
            // 
            // xrTableCell5
            // 
            this.xrTableCell5.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrTableCell5.CanGrow = false;
            this.xrTableCell5.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[TRAVEL_TYPE]")});
            this.xrTableCell5.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableCell5.ForeColor = System.Drawing.Color.Black;
            this.xrTableCell5.Name = "xrTableCell5";
            this.xrTableCell5.StylePriority.UseBorders = false;
            this.xrTableCell5.StylePriority.UseFont = false;
            this.xrTableCell5.StylePriority.UseForeColor = false;
            this.xrTableCell5.StylePriority.UseTextAlignment = false;
            this.xrTableCell5.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.xrTableCell5.Weight = 2.8790149345311367D;
            // 
            // xrTableCell6
            // 
            this.xrTableCell6.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrTableCell6.CanGrow = false;
            this.xrTableCell6.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[TRAVEL_DATE]")});
            this.xrTableCell6.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableCell6.ForeColor = System.Drawing.Color.Black;
            this.xrTableCell6.Name = "xrTableCell6";
            this.xrTableCell6.StylePriority.UseBorders = false;
            this.xrTableCell6.StylePriority.UseFont = false;
            this.xrTableCell6.StylePriority.UseForeColor = false;
            this.xrTableCell6.StylePriority.UseTextAlignment = false;
            this.xrTableCell6.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.xrTableCell6.TextFormatString = "{0:d MMM yyyy}";
            this.xrTableCell6.Weight = 10.695254412008051D;
            // 
            // xrTableCell8
            // 
            this.xrTableCell8.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrTableCell8.CanGrow = false;
            this.xrTableCell8.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[FLIGHT_NO]")});
            this.xrTableCell8.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableCell8.ForeColor = System.Drawing.Color.Black;
            this.xrTableCell8.Name = "xrTableCell8";
            this.xrTableCell8.StylePriority.UseBorders = false;
            this.xrTableCell8.StylePriority.UseFont = false;
            this.xrTableCell8.StylePriority.UseForeColor = false;
            this.xrTableCell8.StylePriority.UseTextAlignment = false;
            this.xrTableCell8.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.xrTableCell8.Weight = 8.2813361916436641D;
            // 
            // xrTableCell10
            // 
            this.xrTableCell10.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrTableCell10.CanGrow = false;
            this.xrTableCell10.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[TRAVEL_PORT]")});
            this.xrTableCell10.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableCell10.ForeColor = System.Drawing.Color.Black;
            this.xrTableCell10.Name = "xrTableCell10";
            this.xrTableCell10.StylePriority.UseBorders = false;
            this.xrTableCell10.StylePriority.UseFont = false;
            this.xrTableCell10.StylePriority.UseForeColor = false;
            this.xrTableCell10.StylePriority.UseTextAlignment = false;
            this.xrTableCell10.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.xrTableCell10.Weight = 13.157672628839583D;
            // 
            // xrTableCell11
            // 
            this.xrTableCell11.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrTableCell11.CanGrow = false;
            this.xrTableCell11.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[PRIMARY_OFFICER]")});
            this.xrTableCell11.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableCell11.ForeColor = System.Drawing.Color.Black;
            this.xrTableCell11.Name = "xrTableCell11";
            this.xrTableCell11.StylePriority.UseBorders = false;
            this.xrTableCell11.StylePriority.UseFont = false;
            this.xrTableCell11.StylePriority.UseForeColor = false;
            this.xrTableCell11.StylePriority.UseTextAlignment = false;
            this.xrTableCell11.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.xrTableCell11.Weight = 13.392054130879695D;
            // 
            // XrTable1
            // 
            this.XrTable1.Font = new DevExpress.Drawing.DXFont("Times New Roman", 14.25F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrTable1.LocationFloat = new DevExpress.Utils.PointFloat(0F, 185.2916F);
            this.XrTable1.Name = "XrTable1";
            this.XrTable1.Rows.AddRange(new DevExpress.XtraReports.UI.XRTableRow[] {
            this.XrTableRow3});
            this.XrTable1.SizeF = new System.Drawing.SizeF(1300F, 36F);
            this.XrTable1.StylePriority.UseFont = false;
            this.XrTable1.StylePriority.UseTextAlignment = false;
            this.XrTable1.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            // 
            // XrTableRow3
            // 
            this.XrTableRow3.Cells.AddRange(new DevExpress.XtraReports.UI.XRTableCell[] {
            this.XrTableCell7,
            this.XrTableCell9,
            this.XrTableCell15,
            this.XrTableCell17,
            this.XrTableCell19,
            this.XrTableCell23,
            this.XrTableCell25,
            this.XrTableCell31,
            this.XrTableCell35});
            this.XrTableRow3.Name = "XrTableRow3";
            this.XrTableRow3.Weight = 1D;
            // 
            // XrTableCell7
            // 
            this.XrTableCell7.Borders = DevExpress.XtraPrinting.BorderSide.Bottom;
            this.XrTableCell7.CanGrow = false;
            this.XrTableCell7.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.XrTableCell7.ForeColor = System.Drawing.Color.Black;
            this.XrTableCell7.Name = "XrTableCell7";
            this.XrTableCell7.StylePriority.UseBorders = false;
            this.XrTableCell7.StylePriority.UseFont = false;
            this.XrTableCell7.StylePriority.UseForeColor = false;
            this.XrTableCell7.StylePriority.UseTextAlignment = false;
            this.XrTableCell7.Text = "NAME";
            this.XrTableCell7.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.XrTableCell7.Weight = 20.311322082459657D;
            // 
            // XrTableCell9
            // 
            this.XrTableCell9.Borders = DevExpress.XtraPrinting.BorderSide.Bottom;
            this.XrTableCell9.CanGrow = false;
            this.XrTableCell9.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.XrTableCell9.ForeColor = System.Drawing.Color.Black;
            this.XrTableCell9.Name = "XrTableCell9";
            this.XrTableCell9.StylePriority.UseBorders = false;
            this.XrTableCell9.StylePriority.UseFont = false;
            this.XrTableCell9.StylePriority.UseForeColor = false;
            this.XrTableCell9.StylePriority.UseTextAlignment = false;
            this.XrTableCell9.Text = "BIRTHDAY";
            this.XrTableCell9.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.XrTableCell9.Weight = 8.1587329286026637D;
            // 
            // XrTableCell15
            // 
            this.XrTableCell15.Borders = DevExpress.XtraPrinting.BorderSide.Bottom;
            this.XrTableCell15.CanGrow = false;
            this.XrTableCell15.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.XrTableCell15.ForeColor = System.Drawing.Color.Black;
            this.XrTableCell15.Name = "XrTableCell15";
            this.XrTableCell15.StylePriority.UseBorders = false;
            this.XrTableCell15.StylePriority.UseFont = false;
            this.XrTableCell15.StylePriority.UseForeColor = false;
            this.XrTableCell15.StylePriority.UseTextAlignment = false;
            this.XrTableCell15.Text = "NAL\'TY";
            this.XrTableCell15.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.XrTableCell15.Weight = 4.6438790388760518D;
            // 
            // XrTableCell17
            // 
            this.XrTableCell17.Borders = DevExpress.XtraPrinting.BorderSide.Bottom;
            this.XrTableCell17.CanGrow = false;
            this.XrTableCell17.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.XrTableCell17.ForeColor = System.Drawing.Color.Black;
            this.XrTableCell17.Name = "XrTableCell17";
            this.XrTableCell17.StylePriority.UseBorders = false;
            this.XrTableCell17.StylePriority.UseFont = false;
            this.XrTableCell17.StylePriority.UseForeColor = false;
            this.XrTableCell17.StylePriority.UseTextAlignment = false;
            this.XrTableCell17.Text = "PASSPORT";
            this.XrTableCell17.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.XrTableCell17.Weight = 9.0360579183113341D;
            // 
            // XrTableCell19
            // 
            this.XrTableCell19.Borders = DevExpress.XtraPrinting.BorderSide.Bottom;
            this.XrTableCell19.CanGrow = false;
            this.XrTableCell19.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.XrTableCell19.ForeColor = System.Drawing.Color.Black;
            this.XrTableCell19.Name = "XrTableCell19";
            this.XrTableCell19.StylePriority.UseBorders = false;
            this.XrTableCell19.StylePriority.UseFont = false;
            this.XrTableCell19.StylePriority.UseForeColor = false;
            this.XrTableCell19.StylePriority.UseTextAlignment = false;
            this.XrTableCell19.Text = "A/D";
            this.XrTableCell19.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.XrTableCell19.Weight = 2.8790149345311367D;
            // 
            // XrTableCell23
            // 
            this.XrTableCell23.Borders = DevExpress.XtraPrinting.BorderSide.Bottom;
            this.XrTableCell23.CanGrow = false;
            this.XrTableCell23.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.XrTableCell23.ForeColor = System.Drawing.Color.Black;
            this.XrTableCell23.Name = "XrTableCell23";
            this.XrTableCell23.StylePriority.UseBorders = false;
            this.XrTableCell23.StylePriority.UseFont = false;
            this.XrTableCell23.StylePriority.UseForeColor = false;
            this.XrTableCell23.StylePriority.UseTextAlignment = false;
            this.XrTableCell23.Text = "TRAVEL DATE";
            this.XrTableCell23.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.XrTableCell23.Weight = 10.695254412008051D;
            // 
            // XrTableCell25
            // 
            this.XrTableCell25.Borders = DevExpress.XtraPrinting.BorderSide.Bottom;
            this.XrTableCell25.CanGrow = false;
            this.XrTableCell25.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.XrTableCell25.ForeColor = System.Drawing.Color.Black;
            this.XrTableCell25.Name = "XrTableCell25";
            this.XrTableCell25.StylePriority.UseBorders = false;
            this.XrTableCell25.StylePriority.UseFont = false;
            this.XrTableCell25.StylePriority.UseForeColor = false;
            this.XrTableCell25.StylePriority.UseTextAlignment = false;
            this.XrTableCell25.Text = "FLT#";
            this.XrTableCell25.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.XrTableCell25.Weight = 8.2813361916436641D;
            // 
            // XrTableCell31
            // 
            this.XrTableCell31.Borders = DevExpress.XtraPrinting.BorderSide.Bottom;
            this.XrTableCell31.CanGrow = false;
            this.XrTableCell31.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.XrTableCell31.ForeColor = System.Drawing.Color.Black;
            this.XrTableCell31.Name = "XrTableCell31";
            this.XrTableCell31.StylePriority.UseBorders = false;
            this.XrTableCell31.StylePriority.UseFont = false;
            this.XrTableCell31.StylePriority.UseForeColor = false;
            this.XrTableCell31.StylePriority.UseTextAlignment = false;
            this.XrTableCell31.Text = "PORT";
            this.XrTableCell31.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.XrTableCell31.Weight = 13.157672628839583D;
            // 
            // XrTableCell35
            // 
            this.XrTableCell35.Borders = DevExpress.XtraPrinting.BorderSide.Bottom;
            this.XrTableCell35.CanGrow = false;
            this.XrTableCell35.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.XrTableCell35.ForeColor = System.Drawing.Color.Black;
            this.XrTableCell35.Name = "XrTableCell35";
            this.XrTableCell35.StylePriority.UseBorders = false;
            this.XrTableCell35.StylePriority.UseFont = false;
            this.XrTableCell35.StylePriority.UseForeColor = false;
            this.XrTableCell35.StylePriority.UseTextAlignment = false;
            this.XrTableCell35.Text = "OFFICER";
            this.XrTableCell35.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.XrTableCell35.Weight = 13.392054130879695D;
            // 
            // ReportHeader
            // 
            this.ReportHeader.Controls.AddRange(new DevExpress.XtraReports.UI.XRControl[] {
            this.XrTable1,
            this.XrLabel4,
            this.XrPictureBox2,
            this.XrLabel3,
            this.XrLabel1,
            this.XrLabel2});
            this.ReportHeader.HeightF = 221.2916F;
            this.ReportHeader.Name = "ReportHeader";
            // 
            // XrLabel4
            // 
            this.XrLabel4.Font = new DevExpress.Drawing.DXFont("Book Antiqua", 14.25F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel4.LocationFloat = new DevExpress.Utils.PointFloat(556.0161F, 48.33333F);
            this.XrLabel4.Multiline = true;
            this.XrLabel4.Name = "XrLabel4";
            this.XrLabel4.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel4.SizeF = new System.Drawing.SizeF(285.7595F, 21.66667F);
            this.XrLabel4.StylePriority.UseFont = false;
            this.XrLabel4.StylePriority.UseTextAlignment = false;
            this.XrLabel4.Text = "BUREAU OF IMMIGRATION";
            this.XrLabel4.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter;
            // 
            // XrPictureBox2
            // 
            this.XrPictureBox2.ImageSource = new DevExpress.XtraPrinting.Drawing.ImageSource("img", resources.GetString("XrPictureBox2.ImageSource"));
            this.XrPictureBox2.LocationFloat = new DevExpress.Utils.PointFloat(447.8076F, 10.00001F);
            this.XrPictureBox2.Name = "XrPictureBox2";
            this.XrPictureBox2.SizeF = new System.Drawing.SizeF(105.2087F, 105.0833F);
            this.XrPictureBox2.Sizing = DevExpress.XtraPrinting.ImageSizeMode.StretchImage;
            // 
            // XrLabel3
            // 
            this.XrLabel3.Font = new DevExpress.Drawing.DXFont("Book Antiqua", 9F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel3.LocationFloat = new DevExpress.Utils.PointFloat(568.0161F, 70.00005F);
            this.XrLabel3.Multiline = true;
            this.XrLabel3.Name = "XrLabel3";
            this.XrLabel3.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel3.SizeF = new System.Drawing.SizeF(251.3332F, 32.58332F);
            this.XrLabel3.StylePriority.UseFont = false;
            this.XrLabel3.StylePriority.UseTextAlignment = false;
            this.XrLabel3.Text = "MAGALLANES DRIVE, INTRAMUROS 1002 MANILA\r\n";
            this.XrLabel3.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter;
            // 
            // XrLabel1
            // 
            this.XrLabel1.Font = new DevExpress.Drawing.DXFont("Times New Roman", 20.25F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel1.ForeColor = System.Drawing.Color.Black;
            this.XrLabel1.LocationFloat = new DevExpress.Utils.PointFloat(0F, 121.8333F);
            this.XrLabel1.Name = "XrLabel1";
            this.XrLabel1.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel1.SizeF = new System.Drawing.SizeF(1300F, 32.99999F);
            this.XrLabel1.StylePriority.UseFont = false;
            this.XrLabel1.StylePriority.UseForeColor = false;
            this.XrLabel1.StylePriority.UseTextAlignment = false;
            this.XrLabel1.Text = "List of Travel Records";
            this.XrLabel1.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter;
            // 
            // XrLabel2
            // 
            this.XrLabel2.Font = new DevExpress.Drawing.DXFont("Book Antiqua", 9.75F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel2.LocationFloat = new DevExpress.Utils.PointFloat(568.0161F, 10.00001F);
            this.XrLabel2.Multiline = true;
            this.XrLabel2.Name = "XrLabel2";
            this.XrLabel2.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel2.SizeF = new System.Drawing.SizeF(251.3332F, 38.33334F);
            this.XrLabel2.StylePriority.UseFont = false;
            this.XrLabel2.StylePriority.UseTextAlignment = false;
            this.XrLabel2.Text = "REPUBLIC OF THE PHILIPPINES\r\nDEPARTMENT OF JUSTICE\r\n";
            this.XrLabel2.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter;
            // 
            // XrLabel46
            // 
            this.XrLabel46.Font = new DevExpress.Drawing.DXFont("Times New Roman", 9.75F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel46.LocationFloat = new DevExpress.Utils.PointFloat(740.5F, 36.99997F);
            this.XrLabel46.Multiline = true;
            this.XrLabel46.Name = "XrLabel46";
            this.XrLabel46.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel46.SizeF = new System.Drawing.SizeF(484.8014F, 78.16666F);
            this.XrLabel46.StylePriority.UseFont = false;
            this.XrLabel46.Text = resources.GetString("XrLabel46.Text");
            // 
            // XrLabel49
            // 
            this.XrLabel49.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel49.LocationFloat = new DevExpress.Utils.PointFloat(36.33315F, 47.66631F);
            this.XrLabel49.Name = "XrLabel49";
            this.XrLabel49.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel49.SizeF = new System.Drawing.SizeF(118.3542F, 22.99997F);
            this.XrLabel49.StylePriority.UseFont = false;
            this.XrLabel49.StylePriority.UseTextAlignment = false;
            this.XrLabel49.Text = "Verified by";
            this.XrLabel49.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            // 
            // XrLabel47
            // 
            this.XrLabel47.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel47.LocationFloat = new DevExpress.Utils.PointFloat(36.33321F, 70.66658F);
            this.XrLabel47.Name = "XrLabel47";
            this.XrLabel47.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel47.SizeF = new System.Drawing.SizeF(118.3543F, 23F);
            this.XrLabel47.StylePriority.UseFont = false;
            this.XrLabel47.StylePriority.UseTextAlignment = false;
            this.XrLabel47.Text = "Date & Time";
            this.XrLabel47.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            // 
            // xrLabel5
            // 
            this.xrLabel5.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.xrLabel5.LocationFloat = new DevExpress.Utils.PointFloat(154.6875F, 47.66631F);
            this.xrLabel5.Name = "xrLabel5";
            this.xrLabel5.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.xrLabel5.SizeF = new System.Drawing.SizeF(10.02086F, 22.99997F);
            this.xrLabel5.StylePriority.UseFont = false;
            this.xrLabel5.StylePriority.UseTextAlignment = false;
            this.xrLabel5.Text = ":";
            this.xrLabel5.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            // 
            // xrLabel6
            // 
            this.xrLabel6.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.xrLabel6.LocationFloat = new DevExpress.Utils.PointFloat(154.6875F, 70.66658F);
            this.xrLabel6.Name = "xrLabel6";
            this.xrLabel6.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.xrLabel6.SizeF = new System.Drawing.SizeF(10.02083F, 23F);
            this.xrLabel6.StylePriority.UseFont = false;
            this.xrLabel6.StylePriority.UseTextAlignment = false;
            this.xrLabel6.Text = ":";
            this.xrLabel6.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            // 
            // verified_by
            // 
            this.verified_by.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.verified_by.LocationFloat = new DevExpress.Utils.PointFloat(164.7083F, 47.66631F);
            this.verified_by.Name = "verified_by";
            this.verified_by.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.verified_by.SizeF = new System.Drawing.SizeF(349.6042F, 22.99997F);
            this.verified_by.StylePriority.UseFont = false;
            this.verified_by.StylePriority.UseTextAlignment = false;
            this.verified_by.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            // 
            // date_verify
            // 
            this.date_verify.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.date_verify.LocationFloat = new DevExpress.Utils.PointFloat(164.7083F, 70.66658F);
            this.date_verify.Name = "date_verify";
            this.date_verify.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.date_verify.SizeF = new System.Drawing.SizeF(349.6042F, 23F);
            this.date_verify.StylePriority.UseFont = false;
            this.date_verify.StylePriority.UseTextAlignment = false;
            this.date_verify.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            // 
            // ReportFooter
            // 
            this.ReportFooter.Controls.AddRange(new DevExpress.XtraReports.UI.XRControl[] {
            this.travel_count,
            this.verified_by,
            this.date_verify,
            this.xrLabel5,
            this.xrLabel6,
            this.XrLabel49,
            this.XrLabel47,
            this.XrLabel46});
            this.ReportFooter.HeightF = 115.1666F;
            this.ReportFooter.Name = "ReportFooter";
            // 
            // travel_count
            // 
            this.travel_count.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.travel_count.LocationFloat = new DevExpress.Utils.PointFloat(0F, 0F);
            this.travel_count.Name = "travel_count";
            this.travel_count.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.travel_count.SizeF = new System.Drawing.SizeF(1300F, 22.99997F);
            this.travel_count.StylePriority.UseFont = false;
            this.travel_count.StylePriority.UseTextAlignment = false;
            this.travel_count.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            // 
            // PageFooter
            // 
            this.PageFooter.Controls.AddRange(new DevExpress.XtraReports.UI.XRControl[] {
            this.xrPageInfo1});
            this.PageFooter.HeightF = 20F;
            this.PageFooter.Name = "PageFooter";
            // 
            // xrPageInfo1
            // 
            this.xrPageInfo1.Font = new DevExpress.Drawing.DXFont("Calibri", 10F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.xrPageInfo1.LocationFloat = new DevExpress.Utils.PointFloat(7.947286E-05F, 0F);
            this.xrPageInfo1.Name = "xrPageInfo1";
            this.xrPageInfo1.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.xrPageInfo1.SizeF = new System.Drawing.SizeF(1302F, 20F);
            this.xrPageInfo1.StylePriority.UseFont = false;
            this.xrPageInfo1.StylePriority.UseTextAlignment = false;
            this.xrPageInfo1.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            // 
            // objectDataSource1
            // 
            this.objectDataSource1.DataSource = typeof(BIIS_PORTAL.cqss.class_travel);
            this.objectDataSource1.Name = "objectDataSource1";
            // 
            // Travel_Report
            // 
            this.Bands.AddRange(new DevExpress.XtraReports.UI.Band[] {
            this.TopMargin,
            this.BottomMargin,
            this.Detail,
            this.ReportHeader,
            this.ReportFooter,
            this.PageFooter});
            this.ComponentStorage.AddRange(new System.ComponentModel.IComponent[] {
            this.objectDataSource1});
            this.DataSource = this.objectDataSource1;
            this.Font = new DevExpress.Drawing.DXFont("Arial", 9.75F);
            this.Landscape = true;
            this.Margins = new DevExpress.Drawing.DXMargins(48, 50, 0, 50);
            this.PageHeight = 850;
            this.PageWidth = 1400;
            this.PaperKind = DevExpress.Drawing.Printing.DXPaperKind.Legal;
            this.Version = "18.2";
            this.Watermark.Font = new DevExpress.Drawing.DXFont("Tahoma", 55.2F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.Watermark.Image = ((System.Drawing.Image)(resources.GetObject("Travel_Report.Watermark.Image")));
            this.Watermark.ImageTiling = true;
            this.Watermark.ImageTransparency = 245;
            this.Watermark.ShowBehind = false;
            this.Watermark.Text = "BUREAU OF IMMIGRATION";
            this.Watermark.TextDirection = DevExpress.XtraPrinting.Drawing.DirectionMode.Horizontal;
            this.Watermark.TextTransparency = 190;
            ((System.ComponentModel.ISupportInitialize)(this.xrtravel)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.XrTable1)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.objectDataSource1)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this)).EndInit();

    }

    #endregion
}
