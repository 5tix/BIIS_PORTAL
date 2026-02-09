using DevExpress.XtraReports.UI;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using QRCoder;
using System.IO;
using System.Drawing;
using System.Drawing.Imaging;

using DATA_ENCRYPTION;
using DevExpress.XtraPrinting.BarCode;

namespace BIIS_PORTAL.Student
{
    public partial class Student_Printorders : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (Page.IsPostBack)
                {
                    string icnotemp = Request.QueryString["id"].ToString();
                    Session["studentICNO"] = icnotemp;


                    string temp = "";
                    string Ipaddress = Request.UserHostAddress.ToString();
                    if (Ipaddress.Contains("172.16.90."))
                    {
                        temp = "STUDENT";
                    }
                    else if (Ipaddress.Contains("172.16.5."))
                    {
                        temp = "ANGELES";
                    }
                    else if (Ipaddress.Contains("172.16.150."))
                    {
                        temp = "JMALL";
                    }
                    else if (Ipaddress.Contains("10.16."))
                    {
                        temp = "STUDENT";
                    }
                    else if (Ipaddress.Contains("10.15."))
                    {
                        temp = "STUDENT";
                    }
                    else if (Ipaddress.Contains("::1"))
                    {
                        temp = "STUDENT";
                    }
                    else
                    {
                        temp = "STUDENT";
                    }

                    

                    
                    if (Session["studentapplictype"] == "N")
                    {
                        var _cert = new studentnewly();
                        using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_Student"].ConnectionString))
                        {
                            try
                            {
                                conn.Open();
                            }
                            catch (Exception)
                            {
                                return;
                            }
                            using (OracleCommand cmd = conn.CreateCommand())
                            {
                                cmd.Parameters.Clear();
                                cmd.CommandText = "SELECT SIGNING_OFFICER FROM STUDENT_SIGNING_OFFICERS WHERE ACTIVE='1' AND POSITION='ACO' AND LOCATION='" + temp + "'";

                                using (OracleDataReader dr = cmd.ExecuteReader())
                                {
                                    while (dr.Read())
                                    {
                                        _cert.lblSigningOfficer.Text = dr["SIGNING_OFFICER"].ToString();
                                    }
                                }


                                cmd.Parameters.Clear();
                                cmd.CommandText = "SELECT ICNO, SURNAME || ', ' || FIRSTNAME || ' ' || MIDDLENAME AS FULLNAME, SEX, TO_CHAR(BIRTHDATE,'DD MONTH YYYY') AS BIRTHDATE, CITIZENSHIP, PASSPORT, COURSE, SCHOOL, TO_CHAR(VALID_UNTIL,'DD MONTH YYYY') AS VALIDITY, ENCODER FROM STUDENT WHERE ICNO='" + Session["studentICNO"].ToString() + "'";

                                using (OracleDataReader dr = cmd.ExecuteReader())
                                {
                                    while (dr.Read())
                                    {
                                        _cert.txtName.Text = dr["FULLNAME"].ToString();
                                        _cert.txtICNO.Text = dr["ICNO"].ToString();

                                        if (dr["SEX"].ToString() == "M")
                                        { _cert.txtGender.Text = "MALE"; }
                                        else
                                        { _cert.txtGender.Text = "FEMALE"; }

                                        _cert.txtDOB.Text = dr["BIRTHDATE"].ToString();
                                        _cert.txtCitz.Text = dr["CITIZENSHIP"].ToString();
                                        _cert.txtPassport.Text = dr["PASSPORT"].ToString();
                                        _cert.txtCourse.Text = dr["COURSE"].ToString();
                                        _cert.txtSchool.Text = dr["SCHOOL"].ToString();
                                        _cert.txtValidity.Text = dr["VALIDITY"].ToString();
                                        _cert.txtImplementor.Text = dr["ENCODER"].ToString();
                                        _cert.txtbarcode.Text = dr["ICNO"].ToString();
                                    }
                                }
                                using (MemoryStream ms = new MemoryStream())
                                {
                                    BI_SYSTEM_ENCRYPTION bi = new BI_SYSTEM_ENCRYPTION();
                                    
                                    string qrcode = Session["studentICNO"].ToString() ;
                                    QRCoder.QRCodeGenerator qrGenerator = new QRCoder.QRCodeGenerator();
                                    QRCoder.QRCodeGenerator.QRCode qrCode = qrGenerator.CreateQrCode(qrcode, QRCoder.QRCodeGenerator.ECCLevel.Q);

                                    using (Bitmap bitMap = qrCode.GetGraphic(20))
                                    {
                                        try
                                        {
                                            if (File.Exists("C:\\img" + Session["studentICNO"].ToString() + ".png"))
                                            {
                                                File.Delete("C:\\img" + Session["studentICNO"].ToString() + ".png");
                                            }
                                            bitMap.Save("C:\\img" + Session["studentICNO"].ToString() + ".png", ImageFormat.Png);
                                        }
                                        catch
                                        {

                                        }
                                        _cert.picQR.Image = Image.FromFile("C:\\img" + Session["studentICNO"].ToString() + ".png");
                                    }
                                }
                            }
                        }
                        _cert.CreateDocument();
                        ASPxDocumentViewer1.Report = _cert;
                    }
                    else if (Session["studentapplictype"] == "C")
                    {
                        var _cert = new printOrder2();
                        using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_Student"].ConnectionString))
                        {
                            try
                            {
                                conn.Open();
                            }
                            catch (Exception)
                            {
                                return;
                            }
                            using (OracleCommand cmd = conn.CreateCommand())
                            {
                                cmd.Parameters.Clear();
                                cmd.CommandText = "SELECT SIGNING_OFFICER FROM STUDENT_SIGNING_OFFICERS WHERE ACTIVE='1' AND POSITION='ACO' AND LOCATION='" + temp + "'";

                                using (OracleDataReader dr = cmd.ExecuteReader())
                                {
                                    while (dr.Read())
                                    {
                                        _cert.lblSigningOfficer.Text = dr["SIGNING_OFFICER"].ToString();
                                    }
                                }



                                cmd.Parameters.Clear();
                                cmd.CommandText = "SELECT ICNO, SURNAME || ', ' || FIRSTNAME || ' ' || MIDDLENAME AS FULLNAME, SEX, TO_CHAR(BIRTHDATE,'DD MONTH YYYY') AS BIRTHDATE, CITIZENSHIP, PASSPORT, COURSE, SCHOOL, TO_CHAR(VALID_UNTIL,'DD MONTH YYYY') AS VALIDITY, ENCODER, ADDRESS_STREET || ' ' || ADDRESS_BRGY || ' ' || ADDRESS_CITY || ' ' || ADDRESS_PROV AS ADDRESS, ORNO_REG, ORNO_EXPRS, TO_CHAR(DATE_OR,'dd MONTH yyyy') as DATE_OR FROM STUDENT WHERE ICNO='" + Session["studentICNO"] + "'";

                                using (OracleDataReader dr = cmd.ExecuteReader())
                                {
                                    while (dr.Read())
                                    {
                                        _cert.txtName.Text = dr["FULLNAME"].ToString();
                                        _cert.txtICNO.Text = dr["ICNO"].ToString();

                                        if (dr["SEX"].ToString() == "M") 
                                        { _cert.txtGender.Text = "MALE"; }
                                        else
                                        { _cert.txtGender.Text = "FEMALE"; }
                                         
                                        _cert.txtDOB.Text = dr["BIRTHDATE"].ToString();
                                        _cert.txtCitz.Text = dr["CITIZENSHIP"].ToString();
                                        _cert.txtPassport.Text = dr["PASSPORT"].ToString();
                                        _cert.txtCourse.Text = dr["COURSE"].ToString();
                                        _cert.txtSchool.Text = dr["SCHOOL"].ToString();
                                        _cert.txtValidity.Text = dr["VALIDITY"].ToString();
                                        _cert.txtImplementor.Text = dr["ENCODER"].ToString();

                                        _cert.txtAddress.Text = dr["ADDRESS"].ToString();
                                        _cert.txtOrmisc.Text = dr["ORNO_REG"].ToString();
                                        _cert.txtOrexpr.Text = dr["ORNO_EXPRS"].ToString();
                                        _cert.txtbarcode.Text = dr["ICNO"].ToString();
                                        _cert.txtordate.Text = dr["DATE_OR"].ToString();

                                    }
                                }
                                using (MemoryStream ms = new MemoryStream())
                                {
                                    string qrcode = Session["studentICNO"].ToString();
                                    QRCoder.QRCodeGenerator qrGenerator = new QRCoder.QRCodeGenerator();
                                    QRCoder.QRCodeGenerator.QRCode qrCode = qrGenerator.CreateQrCode(qrcode, QRCoder.QRCodeGenerator.ECCLevel.Q);

                                    using (Bitmap bitMap = qrCode.GetGraphic(20))
                                    {
                                        try
                                        {
                                            if (File.Exists("C:\\img" + Session["studentICNO"].ToString() + ".png"))
                                            {
                                                File.Delete("C:\\img" + Session["studentICNO"].ToString() + ".png");
                                            }
                                            bitMap.Save("C:\\img" + Session["studentICNO"].ToString() + ".png", ImageFormat.Png);
                                        }
                                        catch
                                        {

                                        }
                                        _cert.picQR.Image = Image.FromFile("C:\\img" + Session["studentICNO"].ToString() + ".png");
                                    }
                                }
                            }
                        }
                        _cert.CreateDocument();
                        ASPxDocumentViewer1.Report = _cert;
                    }
                    else if (Session["studentapplictype"] == "EU")
                    {
                        var _cert = new studentupdategrace();
                        using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_Student"].ConnectionString))
                        {
                            try
                            {
                                conn.Open();
                            }
                            catch (Exception)
                            {
                                return;
                            }
                            using (OracleCommand cmd = conn.CreateCommand())
                            {
                                cmd.Parameters.Clear();
                                cmd.CommandText = "SELECT SIGNING_OFFICER FROM STUDENT_SIGNING_OFFICERS WHERE ACTIVE='1' AND POSITION='ACO' AND LOCATION='" + temp + "'";

                                using (OracleDataReader dr = cmd.ExecuteReader())
                                {
                                    while (dr.Read())
                                    {
                                        _cert.lblSigningOfficer.Text = dr["SIGNING_OFFICER"].ToString();
                                    }
                                }

                                cmd.Parameters.Clear();
                                cmd.CommandText = "SELECT ICNO, SURNAME || ', ' || FIRSTNAME || ' ' || MIDDLENAME AS FULLNAME, SEX, TO_CHAR(BIRTHDATE,'DD MONTH YYYY') AS BIRTHDATE, CITIZENSHIP, PASSPORT, COURSE, SCHOOL, TO_CHAR(VALID_UNTIL,'DD MONTH YYYY') AS VALIDITY, ENCODER, ADDRESS, ORNO_REG, ORNO_EXPRS, FINES, EXPRESS_FEE, EXTENSION_FEE, DATE_OR FROM STUDENT WHERE ICNO='" + Session["studentICNO"] + "'";

                                using (OracleDataReader dr = cmd.ExecuteReader())
                                {
                                    while (dr.Read())
                                    {
                                        _cert.txtName.Text = dr["FULLNAME"].ToString();
                                        _cert.txtICNO.Text = dr["ICNO"].ToString();

                                        if (dr["SEX"].ToString() == "M")
                                        { _cert.txtGender.Text = "MALE"; }
                                        else
                                        { _cert.txtGender.Text = "FEMALE"; }

                                        _cert.txtDOB.Text = dr["BIRTHDATE"].ToString();
                                        _cert.txtCitz.Text = dr["CITIZENSHIP"].ToString();
                                        _cert.txtPassport.Text = dr["PASSPORT"].ToString();
                                        _cert.txtCourse.Text = dr["COURSE"].ToString();
                                        _cert.txtSchool.Text = dr["SCHOOL"].ToString();
                                        _cert.txtValidity.Text = dr["VALIDITY"].ToString();
                                        _cert.txtImplementor.Text = dr["ENCODER"].ToString();

                                        _cert.txtOrexpr.Text = dr["ORNO_EXPRS"].ToString();
                                        _cert.txtOrexpr_amount.Text = dr["EXPRESS_FEE"].ToString();
                                        _cert.txtOrmisc.Text = dr["ORNO_REG"].ToString();
                                        _cert.txtOrmisc_amount.Text = dr["EXTENSION_FEE"].ToString();
                                        _cert.txtFines.Text = dr["FINES"].ToString();
                                        _cert.txtbarcode.Text = dr["ICNO"].ToString();
                                    }
                                }
                                using (MemoryStream ms = new MemoryStream())
                                {
                                    string qrcode = Session["studentICNO"].ToString();

                                    QRCoder.QRCodeGenerator qrGenerator = new QRCoder.QRCodeGenerator();
                                    QRCoder.QRCodeGenerator.QRCode qrCode = qrGenerator.CreateQrCode(qrcode, QRCoder.QRCodeGenerator.ECCLevel.Q);

                                    using (Bitmap bitMap = qrCode.GetGraphic(20))
                                    {
                                        try
                                        {
                                            if (File.Exists("C:\\img" + Session["studentICNO"].ToString() + ".png"))
                                            {
                                                File.Delete("C:\\img" + Session["studentICNO"].ToString() + ".png");
                                            }
                                            bitMap.Save("C:\\img" + Session["studentICNO"].ToString() + ".png", ImageFormat.Png);
                                        }
                                        catch
                                        {

                                        }
                                        _cert.picQR.Image = Image.FromFile("C:\\img" + Session["studentICNO"].ToString() + ".png");
                                    }
                                }
                            }
                        }
                        _cert.CreateDocument();
                        ASPxDocumentViewer1.Report = _cert;
                    }
                    else if (Session["studentapplictype"] == "E")
                    {
                        var _cert = new studentextension();
                        using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_Student"].ConnectionString))
                        {
                            try
                            {
                                conn.Open();
                            }
                            catch (Exception)
                            {
                                return;
                            }
                            using (OracleCommand cmd = conn.CreateCommand())
                            {
                                cmd.Parameters.Clear();
                                cmd.CommandText = "SELECT SIGNING_OFFICER FROM STUDENT_SIGNING_OFFICERS WHERE ACTIVE='1' AND POSITION='ACO' AND LOCATION='" + temp + "'";

                                using (OracleDataReader dr = cmd.ExecuteReader())
                                {
                                    while (dr.Read())
                                    {
                                        _cert.lblSigningOfficer.Text = dr["SIGNING_OFFICER"].ToString();
                                    }
                                }
                                
                                cmd.Parameters.Clear();
                                cmd.CommandText = "SELECT ICNO, SURNAME || ', ' || FIRSTNAME || ' ' || MIDDLENAME AS FULLNAME, SEX, TO_CHAR(BIRTHDATE,'DD MONTH YYYY') AS BIRTHDATE, CITIZENSHIP, PASSPORT, COURSE, SCHOOL, TO_CHAR(VALID_UNTIL,'DD MONTH YYYY') AS VALIDITY, ENCODER, ADDRESS_STREET || ' ' || ADDRESS_BRGY || ' ' || ADDRESS_CITY || ' ' || ADDRESS_PROV AS ADDRESS,  ORNO_REG, ORNO_EXPRS, FINES, EXPRESS_FEE, EXTENSION_FEE, CONVERSION_FEE, FILING_FEE ,IMPLEMENT_FEE ,VISA_FEE, LRF_FEE, STATUS, REMARKS, DATE_OR, SCHL_NO || ' ' || SCHL_STREET || ' ' || SCHL_BRGY || ' ' || SCHL_CITY || ' ' || SCHL_PROV as SCHOOLADD FROM STUDENT WHERE ICNO='" + Session["studentICNO"] + "'";

                                using (OracleDataReader dr = cmd.ExecuteReader())
                                {
                                    while (dr.Read())
                                    {
                                        _cert.txtName.Text = dr["FULLNAME"].ToString();
                                        _cert.txtICNO.Text = dr["ICNO"].ToString();

                                        if (dr["SEX"].ToString() == "M")
                                        { _cert.txtGender.Text = "MALE"; }
                                        else
                                        { _cert.txtGender.Text = "FEMALE"; }

                                        _cert.txtDOB.Text = dr["BIRTHDATE"].ToString();
                                        _cert.txtCitz.Text = dr["CITIZENSHIP"].ToString();
                                        _cert.txtPassport.Text = dr["PASSPORT"].ToString();
                                        _cert.txtCourse.Text = dr["COURSE"].ToString();
                                        _cert.txtSchool1.Text = dr["SCHOOL"].ToString();
                                        _cert.txtSchoolAddress.Text = dr["SCHOOLADD"].ToString();

                                        _cert.txtValidity.Text = dr["VALIDITY"].ToString();
                                        _cert.txtImplementor.Text = dr["ENCODER"].ToString();
                                        _cert.txtbarcode.Text = dr["ICNO"].ToString();

                                        _cert.txtRemarks.Text = dr["REMARKS"].ToString();
                                        _cert.txtStatus.Text = dr["STATUS"].ToString(); 

                                        _cert.txtOrexpr.Text = dr["ORNO_EXPRS"].ToString();
                                        _cert.txtOrexpr_amount.Text = dr["EXPRESS_FEE"].ToString();
                                        _cert.txtOrmisc.Text = dr["ORNO_REG"].ToString();

                                        try
                                        {
                                            string tempamount = "";
                                            tempamount = dr["EXTENSION_FEE"].ToString();
                                            if (tempamount == "") { tempamount = "0"; }
                                            Int64 ormiscsum = Convert.ToInt64(tempamount);

                                            tempamount = dr["LRF_FEE"].ToString();
                                            if (tempamount == "") { tempamount = "0"; }
                                            ormiscsum = ormiscsum + Convert.ToInt64(tempamount);

                                            tempamount = dr["CONVERSION_FEE"].ToString();
                                            if (tempamount == "") { tempamount = "0"; }
                                            ormiscsum = ormiscsum + Convert.ToInt64(tempamount);

                                            tempamount = dr["FILING_FEE"].ToString();
                                            if (tempamount == "") { tempamount = "0"; }
                                            ormiscsum = ormiscsum + Convert.ToInt64(tempamount);

                                            tempamount = dr["IMPLEMENT_FEE"].ToString();
                                            if (tempamount == "") { tempamount = "0"; }
                                            ormiscsum = ormiscsum + Convert.ToInt64(tempamount);

                                            tempamount = dr["VISA_FEE"].ToString();
                                            if (tempamount == "") { tempamount = "0"; }
                                            ormiscsum = ormiscsum + Convert.ToInt64(tempamount);

                                            _cert.txtOrmisc_amount.Text = ormiscsum.ToString();
                                        }
                                        catch
                                        {
                                            _cert.txtOrmisc_amount.Text = "0";
                                        }
                                        

                                        _cert.txtFines.Text = dr["FINES"].ToString();
                                        _cert.txtbarcode.Text = dr["ICNO"].ToString();
                                    }
                                }
                                using (MemoryStream ms = new MemoryStream())
                                {
                                    string qrcode = Session["studentICNO"].ToString();

                                    QRCoder.QRCodeGenerator qrGenerator = new QRCoder.QRCodeGenerator();
                                    QRCoder.QRCodeGenerator.QRCode qrCode = qrGenerator.CreateQrCode(qrcode, QRCoder.QRCodeGenerator.ECCLevel.Q);

                                    using (Bitmap bitMap = qrCode.GetGraphic(20))
                                    {
                                        try
                                        {
                                            if (File.Exists("C:\\img" + Session["studentICNO"].ToString() + ".png"))
                                            {
                                                File.Delete("C:\\img" + Session["studentICNO"].ToString() + ".png");
                                            }
                                            bitMap.Save("C:\\img" + Session["studentICNO"].ToString() + ".png", ImageFormat.Png);
                                        }
                                        catch
                                        {

                                        }
                                        _cert.picQR.Image = Image.FromFile("C:\\img" + Session["studentICNO"].ToString() + ".png");
                                    }
                                }
                            }
                        }
                        _cert.CreateDocument();
                        ASPxDocumentViewer1.Report = _cert;
                    }

                }
            }
            catch (Exception)
            {

            }
        }
    }
}