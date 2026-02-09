using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;
using System.Configuration;
using Oracle.ManagedDataAccess.Types;
using System.Drawing;
using BIIS_PORTAL.swp.classes;
using System.IO;
using DevExpress.Web;
using System.Data;

namespace BIIS_PORTAL.swp
{
    public partial class swpmain : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            ListBoxColumn location = new ListBoxColumn("LOCATION_NAME");
            ListBoxColumn ipaddress = new ListBoxColumn("IP_ADDRESS");
            ListBoxColumn username = new ListBoxColumn("USERNAME");
            ListBoxColumn password = new ListBoxColumn("PASSWORD");

            ipaddress.Visible = false;
            username.Visible = false;
            password.Visible = false;

            cmbports.Columns.Add(location);
            cmbports.Columns.Add(ipaddress);
            cmbports.Columns.Add(username);
            cmbports.Columns.Add(password);

            if (IsCallback)
            {
                string connectionstring = String.Format(@"DATA SOURCE={0};PASSWORD={1};USER ID={2}", cmbports.SelectedItem.GetFieldValue("IP_ADDRESS").ToString(), cmbports.SelectedItem.GetFieldValue("PASSWORD").ToString(), cmbports.SelectedItem.GetFieldValue("USERNAME").ToString());
                using (OracleConnection dbconnect = new OracleConnection(connectionstring))
                {
                    string dbcommandstring = "SELECT B.APPLIC_ID, A.LASTNAME, A.FIRSTNAME, A.MIDDLENAME, A.LASTNAME || ', ' || A.FIRSTNAME || ' ' || A.MIDDLENAME AS FULLANAME, C.CTRY_NAME, TO_CHAR(A.BDATE, 'DD MON YYYY') AS BDATE, A.GENDER, D.NO_STREET || ' ' || D.VILLAGE || ', ' || D.CTYMUN || ' ' || D.PROVINCE || ', ' || D.ZIPCODE AS ADDRESS, E.SWP_NO, F.PET_NAME, '' AS NATURE, G.NO_STREET || ' ' || G.VILLAGE || ', ' || G.CITYMUN || ' ' || G.PROVINCE || ', ' || G.ZIPCODE AS PETADDRESS, F.POSITION, H.MORNO, I.EORNO, J.VALIDFROM, J.VALIDUNTIL, H.MORDATE, B.DATERCVD FROM PROFILE_MSTR A, APPLIC_MSTR B, CITIZENSHIP C, PHIL_ADDRS D, SWP_MSTR E, PETITIONER F, PETITIONER_ADDRS G, ORMISC H, OREXPR I, APPROVAL J WHERE A.PROFILE_ID = B.PROFILE_ID AND B.APPLIC_ID = D.APPLIC_ID AND B.APPLIC_ID = E.APPLIC_ID AND B.APPLIC_ID = F.APPLIC_ID AND B.APPLIC_ID = G.APPLIC_ID AND B.APPLIC_ID = H.APPLIC_ID AND B.APPLIC_ID = I.APPLIC_ID AND B.APPLIC_ID = J.APPLIC_ID AND D.APPLIC_ID = E.APPLIC_ID AND D.APPLIC_ID = F.APPLIC_ID AND D.APPLIC_ID = G.APPLIC_ID AND D.APPLIC_ID = H.APPLIC_ID AND D.APPLIC_ID = I.APPLIC_ID AND D.APPLIC_ID = J.APPLIC_ID AND E.APPLIC_ID = F.APPLIC_ID AND E.APPLIC_ID = G.APPLIC_ID AND E.APPLIC_ID = H.APPLIC_ID AND E.APPLIC_ID = I.APPLIC_ID AND E.APPLIC_ID = J.APPLIC_ID AND F.APPLIC_ID = G.APPLIC_ID AND F.APPLIC_ID = H.APPLIC_ID AND F.APPLIC_ID = I.APPLIC_ID AND F.APPLIC_ID = J.APPLIC_ID AND G.APPLIC_ID = H.APPLIC_ID AND G.APPLIC_ID = I.APPLIC_ID AND G.APPLIC_ID = J.APPLIC_ID AND H.APPLIC_ID = I.APPLIC_ID AND H.APPLIC_ID = J.APPLIC_ID AND I.APPLIC_ID = J.APPLIC_ID AND A.CTRY_CITZ = C.CTRY_CODE3 AND B.APPLIC_CODE = '050' AND B.STATUS_CODE = '067'";
                    using (OracleCommand dbcommand = new OracleCommand(dbcommandstring, dbconnect))
                    {
                        dbconnect.Open();
                        using (OracleDataReader dbreader = dbcommand.ExecuteReader())
                        {
                            DataTable temptable = new DataTable();
                            temptable.Load(dbreader);
                            gridswpmain.DataSource = temptable;
                            gridswpmain.DataBind();
                        }
                        dbconnect.Close();
                    }
                }
            }
        }

        protected void cbp_print_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            Session["SWP_APPLICNO"] = gridswpmain.GetRowValues(gridswpmain.FocusedRowIndex, "APPLIC_ID").ToString();
            Session["SWP_FULLNAME"] = gridswpmain.GetRowValues(gridswpmain.FocusedRowIndex, "FULLANAME").ToString();
            Session["SWP_CITIZENSHIP"] = gridswpmain.GetRowValues(gridswpmain.FocusedRowIndex, "CTRY_NAME").ToString();
            Session["SWP_BIRTHDATE"] = gridswpmain.GetRowValues(gridswpmain.FocusedRowIndex, "BDATE").ToString();
            Session["SWP_SEX"] = gridswpmain.GetRowValues(gridswpmain.FocusedRowIndex, "GENDER").ToString();
            Session["SWP_ADDRESS"] = gridswpmain.GetRowValues(gridswpmain.FocusedRowIndex, "ADDRESS").ToString();
            Session["SWP_CARDNO"] = getNewID();
            Session["SWP_SWPNO"] = gridswpmain.GetRowValues(gridswpmain.FocusedRowIndex, "SWP_NO").ToString();
            Session["SWP_PETNAME"] = gridswpmain.GetRowValues(gridswpmain.FocusedRowIndex, "PET_NAME").ToString();
            Session["SWP_NATURE"] = gridswpmain.GetRowValues(gridswpmain.FocusedRowIndex, "NATURE").ToString();
            Session["SWP_PETADDRESS"] = gridswpmain.GetRowValues(gridswpmain.FocusedRowIndex, "PETADDRESS").ToString();
            Session["SWP_POSITION"] = gridswpmain.GetRowValues(gridswpmain.FocusedRowIndex, "POSITION").ToString();
            Session["SWP_ISSUEDON"] = gridswpmain.GetRowValues(gridswpmain.FocusedRowIndex, "VALIDFROM").ToString();
            Session["SWP_VALIDUNTIL"] = gridswpmain.GetRowValues(gridswpmain.FocusedRowIndex, "VALIDUNTIL").ToString();
            Session["SWP_MORNO"] = gridswpmain.GetRowValues(gridswpmain.FocusedRowIndex, "MORNO").ToString();
        }

        private string getNewID()
        {
            string newID = "";
            string dateForID = DateTime.Now.ToString("yyyyMMdd");

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_SWP_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "SELECT max(CARD_NO) FROM APPLIC_ID_MSTR WHERE CARD_NO LIKE :CARD_NO";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("CARD_NO", string.Format("{0}{1}", dateForID, '%'));

                    dbConnect.Open();
                    using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                    {
                        if (dbReader.Read())
                        {
                            if (dbReader.IsDBNull(0))
                            {
                                newID = String.Format("{0}{1}", dateForID, "0001");
                            }
                            else
                            {
                                string sID = dbReader[0].ToString().Substring(8, 4);
                                int iID = Convert.ToInt32(sID);
                                iID++;
                                newID = String.Format("{0}{1}", dateForID, iID.ToString("D4"));
                            }
                        }
                    }
                    dbConnect.Close();
                }
            }
            return newID;
        }

        protected void uploadtest_FileUploadComplete(object sender, DevExpress.Web.FileUploadCompleteEventArgs e)
        {
            if (!e.IsValid)
            {
                e.CallbackData = String.Empty;
            }
            string imagefile = String.Format("~/swp/images/{0}{1}", Session["USER_ID"], Path.GetExtension(e.UploadedFile.FileName));
            e.UploadedFile.SaveAs(MapPath(imagefile), true);
            Session["imagefile"] = imagefile;
            e.CallbackData = e.UploadedFile.FileName;
        }

        protected void cbpmain_Callback(object sender, CallbackEventArgsBase e)
        {

        }
    }
}