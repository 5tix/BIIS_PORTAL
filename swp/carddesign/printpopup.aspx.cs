using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;
using System.Configuration;
using System.Drawing;
using BIIS_PORTAL.swp.classes;
using Oracle.ManagedDataAccess.Types;
using System.IO;
using System.Net;

namespace BIIS_PORTAL.swp.carddesign
{
    public partial class printpopup : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                DevExpress.XtraReports.Web.WebDocumentViewer.Native.WebDocumentViewerBootstrapper.SessionState = System.Web.SessionState.SessionStateBehavior.Disabled;
                DevExpress.Utils.UrlAccessSecurityLevelSetting.SecurityLevel = DevExpress.Utils.UrlAccessSecurityLevel.Unrestricted;
            }
            catch (Exception exc)
            {

            }
            if (Session["SWP_FULLNAME"] != null)
            {
                cardfront swpcard = new cardfront();
                cardback swpcardback = new cardback();

                swpcard.xrname.Text = Session["SWP_FULLNAME"].ToString();
                swpcard.xrcitz.Text = Session["SWP_CITIZENSHIP"].ToString();
                swpcard.xrbdate.Text = Session["SWP_BIRTHDATE"].ToString();
                swpcard.xrsex.Text = Session["SWP_SEX"].ToString();
                swpcard.xraddress.Text = Session["SWP_ADDRESS"].ToString();
                swpcard.xrbarcode.Text = Session["SWP_APPLICNO"].ToString();

                swpcardback.xrcardno.Text = Session["SWP_CARDNO"].ToString();
                swpcardback.xrswpno.Text = Session["SWP_SWPNO"].ToString();
                swpcardback.xrpetname.Text = Session["SWP_PETNAME"].ToString();
                swpcardback.xrnature.Text = Session["SWP_NATURE"].ToString();
                swpcardback.xrpetaddress.Text = Session["SWP_PETADDRESS"].ToString();
                swpcardback.xrposition.Text = Session["SWP_POSITION"].ToString();
                swpcardback.xrissuedon.Text = Session["SWP_ISSUEDON"].ToString();
                swpcardback.xrvaliduntil.Text = Session["SWP_VALIDUNTIL"].ToString();
                swpcardback.xrorno.Text = Session["SWP_MORNO"].ToString();

                if (Session["imagefile"] != null)
                {
                    swpcard.xrimage.ImageUrl = Session["imagefile"].ToString();
                    Session["imagefile"] = null;
                }
                else
                {
                    string tablename = "";
                    byte[] imagebytes;
                    //inserttoapplicidmaster();
                    using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_SWP_OracleDataAccessClient"].ConnectionString))
                    {
                        string dbCommandString = "SELECT TABLE_NAME FROM LOCATION WHERE LOCATION_CODE IN (SELECT LOCATION_CODE FROM APPLIC_MSTR_VIEW WHERE APPLIC_ID=:APPLIC_ID)";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("APPLIC_ID", Session["SWP_APPLICNO"].ToString());
                            dbConnect.Open();
                            using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                            {
                                if (dbReader.Read())
                                {
                                    tablename = dbReader[0].ToString();
                                }
                            }
                            dbConnect.Close();
                        }
                    }

                    if (tablename == "_MAIN")
                    {
                        using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_SWPIMAGEMAIN_OracleDataAccessClient"].ConnectionString))
                        {
                            string dbCommandString = String.Format("SELECT IMG_STREAM FROM IMAGE_MSTR WHERE APPLIC_ID = :APPLIC_ID");
                            using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                            {
                                dbCommand.Parameters.Add("APPLIC_ID", Session["SWP_APPLICNO"].ToString());
                                dbConnect.Open();
                                using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                                {
                                    dbReader.Read();
                                    OracleBlob imageblob = dbReader.GetOracleBlob(0);
                                    imagebytes = new byte[imageblob.Length];
                                    imageblob.Read(imagebytes, 0, Convert.ToInt32(imageblob.Length));
                                }
                                dbConnect.Close();
                            }
                        }
                    }
                    else
                    {
                        using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_SWPIMAGEPORT_OracleDataAccessClient"].ConnectionString))
                        {
                            string dbCommandString = String.Format("SELECT IMG_STREAM FROM IMAGE_MSTR{0}_TAB WHERE APPLIC_ID = :APPLIC_ID", tablename);
                            using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                            {
                                dbCommand.Parameters.Add("APPLIC_ID", Session["SWP_APPLICNO"].ToString());
                                dbConnect.Open();
                                using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                                {
                                    dbReader.Read();
                                    OracleBlob imageblob = dbReader.GetOracleBlob(0);
                                    imagebytes = new byte[imageblob.Length];
                                    imageblob.Read(imagebytes, 0, Convert.ToInt32(imageblob.Length));
                                }
                                dbConnect.Close();

                            }
                        }
                    }
                    if (imagebytes.Length > 0)
                    {
                        Bitmap cropimage = (Bitmap)((new ImageConverter()).ConvertFrom(imagebytes));
                        Bitmap cropped = cropimage.Clone(new System.Drawing.Rectangle(25, 76, 111, 154), cropimage.PixelFormat);
                        swpcard.xrimage.Image = cropped;
                    }
                }

                swpcard.CreateDocument();
                swpcardback.CreateDocument();

                swpcard.Pages.AddRange(swpcardback.Pages);
                swpcard.PrintingSystem.ContinuousPageNumbering = true;

                swpcard.PrintingSystem.StartPrint += new DevExpress.XtraPrinting.PrintDocumentEventHandler(PrintingSystem_StartPrint);
                dv_swp.OpenReport(swpcard);
            }
        }
        private void PrintingSystem_StartPrint(object sender, DevExpress.XtraPrinting.PrintDocumentEventArgs e)
        {
            e.PrintDocument.PrinterSettings.Duplex = System.Drawing.Printing.Duplex.Horizontal;
        }

        private void inserttoapplicidmaster()
        {
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_SWP_OracleDataAccessClient"].ConnectionString))
            {
                //string dbCommandString = "INSERT INTO APPLIC_ID_MSTR (APPLIC_ID, CARD_NO, CARD_STATUS, DATE_CREATED, UP_DATE, UP_BY_USERID, PRINT_COUNT) VALUES (:APPLIC_ID, :CARD_NO, :CARD_STATUS, :DATE_CREATED, :UP_DATE, :UP_BY_USERID, :PRINT_COUNT)";
                string dbCommandString = "INSERT INTO APPLIC_ID_MSTR (APPLIC_ID, CARD_NO, CARD_STATUS, DATE_CREATED, UP_DATE, UP_BY_USERID, PRINT_COUNT, BIRTHDATE, CITIZENSHIP, VALID_FROM, VALID_UNTIL, PETITIONER, FULLNAME, GENDER) VALUES (:APPLIC_ID, :CARD_NO, :CARD_STATUS, :DATE_CREATED, :UP_DATE, :UP_BY_USERID, :PRINT_COUNT, :BIRTHDATE, :CITIZENSHIP, :VALID_FROM, :VALID_UNTIL, :PETITIONER, :FULLNAME, :GENDER)";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("APPLIC_ID", Session["SWP_APPLICNO"].ToString());
                    dbCommand.Parameters.Add("CARD_NO", Session["SWP_CARDNO"].ToString());
                    dbCommand.Parameters.Add("CARD_STATUS", "ACTIVE");
                    dbCommand.Parameters.Add("DATE_CREATED", DateTime.Now);
                    dbCommand.Parameters.Add("UP_DATE", DateTime.Now);
                    dbCommand.Parameters.Add("UP_BY_USERID", Session["USER_ID"]);
                    dbCommand.Parameters.Add("PRINT_COUNT", '1');

                    dbCommand.Parameters.Add("BIRTHDATE", Session["SWP_BIRTHDATE"].ToString());
                    dbCommand.Parameters.Add("CITIZENSHIP", Session["SWP_CITIZENSHIP"].ToString());
                    dbCommand.Parameters.Add("VALID_FROM", Session["SWP_ISSUEDON"].ToString());
                    dbCommand.Parameters.Add("VALID_UNTIL", Session["SWP_VALIDUNTIL"].ToString());
                    dbCommand.Parameters.Add("PETITIONER", Session["SWP_PETNAME"].ToString());
                    dbCommand.Parameters.Add("FULLNAME", Session["SWP_FULLNAME"].ToString());
                    dbCommand.Parameters.Add("GENDER", Session["SWP_SEX"].ToString());

                    dbConnect.Open();
                    dbCommand.ExecuteNonQuery();
                    dbConnect.Close();
                }
            }
        }
    }
}