using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace BIIS_PORTAL.Student
{
    public partial class student_main : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //Session["FULLNAME"] = "SAMPLE ENCODER";
            try
            {
                string Ipaddress = Request.UserHostAddress.ToString();
                if (Ipaddress.Contains("172.16.90."))
                {
                    Session["Student_locationcode"] = "406";
                    cmbSubports.SelectedIndex = 0;
                }
                else if (Ipaddress.Contains("172.16.5."))
                {
                    Session["Student_locationcode"] = "117";
                    cmbSubports.SelectedIndex = 2;
                }
                else if (Ipaddress.Contains("172.16.150."))
                {
                    Session["Student_locationcode"] = "404";
                    cmbSubports.SelectedIndex = 1;
                }
                else if (Ipaddress.Contains("10.16.0."))
                {
                    Session["Student_locationcode"] = "101";
                    cmbSubports.SelectedIndex = 0;
                }
                else if (Ipaddress.Contains("10.15.0."))
                {
                    Session["Student_locationcode"] = "101";
                    cmbSubports.SelectedIndex = 0;
                }
                else if (Ipaddress.Contains("::1"))
                {
                    Session["Student_locationcode"] = "101";
                    cmbSubports.SelectedIndex = 0;
                }
                else
                {
                    Session["Student_locationcode"] = "101";
                    cmbSubports.SelectedIndex = 0;
                }
                cmb_searchCitz.DataSourceID = "sql_stud_citizenship";
                txtCitz_stud.DataSourceID = "sql_stud_citizenship";
                txtschool_stud.DataSourceID = "sql_stud_school";
                Session["studentICNO"] = txtstud_ICNO.Text;
                if (Page.IsPostBack)
                {
                    Session["studentapplictype"] = cmb_stud_applicationtype.Value;
                    searchresults();
                }
                else
                {
                    using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_Student"].ConnectionString))
                    {
                        try
                        {
                            try
                            {
                                con.Open();
                            }
                            catch (Exception)
                            {
                                return;
                            }
                            using (OracleCommand cmd = con.CreateCommand())
                            {
                                cmd.Parameters.Clear();
                                cmd.CommandText = "SELECT TYPESTUD FROM STUDENT WHERE ICNO='" + Session["studentICNO"] + "'";
                                using (OracleDataReader dr = cmd.ExecuteReader())
                                {
                                    while (dr.Read())
                                    {
                                        switch (dr["TYPESTUD"].ToString())
                                        {
                                            case "N":
                                                cmb_stud_applicationtype.Value = "N";
                                                Session["studentapplictype"] = "N";
                                                break;
                                            case "C":
                                                cmb_stud_applicationtype.Value = "C";
                                                Session["studentapplictype"] = "C";
                                                break;
                                            default:
                                                cmb_stud_applicationtype.Value = "E";
                                                Session["studentapplictype"] = "E";
                                                break;
                                        }
                                    }
                                }
                            }
                        }
                        catch { }
                    }
                }

            }
            catch { }
        }

        protected void searchresults()
        {
            frmstud_mainlayout.Dispose();
            Session["searchValues"] = txt_searchNumber.Text.ToUpper();
            Session["searchType"] = cmb_stud_searchby.SelectedItem;

            string tempsql = "SELECT ICNO, SURNAME || ', '|| FIRSTNAME || ' ' || MIDDLENAME AS FULLNAME, SEX AS GENDER, TO_CHAR(BIRTHDATE,'DD MON YYYY') AS BIRTHDATE, CITIZENSHIP, SCHOOL, LOCATION, APPLIC_STATUS FROM (SELECT ICNO, SURNAME, FIRSTNAME, MIDDLENAME, SEX, BIRTHDATE, CITIZENSHIP, SCHOOL, 'SVS' AS LOCATION, APPLIC_STATUS FROM STUDENT UNION ALL SELECT ICNO, SURNAME, FIRSTNAME, MIDDLENAME, SEX, BIRTHDATE, CITIZENSHIP, SCHOOL, 'JMALL' AS LOCATION, APPLIC_STATUS FROM STUDENT_JMALL UNION ALL SELECT ICNO, SURNAME, FIRSTNAME, MIDDLENAME, SEX, BIRTHDATE, CITIZENSHIP, SCHOOL, 'ANGELES' AS LOCATION, APPLIC_STATUS FROM STUDENT_ANGELES) WHERE";
            string searchValues = Session["searchValues"].ToString();
            string searchType = Session["searchType"].ToString();

            switch (searchType)
            {
                case "ICNO":
                    tempsql += " ICNO ='" + searchValues + "'"; break;
                case "ORNO":
                    tempsql += " ORNO_REG ='" + searchValues + "'"; break;
                case "NAME":
                    tempsql += " (SURNAME LIKE '" + searchValues + "%' OR FIRSTNAME LIKE '" + searchValues + "%')";
                    if (txt_searchDOB.Text != "")
                    {
                        tempsql += " AND TO_CHAR(BIRTHDATE,'MM/DD/YYYY')='" + Convert.ToDateTime(txt_searchDOB.Text).ToString("MM/dd/yyyy") + "'";
                    }
                    if (cmb_searchCitz.Text != "")
                    {
                        tempsql += " AND CITIZENSHIP IN (SELECT CTRY_CODE3 FROM CITIZENSHIP WHERE CTRY_CODE3='" + cmb_searchCitz.Text.ToString() + "')";
                    }
                    break;
                default:
                    tempsql += " SCHOOL LIKE '" + searchValues + "%'"; break;
            }
            sql_studentdb_searchresults.SelectCommand = tempsql;
        }

        protected void stud_getdata_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
            {
                if (Session["student_antirefresher"] == "NOPE")
                {
                    Session["student_antirefresher"] = "OKAY";
                }
                else
                {
                    if (cmb_stud_database.Value == "VIMS")
                    {
                        using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS"].ConnectionString))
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
                                cmd.CommandText = "SELECT LASTNAME, FIRSTNAME, MIDDLENAME, BDATE, GENDER, CTRY_CITZ FROM PROFILE_MSTR WHERE PROFILE_ID IN (SELECT A.PROFILE_ID FROM APPLIC_MSTR A, ORMISC B WHERE A.APPLIC_ID=B.APPLIC_ID AND B.MORNO='" + txt_searchNumber.Text.ToUpper() + "')";

                                using (OracleDataReader dr = cmd.ExecuteReader())
                                {
                                    while (dr.Read())
                                    {
                                        txtsurname_stud.Text = dr["LASTNAME"].ToString();
                                        txtfirstname_stud.Text = dr["FIRSTNAME"].ToString();
                                        txtmiddlename_stud.Text = dr["MIDDLENAME"].ToString();
                                        txtdob_stud.Text = dr["BDATE"].ToString();
                                        txtpassport_stud.Text = dr["PASSPORT"].ToString();
                                        txtCitz_stud.Text = dr["CTRY_CITZ"].ToString();
                                        cmbGender.Text = dr["GENDER"].ToString();
                                    }
                                }

                                cmd.Parameters.Clear();
                                cmd.CommandText = "SELECT APPLIC_ID, MORNO, MORAMT FROM ORMISC WHERE MORNO='" + txt_searchNumber.Text.ToUpper() + "'";

                                using (OracleDataReader dr = cmd.ExecuteReader())
                                {
                                    while (dr.Read())
                                    {
                                        txtmorno_stud.Text = dr["MORNO"].ToString();
                                        txtmoramt_stud.Text = dr["MORAMT"].ToString();
                                        txtapplicid_stud.Text = dr["APPLIC_ID"].ToString();
                                    }
                                }

                                cmd.Parameters.Clear();
                                cmd.CommandText = "SELECT EORNO, EORAMT FROM OREXPR WHERE APPLIC_ID='" + txtapplicid_stud.Text + "'";

                                using (OracleDataReader dr = cmd.ExecuteReader())
                                {
                                    while (dr.Read())
                                    {
                                        txteorno_stud.Text = dr["EORNO"].ToString();
                                        txteoramt_stud.Text = dr["EORAMT"].ToString();
                                    }
                                }
                            }
                        }

                    }
                    else if (cmb_stud_database.Value == "STUDENT" || Session["StudSearch"] == "STUDENT")
                    {
                        try
                        { txtstud_ICNO.Text = Session["stud_ICNOTEMP"].ToString(); }
                        catch { }
                        try
                        { txtstud_studentid.Text = Session["stud_STUDENTID"].ToString(); }
                        catch { }

                        string temp = stud_grsearchresults.GetRowValues(stud_grsearchresults.FocusedRowIndex, "ICNO").ToString();
                        sql_stud_studentdb.SelectCommand = "SELECT STUDENT_ID, ICNO, SURNAME, FIRSTNAME, MIDDLENAME, BIRTHDATE, PASSPORT, CITIZENSHIP, ADDRESS_STREET, ADDRESS_BRGY, ADDRESS_CITY, ADDRESS_PROV, ZIPCODE, VALID_UNTIL, SCHOOL, SCHL_NO, SCHL_STREET, SCHL_BRGY, SCHL_CITY, SCHL_PROV, SCHL_ZIP, COURSE, REMARKS, FIRSTYEAR, SECONDYEAR, THIRDYEAR, FOURTHYEAR, STATUS, CONVERSION_FEE,FILING_FEE,IMPLEMENT_FEE,VISA_FEE,EXTENSION_FEE,EXPRESS_FEE,FINES,LRF_FEE,APPLIC_STATUS, DATE_OR, ORNO_REG, ORNO_EXPRS, APPLIC_ID FROM (SELECT STUDENT_ID, ICNO, SURNAME, FIRSTNAME, MIDDLENAME, BIRTHDATE, PASSPORT, CITIZENSHIP, ADDRESS_STREET, ADDRESS_BRGY, ADDRESS_CITY, ADDRESS_PROV, ZIPCODE, VALID_UNTIL, SCHOOL, SCHL_NO, SCHL_STREET, SCHL_BRGY, SCHL_CITY, SCHL_PROV, SCHL_ZIP, COURSE, REMARKS, TO_CHAR(FIRSTYEAR) AS FIRSTYEAR, TO_CHAR(SECONDYEAR) AS SECONDYEAR, TO_CHAR(THIRDYEAR) AS THIRDYEAR, TO_CHAR(FOURTHYEAR) AS FOURTHYEAR, TO_CHAR(STATUS) as STATUS, CONVERSION_FEE,FILING_FEE,IMPLEMENT_FEE,VISA_FEE,EXTENSION_FEE,EXPRESS_FEE,FINES,LRF_FEE,APPLIC_STATUS, DATE_OR, ORNO_REG, ORNO_EXPRS, APPLIC_ID FROM STUDENT UNION ALL SELECT STUDENT_ID, ICNO, SURNAME, FIRSTNAME, MIDDLENAME, BIRTHDATE, PASSPORT, CITIZENSHIP, ADDRESS_STREET, ADDRESS_BRGY, ADDRESS_CITY, ADDRESS_PROV, ZIPCODE, VALID_UNTIL, SCHOOL, SCHL_NO, SCHL_STREET, SCHL_BRGY, SCHL_CITY, SCHL_PROV, SCHL_ZIP, COURSE, REMARKS, TO_CHAR(FIRSTYEAR) AS FIRSTYEAR, TO_CHAR(SECONDYEAR) AS SECONDYEAR, TO_CHAR(THIRDYEAR) AS THIRDYEAR, TO_CHAR(FOURTHYEAR) AS FOURTHYEAR, TO_CHAR(STATUS)  AS STATUS, CONVERSION_FEE,FILING_FEE,IMPLEMENT_FEE,VISA_FEE,EXTENSION_FEE,EXPRESS_FEE,FINES,LRF_FEE,APPLIC_STATUS, DATE_OR, ORNO_REG, ORNO_EXPRS, APPLIC_ID FROM STUDENT_ANGELES UNION ALL SELECT STUDENT_ID, ICNO, SURNAME, FIRSTNAME, MIDDLENAME, BIRTHDATE, PASSPORT, CITIZENSHIP, ADDRESS_STREET, ADDRESS_BRGY, ADDRESS_CITY, ADDRESS_PROV, ZIPCODE, VALID_UNTIL, SCHOOL, SCHL_NO, SCHL_STREET, SCHL_BRGY, SCHL_CITY, SCHL_PROV, SCHL_ZIP, COURSE, REMARKS, TO_CHAR(FIRSTYEAR) AS FIRSTYEAR, TO_CHAR(SECONDYEAR) AS SECONDYEAR, TO_CHAR(THIRDYEAR) AS THIRDYEAR, TO_CHAR(FOURTHYEAR) AS FOURTHYEAR, TO_CHAR(STATUS) AS STATUS, CONVERSION_FEE,FILING_FEE,IMPLEMENT_FEE,VISA_FEE,EXTENSION_FEE,EXPRESS_FEE,FINES,LRF_FEE,APPLIC_STATUS,DATE_OR, ORNO_REG, ORNO_EXPRS, APPLIC_ID FROM STUDENT_JMALL) WHERE ICNO='" + temp + "'";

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
                                cmd.CommandText = "SELECT CTRY_CODE3 FROM CITIZENSHIP WHERE CTRY_CODE3 IN (SELECT CITIZENSHIP FROM STUDENT WHERE ICNO='" + temp.Replace(" ", "") + "' )";
                                //cmd.CommandText = "SELECT CITIZENSHIP FROM STUDENT WHERE ICNO='" + temp.Replace(" ", "") + "'";

                                using (OracleDataReader dr = cmd.ExecuteReader())
                                {
                                    while (dr.Read())
                                    {
                                        txtCitz_stud.Text = dr["CTRY_CODE3"].ToString();

                                    }
                                }
                            }
                        }
                    }
                }

            }
            catch
            { }

        }

        public void getStudentnextid()
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_Student"].ConnectionString))
            {
                try
                {
                    con.Open();
                    using (OracleCommand cmd = con.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "SELECT PROFILEAPP_SEQ.NEXTVAL FROM DUAL";
                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                txtstud_studentid.Text = DateTime.Now.ToString("yy") + Session["Student_locationcode"] + DateTime.Now.ToString("mmss") + string.Format("{0:000000}", dr["NEXTVAL"].ToString());
                                Session["stud_STUDENTID"] = txtstud_studentid.Text;
                            }
                        }
                    }
                }
                catch { }

            }
        }

        protected void cmbsubmitapplication_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            ///saving
            string strCount = "0";
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_Student"].ConnectionString))
            {
                try
                {
                    con.Open();
                    using (OracleCommand cmd = con.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "SELECT COUNT(1) FROM STUDENT WHERE ICNO='" + txtstud_ICNO.Text + "'";

                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                strCount = dr["COUNT(1)"].ToString();
                            }
                        }
                    }

                    if (strCount == "0")
                    {
                        getStudentnextid();

                        Session["stud_ICNOTEMP"] = txtstud_ICNO.Text;
                        string sql = string.Format("INSERT INTO STUDENT (STUDENT_ID, ICNO, SURNAME, FIRSTNAME, MIDDLENAME, BIRTHDATE, PASSPORT, CITIZENSHIP, SEX, ADDRESS_STREET, ADDRESS_BRGY, ADDRESS_CITY, ADDRESS_PROV, ZIPCODE, VALID_UNTIL, TYPESTUD, ENCODER) VALUES    (:STUDENT_ID, :ICNO, :SURNAME, :FIRSTNAME, :MIDDLENAME,'" + Convert.ToDateTime(txtdob_stud.Text).ToString("dd-MMM-yyyy").ToUpper() + "', :PASSPORT, :CITIZENSHIP, :SEX, :ADDRESS_STREET,  :ADDRESS_BRGY, :ADDRESS_CITY, :ADDRESS_PROV, :ZIPCODE, '" + Convert.ToDateTime(txtvaliduntil.Text).ToString("dd-MMM-yyyy").ToUpper() + "', :TYPESTUD, :ENCODER)");
                        //string sql = string.Format("INSERT INTO STUDENT (ICNO, SURNAME, FIRSTNAME, MIDDLENAME, BIRTHDATE, PASSPORT, CITIZENSHIP, SEX, ADDRESS_STREET, ADDRESS_BRGY, ADDRESS_CITY, ADDRESS_PROV, ZIPCODE, VALID_UNTIL, TYPESTUD) VALUES('" + txtstud_ICNO.Text + "','" + txtsurname_stud.Text.ToUpper() + "','" + txtfirstname_stud.Text.ToUpper() + "','" + txtmiddlename_stud.Text.ToUpper() + "','" + Convert.ToDateTime(txtdob_stud.Text).ToString("dd-MMM-yyyy").ToUpper() + "','" + txtpassport_stud.Text.ToUpper() + "','" + txtCitz_stud.Text.ToUpper() + "','" + cmbGender.Value.ToString().ToUpper() + "','" + txtstreet_stud.Text.ToUpper() + "','" + txtbrgy_stud.Text.ToUpper() + "','" + txtcity_stud.Text.ToUpper() + "','" + txtprov_stud.Text.ToUpper() + "','" + txtzipcode_stud.Text.ToUpper() + "','" + Convert.ToDateTime(txtvaliduntil.Text).ToString("dd-MMM-yyyy").ToUpper() + "','" + cmb_stud_applicationtype.Value) + "')";
                        using (OracleCommand cmd = new OracleCommand(sql, con))
                        {
                            cmd.Parameters.Add(":STUDENT_ID", OracleDbType.Varchar2).Value = txtstud_studentid.Text;
                            cmd.Parameters.Add(":ICNO", OracleDbType.Varchar2).Value = txtstud_ICNO.Text;
                            cmd.Parameters.Add(":SURNAME", OracleDbType.Varchar2).Value = txtsurname_stud.Text.ToUpper();
                            cmd.Parameters.Add(":FIRSTNAME", OracleDbType.Varchar2).Value = txtfirstname_stud.Text.ToUpper();
                            cmd.Parameters.Add(":MIDDLENAME", OracleDbType.Varchar2).Value = txtmiddlename_stud.Text.ToUpper();
                            cmd.Parameters.Add(":PASSPORT", OracleDbType.Varchar2).Value = txtpassport_stud.Text.ToUpper();
                            cmd.Parameters.Add(":CITIZENSHIP", OracleDbType.Varchar2).Value = txtCitz_stud.Text.ToUpper();
                            cmd.Parameters.Add(":SEX", OracleDbType.Varchar2).Value = cmbGender.Value.ToString();
                            cmd.Parameters.Add(":ADDRESS_STREET", OracleDbType.Varchar2).Value = txtstreet_stud.Text.ToUpper();
                            cmd.Parameters.Add(":ADDRESS_BRGY", OracleDbType.Varchar2).Value = txtbrgy_stud.Text.ToUpper();
                            cmd.Parameters.Add(":ADDRESS_CITY", OracleDbType.Varchar2).Value = txtcity_stud.Text.ToUpper();
                            cmd.Parameters.Add(":ADDRESS_PROV", OracleDbType.Varchar2).Value = txtprov_stud.Text.ToUpper();
                            cmd.Parameters.Add(":ZIPCODE", OracleDbType.Varchar2).Value = txtzipcode_stud.Text.ToUpper();
                            cmd.Parameters.Add(":TYPESTUD", OracleDbType.Varchar2).Value = cmb_stud_applicationtype.Value;
                            cmd.Parameters.Add(":ENCODER", OracleDbType.Varchar2).Value = Session["FULLNAME"].ToString();
                            cmd.ExecuteNonQuery();
                            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alertMessage", "alert('Save successful!')", true);
                        }
                        //sql_stud_studentdb.SelectCommand = "SELECT ICNO, SURNAME, FIRSTNAME, MIDDLENAME, BIRTHDATE, PASSPORT, CITIZENSHIP, ADDRESS_STREET, ADDRESS_BRGY, ADDRESS_CITY, ADDRESS_PROV, ZIPCODE, VALID_UNTIL, SCHOOL, SCHL_NO, SCHL_STREET, SCHL_BRGY, SCHL_CITY, SCHL_PROV, SCHL_ZIP, COURSE, REMARKS, FIRSTYEAR, SECONDYEAR, THIRDYEAR, FOURTHYEAR, STATUS FROM (SELECT ICNO, SURNAME, FIRSTNAME, MIDDLENAME, BIRTHDATE, PASSPORT, CITIZENSHIP, ADDRESS_STREET, ADDRESS_BRGY, ADDRESS_CITY, ADDRESS_PROV, ZIPCODE, VALID_UNTIL, SCHOOL, SCHL_NO, SCHL_STREET, SCHL_BRGY, SCHL_CITY, SCHL_PROV, SCHL_ZIP, COURSE, REMARKS, TO_CHAR(FIRSTYEAR) AS FIRSTYEAR, TO_CHAR(SECONDYEAR) AS SECONDYEAR, TO_CHAR(THIRDYEAR) AS THIRDYEAR, TO_CHAR(FOURTHYEAR) AS FOURTHYEAR, TO_CHAR(STATUS) as STATUS FROM STUDENT UNION ALL SELECT ICNO, SURNAME, FIRSTNAME, MIDDLENAME, BIRTHDATE, PASSPORT, CITIZENSHIP, ADDRESS_STREET, ADDRESS_BRGY, ADDRESS_CITY, ADDRESS_PROV, ZIPCODE, VALID_UNTIL, SCHOOL, SCHL_NO, SCHL_STREET, SCHL_BRGY, SCHL_CITY, SCHL_PROV, SCHL_ZIP, COURSE, REMARKS, TO_CHAR(FIRSTYEAR) AS FIRSTYEAR, TO_CHAR(SECONDYEAR) AS SECONDYEAR, TO_CHAR(THIRDYEAR) AS THIRDYEAR, TO_CHAR(FOURTHYEAR) AS FOURTHYEAR, TO_CHAR(STATUS)  AS STATUS FROM STUDENT_ANGELES UNION ALL SELECT ICNO, SURNAME, FIRSTNAME, MIDDLENAME, BIRTHDATE, PASSPORT, CITIZENSHIP, ADDRESS_STREET, ADDRESS_BRGY, ADDRESS_CITY, ADDRESS_PROV, ZIPCODE, VALID_UNTIL, SCHOOL, SCHL_NO, SCHL_STREET, SCHL_BRGY, SCHL_CITY, SCHL_PROV, SCHL_ZIP, COURSE, REMARKS, TO_CHAR(FIRSTYEAR) AS FIRSTYEAR, TO_CHAR(SECONDYEAR) AS SECONDYEAR, TO_CHAR(THIRDYEAR) AS THIRDYEAR, TO_CHAR(FOURTHYEAR) AS FOURTHYEAR, TO_CHAR(STATUS) AS STATUS FROM STUDENT_JMALL) WHERE ICNO='" + txtstud_ICNO.Text + "'";

                    }
                    else
                    {
                        string studentid_temp = "";
                        using (OracleCommand cmd = con.CreateCommand())
                        {
                            cmd.Parameters.Clear();
                            cmd.CommandText = "SELECT STUDENT_ID FROM STUDENT WHERE ICNO='" + txtstud_ICNO.Text + "'";

                            using (OracleDataReader dr = cmd.ExecuteReader())
                            {
                                while (dr.Read())
                                {
                                    studentid_temp = dr["STUDENT_ID"].ToString();
                                }
                            }
                        }
                        if (studentid_temp == "")
                        {
                            getStudentnextid();
                        }

                        string sql = string.Format("UPDATE STUDENT SET STUDENT_ID = :STUDENT_ID, ICNO = :ICNO, SURNAME = :SURNAME, FIRSTNAME = :FIRSTNAME, MIDDLENAME = :MIDDLENAME, BIRTHDATE = '" + Convert.ToDateTime(txtdob_stud.Text).ToString("dd-MMM-yyyy").ToUpper() + "', PASSPORT = :PASSPORT, CITIZENSHIP = :CITIZENSHIP, ADDRESS_STREET = :ADDRESS_STREET, ADDRESS_BRGY = :ADDRESS_BRGY, ADDRESS_CITY = :ADDRESS_CITY, ADDRESS_PROV = :ADDRESS_PROV, ZIPCODE = :ZIPCODE, VALID_UNTIL='" + Convert.ToDateTime(txtvaliduntil.Text).ToString("dd-MMM-yyyy").ToUpper() + "', TYPESTUD = :TYPESTUD, ENCODER = :ENCODER, UPDATED_BY = :UPDATED_BY WHERE ICNO='" + txtstud_ICNO.Text + "'");
                        using (OracleCommand cmd = new OracleCommand(sql, con))
                        {
                            cmd.Parameters.Add(":STUDENT_ID", OracleDbType.Varchar2).Value = txtstud_studentid.Text;
                            cmd.Parameters.Add(":ICNO", OracleDbType.Varchar2).Value = txtstud_ICNO.Text;
                            cmd.Parameters.Add(":SURNAME", OracleDbType.Varchar2).Value = txtsurname_stud.Text.ToUpper();
                            cmd.Parameters.Add(":FIRSTNAME", OracleDbType.Varchar2).Value = txtfirstname_stud.Text.ToUpper();
                            cmd.Parameters.Add(":MIDDLENAME", OracleDbType.Varchar2).Value = txtmiddlename_stud.Text.ToUpper();
                            //cmd.Parameters.Add(":BIRTHDATE", OracleDbType.Date).Value = Convert.ToDateTime(txtdob_stud.Text);
                            cmd.Parameters.Add(":PASSPORT", OracleDbType.Varchar2).Value = txtpassport_stud.Text.ToUpper();
                            cmd.Parameters.Add(":CITIZENSHIP", OracleDbType.Varchar2).Value = txtCitz_stud.Text.ToUpper();
                            cmd.Parameters.Add(":ADDRESS_STREET", OracleDbType.Varchar2).Value = txtstreet_stud.Text.ToUpper();
                            cmd.Parameters.Add(":ADDRESS_BRGY", OracleDbType.Varchar2).Value = txtbrgy_stud.Text.ToUpper();
                            cmd.Parameters.Add(":ADDRESS_CITY", OracleDbType.Varchar2).Value = txtcity_stud.Text.ToUpper();
                            cmd.Parameters.Add(":ADDRESS_PROV", OracleDbType.Varchar2).Value = txtprov_stud.Text.ToUpper();
                            cmd.Parameters.Add(":ZIPCODE", OracleDbType.Varchar2).Value = txtzipcode_stud.Text.ToUpper();
                            cmd.Parameters.Add(":TYPESTUD", OracleDbType.Varchar2).Value = cmb_stud_applicationtype.Value;
                            cmd.Parameters.Add(":ENCODER", OracleDbType.Varchar2).Value = Session["FULLNAME"].ToString();
                            cmd.Parameters.Add(":UPDATED_BY", OracleDbType.Varchar2).Value = Session["FULLNAME"].ToString();
                            cmd.ExecuteNonQuery();
                            insert_studentlogs();
                        }
                    }
                    Session["studentICNO"] = txtstud_ICNO.Text;
                    Session["StudSearch"] = "STUDENT";
                }
                catch { }
            }

        }

        public void insert_studentlogs()
        {

            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_Student"].ConnectionString))
            {
                try
                {
                    con.Open();
                    string sql = "INSERT INTO STUDENT_LOGS (ICNO,TYPESTUD,SURNAME,FIRSTNAME,MIDDLENAME,SEX,BIRTHDATE,AGE,CITIZENSHIP,PASSPORT,COURSE,SCHOOL,SCHL_NO,SCHL_STREET,SCHL_BRGY,SCHL_CITY,SCHL_PROV,SCHL_ZIP,REMARKS,ORNO_REG,ORNO_EXPRS,DATE_OR,CONVERSION_FEE,FILING_FEE,IMPLEMENT_FEE,VISA_FEE,EXTENSION_FEE,EXPRESS_FEE,FINES,LRF_FEE,SERVICE_FEE,ECC_FEE,SRC1,SRC2,ANNUALRPT_FEE,ACR_FEE,CRTS_FEE,HEAD_TAX,DATE_ENCODE,VALID_UNTIL,DATE_ISSD,ENCODER,ADDRESS_STREET,ADDRESS_BRGY,ADDRESS_CITY,ADDRESS_PROV,ADDRESS,ZIPCODE,FIRSTYEAR,SECONDYEAR,THIRDYEAR,FOURTHYEAR,STATUS,UPDATED_BY,LAST_ACCESS,LOCATION_CODE,APPLIC_STATUS,APPLIC_ID,STUDENT_ID)";
                    sql = sql + "  SELECT ICNO,TYPESTUD,SURNAME,FIRSTNAME,MIDDLENAME,SEX,BIRTHDATE,AGE,CITIZENSHIP,PASSPORT,COURSE,SCHOOL,SCHL_NO,SCHL_STREET,SCHL_BRGY,SCHL_CITY,SCHL_PROV,SCHL_ZIP,REMARKS,ORNO_REG,ORNO_EXPRS,DATE_OR,CONVERSION_FEE,FILING_FEE,IMPLEMENT_FEE,VISA_FEE,EXTENSION_FEE,EXPRESS_FEE,FINES,LRF_FEE,SERVICE_FEE,ECC_FEE,SRC1,SRC2,ANNUALRPT_FEE,ACR_FEE,CRTS_FEE,HEAD_TAX,DATE_ENCODE,VALID_UNTIL,DATE_ISSD,ENCODER,ADDRESS_STREET,ADDRESS_BRGY,ADDRESS_CITY,ADDRESS_PROV,ADDRESS,ZIPCODE,FIRSTYEAR,SECONDYEAR,THIRDYEAR,FOURTHYEAR,STATUS,UPDATED_BY,LAST_ACCESS,LOCATION_CODE,APPLIC_STATUS,APPLIC_ID,STUDENT_ID FROM STUDENT ";
                    sql = sql + " WHERE ICNO = '" + txtstud_ICNO.Text + "'";
                    using (OracleCommand cmd = new OracleCommand(sql, con))
                    {
                        //cmd.Parameters.Add(":ICNO", OracleDbType.Varchar2).Value = txtstud_ICNO.Text;
                        cmd.ExecuteNonQuery();
                    }
                    sql = "UPDATE STUDENT_LOGS SET STUDENT_LOGS_DATEINSERT = '" + DateTime.Now.ToString("dd-MMM-yyyy") + "' WHERE ICNO='" + txtstud_ICNO.Text + "'";
                    using (OracleCommand cmd = new OracleCommand(sql, con))
                    {
                        cmd.ExecuteNonQuery();
                    }
                }
                catch { return; }
            }
        }

        protected void callbackschool_Callback(object source, CallbackEventArgs e)
        {
            if (txtstud_ICNO.Text == "")
            {
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alertMessage", "alert('No ICNO Number registered!')", true);
            }
            else
            {
                using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_Student"].ConnectionString))
                {
                    try
                    {
                        //string sql = string.Format("INSERT INTO STUDENT (SCHOOL, SCHL_NO, SCHL_STREET, SCHL_BRGY, SCHL_CITY, SCHL_PROV, SCHL_ZIP, COURSE, REMARKS, FIRSTYEAR, SECONDYEAR, THIRDYEAR, FOURTHYEAR, STATUS) VALUES    (:SCHOOL, :SCHL_NO, :SCHL_STREET, :SCHL_BRGY, :SCHL_CITY, :SCHL_PROV, :SCHL_ZIP, :COURSE, :REMARKS, :FIRSTYEAR, :SECONDYEAR, :THIRDYEAR, :FOURTHYEAR, :STATUS)");
                        string sql = string.Format("UPDATE STUDENT SET SCHOOL=:SCHOOL, SCHL_NO = :SCHL_NO, SCHL_STREET = :SCHL_STREET, SCHL_BRGY = :SCHL_BRGY, SCHL_CITY = :SCHL_CITY, SCHL_PROV = :SCHL_PROV, SCHL_ZIP = :SCHL_ZIP, COURSE = :COURSE, FIRSTYEAR = :FIRSTYEAR, SECONDYEAR = :SECONDYEAR, THIRDYEAR = :THIRDYEAR, FOURTHYEAR = :FOURTHYEAR, UPDATED_BY = :UPDATED_BY WHERE ICNO='" + txtstud_ICNO.Text + "'");
                        con.Open();
                        using (OracleCommand cmd = new OracleCommand(sql, con))
                        {
                            cmd.Parameters.Add(":SCHOOL", OracleDbType.Varchar2).Value = txtschool_stud.Text;
                            cmd.Parameters.Add(":SCHL_NO", OracleDbType.Varchar2).Value = txtschoolnumber_stud.Text;
                            cmd.Parameters.Add(":SCHL_STREET", OracleDbType.Varchar2).Value = txtschoolstreet_stud.Text;
                            cmd.Parameters.Add(":SCHL_BRGY", OracleDbType.Varchar2).Value = txtschoolbrgy_stud.Text;
                            cmd.Parameters.Add(":SCHL_CITY", OracleDbType.Varchar2).Value = txtschoolcity_stud.Text;
                            cmd.Parameters.Add(":SCHL_PROV", OracleDbType.Varchar2).Value = txtschoolprov_stud.Text;
                            cmd.Parameters.Add(":SCHL_ZIP", OracleDbType.Varchar2).Value = txtschoolzip_stud.Text;
                            cmd.Parameters.Add(":COURSE", OracleDbType.Varchar2).Value = txtschoolcourse_stud.Text;

                            cmd.Parameters.Add(":FIRSTYEAR", OracleDbType.Varchar2).Value = txtfirstyear_stud.Text;
                            cmd.Parameters.Add(":SECONDYEAR", OracleDbType.Varchar2).Value = txtsecondyear_stud.Text;
                            cmd.Parameters.Add(":THIRDYEAR", OracleDbType.Varchar2).Value = txtthirdyear_stud.Text;
                            cmd.Parameters.Add(":FOURTHYEAR", OracleDbType.Varchar2).Value = txtfourthyear_stud.Text;
                            cmd.Parameters.Add(":UPDATED_BY", OracleDbType.Varchar2).Value = Session["FULLNAME"].ToString();
                            cmd.ExecuteNonQuery();

                        }
                    }
                    catch { }
                }
                insert_studentlogs();
            }
        }

        protected void callbackpayments_Callback(object source, CallbackEventArgs e)
        {
            if (txtstud_ICNO.Text == "")
            {
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alertMessage", "alert('No ICNO Number registered!')", true);
            }
            else
            {
                using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_Student"].ConnectionString))
                {
                    string sql = string.Format("UPDATE STUDENT SET APPLIC_ID = :APPLIC_ID, FINES = :FINES, ORNO_REG = :ORNO_REG, EXTENSION_FEE = :EXTENSION_FEE, CONVERSION_FEE = :CONVERSION_FEE, FILING_FEE = :FILING_FEE, IMPLEMENT_FEE = :IMPLEMENT_FEE, VISA_FEE = :VISA_FEE, LRF_FEE = :LRF_FEE, ORNO_EXPRS = :ORNO_EXPRS, EXPRESS_FEE = :EXPRESS_FEE, UPDATED_BY = :UPDATED_BY, DATE_OR = '" + Convert.ToDateTime(txtmordate_stud.Text).ToString("dd-MMM-yyyy").ToUpper() + "' WHERE ICNO ='" + txtstud_ICNO.Text + "'");
                    try
                    {
                        con.Open();
                    }
                    catch (Exception)
                    {
                        return;
                    }
                    using (OracleCommand cmd = new OracleCommand(sql, con))
                    {
                        cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = txtapplicid_stud.Text;
                        cmd.Parameters.Add(":FINES", OracleDbType.Varchar2).Value = txtfines_stud.Text;

                        cmd.Parameters.Add(":ORNO_REG", OracleDbType.Varchar2).Value = txtmorno_stud.Text;
                        cmd.Parameters.Add(":EXTENSION_FEE", OracleDbType.Varchar2).Value = txtmoramt_stud.Text;
                        cmd.Parameters.Add(":CONVERSION_FEE", OracleDbType.Varchar2).Value = txtmoramt_conversionfee.Text;
                        cmd.Parameters.Add(":FILING_FEE", OracleDbType.Varchar2).Value = txtmoramt_filingfee.Text;
                        cmd.Parameters.Add(":IMPLEMENT_FEE", OracleDbType.Varchar2).Value = txtmoramt_implementfee.Text;
                        cmd.Parameters.Add(":VISA_FEE", OracleDbType.Varchar2).Value = txtmoramt_visafee.Text;
                        cmd.Parameters.Add(":LRF_FEE", OracleDbType.Varchar2).Value = txtmoramt_lrfee.Text;

                        cmd.Parameters.Add(":ORNO_EXPRS", OracleDbType.Varchar2).Value = txteorno_stud.Text;
                        cmd.Parameters.Add(":EXPRESS_FEE", OracleDbType.Varchar2).Value = txteoramt_stud.Text;
                        cmd.Parameters.Add(":UPDATED_BY", OracleDbType.Varchar2).Value = Session["FULLNAME"].ToString();
                        cmd.ExecuteNonQuery();
                    }
                }
                insert_studentlogs();
            }
        }

        protected void callbackApplicStatus_Callback(object source, CallbackEventArgs e)
        {
            if (txtstud_ICNO.Text == "")
            {
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alertMessage", "alert('No ICNO Number registered!')", true);
            }
            else
            {
                using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_Student"].ConnectionString))
                {
                    string sql = string.Format("UPDATE STUDENT SET APPLIC_STATUS = :APPLIC_STATUS, REMARKS = :REMARKS, UPDATED_BY = :UPDATED_BY  WHERE ICNO='" + txtstud_ICNO.Text + "'");
                    con.Open();
                    using (OracleCommand cmd = new OracleCommand(sql, con))
                    {
                        cmd.Parameters.Add(":APPLIC_STATUS", OracleDbType.Varchar2).Value = cmbStud_status.Text;
                        cmd.Parameters.Add(":REMARKS", OracleDbType.Varchar2).Value = txtRemarks.Text;
                        cmd.Parameters.Add(":UPDATED_BY", OracleDbType.Varchar2).Value = Session["FULLNAME"].ToString();
                        cmd.ExecuteNonQuery();
                    }
                }
                insert_studentlogs();
            }
        }

        protected void callbackser_Callback(object source, CallbackEventArgs e)
        {
            Session["searchValues"] = txt_searchNumber.Text.ToUpper();
            Session["searchType"] = cmb_stud_searchby.SelectedItem;
            try
            {
                if (cmb_stud_database.Value == "VIMS")
                {
                }
                else
                {
                    searchresults();
                }
            }
            catch { }
        }

        public void lastaccess()
        {
            try
            {
                using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_Student"].ConnectionString))
                {

                    try
                    {
                        con.Open();
                    }
                    catch (Exception)
                    {
                        return;
                    }
                    string sql = string.Format("UPDATE STUDENT SET LAST_ACCESS = :LAST_ACCESS WHERE ICNO ='" + txtstud_ICNO.Text + "'");
                    using (OracleCommand cmd = new OracleCommand(sql, con))
                    {
                        cmd.Parameters.Add(":LAST_ACCESS", OracleDbType.Varchar2).Value = Session["FULLNAME"].ToString();
                        cmd.ExecuteNonQuery();
                    }
                }
            }
            catch { }
        }

        protected void callbackstud_Callback(object source, CallbackEventArgs e)
        {
            try
            {
                string temp = stud_grsearchresults.GetRowValues(stud_grsearchresults.FocusedRowIndex, "ICNO").ToString();
                Session["studentICNO"] = temp;
                sql_stud_studentdb.SelectCommand = "SELECT STUDENT_ID, ICNO, SURNAME, FIRSTNAME, MIDDLENAME, BIRTHDATE, PASSPORT, CITIZENSHIP, ADDRESS_STREET, ADDRESS_BRGY, ADDRESS_CITY, ADDRESS_PROV, ZIPCODE, VALID_UNTIL, SCHOOL, SCHL_NO, SCHL_STREET, SCHL_BRGY, SCHL_CITY, SCHL_PROV, SCHL_ZIP, COURSE, REMARKS, FIRSTYEAR, SECONDYEAR, THIRDYEAR, FOURTHYEAR, STATUS, CONVERSION_FEE,FILING_FEE,IMPLEMENT_FEE,VISA_FEE,EXTENSION_FEE,EXPRESS_FEE,FINES,LRF_FEE,APPLIC_STATUS, DATE_OR, ORNO_REG, ORNO_EXPRS, APPLIC_ID FROM (SELECT STUDENT_ID, ICNO, SURNAME, FIRSTNAME, MIDDLENAME, BIRTHDATE, PASSPORT, CITIZENSHIP, ADDRESS_STREET, ADDRESS_BRGY, ADDRESS_CITY, ADDRESS_PROV, ZIPCODE, VALID_UNTIL, SCHOOL, SCHL_NO, SCHL_STREET, SCHL_BRGY, SCHL_CITY, SCHL_PROV, SCHL_ZIP, COURSE, REMARKS, TO_CHAR(FIRSTYEAR) AS FIRSTYEAR, TO_CHAR(SECONDYEAR) AS SECONDYEAR, TO_CHAR(THIRDYEAR) AS THIRDYEAR, TO_CHAR(FOURTHYEAR) AS FOURTHYEAR, TO_CHAR(STATUS) as STATUS, CONVERSION_FEE,FILING_FEE,IMPLEMENT_FEE,VISA_FEE,EXTENSION_FEE,EXPRESS_FEE,FINES,LRF_FEE,APPLIC_STATUS, DATE_OR, ORNO_REG, ORNO_EXPRS, APPLIC_ID FROM STUDENT UNION ALL SELECT STUDENT_ID, ICNO, SURNAME, FIRSTNAME, MIDDLENAME, BIRTHDATE, PASSPORT, CITIZENSHIP, ADDRESS_STREET, ADDRESS_BRGY, ADDRESS_CITY, ADDRESS_PROV, ZIPCODE, VALID_UNTIL, SCHOOL, SCHL_NO, SCHL_STREET, SCHL_BRGY, SCHL_CITY, SCHL_PROV, SCHL_ZIP, COURSE, REMARKS, TO_CHAR(FIRSTYEAR) AS FIRSTYEAR, TO_CHAR(SECONDYEAR) AS SECONDYEAR, TO_CHAR(THIRDYEAR) AS THIRDYEAR, TO_CHAR(FOURTHYEAR) AS FOURTHYEAR, TO_CHAR(STATUS)  AS STATUS, CONVERSION_FEE,FILING_FEE,IMPLEMENT_FEE,VISA_FEE,EXTENSION_FEE,EXPRESS_FEE,FINES,LRF_FEE,APPLIC_STATUS, DATE_OR, ORNO_REG, ORNO_EXPRS, APPLIC_ID FROM STUDENT_ANGELES UNION ALL SELECT STUDENT_ID, ICNO, SURNAME, FIRSTNAME, MIDDLENAME, BIRTHDATE, PASSPORT, CITIZENSHIP, ADDRESS_STREET, ADDRESS_BRGY, ADDRESS_CITY, ADDRESS_PROV, ZIPCODE, VALID_UNTIL, SCHOOL, SCHL_NO, SCHL_STREET, SCHL_BRGY, SCHL_CITY, SCHL_PROV, SCHL_ZIP, COURSE, REMARKS, TO_CHAR(FIRSTYEAR) AS FIRSTYEAR, TO_CHAR(SECONDYEAR) AS SECONDYEAR, TO_CHAR(THIRDYEAR) AS THIRDYEAR, TO_CHAR(FOURTHYEAR) AS FOURTHYEAR, TO_CHAR(STATUS) AS STATUS, CONVERSION_FEE,FILING_FEE,IMPLEMENT_FEE,VISA_FEE,EXTENSION_FEE,EXPRESS_FEE,FINES,LRF_FEE,APPLIC_STATUS, DATE_OR, ORNO_REG, ORNO_EXPRS, APPLIC_ID FROM STUDENT_JMALL) WHERE ICNO='" + temp + "'";
                temp = cmb_stud_applicationtype.Value.ToString();
                frmstud_mainlayout.DataSourceID = "sql_stud_studentdb";
                frmstud_mainlayout.DataBind();
                Session["studentICNO"] = txtstud_ICNO.Text.Replace(" ", "");
                lastaccess();
            }
            catch { }
        }

        protected void callbackRefresh_Callback(object source, CallbackEventArgs e)
        {
            txtstud_ICNO.Text = "";
            txtsurname_stud.Text = "";
            txtfirstname_stud.Text = "";
            txtmiddlename_stud.Text = "";
            txtdob_stud.Text = "";
            txtpassport_stud.Text = "";
            txtCitz_stud.SelectedIndex = 0;
            txtstreet_stud.Text = "";
            txtbrgy_stud.Text = "";
            txtcity_stud.Text = "";
            txtprov_stud.Text = "";
            txtzipcode_stud.Text = "";
            cmb_stud_applicationtype.SelectedIndex = 0;

            txtschool_stud.Text = "";
            txtschoolnumber_stud.Text = "";
            txtschoolstreet_stud.Text = "";
            txtschoolbrgy_stud.Text = "";
            txtschoolcity_stud.Text = "";
            txtschoolprov_stud.Text = "";
            txtschoolzip_stud.Text = "";
            txtschoolcourse_stud.Text = "";
            txtRemarks.Text = "";
            txtfirstyear_stud.Text = "";
            txtsecondyear_stud.Text = "";
            txtthirdyear_stud.Text = "";
            txtfourthyear_stud.Text = "";
            cmbStud_status.Text = "";
            txtapplicid_stud.Text = "";
            txtmorno_stud.Text = "";
            txtmordate_stud.Text = "";
            txteorno_stud.Text = "";
            txteoramt_stud.Text = "";
            Session["StudSearch"] = "";

        }

        public void schoolrefresh()
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_Student"].ConnectionString))
            {
                try
                {
                    try
                    {
                        con.Open();
                    }
                    catch (Exception)
                    {
                        return;
                    }
                    using (OracleCommand cmd = con.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "SELECT STREET, BARANGAY, CITY, PROVINCE, ZIPCODE FROM SCHOOL_INFO WHERE SCHOOL_NAME='" + txtschool_stud.SelectedItem + "'";
                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                txtschoolstreet_stud.Text = dr["STREET"].ToString();
                                txtschoolbrgy_stud.Text = dr["BARANGAY"].ToString();
                                txtschoolcity_stud.Text = dr["CITY"].ToString();
                                txtschoolprov_stud.Text = dr["PROVINCE"].ToString();
                                txtschoolzip_stud.Text = dr["ZIPCODE"].ToString();
                            }
                        }
                    }
                    Session["student_antirefresher"] = "NOPE";
                }
                catch { }
            }
        }

        protected void callbackSchoolInfo_Callback(object source, CallbackEventArgs e)
        {
            schoolrefresh();
        }

        protected void txtschool_stud_SelectedIndexChanged(object sender, EventArgs e)
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_Student"].ConnectionString))
            {
                try
                {
                    try
                    {
                        con.Open();
                    }
                    catch (Exception)
                    {
                        return;
                    }
                    using (OracleCommand cmd = con.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "SELECT STREET, BARANGAY, CITY, PROVINCE, ZIPCODE FROM SCHOOL_INFO WHERE SCHOOL_NAME='" + txtschool_stud.SelectedItem + "'";

                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                txtschoolstreet_stud.Text = dr["STREET"].ToString();
                                txtschoolbrgy_stud.Text = dr["BARANGAY"].ToString();
                                txtschoolcity_stud.Text = dr["CITY"].ToString();
                                txtschoolprov_stud.Text = dr["PROVINCE"].ToString();
                                txtschoolzip_stud.Text = dr["ZIPCODE"].ToString();
                            }
                        }
                    }
                }
                catch { }
            }
        }

        protected void cmb_stud_applicationtype_Callback(object sender, CallbackEventArgsBase e)
        {
            Session["studentapplictype"] = cmb_stud_applicationtype.Value;
        }



    }
}