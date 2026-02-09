using System;
using System.Drawing;
using System.Collections;
using System.ComponentModel;
using DevExpress.XtraReports.UI;

/// <summary>
/// Summary description for Dero_Report
/// </summary>
public class Dero_Report : DevExpress.XtraReports.UI.XtraReport
{
    private TopMarginBand TopMargin;
    private BottomMarginBand BottomMargin;
    private DetailBand Detail;
    private ReportHeaderBand ReportHeader;
    internal XRLabel XrLabel2;
    internal XRLabel XrLabel3;
    internal XRPictureBox XrPictureBox2;
    internal XRLabel XrLabel4;
    private XRLabel xrLabel1;
    private DetailReportBand DetailReport;
    private DetailBand Detail1;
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
    internal XRLabel XrLabel47;
    internal XRLabel XrLabel49;
    internal XRLabel xrLabel6;
    internal XRLabel xrLabel5;
    internal XRLabel dateverified;
    internal XRLabel verified_by;
    private ReportFooterBand ReportFooter;
    internal XRTable xrdero;
    internal XRTableRow xrTableRow2;
    internal XRTableCell xrTableCell12;
    internal XRTableCell xrTableCell13;
    internal XRTableCell xrTableCell14;
    internal XRTableCell xrTableCell16;
    internal XRTableCell xrTableCell18;
    internal XRTableCell xrTableCell20;
    internal XRTableCell xrTableCell21;
    internal XRTableCell xrTableCell22;
    internal XRTableCell xrTableCell24;
    internal XRLabel derocount;
    public DevExpress.DataAccess.ObjectBinding.ObjectDataSource objectDataSource1;
    private XRTableCell xrTableCell1;
    private XRTableCell xrTableCell2;
    private PageFooterBand PageFooter;
    private XRPageInfo xrPageInfo1;

    /// <summary>
    /// Required designer variable.
    /// </summary>
    private System.ComponentModel.IContainer components = null;

