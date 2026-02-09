using System;
using System.Drawing;
using System.Collections;
using System.ComponentModel;
using DevExpress.XtraReports.UI;

/// <summary>
/// Summary description for Travel_image
/// </summary>
public class Travel_image : DevExpress.XtraReports.UI.XtraReport
{
    private TopMarginBand TopMargin;
    private BottomMarginBand BottomMargin;
    public DetailBand Detail;
    private ReportHeaderBand ReportHeader;
    internal XRLabel XrLabel83;
    private DetailReportBand DetailReport;
    public DetailBand Detail1;
    private XRPictureBox xrPictureBox3;
    public XRPictureBox xrPictureBox4;
    public DevExpress.DataAccess.ObjectBinding.ObjectDataSource objectDataSource1;
    public XRPictureBox xrPictureBox2;
    public DevExpress.DataAccess.ObjectBinding.ObjectDataSource objectDataSource2;
    private DetailReportBand DetailReport1;
    private DetailBand Detail2;
    internal XRLabel XrLabel32;
    internal XRLabel XrLabel31;
    internal XRLabel XrLabel12;
    internal XRLabel XrLabel13;
    internal XRLabel XrLabel14;
    internal XRLabel XrLabel26;
    internal XRLabel XrLabel27;
    internal XRLabel XrLabel28;
    internal XRLabel XrLabel1;
    internal XRLabel XrLabel5;
    internal XRLabel XrLabel6;
    internal XRLabel XrLabel7;
    internal XRLabel XrLabel8;
    internal XRLabel XrLabel9;
    internal XRLabel XrLabel10;
    internal XRLabel XrLabel11;
    internal XRLabel XrLabel15;
    internal XRLabel XrLabel16;
    internal XRLabel XrLabel18;
    internal XRLabel XrLabel19;
    internal XRLabel XrLabel20;
    internal XRLabel XrLabel21;
    internal XRLabel XrLabel22;
    internal XRLabel XrLabel23;
    internal XRLabel XrLabel24;
    internal XRLabel XrLabel25;
    internal XRLabel XrLabel29;
    internal XRLabel XrLabel30;
    internal XRLabel AUTH_STAY;
    internal XRLabel immig_stat;
    internal XRLabel action_taken;
    internal XRLabel t_remarks;
    internal XRLabel t_fullname;
    internal XRLabel t_citz;
    internal XRLabel t_bdate;
    internal XRLabel t_gender;
    internal XRLabel t_passport;
    internal XRLabel travel_date;
    internal XRLabel travel_type;
    internal XRLabel flight_no;
    internal XRLabel t_officer;
    internal XRLabel t_port;
    internal XRLabel XrLabel46;
    internal XRLabel t_print_date;
    internal XRLabel XrLabel48;
    internal XRLabel XrLabel47;
    private PageFooterBand PageFooter;
    private XRPageInfo xrPageInfo1;
    internal XRLabel xrLabel17;
    internal XRLabel lbl_image_purpose;
    internal XRLabel xrLabel2;
    internal XRLabel lbl_image_remarks;
    private XRLabel xrLabel3;
    internal XRLabel XrLabel49;
    internal XRLabel XrLabel50;
    internal XRLabel t_verifier;

    /// <summary>
    /// Required designer variable.
    /// </summary>
    private System.ComponentModel.IContainer components = null;

