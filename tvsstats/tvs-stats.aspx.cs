using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;
using System.Configuration;

namespace BIIS_PORTAL.tvsstats
{
    public partial class tvs_stats : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                Session["tvsstatsDATE1"] = DateTime.Now;
                Session["tvsstatsDATE2"] = DateTime.Now;
            }

            if (IsCallback)
            {

                Session["tvsstatsDATE1"] = datefilter1.Date;
                Session["tvsstatsDATE2"] = datefilter2.Date;
                //Implementor Summary
                gridimplementora.DataSource = sqlimplementora;
                gridimplementora.DataBind();
                gridimplementorb.DataSource = sqlimplementorb;
                gridimplementorb.DataBind();

                //Assessor Summary
                gridassessor.DataSource = sqlassessor;
                gridassessor.DataBind();
            }
        }

        protected void cbptvsmain_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            using (OracleConnection dbconnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_TVS_OracleDataAccessClient"].ConnectionString))
            {
                //TOTAL COLLECTION
                string dbcommandstring = "SELECT SUM(B.MORAMT) AS TOTALSUM FROM APPLIC_MSTR A,ORMISC B WHERE TRUNC(B.MORDATE) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) AND A.applic_code in ('110','120','130','140') AND B.MORSTAT!='CANCELLED' AND A.APPLIC_ID=B.APPLIC_ID";
                using (OracleCommand dbcommand = new OracleCommand(dbcommandstring, dbconnect))
                {
                    dbcommand.Parameters.Add("DATE1", datefilter1.Date);
                    dbcommand.Parameters.Add("DATE2", datefilter2.Date);
                    dbconnect.Open();
                    using (OracleDataReader dbreader = dbcommand.ExecuteReader())
                    {
                        if (dbreader.Read())
                        {
                            txtextensionmisc.Text = String.Format("{0:N2}", Convert.ToDouble(dbreader[0].ToString()));
                        }
                    }
                    dbconnect.Close();
                }

                dbcommandstring = "SELECT SUM(B.EORAMT) AS TOTALSUM FROM APPLIC_MSTR A,OREXPR B WHERE TRUNC(B.EORDATE) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) AND A.applic_code in ('110','120','130','140') AND B.EORSTAT!='CANCELLED' AND A.APPLIC_ID=B.APPLIC_ID";
                using (OracleCommand dbcommand = new OracleCommand(dbcommandstring, dbconnect))
                {
                    dbcommand.Parameters.Add("DATE1", datefilter1.Date);
                    dbcommand.Parameters.Add("DATE2", datefilter2.Date);
                    dbconnect.Open();
                    using (OracleDataReader dbreader = dbcommand.ExecuteReader())
                    {
                        if (dbreader.Read())
                        {
                            txtextensionexpr.Text = String.Format("{0:N2}", Convert.ToDouble(dbreader[0].ToString()));
                        }
                    }
                    dbconnect.Close();
                }

                dbcommandstring = "SELECT COUNT(0) AS TOTALCOUNT FROM APPLIC_MSTR A,ORMISC B,VIEW_ASS_ITEMS_DTLS C,PROFILE_MSTR D WHERE TRUNC(B.MORDATE) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) AND A.applic_code in ('110','120','130','140') AND C.ITEM_ID IN('20004') AND C.ITEM_ID NOT IN ('20016') AND B.MORSTAT!='CANCELLED' AND A.PROFILE_ID=D.PROFILE_ID AND A.APPLIC_ID=B.APPLIC_ID AND A.APPLIC_ID=C.APPLIC_ID AND B.APPLIC_ID=C.APPLIC_ID AND C.AMOUNT='3000'";
                using (OracleCommand dbcommand = new OracleCommand(dbcommandstring, dbconnect))
                {
                    dbcommand.Parameters.Add("DATE1", datefilter1.Date);
                    dbcommand.Parameters.Add("DATE2", datefilter2.Date);
                    dbconnect.Open();
                    using (OracleDataReader dbreader = dbcommand.ExecuteReader())
                    {
                        if (dbreader.Read())
                        {
                            txtextensionlsvve.Text = String.Format("{0:N0}", Convert.ToDouble(dbreader[0].ToString()));
                        }
                    }
                    dbconnect.Close();
                }

                dbcommandstring = "SELECT COUNT(0) AS TOTALCOUNT FROM APPLIC_MSTR A,ORMISC B,VIEW_ASS_ITEMS_DTLS C,PROFILE_MSTR D,CITIZENSHIP E WHERE TRUNC(B.MORDATE) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) AND A.applic_code in ('110','120','130','140') AND D.CTRY_CITZ=E.CTRY_CODE3 AND C.ITEM_ID IN('20001') AND B.MORSTAT!='CANCELLED' AND A.PROFILE_ID=D.PROFILE_ID AND A.APPLIC_ID=B.APPLIC_ID AND A.APPLIC_ID=C.APPLIC_ID AND B.APPLIC_ID=C.APPLIC_ID";
                using (OracleCommand dbcommand = new OracleCommand(dbcommandstring, dbconnect))
                {
                    dbcommand.Parameters.Add("DATE1", datefilter1.Date);
                    dbcommand.Parameters.Add("DATE2", datefilter2.Date);
                    dbconnect.Open();
                    using (OracleDataReader dbreader = dbcommand.ExecuteReader())
                    {
                        if (dbreader.Read())
                        {
                            txtextensionlwaiver.Text = String.Format("{0:N0}", Convert.ToDouble(dbreader[0].ToString()));
                        }
                    }
                    dbconnect.Close();
                }

                //FINES AND PENALTIES
                dbcommandstring = "SELECT C.ITEM_DESC,SUM(C.AMOUNT) FROM APPLIC_MSTR A,ORMISC B,VIEW_ASS_ITEMS_DTLS C WHERE TRUNC(B.MORDATE) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) AND A.applic_code in ('110','120','130','140') AND C.ITEM_ID IN('20046','20047','20019','20147','20018','20016','20015') AND B.MORSTAT!='CANCELLED' AND A.APPLIC_ID=B.APPLIC_ID AND A.APPLIC_ID=C.APPLIC_ID AND B.APPLIC_ID=C.APPLIC_ID GROUP BY C.ITEM_DESC ORDER BY C.ITEM_DESC ASC";
                using (OracleCommand dbcommand = new OracleCommand(dbcommandstring, dbconnect))
                {
                    dbcommand.Parameters.Add("DATE1", datefilter1.Date);
                    dbcommand.Parameters.Add("DATE2", datefilter2.Date);
                    dbconnect.Open();
                    using (OracleDataReader dbreader = dbcommand.ExecuteReader())
                    {
                        if (dbreader.Read())
                        {
                            txtextensionadminfine.Text = String.Format("{0:N2}", Convert.ToDouble(dbreader[1].ToString()));
                            dbreader.Read();
                            txtextensionannualfine.Text = String.Format("{0:N2}", Convert.ToDouble(dbreader[1].ToString()));
                            dbreader.Read();
                            txtextensionmonthlyfine.Text = String.Format("{0:N2}", Convert.ToDouble(dbreader[1].ToString()));
                            dbreader.Read();
                            txtextensionvisafine.Text = String.Format("{0:N2}", Convert.ToDouble(dbreader[1].ToString()));

                            txtextensiontotalfine.Text = String.Format("{0:N2}", (Convert.ToDouble(txtextensionadminfine.Text) + Convert.ToDouble(txtextensionannualfine.Text) + Convert.ToDouble(txtextensionmonthlyfine.Text) + Convert.ToDouble(txtextensionvisafine.Text)));
                        }
                    }
                    dbconnect.Close();
                }

                //STATISTICAL DATA
                dbcommandstring = "SELECT COUNT(0) AS TOTALCOUNT FROM APPLIC_MSTR A WHERE TRUNC(A.DATERCVD) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) AND A.applic_code in ('110','120','130','140')";
                using (OracleCommand dbcommand = new OracleCommand(dbcommandstring, dbconnect))
                {
                    dbcommand.Parameters.Add("DATE1", datefilter1.Date);
                    dbcommand.Parameters.Add("DATE2", datefilter2.Date);
                    dbconnect.Open();
                    using (OracleDataReader dbreader = dbcommand.ExecuteReader())
                    {
                        if (dbreader.Read())
                        {
                            txtextensionpaidcount.Text = String.Format("{0:N0}", Convert.ToDouble(dbreader[0].ToString()));
                        }
                    }
                    dbconnect.Close();
                }

                dbcommandstring = "SELECT COUNT(0) FROM APPLIC_MSTR A,ORMISC B,VIEW_ASS_ITEMS_DTLS C,PROFILE_MSTR D WHERE TRUNC(B.MORDATE) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) AND A.applic_code in ('110','120','130','140') AND (A.APPLIC_ID IN(SELECT APPLIC_ID FROM VIEW_ASS_ITEMS_DTLS WHERE ITEM_ID='0028') AND ITEM_ID='20004') AND B.MORSTAT!='CANCELLED' AND A.PROFILE_ID=D.PROFILE_ID AND A.APPLIC_ID=B.APPLIC_ID AND A.APPLIC_ID=C.APPLIC_ID AND B.APPLIC_ID=C.APPLIC_ID";
                using (OracleCommand dbcommand = new OracleCommand(dbcommandstring, dbconnect))
                {
                    dbcommand.Parameters.Add("DATE1", datefilter1.Date);
                    dbcommand.Parameters.Add("DATE2", datefilter2.Date);
                    dbconnect.Open();
                    using (OracleDataReader dbreader = dbcommand.ExecuteReader())
                    {
                        if (dbreader.Read())
                        {
                            txtextensionpaidacr.Text = String.Format("{0:N0}", Convert.ToDouble(dbreader[0].ToString()));
                        }
                    }
                    dbconnect.Close();
                }

                //NUMBER OF STICKERS USED
                dbcommandstring = "SELECT VISA_STATUS, COUNT(1) FROM VISA_STICKER_DETAILS WHERE TRUNC(IMPLEMENTED_DATE) BETWEEN TRUNC(:DATE1) AND TRUNC(:DATE2) GROUP BY VISA_STATUS ORDER BY VISA_STATUS ASC";
                using (OracleCommand dbcommand = new OracleCommand(dbcommandstring, dbconnect))
                {
                    dbcommand.Parameters.Add("DATE1", datefilter1.Date);
                    dbcommand.Parameters.Add("DATE2", datefilter2.Date);
                    dbconnect.Open();
                    using (OracleDataReader dbreader = dbcommand.ExecuteReader())
                    {
                        if (dbreader.Read())
                        {
                            txtstickerapproved.Text = String.Format("{0:N0}", Convert.ToDouble(dbreader[1].ToString()));
                        }
                        if (dbreader.Read())
                        {
                            txtstickercancelled.Text = String.Format("{0:N0}", Convert.ToDouble(dbreader[1].ToString()));
                        }
                        else
                        {
                            txtstickercancelled.Text = "0";
                        }
                    }
                    dbconnect.Close();
                }

               
            }

            Session["tvstxtheader"] = String.Format("{0}", datefilter1.Text);
            if (datefilter1.Text != datefilter2.Text)
            {
                Session["tvstxtheader"] = String.Format("{0} {1}", Session["tvstxtheader"], datefilter2.Text);
            }
            
            Session["tvstxtmisc"] = txtextensionmisc.Text;
            Session["tvstxtexpr"] = txtextensionexpr.Text;
            Session["tvstxtlsvve"] = txtextensionlsvve.Text;
            Session["tvstxtwaiver"] = txtextensionlwaiver.Text;
            Session["tvstxtfinetotal"] = txtextensiontotalfine.Text;
            Session["tvsfineadmin"] = txtextensionadminfine.Text;
            Session["tvsfineannual"] = txtextensionannualfine.Text;
            Session["tvsfinemonthly"] = txtextensionmonthlyfine.Text;
            Session["tvsfinevisa"] = txtextensionvisafine.Text;
            Session["tvstxtallpaid"] = txtextensionpaidcount.Text;
            Session["tvstxtallacr"] = txtextensionpaidacr.Text;
        }

        protected void grid_DataBinding(object sender, EventArgs e)
        {
            Session["tvsstatsDATE1"] = datefilter1.Date;
            Session["tvsstatsDATE2"] = datefilter2.Date;
            gridimplementora.DataSource = sqlimplementora;
            gridimplementorb.DataSource = sqlimplementorb;
            gridassessor.DataSource = sqlassessor;
        }
    }
}