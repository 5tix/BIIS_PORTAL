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
namespace BIIS_PORTAL.Student
{
    public partial class Student_PrintTransmittal : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {

                var _cert = new studenttransmittal();
                              
                

                List<object> dc_similar_details = (List<object>)Session["student_transmittalprint"];
                foreach (object itemlist in dc_similar_details)
                {
                    IList item = itemlist as IList;
                    XRTableRow xrrow = new XRTableRow();
                    
                    XRTableCell xrcell = new XRTableCell();
                                       
                    xrcell.Text = Convert.ToString(item[0]);
                    xrrow.Cells.Add(xrcell);

                    xrcell = new XRTableCell();
                    xrcell.Text = Convert.ToString(item[1]);
                    xrrow.Cells.Add(xrcell);

                    xrcell = new XRTableCell();
                    xrcell.Text = Convert.ToString(item[2]);
                    xrrow.Cells.Add(xrcell);

                    xrcell = new XRTableCell();
                    xrcell.Text = Convert.ToString(item[3]);
                    xrrow.Cells.Add(xrcell);

                    xrcell = new XRTableCell();
                    xrcell.Text = Convert.ToString(item[4]);
                    xrrow.Cells.Add(xrcell);



                    xrcell = new XRTableCell();
                    xrcell.Text = Convert.ToString(item[5]);
                    xrrow.Cells.Add(xrcell);

                    xrcell = new XRTableCell();
                    xrcell.Text = Convert.ToString(item[6]);
                    xrrow.Cells.Add(xrcell);
                    

                    _cert.xrTable2.Rows.Add(xrrow);
                }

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
                        cmd.CommandText = "SELECT SIGNING_OFFICER FROM STUDENT_SIGNING_OFFICERS WHERE ACTIVE='1' AND POSITION='OFFICER' AND LOCATION='" + temp + "'";

                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                _cert.txtRecommending.Text = dr["SIGNING_OFFICER"].ToString(); 
                            }
                        }
                        cmd.Parameters.Clear();
                        cmd.CommandText = "SELECT SIGNING_OFFICER FROM STUDENT_SIGNING_OFFICERS WHERE ACTIVE='1' AND POSITION='ACO' AND LOCATION='" + temp + "'";

                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                _cert.txtSVSChief.Text = dr["SIGNING_OFFICER"].ToString(); 
                            }
                        }
                        cmd.Parameters.Clear();
                        cmd.CommandText = "SELECT SIGNING_OFFICER FROM STUDENT_SIGNING_OFFICERS WHERE ACTIVE='1' AND POSITION='CHIEF'";

                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                _cert.txtARDChief.Text = dr["SIGNING_OFFICER"].ToString(); 
                            }
                        }
                    }
                    using (MemoryStream ms = new MemoryStream())
                    {
                        string qrcode = "1341234123412236262626";
                        QRCodeGenerator qrGenerator = new QRCodeGenerator();
                        QRCodeGenerator.QRCode qrCode = qrGenerator.CreateQrCode(qrcode, QRCodeGenerator.ECCLevel.Q);

                        using (Bitmap bitMap = qrCode.GetGraphic(20))
                        {
                            try
                            {
                                if (File.Exists("F:\\img_trans.png"))
                                {
                                    File.Delete("F:\\img_trans.png");
                                }
                                bitMap.Save("F:\\img_trans.png", ImageFormat.Png);
                                

                            }
                            catch
                            {

                            }
                            _cert.picQR.Image = Image.FromFile("F:\\img_trans.png");                            
                        }
                    }
                }
                _cert.CreateDocument();
                ASPxDocumentViewer1.Report = _cert;
            }
            catch (Exception)
            {

            }
        }
    }
}