    public Travel_image()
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
            System.ComponentModel.ComponentResourceManager resources = new System.ComponentModel.ComponentResourceManager(typeof(Travel_image));
            this.TopMargin = new DevExpress.XtraReports.UI.TopMarginBand();
            this.BottomMargin = new DevExpress.XtraReports.UI.BottomMarginBand();
            this.Detail = new DevExpress.XtraReports.UI.DetailBand();
            this.ReportHeader = new DevExpress.XtraReports.UI.ReportHeaderBand();
            this.XrLabel83 = new DevExpress.XtraReports.UI.XRLabel();
            this.DetailReport = new DevExpress.XtraReports.UI.DetailReportBand();
            this.Detail1 = new DevExpress.XtraReports.UI.DetailBand();
            this.XrLabel47 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel48 = new DevExpress.XtraReports.UI.XRLabel();
            this.t_print_date = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel49 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel50 = new DevExpress.XtraReports.UI.XRLabel();
            this.t_verifier = new DevExpress.XtraReports.UI.XRLabel();
            this.xrLabel3 = new DevExpress.XtraReports.UI.XRLabel();
            this.xrPictureBox2 = new DevExpress.XtraReports.UI.XRPictureBox();
            this.xrPictureBox3 = new DevExpress.XtraReports.UI.XRPictureBox();
            this.xrPictureBox4 = new DevExpress.XtraReports.UI.XRPictureBox();
            this.DetailReport1 = new DevExpress.XtraReports.UI.DetailReportBand();
            this.Detail2 = new DevExpress.XtraReports.UI.DetailBand();
            this.lbl_image_remarks = new DevExpress.XtraReports.UI.XRLabel();
            this.xrLabel2 = new DevExpress.XtraReports.UI.XRLabel();
            this.xrLabel17 = new DevExpress.XtraReports.UI.XRLabel();
            this.lbl_image_purpose = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel32 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel31 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel12 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel13 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel14 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel26 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel27 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel28 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel1 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel5 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel6 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel7 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel8 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel9 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel10 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel11 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel15 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel16 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel18 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel19 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel20 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel21 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel22 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel23 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel24 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel25 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel29 = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel30 = new DevExpress.XtraReports.UI.XRLabel();
            this.AUTH_STAY = new DevExpress.XtraReports.UI.XRLabel();
            this.immig_stat = new DevExpress.XtraReports.UI.XRLabel();
            this.action_taken = new DevExpress.XtraReports.UI.XRLabel();
            this.t_remarks = new DevExpress.XtraReports.UI.XRLabel();
            this.t_fullname = new DevExpress.XtraReports.UI.XRLabel();
            this.t_citz = new DevExpress.XtraReports.UI.XRLabel();
            this.t_bdate = new DevExpress.XtraReports.UI.XRLabel();
            this.t_gender = new DevExpress.XtraReports.UI.XRLabel();
            this.t_passport = new DevExpress.XtraReports.UI.XRLabel();
            this.travel_date = new DevExpress.XtraReports.UI.XRLabel();
            this.travel_type = new DevExpress.XtraReports.UI.XRLabel();
            this.flight_no = new DevExpress.XtraReports.UI.XRLabel();
            this.t_officer = new DevExpress.XtraReports.UI.XRLabel();
            this.t_port = new DevExpress.XtraReports.UI.XRLabel();
            this.XrLabel46 = new DevExpress.XtraReports.UI.XRLabel();
            this.PageFooter = new DevExpress.XtraReports.UI.PageFooterBand();
            this.xrPageInfo1 = new DevExpress.XtraReports.UI.XRPageInfo();
            this.objectDataSource2 = new DevExpress.DataAccess.ObjectBinding.ObjectDataSource(this.components);
            this.objectDataSource1 = new DevExpress.DataAccess.ObjectBinding.ObjectDataSource(this.components);
            ((System.ComponentModel.ISupportInitialize)(this.objectDataSource2)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.objectDataSource1)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this)).BeginInit();
            // 
            // TopMargin
            // 
            this.TopMargin.HeightF = 50F;
            this.TopMargin.Name = "TopMargin";
            // 
            // BottomMargin
            // 
            this.BottomMargin.HeightF = 50F;
            this.BottomMargin.Name = "BottomMargin";
            // 
            // Detail
            // 
            this.Detail.HeightF = 0.1249949F;
            this.Detail.Name = "Detail";
            // 
            // ReportHeader
            // 
            this.ReportHeader.Controls.AddRange(new DevExpress.XtraReports.UI.XRControl[] {
            this.XrLabel83});
            this.ReportHeader.HeightF = 54.66667F;
            this.ReportHeader.Name = "ReportHeader";
            // 
            // XrLabel83
            // 
            this.XrLabel83.Font = new DevExpress.Drawing.DXFont("Book Antiqua", 18F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel83.LocationFloat = new DevExpress.Utils.PointFloat(0F, 10F);
            this.XrLabel83.Multiline = true;
            this.XrLabel83.Name = "XrLabel83";
            this.XrLabel83.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel83.SizeF = new System.Drawing.SizeF(750F, 33.33333F);
            this.XrLabel83.StylePriority.UseFont = false;
            this.XrLabel83.StylePriority.UseTextAlignment = false;
            this.XrLabel83.Text = "UNIFIED INFORMATION SYSTEM";
            this.XrLabel83.TextAlignment = DevExpress.XtraPrinting.TextAlignment.TopCenter;
            // 
            // DetailReport
            // 
            this.DetailReport.Bands.AddRange(new DevExpress.XtraReports.UI.Band[] {
            this.Detail1});
            this.DetailReport.DataSource = this.objectDataSource2;
            this.DetailReport.Level = 0;
            this.DetailReport.Name = "DetailReport";
            // 
            // Detail1
            // 
            this.Detail1.Controls.AddRange(new DevExpress.XtraReports.UI.XRControl[] {
            this.XrLabel47,
            this.XrLabel48,
            this.t_print_date,
            this.XrLabel49,
            this.XrLabel50,
            this.t_verifier,
            this.xrLabel3,
            this.xrPictureBox2,
            this.xrPictureBox3,
            this.xrPictureBox4});
            this.Detail1.HeightF = 358.3803F;
            this.Detail1.Name = "Detail1";
            // 
            // XrLabel47
            // 
            this.XrLabel47.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel47.LocationFloat = new DevExpress.Utils.PointFloat(2F, 56.00018F);
            this.XrLabel47.Name = "XrLabel47";
            this.XrLabel47.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel47.SizeF = new System.Drawing.SizeF(145.3544F, 22.99997F);
            this.XrLabel47.StylePriority.UseFont = false;
            this.XrLabel47.StylePriority.UseTextAlignment = false;
            this.XrLabel47.Text = "Date & Time";
            this.XrLabel47.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            // 
            // XrLabel48
            // 
            this.XrLabel48.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel48.LocationFloat = new DevExpress.Utils.PointFloat(148.1876F, 55.99977F);
            this.XrLabel48.Name = "XrLabel48";
            this.XrLabel48.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel48.SizeF = new System.Drawing.SizeF(15.625F, 22.99997F);
            this.XrLabel48.StylePriority.UseFont = false;
            this.XrLabel48.Text = ":";
            // 
            // t_print_date
            // 
            this.t_print_date.CanShrink = true;
            this.t_print_date.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.t_print_date.LocationFloat = new DevExpress.Utils.PointFloat(163.8128F, 55.99997F);
            this.t_print_date.Name = "t_print_date";
            this.t_print_date.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.t_print_date.SizeF = new System.Drawing.SizeF(576.1871F, 23.00003F);
            this.t_print_date.StylePriority.UseFont = false;
            this.t_print_date.StylePriority.UseTextAlignment = false;
            this.t_print_date.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            // 
            // XrLabel49
            // 
            this.XrLabel49.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel49.LocationFloat = new DevExpress.Utils.PointFloat(1.83309F, 30.99998F);
            this.XrLabel49.Name = "XrLabel49";
            this.XrLabel49.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel49.SizeF = new System.Drawing.SizeF(145.3544F, 22.99994F);
            this.XrLabel49.StylePriority.UseFont = false;
            this.XrLabel49.StylePriority.UseTextAlignment = false;
            this.XrLabel49.Text = "Verified by";
            this.XrLabel49.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            // 
            // XrLabel50
            // 
            this.XrLabel50.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel50.LocationFloat = new DevExpress.Utils.PointFloat(147.1875F, 30.99998F);
            this.XrLabel50.Name = "XrLabel50";
            this.XrLabel50.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel50.SizeF = new System.Drawing.SizeF(15.625F, 22.99994F);
            this.XrLabel50.StylePriority.UseFont = false;
            this.XrLabel50.Text = ":";
            // 
            // t_verifier
            // 
            this.t_verifier.CanShrink = true;
            this.t_verifier.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.t_verifier.LocationFloat = new DevExpress.Utils.PointFloat(163.8127F, 30.99998F);
            this.t_verifier.Name = "t_verifier";
            this.t_verifier.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.t_verifier.SizeF = new System.Drawing.SizeF(576.1871F, 22.99994F);
            this.t_verifier.StylePriority.UseFont = false;
            this.t_verifier.StylePriority.UseTextAlignment = false;
            this.t_verifier.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            // 
            // xrLabel3
            // 
            this.xrLabel3.Font = new DevExpress.Drawing.DXFont("Times New Roman", 16.2F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.xrLabel3.LocationFloat = new DevExpress.Utils.PointFloat(0F, 0F);
            this.xrLabel3.Multiline = true;
            this.xrLabel3.Name = "xrLabel3";
            this.xrLabel3.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.xrLabel3.SizeF = new System.Drawing.SizeF(750F, 23F);
            this.xrLabel3.StylePriority.UseFont = false;
            this.xrLabel3.StylePriority.UseTextAlignment = false;
            this.xrLabel3.Text = "SINGLE TRAVEL RECORD";
            this.xrLabel3.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            // 
            // xrPictureBox2
            // 
            this.xrPictureBox2.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrPictureBox2.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "ImageSource", "[BIOPAGE]")});
            this.xrPictureBox2.ImageAlignment = DevExpress.XtraPrinting.ImageAlignment.MiddleCenter;
            this.xrPictureBox2.ImageSource = new DevExpress.XtraPrinting.Drawing.ImageSource("img", resources.GetString("xrPictureBox2.ImageSource"));
            this.xrPictureBox2.LocationFloat = new DevExpress.Utils.PointFloat(10.00006F, 80.99999F);
            this.xrPictureBox2.Name = "xrPictureBox2";
            this.xrPictureBox2.SizeF = new System.Drawing.SizeF(402.7777F, 272.5053F);
            this.xrPictureBox2.Sizing = DevExpress.XtraPrinting.ImageSizeMode.Squeeze;
            this.xrPictureBox2.StylePriority.UseBorders = false;
            // 
            // xrPictureBox3
            // 
            this.xrPictureBox3.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrPictureBox3.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "ImageSource", "[FACIAL2]")});
            this.xrPictureBox3.ImageAlignment = DevExpress.XtraPrinting.ImageAlignment.MiddleCenter;
            this.xrPictureBox3.ImageSource = new DevExpress.XtraPrinting.Drawing.ImageSource("img", resources.GetString("xrPictureBox3.ImageSource"));
            this.xrPictureBox3.LocationFloat = new DevExpress.Utils.PointFloat(424.7918F, 154.125F);
            this.xrPictureBox3.Name = "xrPictureBox3";
            this.xrPictureBox3.SizeF = new System.Drawing.SizeF(153.125F, 129.2499F);
            this.xrPictureBox3.Sizing = DevExpress.XtraPrinting.ImageSizeMode.Squeeze;
            this.xrPictureBox3.StylePriority.UseBorders = false;
            // 
            // xrPictureBox4
            // 
            this.xrPictureBox4.Borders = DevExpress.XtraPrinting.BorderSide.None;
            this.xrPictureBox4.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "ImageSource", "[FINGERPRINT]")});
            this.xrPictureBox4.ImageAlignment = DevExpress.XtraPrinting.ImageAlignment.MiddleCenter;
            this.xrPictureBox4.ImageSource = new DevExpress.XtraPrinting.Drawing.ImageSource("img", resources.GetString("xrPictureBox4.ImageSource"));
            this.xrPictureBox4.LocationFloat = new DevExpress.Utils.PointFloat(593.2084F, 154.125F);
            this.xrPictureBox4.Name = "xrPictureBox4";
            this.xrPictureBox4.SizeF = new System.Drawing.SizeF(144.7916F, 129.2499F);
            this.xrPictureBox4.Sizing = DevExpress.XtraPrinting.ImageSizeMode.Squeeze;
            this.xrPictureBox4.StylePriority.UseBorders = false;
            // 
            // DetailReport1
            // 
            this.DetailReport1.Bands.AddRange(new DevExpress.XtraReports.UI.Band[] {
            this.Detail2});
            this.DetailReport1.DataSource = this.objectDataSource1;
            this.DetailReport1.Level = 1;
            this.DetailReport1.Name = "DetailReport1";
            // 
            // Detail2
            // 
            this.Detail2.Controls.AddRange(new DevExpress.XtraReports.UI.XRControl[] {
            this.lbl_image_remarks,
            this.xrLabel2,
            this.xrLabel17,
            this.lbl_image_purpose,
            this.XrLabel32,
            this.XrLabel31,
            this.XrLabel12,
            this.XrLabel13,
            this.XrLabel14,
            this.XrLabel26,
            this.XrLabel27,
            this.XrLabel28,
            this.XrLabel1,
            this.XrLabel5,
            this.XrLabel6,
            this.XrLabel7,
            this.XrLabel8,
            this.XrLabel9,
            this.XrLabel10,
            this.XrLabel11,
            this.XrLabel15,
            this.XrLabel16,
            this.XrLabel18,
            this.XrLabel19,
            this.XrLabel20,
            this.XrLabel21,
            this.XrLabel22,
            this.XrLabel23,
            this.XrLabel24,
            this.XrLabel25,
            this.XrLabel29,
            this.XrLabel30,
            this.AUTH_STAY,
            this.immig_stat,
            this.action_taken,
            this.t_remarks,
            this.t_fullname,
            this.t_citz,
            this.t_bdate,
            this.t_gender,
            this.t_passport,
            this.travel_date,
            this.travel_type,
            this.flight_no,
            this.t_officer,
            this.t_port,
            this.XrLabel46});
            this.Detail2.HeightF = 487.3657F;
            this.Detail2.Name = "Detail2";
            // 
            // lbl_image_remarks
            // 
            this.lbl_image_remarks.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.lbl_image_remarks.LocationFloat = new DevExpress.Utils.PointFloat(164.8129F, 464.0835F);
            this.lbl_image_remarks.Name = "lbl_image_remarks";
            this.lbl_image_remarks.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.lbl_image_remarks.SizeF = new System.Drawing.SizeF(576.1871F, 23F);
            this.lbl_image_remarks.StylePriority.UseFont = false;
            this.lbl_image_remarks.StylePriority.UseTextAlignment = false;
            this.lbl_image_remarks.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            this.lbl_image_remarks.Visible = false;
            // 
            // xrLabel2
            // 
            this.xrLabel2.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.xrLabel2.LocationFloat = new DevExpress.Utils.PointFloat(2.833559F, 441.0838F);
            this.xrLabel2.Name = "xrLabel2";
            this.xrLabel2.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.xrLabel2.SizeF = new System.Drawing.SizeF(145.3544F, 23F);
            this.xrLabel2.StylePriority.UseFont = false;
            this.xrLabel2.StylePriority.UseTextAlignment = false;
            this.xrLabel2.Text = "Purpose of Printing";
            this.xrLabel2.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            this.xrLabel2.Visible = false;
            // 
            // xrLabel17
            // 
            this.xrLabel17.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.xrLabel17.LocationFloat = new DevExpress.Utils.PointFloat(148.1879F, 441.0835F);
            this.xrLabel17.Name = "xrLabel17";
            this.xrLabel17.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.xrLabel17.SizeF = new System.Drawing.SizeF(15.625F, 23F);
            this.xrLabel17.StylePriority.UseFont = false;
            this.xrLabel17.Text = ":";
            this.xrLabel17.Visible = false;
            // 
            // lbl_image_purpose
            // 
            this.lbl_image_purpose.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.lbl_image_purpose.LocationFloat = new DevExpress.Utils.PointFloat(164.8129F, 441.0835F);
            this.lbl_image_purpose.Name = "lbl_image_purpose";
            this.lbl_image_purpose.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.lbl_image_purpose.SizeF = new System.Drawing.SizeF(576.1871F, 23F);
            this.lbl_image_purpose.StylePriority.UseFont = false;
            this.lbl_image_purpose.StylePriority.UseTextAlignment = false;
            this.lbl_image_purpose.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleLeft;
            this.lbl_image_purpose.Visible = false;
            // 
            // XrLabel32
            // 
            this.XrLabel32.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel32.LocationFloat = new DevExpress.Utils.PointFloat(9.999895F, 227.6668F);
            this.XrLabel32.Name = "XrLabel32";
            this.XrLabel32.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel32.SizeF = new System.Drawing.SizeF(178.667F, 23.00002F);
            this.XrLabel32.StylePriority.UseFont = false;
            this.XrLabel32.Text = "AUTHORIZED STAY";
            // 
            // XrLabel31
            // 
            this.XrLabel31.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel31.LocationFloat = new DevExpress.Utils.PointFloat(188.6669F, 227.6668F);
            this.XrLabel31.Name = "XrLabel31";
            this.XrLabel31.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel31.SizeF = new System.Drawing.SizeF(13.66687F, 23.00001F);
            this.XrLabel31.StylePriority.UseFont = false;
            this.XrLabel31.Text = ":";
            // 
            // XrLabel12
            // 
            this.XrLabel12.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel12.LocationFloat = new DevExpress.Utils.PointFloat(9.999895F, 204.6668F);
            this.XrLabel12.Name = "XrLabel12";
            this.XrLabel12.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel12.SizeF = new System.Drawing.SizeF(178.667F, 23.00002F);
            this.XrLabel12.StylePriority.UseFont = false;
            this.XrLabel12.Text = "IMMIG STATUS";
            // 
            // XrLabel13
            // 
            this.XrLabel13.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel13.LocationFloat = new DevExpress.Utils.PointFloat(10.00001F, 250.6668F);
            this.XrLabel13.Name = "XrLabel13";
            this.XrLabel13.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel13.SizeF = new System.Drawing.SizeF(178.6669F, 23F);
            this.XrLabel13.StylePriority.UseFont = false;
            this.XrLabel13.Text = "ACTION TAKEN";
            // 
            // XrLabel14
            // 
            this.XrLabel14.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel14.LocationFloat = new DevExpress.Utils.PointFloat(10.00001F, 273.6668F);
            this.XrLabel14.Name = "XrLabel14";
            this.XrLabel14.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel14.SizeF = new System.Drawing.SizeF(178.6669F, 23.00003F);
            this.XrLabel14.StylePriority.UseFont = false;
            this.XrLabel14.Text = "REMARKS";
            // 
            // XrLabel26
            // 
            this.XrLabel26.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel26.LocationFloat = new DevExpress.Utils.PointFloat(188.6668F, 204.6668F);
            this.XrLabel26.Name = "XrLabel26";
            this.XrLabel26.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel26.SizeF = new System.Drawing.SizeF(13.66687F, 23.00001F);
            this.XrLabel26.StylePriority.UseFont = false;
            this.XrLabel26.Text = ":";
            // 
            // XrLabel27
            // 
            this.XrLabel27.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel27.LocationFloat = new DevExpress.Utils.PointFloat(188.6668F, 250.6668F);
            this.XrLabel27.Name = "XrLabel27";
            this.XrLabel27.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel27.SizeF = new System.Drawing.SizeF(13.66687F, 23.00001F);
            this.XrLabel27.StylePriority.UseFont = false;
            this.XrLabel27.Text = ":";
            // 
            // XrLabel28
            // 
            this.XrLabel28.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel28.LocationFloat = new DevExpress.Utils.PointFloat(188.6668F, 273.6668F);
            this.XrLabel28.Name = "XrLabel28";
            this.XrLabel28.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel28.SizeF = new System.Drawing.SizeF(13.66687F, 22.99998F);
            this.XrLabel28.StylePriority.UseFont = false;
            this.XrLabel28.Text = ":";
            // 
            // XrLabel1
            // 
            this.XrLabel1.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel1.LocationFloat = new DevExpress.Utils.PointFloat(10.00001F, 9.155273E-05F);
            this.XrLabel1.Name = "XrLabel1";
            this.XrLabel1.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel1.SizeF = new System.Drawing.SizeF(178.6669F, 23F);
            this.XrLabel1.StylePriority.UseFont = false;
            this.XrLabel1.Text = "SUBJECT";
            // 
            // XrLabel5
            // 
            this.XrLabel5.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel5.LocationFloat = new DevExpress.Utils.PointFloat(10.00001F, 23.00009F);
            this.XrLabel5.Name = "XrLabel5";
            this.XrLabel5.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel5.SizeF = new System.Drawing.SizeF(178.6669F, 23F);
            this.XrLabel5.StylePriority.UseFont = false;
            this.XrLabel5.Text = "CITIZENSHIP";
            // 
            // XrLabel6
            // 
            this.XrLabel6.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel6.LocationFloat = new DevExpress.Utils.PointFloat(10.00001F, 46.00009F);
            this.XrLabel6.Name = "XrLabel6";
            this.XrLabel6.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel6.SizeF = new System.Drawing.SizeF(178.6669F, 23F);
            this.XrLabel6.StylePriority.UseFont = false;
            this.XrLabel6.Text = "BIRTHDATE";
            // 
            // XrLabel7
            // 
            this.XrLabel7.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel7.LocationFloat = new DevExpress.Utils.PointFloat(10.00001F, 92.00009F);
            this.XrLabel7.Name = "XrLabel7";
            this.XrLabel7.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel7.SizeF = new System.Drawing.SizeF(178.6669F, 22.99998F);
            this.XrLabel7.StylePriority.UseFont = false;
            this.XrLabel7.Text = "PASSPORT NUMBER";
            // 
            // XrLabel8
            // 
            this.XrLabel8.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel8.LocationFloat = new DevExpress.Utils.PointFloat(10.00001F, 69.00018F);
            this.XrLabel8.Name = "XrLabel8";
            this.XrLabel8.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel8.SizeF = new System.Drawing.SizeF(178.6669F, 23.00001F);
            this.XrLabel8.StylePriority.UseFont = false;
            this.XrLabel8.Text = "GENDER";
            // 
            // XrLabel9
            // 
            this.XrLabel9.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel9.LocationFloat = new DevExpress.Utils.PointFloat(9.999943F, 115.0001F);
            this.XrLabel9.Name = "XrLabel9";
            this.XrLabel9.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel9.SizeF = new System.Drawing.SizeF(178.6669F, 23.00002F);
            this.XrLabel9.StylePriority.UseFont = false;
            this.XrLabel9.Text = "TRAVEL DATE";
            // 
            // XrLabel10
            // 
            this.XrLabel10.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel10.LocationFloat = new DevExpress.Utils.PointFloat(9.999895F, 138.0001F);
            this.XrLabel10.Name = "XrLabel10";
            this.XrLabel10.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel10.SizeF = new System.Drawing.SizeF(178.667F, 22.99998F);
            this.XrLabel10.StylePriority.UseFont = false;
            this.XrLabel10.Text = "TRAVEL TYPE";
            // 
            // XrLabel11
            // 
            this.XrLabel11.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel11.LocationFloat = new DevExpress.Utils.PointFloat(9.999943F, 181.6668F);
            this.XrLabel11.Name = "XrLabel11";
            this.XrLabel11.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel11.SizeF = new System.Drawing.SizeF(178.6669F, 23F);
            this.XrLabel11.StylePriority.UseFont = false;
            this.XrLabel11.Text = "FLIGHT NUMBER";
            // 
            // XrLabel15
            // 
            this.XrLabel15.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel15.LocationFloat = new DevExpress.Utils.PointFloat(10.00001F, 296.6667F);
            this.XrLabel15.Name = "XrLabel15";
            this.XrLabel15.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel15.SizeF = new System.Drawing.SizeF(178.6669F, 23F);
            this.XrLabel15.StylePriority.UseFont = false;
            this.XrLabel15.Text = "OFFICER";
            // 
            // XrLabel16
            // 
            this.XrLabel16.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel16.LocationFloat = new DevExpress.Utils.PointFloat(10.00001F, 319.6668F);
            this.XrLabel16.Name = "XrLabel16";
            this.XrLabel16.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel16.SizeF = new System.Drawing.SizeF(178.6669F, 23F);
            this.XrLabel16.StylePriority.UseFont = false;
            this.XrLabel16.Text = "PORT";
            // 
            // XrLabel18
            // 
            this.XrLabel18.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel18.LocationFloat = new DevExpress.Utils.PointFloat(188.6669F, 9.155273E-05F);
            this.XrLabel18.Name = "XrLabel18";
            this.XrLabel18.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel18.SizeF = new System.Drawing.SizeF(13.66687F, 23F);
            this.XrLabel18.StylePriority.UseFont = false;
            this.XrLabel18.Text = ":";
            // 
            // XrLabel19
            // 
            this.XrLabel19.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel19.LocationFloat = new DevExpress.Utils.PointFloat(188.6669F, 23.00009F);
            this.XrLabel19.Name = "XrLabel19";
            this.XrLabel19.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel19.SizeF = new System.Drawing.SizeF(13.66687F, 23F);
            this.XrLabel19.StylePriority.UseFont = false;
            this.XrLabel19.Text = ":";
            // 
            // XrLabel20
            // 
            this.XrLabel20.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel20.LocationFloat = new DevExpress.Utils.PointFloat(188.6669F, 46.00009F);
            this.XrLabel20.Name = "XrLabel20";
            this.XrLabel20.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel20.SizeF = new System.Drawing.SizeF(13.66687F, 23F);
            this.XrLabel20.StylePriority.UseFont = false;
            this.XrLabel20.Text = ":";
            // 
            // XrLabel21
            // 
            this.XrLabel21.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel21.LocationFloat = new DevExpress.Utils.PointFloat(188.6669F, 69.00009F);
            this.XrLabel21.Name = "XrLabel21";
            this.XrLabel21.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel21.SizeF = new System.Drawing.SizeF(13.66687F, 23F);
            this.XrLabel21.StylePriority.UseFont = false;
            this.XrLabel21.Text = ":";
            // 
            // XrLabel22
            // 
            this.XrLabel22.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel22.LocationFloat = new DevExpress.Utils.PointFloat(188.6669F, 92.00009F);
            this.XrLabel22.Name = "XrLabel22";
            this.XrLabel22.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel22.SizeF = new System.Drawing.SizeF(13.66687F, 23F);
            this.XrLabel22.StylePriority.UseFont = false;
            this.XrLabel22.Text = ":";
            // 
            // XrLabel23
            // 
            this.XrLabel23.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel23.LocationFloat = new DevExpress.Utils.PointFloat(188.6668F, 115.0001F);
            this.XrLabel23.Name = "XrLabel23";
            this.XrLabel23.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel23.SizeF = new System.Drawing.SizeF(13.66687F, 23.00002F);
            this.XrLabel23.StylePriority.UseFont = false;
            this.XrLabel23.Text = ":";
            // 
            // XrLabel24
            // 
            this.XrLabel24.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel24.LocationFloat = new DevExpress.Utils.PointFloat(188.6668F, 138.0001F);
            this.XrLabel24.Name = "XrLabel24";
            this.XrLabel24.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel24.SizeF = new System.Drawing.SizeF(13.66687F, 22.99998F);
            this.XrLabel24.StylePriority.UseFont = false;
            this.XrLabel24.Text = ":";
            // 
            // XrLabel25
            // 
            this.XrLabel25.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel25.LocationFloat = new DevExpress.Utils.PointFloat(188.6668F, 181.6668F);
            this.XrLabel25.Name = "XrLabel25";
            this.XrLabel25.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel25.SizeF = new System.Drawing.SizeF(13.66687F, 23F);
            this.XrLabel25.StylePriority.UseFont = false;
            this.XrLabel25.Text = ":";
            // 
            // XrLabel29
            // 
            this.XrLabel29.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel29.LocationFloat = new DevExpress.Utils.PointFloat(188.6668F, 296.6668F);
            this.XrLabel29.Name = "XrLabel29";
            this.XrLabel29.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel29.SizeF = new System.Drawing.SizeF(13.66687F, 23F);
            this.XrLabel29.StylePriority.UseFont = false;
            this.XrLabel29.Text = ":";
            // 
            // XrLabel30
            // 
            this.XrLabel30.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Bold, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel30.LocationFloat = new DevExpress.Utils.PointFloat(188.6668F, 319.6668F);
            this.XrLabel30.Name = "XrLabel30";
            this.XrLabel30.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel30.SizeF = new System.Drawing.SizeF(13.66687F, 23F);
            this.XrLabel30.StylePriority.UseFont = false;
            this.XrLabel30.Text = ":";
            // 
            // AUTH_STAY
            // 
            this.AUTH_STAY.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[PERIOD_OF_STAY]")});
            this.AUTH_STAY.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.AUTH_STAY.LocationFloat = new DevExpress.Utils.PointFloat(202.3337F, 227.6667F);
            this.AUTH_STAY.Name = "AUTH_STAY";
            this.AUTH_STAY.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.AUTH_STAY.SizeF = new System.Drawing.SizeF(537.6663F, 23.00006F);
            this.AUTH_STAY.StylePriority.UseFont = false;
            // 
            // immig_stat
            // 
            this.immig_stat.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[ADMIT_STATUS]")});
            this.immig_stat.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.immig_stat.LocationFloat = new DevExpress.Utils.PointFloat(202.3336F, 204.6668F);
            this.immig_stat.Name = "immig_stat";
            this.immig_stat.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.immig_stat.SizeF = new System.Drawing.SizeF(537.6663F, 23F);
            this.immig_stat.StylePriority.UseFont = false;
            // 
            // action_taken
            // 
            this.action_taken.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[PRIMARY_ACTION_TYPE]")});
            this.action_taken.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.action_taken.LocationFloat = new DevExpress.Utils.PointFloat(202.3336F, 250.6668F);
            this.action_taken.Name = "action_taken";
            this.action_taken.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.action_taken.SizeF = new System.Drawing.SizeF(537.6663F, 23F);
            this.action_taken.StylePriority.UseFont = false;
            // 
            // t_remarks
            // 
            this.t_remarks.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[PRIMARY_NOTES]")});
            this.t_remarks.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.t_remarks.LocationFloat = new DevExpress.Utils.PointFloat(202.3336F, 273.6667F);
            this.t_remarks.Name = "t_remarks";
            this.t_remarks.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.t_remarks.SizeF = new System.Drawing.SizeF(537.6663F, 23F);
            this.t_remarks.StylePriority.UseFont = false;
            // 
            // t_fullname
            // 
            this.t_fullname.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[PLUSTNAME]")});
            this.t_fullname.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.t_fullname.LocationFloat = new DevExpress.Utils.PointFloat(202.3337F, 0F);
            this.t_fullname.Name = "t_fullname";
            this.t_fullname.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.t_fullname.SizeF = new System.Drawing.SizeF(537.6663F, 23F);
            this.t_fullname.StylePriority.UseFont = false;
            // 
            // t_citz
            // 
            this.t_citz.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[CTRY_CITZ]")});
            this.t_citz.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.t_citz.LocationFloat = new DevExpress.Utils.PointFloat(202.3337F, 23.00009F);
            this.t_citz.Name = "t_citz";
            this.t_citz.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.t_citz.SizeF = new System.Drawing.SizeF(537.6663F, 23F);
            this.t_citz.StylePriority.UseFont = false;
            // 
            // t_bdate
            // 
            this.t_bdate.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[BDATE]")});
            this.t_bdate.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.t_bdate.LocationFloat = new DevExpress.Utils.PointFloat(202.3337F, 46.00009F);
            this.t_bdate.Name = "t_bdate";
            this.t_bdate.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.t_bdate.SizeF = new System.Drawing.SizeF(537.6663F, 23F);
            this.t_bdate.StylePriority.UseFont = false;
            this.t_bdate.TextFormatString = "{0:d MMM yyyy}";
            // 
            // t_gender
            // 
            this.t_gender.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[GENDER]")});
            this.t_gender.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.t_gender.LocationFloat = new DevExpress.Utils.PointFloat(202.3337F, 69F);
            this.t_gender.Name = "t_gender";
            this.t_gender.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.t_gender.SizeF = new System.Drawing.SizeF(537.6663F, 22.99997F);
            this.t_gender.StylePriority.UseFont = false;
            // 
            // t_passport
            // 
            this.t_passport.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[TRAVEL_DOC_NUM]")});
            this.t_passport.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.t_passport.LocationFloat = new DevExpress.Utils.PointFloat(202.3337F, 92.00009F);
            this.t_passport.Name = "t_passport";
            this.t_passport.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.t_passport.SizeF = new System.Drawing.SizeF(537.6661F, 23F);
            this.t_passport.StylePriority.UseFont = false;
            // 
            // travel_date
            // 
            this.travel_date.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[TRAVEL_DATE]")});
            this.travel_date.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.travel_date.LocationFloat = new DevExpress.Utils.PointFloat(202.3336F, 115.0001F);
            this.travel_date.Name = "travel_date";
            this.travel_date.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.travel_date.SizeF = new System.Drawing.SizeF(537.6663F, 23.00003F);
            this.travel_date.StylePriority.UseFont = false;
            this.travel_date.TextFormatString = "{0:d MMM yyyy h:mm:ss tt}";
            // 
            // travel_type
            // 
            this.travel_type.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[TRAVEL_TYPE]")});
            this.travel_type.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.travel_type.LocationFloat = new DevExpress.Utils.PointFloat(202.3336F, 138F);
            this.travel_type.Name = "travel_type";
            this.travel_type.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.travel_type.SizeF = new System.Drawing.SizeF(537.6663F, 22.99997F);
            this.travel_type.StylePriority.UseFont = false;
            // 
            // flight_no
            // 
            this.flight_no.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[FLIGHT_NO]")});
            this.flight_no.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.flight_no.LocationFloat = new DevExpress.Utils.PointFloat(202.3336F, 181.6667F);
            this.flight_no.Name = "flight_no";
            this.flight_no.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.flight_no.SizeF = new System.Drawing.SizeF(537.6663F, 23F);
            this.flight_no.StylePriority.UseFont = false;
            // 
            // t_officer
            // 
            this.t_officer.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[PRIMARY_OFFICER]")});
            this.t_officer.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.t_officer.LocationFloat = new DevExpress.Utils.PointFloat(202.3336F, 296.6666F);
            this.t_officer.Name = "t_officer";
            this.t_officer.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.t_officer.SizeF = new System.Drawing.SizeF(537.6663F, 23F);
            this.t_officer.StylePriority.UseFont = false;
            // 
            // t_port
            // 
            this.t_port.ExpressionBindings.AddRange(new DevExpress.XtraReports.UI.ExpressionBinding[] {
            new DevExpress.XtraReports.UI.ExpressionBinding("BeforePrint", "Text", "[TRAVEL_PORT]")});
            this.t_port.Font = new DevExpress.Drawing.DXFont("Times New Roman", 12F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.t_port.LocationFloat = new DevExpress.Utils.PointFloat(202.3336F, 319.6668F);
            this.t_port.Name = "t_port";
            this.t_port.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.t_port.SizeF = new System.Drawing.SizeF(537.6663F, 23F);
            this.t_port.StylePriority.UseFont = false;
            this.t_port.TextFormatString = "{0:d MMM yyyy}";
            // 
            // XrLabel46
            // 
            this.XrLabel46.Font = new DevExpress.Drawing.DXFont("Times New Roman", 9.75F, DevExpress.Drawing.DXFontStyle.Regular, DevExpress.Drawing.DXGraphicsUnit.Point, new DevExpress.Drawing.DXFontAdditionalProperty[] {new DevExpress.Drawing.DXFontAdditionalProperty("GdiCharSet", ((byte)(0)))});
            this.XrLabel46.LocationFloat = new DevExpress.Utils.PointFloat(202.3337F, 356.9168F);
            this.XrLabel46.Multiline = true;
            this.XrLabel46.Name = "XrLabel46";
            this.XrLabel46.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.XrLabel46.SizeF = new System.Drawing.SizeF(484.8014F, 78.16666F);
            this.XrLabel46.StylePriority.UseFont = false;
            this.XrLabel46.Text = resources.GetString("XrLabel46.Text");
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
            this.xrPageInfo1.LocationFloat = new DevExpress.Utils.PointFloat(0F, 0F);
            this.xrPageInfo1.Name = "xrPageInfo1";
            this.xrPageInfo1.Padding = new DevExpress.XtraPrinting.PaddingInfo(2, 2, 0, 0, 100F);
            this.xrPageInfo1.SizeF = new System.Drawing.SizeF(750F, 20F);
            this.xrPageInfo1.StylePriority.UseFont = false;
            this.xrPageInfo1.StylePriority.UseTextAlignment = false;
            this.xrPageInfo1.TextAlignment = DevExpress.XtraPrinting.TextAlignment.MiddleCenter;
            // 
            // objectDataSource2
            // 
            this.objectDataSource2.DataSource = typeof(BIIS_PORTAL.cqss.BiopageResponse);
            this.objectDataSource2.Name = "objectDataSource2";
            // 
            // objectDataSource1
            // 
            this.objectDataSource1.DataSource = typeof(BIIS_PORTAL.cqss.class_travel);
            this.objectDataSource1.Name = "objectDataSource1";
            // 
            // Travel_image
            // 
            this.Bands.AddRange(new DevExpress.XtraReports.UI.Band[] {
            this.TopMargin,
            this.BottomMargin,
            this.Detail,
            this.ReportHeader,
            this.DetailReport,
            this.DetailReport1,
            this.PageFooter});
            this.ComponentStorage.AddRange(new System.ComponentModel.IComponent[] {
            this.objectDataSource2,
            this.objectDataSource1});
            this.DataSource = this.objectDataSource1;
            this.Font = new DevExpress.Drawing.DXFont("Arial", 9.75F);
            this.Margins = new DevExpress.Drawing.DXMargins(50, 50, 50, 50);
            this.Version = "20.2";
            this.Watermark.ImageSource = new DevExpress.XtraPrinting.Drawing.ImageSource("img", resources.GetString("Travel_image.Watermark.ImageSource"));
            this.Watermark.ImageTransparency = 210;
            ((System.ComponentModel.ISupportInitialize)(this.objectDataSource2)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.objectDataSource1)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this)).EndInit();

    }

    #endregion
}
