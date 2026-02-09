using BIIS_PORTAL.cqss.data;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Diagnostics;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.ccis
{
    public partial class ccs_cert_stats : System.Web.UI.Page
    {
        OracleConnection ConnTravel = new OracleConnection(ConfigurationManager.ConnectionStrings["TRAVEL_CONN_CQ"].ConnectionString);
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                return;
            Rebind();
        }
        void Rebind()
        {
            ASPxGridViewTravel.DataSource = Session["DS_TRAVEL"]; 
        }
        protected void ASPxGridViewTravel_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            //if (e.Parameters == "search")
            //{
                ASPxGridViewTravel.FilterExpression = null;
                var sw = Stopwatch.StartNew();
                ASPxGridViewTravel.DataSource = null;
                ASPxGridViewTravel.DataBind();
                ASPxGridViewTravel.JSProperties["cpError"] = null;
                var result = new List<TravelSearchResponse>();
                try
                {
                    if (ConnTravel.State != ConnectionState.Open)
                    {
                        ConnTravel.Open();
                    }
                    using (var cmd = ConnTravel.CreateCommand())
                    {
                        cmd.CommandText = "SELECT *  FROM TRAVEL_MSTR WHERE CATSEARCH(CQ_SEARCH, '" + applic_txt.Text + "' , null) > 0 ORDER BY TRAVEL_DATE DESC ";
                        using (var dr = cmd.ExecuteReader())
                        {
                            cmd.FetchSize = cmd.RowSize * 1000;
                            if (cmd.RowSize > 10000)
                            {
                                cmd.FetchSize = cmd.RowSize * 10000;
                            }
                            while (dr.Read())
                            {
                                var data = new TravelSearchResponse()
                                {
                                    TRAVEL_ID = dr["TRAVEL_ID"],
                                    LASTNAME = dr["LASTNAME"],
                                    GIVENNAME = dr["GIVENNAME"],
                                    BDATE = dr["BDATE"],
                                    MIDDLENAME = dr["MIDDLENAME"],
                                    GENDER = dr["GENDER"],
                                    CTRY_CITZ = dr["CTRY_CITZ"],
                                    TRAVEL_TYPE = dr["TRAVEL_TYPE"],
                                    TRAVEL_DATE = dr["TRAVEL_DATE"],
                                    TRAVEL_PORT = dr["TRAVEL_PORT"],
                                    FLIGHT_NO = dr["FLIGHT_NO"],
                                    ORIGIN = dr["ORIGIN"],
                                    DESTINATION = dr["DESTINATION"],
                                    TRAVEL_DOC_NUM = dr["TRAVEL_DOC_NUM"],
                                    FULLNAME = dr["FULLNAME"],
                                    ADMIT_STATUS = dr["ADMIT_STATUS"],
                                    PRIMARY_OFFICER = dr["PRIMARY_OFFICER"],
                                    PRIMARY_NOTES = dr["PRIMARY_NOTES"],
                                    SECONDARY_OFFICER = dr["SECONDARY_OFFICER"],
                                    SECONDARY_NOTES = dr["SECONDARY_NOTES"],
                                    SUPERVISOR_OR_REFERRED_TO = dr["SUPERVISOR_OR_REFERRED_TO"],

                                    DataSource = "TRAVEL_MSTR",
                                };
                                result.Add(data);
                            }

                        }
                    }

                    //Travel DOT
                    using (var cmd = ConnTravel.CreateCommand())
                    {
                        cmd.CommandText = " SELECT PORT AS TRAVEL_PORT, SURNAME AS LASTNAME, FIRSTNAME AS GIVENNAME, MIDDLENAME, CITZ AS CTRY_CITZ, BIRTHDATE AS BDATE, TRAVEL_DATE, FLIGHT_NO, IMMIG_STAT AS ADMIT_STATUS, AUTHO_STAY AS PERIOD_OF_STAY, SEX AS GENDER, PASSPORT AS TRAVEL_DOC_NUM, EXPRY_DATE, TRAVEL_TYPE, TRAVEL_ID FROM TRAVEL_DOT WHERE CATSEARCH(CQ_SEARCH, '" + applic_txt.Text + "', NULL) > 0 ORDER BY TRAVEL_DATE DESC";

                        using (var dr = cmd.ExecuteReader())
                        {
                            cmd.FetchSize = cmd.RowSize * 1000;

                            if (cmd.RowSize > 10000)
                            {
                                cmd.FetchSize = cmd.RowSize * 10000;
                            }
                            while (dr.Read())
                            {
                                var data = new TravelSearchResponse()
                                {
                                    TRAVEL_ID = dr["TRAVEL_ID"],
                                    LASTNAME = dr["LASTNAME"],
                                    GIVENNAME = dr["GIVENNAME"],
                                    BDATE = dr["BDATE"],
                                    MIDDLENAME = dr["MIDDLENAME"],
                                    GENDER = dr["GENDER"],
                                    CTRY_CITZ = dr["CTRY_CITZ"],
                                    TRAVEL_TYPE = dr["TRAVEL_TYPE"],
                                    TRAVEL_DATE = dr["TRAVEL_DATE"],
                                    TRAVEL_PORT = dr["TRAVEL_PORT"],
                                    FLIGHT_NO = dr["FLIGHT_NO"],
                                    TRAVEL_DOC_NUM = dr["TRAVEL_DOC_NUM"],
                                    ADMIT_STATUS = dr["ADMIT_STATUS"],

                                    //PRIMARY_OFFICER = dr["PRIMARY_OFFICER"],
                                    //PRIMARY_NOTES = dr["PRIMARY_NOTES"],
                                    //SECONDARY_OFFICER = dr["SECONDARY_OFFICER"],
                                    //SECONDARY_NOTES = dr["SECONDARY_NOTES"],
                                    //SUPERVISOR_OR_REFERRED_TO = dr["SUPERVISOR_OR_REFERRED_TO"],

                                    DataSource = "TRAVEL_DOT",
                                };
                                result.Add(data);
                            }
                        }
                    }

                    //////////////////////////////////////////////    ETRAVEL_MSTR
                    using (var cmd = ConnTravel.CreateCommand())
                    {
                        cmd.CommandText = " SELECT * FROM ETRAVEL_MSTR WHERE CATSEARCH(CQ_SEARCH, '" + applic_txt.Text + "', NULL) > 0 ORDER BY TRAVEL_DATE DESC";

                        using (var dr = cmd.ExecuteReader())
                        {
                            cmd.FetchSize = cmd.RowSize * 1000;

                            if (cmd.RowSize > 10000)
                            {
                                cmd.FetchSize = cmd.RowSize * 10000;
                            }
                            while (dr.Read())
                            {
                                var data = new TravelSearchResponse()
                                {
                                    TRAVEL_ID = dr["TRAVEL_ID"],
                                    LASTNAME = dr["LASTNAME"],
                                    GIVENNAME = dr["GIVENNAME"],
                                    BDATE = dr["BDATE"],
                                    MIDDLENAME = dr["MIDDLENAME"],
                                    GENDER = dr["GENDER"],
                                    CTRY_CITZ = dr["CTRY_CITZ"],
                                    TRAVEL_TYPE = dr["TRAVEL_TYPE"],
                                    TRAVEL_DATE = dr["TRAVEL_DATE"],
                                    TRAVEL_PORT = dr["TRAVEL_PORT"],
                                    FLIGHT_NO = dr["FLIGHT_NO"],
                                    ORIGIN = dr["ORIGIN"],
                                    DESTINATION = dr["DESTINATION"],
                                    TRAVEL_DOC_NUM = dr["TRAVEL_DOC_NUM"],
                                    FULLNAME = dr["FULLNAME"],
                                    ADMIT_STATUS = dr["ADMIT_STATUS"],
                                    PRIMARY_OFFICER = dr["PRIMARY_OFFICER"],
                                    PRIMARY_NOTES = dr["PRIMARY_NOTES"],
                                    DIS_SECONDARY_OFFICER = dr["DIS_SECONDARY_OFFICER"],
                                    DIS_SECONDARY_NOTES = dr["DIS_SECONDARY_NOTES"],
                                    TCEU_SECONDARY_OFFICER = dr["TCEU_SECONDARY_OFFICER"],
                                    TCEU_SECONDARY_NOTES = dr["TCEU_SECONDARY_NOTES"],
                                    SUPERVISOR_OR_REFERRED_TO = dr["SUPERVISOR_OR_REFERRED_TO"],
                                    DataSource = "ETRAVEL_MSTR",
                                };
                                result.Add(data);
                            }
                        }
                    }


                    ////////////////////////////////////////////////
                    //Travel Without TravelId
                    using (var cmd = ConnTravel.CreateCommand())
                    {
                        cmd.CommandText = " SELECT PORT AS TRAVEL_PORT, SURNAME as LASTNAME, FIRSTNAME AS GIVENNAME, MIDDLENAME, CITZ AS CTRY_CITZ, BIRTHDATE AS BDATE, TRAVEL_TYPE, TRAVEL_DATE, TRAVEL_TIME, FLIGHT_NO, IMMIG_STAT AS ADMIT_STATUS, AUTHO_STAY AS PERIOD_OF_STAY, SEX AS GENDER, PASSPORT AS TRAVEL_DOC_NUM, EXPRY_DATE, TRAVEL_ID FROM TRAVEL_NO_TRAVEL_ID WHERE CATSEARCH(CQ_SEARCH, '" + applic_txt.Text + "', NULL) > 0 ORDER BY TRAVEL_DATE DESC";

                        using (var dr = cmd.ExecuteReader())
                        {
                            cmd.FetchSize = cmd.RowSize * 1000;

                            if (cmd.RowSize > 10000)
                            {
                                cmd.FetchSize = cmd.RowSize * 10000;
                            }
                            while (dr.Read())
                            {
                                var data = new TravelSearchResponse()
                                {
                                    TRAVEL_ID = dr["TRAVEL_ID"],
                                    LASTNAME = dr["LASTNAME"],
                                    GIVENNAME = dr["GIVENNAME"],
                                    BDATE = dr["BDATE"],
                                    MIDDLENAME = dr["MIDDLENAME"],
                                    GENDER = dr["GENDER"],
                                    CTRY_CITZ = dr["CTRY_CITZ"],
                                    TRAVEL_TYPE = dr["TRAVEL_TYPE"],
                                    TRAVEL_DATE = dr["TRAVEL_DATE"],
                                    TRAVEL_PORT = dr["TRAVEL_PORT"],
                                    FLIGHT_NO = dr["FLIGHT_NO"],
                                    TRAVEL_DOC_NUM = dr["TRAVEL_DOC_NUM"],
                                    ADMIT_STATUS = dr["ADMIT_STATUS"],

                                    //PRIMARY_OFFICER = dr["PRIMARY_OFFICER"],
                                    //PRIMARY_NOTES = dr["PRIMARY_NOTES"],
                                    //SECONDARY_OFFICER = dr["SECONDARY_OFFICER"],
                                    //SECONDARY_NOTES = dr["SECONDARY_NOTES"],
                                    //SUPERVISOR_OR_REFERRED_TO = dr["SUPERVISOR_OR_REFERRED_TO"],

                                    DataSource = "TRAVEL_NO_TRAVEL_ID",
                                };
                                result.Add(data);
                            }
                        }
                    }
                    ASPxGridViewTravel.JSProperties["cpRecordCount"] = result.Count;
                    ASPxGridViewTravel.DataSource = result;
                    ASPxGridViewTravel.PageIndex = 0;

                    ASPxGridViewTravel.DataBind();
                    Session["DS_TRAVEL"] = result;
                   


                }
                catch (Exception ex)
                {
                    ASPxGridViewTravel.JSProperties["cpError"] = ex.Message;
                    try
                    {
                      
                    }
                    catch (Exception ex1)
                    {

                    }

                }
            //}
        }

        protected void cb_gettravel_id_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            if (ASPxGridViewTravel.GetSelectedFieldValues("TRAVEL_ID").Count == 0)
                return;
            List<object> travelIDprint = ASPxGridViewTravel.GetSelectedFieldValues("TRAVEL_ID");
            string fieldID = "";
            for (var ctr = 0; ctr <= travelIDprint.Count - 1; ctr++)
                fieldID = fieldID + travelIDprint[ctr].ToString() + "','";
            // e.Result = string.Format("TravelCertificate.aspx?TRAVEL_ID={0}", fieldID);
            fieldID = fieldID.Remove(fieldID.Length - 3);
            Session["TRAVEL_ID"] = fieldID;
            Session["ID_COUNT"] = travelIDprint.Count;
        }

    }
}