    public Dero_Report()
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
            System.ComponentModel.ComponentResourceManager resources = new System.ComponentModel.ComponentResourceManager(typeof(Dero_Report));
            this.TopMargin = new DevExpress.XtraReports.UI.TopMarginBand();
            this.BottomMargin = new DevExpress.XtraReports.UI.BottomMarginBand();
            this.Detail = new DevExpress.XtraReports.UI.DetailBand();
            this.XrTable1 = new DevExpress.XtraReports.UI.XRTable();
            this.XrTableRow3 = new DevExpress.XtraReports.UI.XRTableRow();
            this.XrTableCell7 = new DevExpress.XtraReports.UI.XRTableCell();
            this.XrTableCell9 = new DevExpress.XtraReports.UI.XRTableCell();
            this.XrTableCell15 = new DevExpress.XtraReports.UI.XRTableCell();
            this.XrTableCell17 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTableCell1 = new DevExpress.XtraReports.UI.XRTableCell();
            this.XrTableCell19 = new DevExpress.XtraReports.UI.XRTableCell();
            this.XrTableCell23 = new DevExpress.XtraReports.UI.XRTableCell();
            this.XrTableCell25 = new DevExpress.XtraReports.UI.XRTableCell();
            this.XrTableCell31 = new DevExpress.XtraReports.UI.XRTableCell();
            this.XrTableCell35 = new DevExpress.XtraReports.UI.XRTableCell();
            this.ReportHeader = new DevExpress.XtraReports.UI.ReportHeaderBand();
            this.xrLabel1 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel2 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel3 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrPictureBox2 = new DevExpress.XtraReports.UI.XRPictureBox();
            this.XrLabel4 = new DevExpress.XtraReports.UI.XRLabel();
            this.DetailReport = new DevExpress.XtraReports.UI.DetailReportBand();
            this.Detail1 = new DevExpress.XtraReports.UI.DetailBand();
            this.xrdero = new DevExpress.XtraReports.UI.XRTable();
            this.xrTableRow2 = new DevExpress.XtraReports.UI.XRTableRow();
            this.xrTableCell12 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTableCell13 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTableCell14 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTableCell16 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTableCell2 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTableCell18 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTableCell20 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTableCell21 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTableCell22 = new DevExpress.XtraReports.UI.XRTableCell();
            this.xrTableCell24 = new DevExpress.XtraReports.UI.XRTableCell();
            this.XrLabel46 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel47 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel49 = new DevExpress.XtraReports.UI.XRLabel();
            this.xrLabel6 = new DevExpress.XtraReports.UI.XRLabel();
            this.xrLabel5 = new DevExpress.XtraReports.UI.XRLabel();
            this.dateverified = new DevExpress.XtraReports.UI.XRLabel();
            this.verified_by = new DevExpress.XtraReports.UI.XRLabel();
            this.ReportFooter = new DevExpress.XtraReports.UI.ReportFooterBand();
            this.derocount = new DevExpress.XtraReports.UI.XRLabel();
            this.PageFooter = new DevExpress.XtraReports.UI.PageFooterBand();
            this.xrPageInfo1 = new DevExpress.XtraReports.UI.XRPageInfo();
            this.objectDataSource1 = new DevExpress.DataAccess.ObjectBinding.ObjectDataSource(this.components);
            ((System.ComponentModel.ISupportInitialize)(this.XrTable1)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrdero)).BeginInit();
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
            this.XrTable1});
            this.Detail.HeightF = 36.45833F;
            this.Detail.Name = "Detail";
            // 
            // XrTable1
            // 
            this.XrTable1.Font = new DevExpress.Drawing.DXFont("Times New Roman", 14.25F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrTable1.LocationFloat = new DevExpress.Utils.PointFloat(0F, 0F);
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
            this.xrTableCell1,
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
            this.XrTableCell15.Weight = 3.9182761876483436D;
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
            this.XrTableCell17.Weight = 9.4751802652221553D;
            // 
            // xrTableCell1
            // 
            this.xrTableCell1.Borders = DevExpress.XtraPrinting.BorderSide.Bottom;
            this.xrTableCell1.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableCell1.ForeColor = System.Drawing.Color.Black;
            this.xrTableCell1.Multiline = true;
            this.xrTableCell1.Name = "xrTableCell1";
            this.xrTableCell1.StylePriority.UseBorders = false;
            this.xrTableCell1.StylePriority.UseFont = false;
            this.xrTableCell1.StylePriority.UseForeColor = false;
            this.xrTableCell1.StylePriority.UseTextAlignment = false;
            this.xrTableCell1.Text = "DERO TYPE";
            this.xrTableCell1.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.xrTableCell1.Weight = 6.4263491802595167D;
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
            this.XrTableCell19.Text = "DERO REFERENCE";
            this.XrTableCell19.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.XrTableCell19.Weight = 15.062927262568714D;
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
            this.XrTableCell23.Text = "STATUS";
            this.XrTableCell23.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.XrTableCell23.Weight = 5.6160312647265753D;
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
            this.XrTableCell25.Text = "DATE ENTERED";
            this.XrTableCell25.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.XrTableCell25.Weight = 9.5148650777349584D;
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
            this.XrTableCell31.Text = "ORDER DATE";
            this.XrTableCell31.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.XrTableCell31.Weight = 7.7156416785692157D;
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
            this.XrTableCell35.Text = "CASE DESCRIPTION";
            this.XrTableCell35.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.XrTableCell35.Weight = 13.392054130879695D;
            // 
            // ReportHeader
            // 
            this.ReportHeader.Controls.AddRange(new DevExpress.XtraReports.UI.XRControl[] {
            this.xrLabel1,
            this.XrLabel2,
            this.XrLabel3,
            this.XrPictureBox2,
            this.XrLabel4});
            this.ReportHeader.HeightF = 182.2917F;
            this.ReportHeader.Name = "ReportHeader";
            // 
            // xrLabel1
            // 
            this.xrLabel1.Font = new DevExpress.Drawing.DXFont("Times New Roman", 20.25F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.xrLabel1.LocationFloat = new DevExpress.Utils.PointFloat(4.768372E-05F, 138.875F);
            this.xrLabel1.Multiline = true;
            this.xrLabel1.Name = "xrLabel1";
            this.xrLabel1.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.xrLabel1.SizeF = new System.Drawing.SizeF(1300F, 31.33336F);
            this.xrLabel1.StylePriority.UseFont = false;
            this.xrLabel1.StylePriority.UseTextAlignment = false;
            this.xrLabel1.Text = "Derogatory Information";
            this.xrLabel1.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter;
            // 
            // XrLabel2
            // 
            this.XrLabel2.Font = new DevExpress.Drawing.DXFont("Book Antiqua", 9.75F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel2.LocationFloat = new DevExpress.Utils.PointFloat(572.2918F, 10.00001F);
            this.XrLabel2.Multiline = true;
            this.XrLabel2.Name = "XrLabel2";
            this.XrLabel2.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel2.SizeF = new System.Drawing.SizeF(251.3332F, 38.33334F);
            this.XrLabel2.StylePriority.UseFont = false;
            this.XrLabel2.StylePriority.UseTextAlignment = false;
            this.XrLabel2.Text = "REPUBLIC OF THE PHILIPPINES\r\nDEPARTMENT OF JUSTICE\r\n";
            this.XrLabel2.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter;
            // 
            // XrLabel3
            // 
            this.XrLabel3.Font = new DevExpress.Drawing.DXFont("Book Antiqua", 9F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel3.LocationFloat = new DevExpress.Utils.PointFloat(572.2918F, 70.00005F);
            this.XrLabel3.Multiline = true;
            this.XrLabel3.Name = "XrLabel3";
            this.XrLabel3.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel3.SizeF = new System.Drawing.SizeF(251.3332F, 32.58332F);
            this.XrLabel3.StylePriority.UseFont = false;
            this.XrLabel3.StylePriority.UseTextAlignment = false;
            this.XrLabel3.Text = "MAGALLANES DRIVE, INTRAMUROS 1002 MANILA\r\n";
            this.XrLabel3.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter;
            // 
            // XrPictureBox2
            // 
            this.XrPictureBox2.ImageSource = new DevExpress.XtraPrinting.Drawing.ImageSource("img", resources.GetString("XrPictureBox2.ImageSource"));
            this.XrPictureBox2.LocationFloat = new DevExpress.Utils.PointFloat(452.0833F, 10.00001F);
            this.XrPictureBox2.Name = "XrPictureBox2";
            this.XrPictureBox2.SizeF = new System.Drawing.SizeF(105.2087F, 105.0833F);
            this.XrPictureBox2.Sizing = DevExpress.XtraPrinting.ImageSizeMode.StretchImage;
            // 
            // XrLabel4
            // 
            this.XrLabel4.Font = new DevExpress.Drawing.DXFont("Book Antiqua", 14.25F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel4.LocationFloat = new DevExpress.Utils.PointFloat(560.2918F, 48.33333F);
            this.XrLabel4.Multiline = true;
            this.XrLabel4.Name = "XrLabel4";
            this.XrLabel4.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel4.SizeF = new System.Drawing.SizeF(285.7595F, 21.66667F);
            this.XrLabel4.StylePriority.UseFont = false;
            this.XrLabel4.StylePriority.UseTextAlignment = false;
            this.XrLabel4.Text = "BUREAU OF IMMIGRATION";
            this.XrLabel4.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter;
            // 
            // DetailReport
            // 
            this.DetailReport.Bands.AddRange(new DevExpress.XtraReports.UI.Band[] {
            this.Detail1});
            this.DetailReport.DataSource = this.objectDataSource1;
            this.DetailReport.Level = 0;
            this.DetailReport.Name = "DetailReport";
            // 
            // Detail1
            // 
            this.Detail1.Controls.AddRange(new DevExpress.XtraReports.UI.XRControl[] {
            this.xrdero});
            this.Detail1.HeightF = 28.50001F;
            this.Detail1.Name = "Detail1";
            // 
            // xrdero
            // 
            this.xrdero.Font = new DevExpress.Drawing.DXFont("Times New Roman", 14.25F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.xrdero.LocationFloat = new DevExpress.Utils.PointFloat(0F, 0F);
            this.xrdero.Name = "xrdero";
            this.xrdero.Rows.AddRange(new DevExpress.XtraReports.UI.XRTableRow[] {
            this.xrTableRow2});
            this.xrdero.SizeF = new System.Drawing.SizeF(1300F, 28.50001F);
            this.xrdero.StylePriority.UseFont = false;
            this.xrdero.StylePriority.UseTextAlignment = false;
            this.xrdero.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            // 
            // xrTableRow2
            // 
            this.xrTableRow2.Cells.AddRange(new DevExpress.XtraReports.UI.XRTableCell[] {
            this.xrTableCell12,
            this.xrTableCell13,
            this.xrTableCell14,
            this.xrTableCell16,
            this.xrTableCell2,
            this.xrTableCell18,
            this.xrTableCell20,
            this.xrTableCell21,
            this.xrTableCell22,
            this.xrTableCell24});
            this.xrTableRow2.Name = "xrTableRow2";
            this.xrTableRow2.Weight = 1D;
            // 
            // xrTableCell12
            // 
            this.xrTableCell12.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrTableCell12.CanGrow = false;
            this.xrTableCell12.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[PLUSTNAME1]")});
            this.xrTableCell12.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableCell12.ForeColor = System.Drawing.Color.Black;
            this.xrTableCell12.Name = "xrTableCell12";
            this.xrTableCell12.StylePriority.UseBorders = false;
            this.xrTableCell12.StylePriority.UseFont = false;
            this.xrTableCell12.StylePriority.UseForeColor = false;
            this.xrTableCell12.StylePriority.UseTextAlignment = false;
            this.xrTableCell12.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            this.xrTableCell12.Weight = 20.311322082459657D;
            // 
            // xrTableCell13
            // 
            this.xrTableCell13.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrTableCell13.CanGrow = false;
            this.xrTableCell13.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[BIRTHDATE]")});
            this.xrTableCell13.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableCell13.ForeColor = System.Drawing.Color.Black;
            this.xrTableCell13.Name = "xrTableCell13";
            this.xrTableCell13.StylePriority.UseBorders = false;
            this.xrTableCell13.StylePriority.UseFont = false;
            this.xrTableCell13.StylePriority.UseForeColor = false;
            this.xrTableCell13.StylePriority.UseTextAlignment = false;
            this.xrTableCell13.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.xrTableCell13.TextFormatString = "{0:d MMM yyyy}";
            this.xrTableCell13.Weight = 8.1587329286026637D;
            // 
            // xrTableCell14
            // 
            this.xrTableCell14.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrTableCell14.CanGrow = false;
            this.xrTableCell14.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[CITIZENSHIP]")});
            this.xrTableCell14.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableCell14.ForeColor = System.Drawing.Color.Black;
            this.xrTableCell14.Name = "xrTableCell14";
            this.xrTableCell14.StylePriority.UseBorders = false;
            this.xrTableCell14.StylePriority.UseFont = false;
            this.xrTableCell14.StylePriority.UseForeColor = false;
            this.xrTableCell14.StylePriority.UseTextAlignment = false;
            this.xrTableCell14.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.xrTableCell14.Weight = 3.9182761876483436D;
            // 
            // xrTableCell16
            // 
            this.xrTableCell16.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrTableCell16.CanGrow = false;
            this.xrTableCell16.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[PASSPORT_NO]")});
            this.xrTableCell16.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableCell16.ForeColor = System.Drawing.Color.Black;
            this.xrTableCell16.Name = "xrTableCell16";
            this.xrTableCell16.StylePriority.UseBorders = false;
            this.xrTableCell16.StylePriority.UseFont = false;
            this.xrTableCell16.StylePriority.UseForeColor = false;
            this.xrTableCell16.StylePriority.UseTextAlignment = false;
            this.xrTableCell16.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.xrTableCell16.Weight = 9.4751802652221553D;
            // 
            // xrTableCell2
            // 
            this.xrTableCell2.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrTableCell2.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[DERO_TYPE]")});
            this.xrTableCell2.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableCell2.ForeColor = System.Drawing.Color.Black;
            this.xrTableCell2.Multiline = true;
            this.xrTableCell2.Name = "xrTableCell2";
            this.xrTableCell2.StylePriority.UseBorders = false;
            this.xrTableCell2.StylePriority.UseFont = false;
            this.xrTableCell2.StylePriority.UseForeColor = false;
            this.xrTableCell2.StylePriority.UseTextAlignment = false;
            this.xrTableCell2.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.xrTableCell2.Weight = 6.4263491802595167D;
            // 
            // xrTableCell18
            // 
            this.xrTableCell18.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrTableCell18.CanGrow = false;
            this.xrTableCell18.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[ORD_REF_NO]")});
            this.xrTableCell18.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableCell18.ForeColor = System.Drawing.Color.Black;
            this.xrTableCell18.Name = "xrTableCell18";
            this.xrTableCell18.StylePriority.UseBorders = false;
            this.xrTableCell18.StylePriority.UseFont = false;
            this.xrTableCell18.StylePriority.UseForeColor = false;
            this.xrTableCell18.StylePriority.UseTextAlignment = false;
            this.xrTableCell18.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.xrTableCell18.Weight = 15.062927262568712D;
            // 
            // xrTableCell20
            // 
            this.xrTableCell20.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrTableCell20.CanGrow = false;
            this.xrTableCell20.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[derotypes]")});
            this.xrTableCell20.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableCell20.ForeColor = System.Drawing.Color.Black;
            this.xrTableCell20.Name = "xrTableCell20";
            this.xrTableCell20.StylePriority.UseBorders = false;
            this.xrTableCell20.StylePriority.UseFont = false;
            this.xrTableCell20.StylePriority.UseForeColor = false;
            this.xrTableCell20.StylePriority.UseTextAlignment = false;
            this.xrTableCell20.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.xrTableCell20.Weight = 5.6160312647265753D;
            // 
            // xrTableCell21
            // 
            this.xrTableCell21.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrTableCell21.CanGrow = false;
            this.xrTableCell21.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[DATE_ENT]")});
            this.xrTableCell21.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableCell21.ForeColor = System.Drawing.Color.Black;
            this.xrTableCell21.Name = "xrTableCell21";
            this.xrTableCell21.StylePriority.UseBorders = false;
            this.xrTableCell21.StylePriority.UseFont = false;
            this.xrTableCell21.StylePriority.UseForeColor = false;
            this.xrTableCell21.StylePriority.UseTextAlignment = false;
            this.xrTableCell21.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.xrTableCell21.TextFormatString = "{0:d MMM yyyy}";
            this.xrTableCell21.Weight = 9.5148650777349584D;
            // 
            // xrTableCell22
            // 
            this.xrTableCell22.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrTableCell22.CanGrow = false;
            this.xrTableCell22.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[ORD_DATE]")});
            this.xrTableCell22.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableCell22.ForeColor = System.Drawing.Color.Black;
            this.xrTableCell22.Name = "xrTableCell22";
            this.xrTableCell22.StylePriority.UseBorders = false;
            this.xrTableCell22.StylePriority.UseFont = false;
            this.xrTableCell22.StylePriority.UseForeColor = false;
            this.xrTableCell22.StylePriority.UseTextAlignment = false;
            this.xrTableCell22.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.xrTableCell22.TextFormatString = "{0:d MMM yyyy}";
            this.xrTableCell22.Weight = 7.7156416785692157D;
            // 
            // xrTableCell24
            // 
            this.xrTableCell24.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrTableCell24.CanGrow = false;
            this.xrTableCell24.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[CASE_DESC]")});
            this.xrTableCell24.Font = new DevExpress.Drawing.DXFont("Arial", 8F, DevExpress.Drawing.DXFontStyle.Bold);
            this.xrTableCell24.ForeColor = System.Drawing.Color.Black;
            this.xrTableCell24.Name = "xrTableCell24";
            this.xrTableCell24.StylePriority.UseBorders = false;
            this.xrTableCell24.StylePriority.UseFont = false;
            this.xrTableCell24.StylePriority.UseForeColor = false;
            this.xrTableCell24.StylePriority.UseTextAlignment = false;
            this.xrTableCell24.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            this.xrTableCell24.Weight = 13.392054130879695D;
            // 
            // XrLabel46
            // 
            this.XrLabel46.Font = new DevExpress.Drawing.DXFont("Times New Roman", 9.75F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel46.LocationFloat = new DevExpress.Utils.PointFloat(761.4584F, 32F);
            this.XrLabel46.Multiline = true;
            this.XrLabel46.Name = "XrLabel46";
            this.XrLabel46.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel46.SizeF = new System.Drawing.SizeF(484.8014F, 78.16666F);
            this.XrLabel46.StylePriority.UseFont = false;
            this.XrLabel46.Text = resources.GetString("XrLabel46.Text");
            // 
            // XrLabel47
            // 
            this.XrLabel47.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel47.LocationFloat = new DevExpress.Utils.PointFloat(35.29174F, 65.66668F);
            this.XrLabel47.Name = "XrLabel47";
            this.XrLabel47.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel47.SizeF = new System.Drawing.SizeF(118.3543F, 23F);
            this.XrLabel47.StylePriority.UseFont = false;
            this.XrLabel47.StylePriority.UseTextAlignment = false;
            this.XrLabel47.Text = "Date & Time";
            this.XrLabel47.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            // 
            // XrLabel49
            // 
            this.XrLabel49.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel49.LocationFloat = new DevExpress.Utils.PointFloat(35.29167F, 42.66634F);
            this.XrLabel49.Name = "XrLabel49";
            this.XrLabel49.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel49.SizeF = new System.Drawing.SizeF(118.3542F, 22.99997F);
            this.XrLabel49.StylePriority.UseFont = false;
            this.XrLabel49.StylePriority.UseTextAlignment = false;
            this.XrLabel49.Text = "Verified by";
            this.XrLabel49.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            // 
            // xrLabel6
            // 
            this.xrLabel6.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.xrLabel6.LocationFloat = new DevExpress.Utils.PointFloat(153.646F, 65.66668F);
            this.xrLabel6.Name = "xrLabel6";
            this.xrLabel6.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.xrLabel6.SizeF = new System.Drawing.SizeF(10.02083F, 23F);
            this.xrLabel6.StylePriority.UseFont = false;
            this.xrLabel6.StylePriority.UseTextAlignment = false;
            this.xrLabel6.Text = ":";
            this.xrLabel6.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            // 
            // xrLabel5
            // 
            this.xrLabel5.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.xrLabel5.LocationFloat = new DevExpress.Utils.PointFloat(153.646F, 42.66634F);
            this.xrLabel5.Name = "xrLabel5";
            this.xrLabel5.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.xrLabel5.SizeF = new System.Drawing.SizeF(10.02086F, 22.99997F);
            this.xrLabel5.StylePriority.UseFont = false;
            this.xrLabel5.StylePriority.UseTextAlignment = false;
            this.xrLabel5.Text = ":";
            this.xrLabel5.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            // 
            // dateverified
            // 
            this.dateverified.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.dateverified.LocationFloat = new DevExpress.Utils.PointFloat(163.6669F, 65.66668F);
            this.dateverified.Name = "dateverified";
            this.dateverified.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.dateverified.SizeF = new System.Drawing.SizeF(349.6042F, 23F);
            this.dateverified.StylePriority.UseFont = false;
            this.dateverified.StylePriority.UseTextAlignment = false;
            this.dateverified.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            // 
            // verified_by
            // 
            this.verified_by.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.verified_by.LocationFloat = new DevExpress.Utils.PointFloat(163.6669F, 42.66673F);
            this.verified_by.Name = "verified_by";
            this.verified_by.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.verified_by.SizeF = new System.Drawing.SizeF(349.6042F, 22.99997F);
            this.verified_by.StylePriority.UseFont = false;
            this.verified_by.StylePriority.UseTextAlignment = false;
            this.verified_by.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            // 
            // ReportFooter
            // 
            this.ReportFooter.Controls.AddRange(new DevExpress.XtraReports.UI.XRControl[] {
            this.derocount,
            this.XrLabel47,
            this.XrLabel49,
            this.xrLabel6,
            this.xrLabel5,
            this.dateverified,
            this.verified_by,
            this.XrLabel46});
            this.ReportFooter.HeightF = 111.1666F;
            this.ReportFooter.Name = "ReportFooter";
            // 
            // derocount
            // 
            this.derocount.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.derocount.LocationFloat = new DevExpress.Utils.PointFloat(0F, 0F);
            this.derocount.Name = "derocount";
            this.derocount.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.derocount.SizeF = new System.Drawing.SizeF(1300F, 22.99997F);
            this.derocount.StylePriority.UseFont = false;
            this.derocount.StylePriority.UseTextAlignment = false;
            this.derocount.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            // 
            // PageFooter
            // 
            this.PageFooter.Controls.AddRange(new DevExpress.XtraReports.UI.XRControl[] {
            this.xrPageInfo1});
            this.PageFooter.HeightF = 20.24969F;
            this.PageFooter.Name = "PageFooter";
            // 
            // xrPageInfo1
            // 
            this.xrPageInfo1.Font = new DevExpress.Drawing.DXFont("Calibri", 10F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.xrPageInfo1.LocationFloat = new DevExpress.Utils.PointFloat(0F, 0F);
            this.xrPageInfo1.Name = "xrPageInfo1";
            this.xrPageInfo1.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.xrPageInfo1.SizeF = new System.Drawing.SizeF(1300F, 20F);
            this.xrPageInfo1.StylePriority.UseFont = false;
            this.xrPageInfo1.StylePriority.UseTextAlignment = false;
            this.xrPageInfo1.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            // 
            // objectDataSource1
            // 
            this.objectDataSource1.DataSource = typeof(BIIS_PORTAL.cqss.class_dero);
            this.objectDataSource1.Name = "objectDataSource1";
            // 
            // Dero_Report
            // 
            this.Bands.AddRange(new DevExpress.XtraReports.UI.Band[] {
            this.TopMargin,
            this.BottomMargin,
            this.Detail,
            this.ReportHeader,
            this.DetailReport,
            this.ReportFooter,
            this.PageFooter});
            this.ComponentStorage.AddRange(new System.ComponentModel.IComponent[] {
            this.objectDataSource1});
            this.Font = new DevExpress.Drawing.DXFont("Arial", 9.75F);
            this.Landscape = true;
            this.Margins = new DevExpress.Drawing.DXMargins(50, 50, 0, 50);
            this.PageHeight = 850;
            this.PageWidth = 1400;
            this.PaperKind = DevExpress.Drawing.Printing.DXPaperKind.Legal;
            this.Version = "18.2";
            this.Watermark.Font = new DevExpress.Drawing.DXFont("Tahoma", 55.2F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.Watermark.Image = ((System.Drawing.Image)(resources.GetObject("Dero_Report.Watermark.Image")));
            this.Watermark.ImageTiling = true;
            this.Watermark.ImageTransparency = 245;
            this.Watermark.ShowBehind = false;
            this.Watermark.Text = "BUREAU OF IMMIGRATION";
            this.Watermark.TextDirection = DevExpress.XtraPrinting.Drawing.DirectionMode.Horizontal;
            this.Watermark.TextTransparency = 190;
            ((System.ComponentModel.ISupportInitialize)(this.XrTable1)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.xrdero)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.objectDataSource1)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this)).EndInit();

    }

    #endregion
}
