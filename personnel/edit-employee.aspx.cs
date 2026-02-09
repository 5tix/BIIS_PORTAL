using BIIS_PORTAL._1Public;
using BIIS_PORTAL.Helper;
using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;


namespace BIIS_PORTAL.personnel
{
    public partial class edit_employee : System.Web.UI.Page
    {

        protected void Page_Init(object sender, EventArgs e)
        {
            if (Request.QueryString["process"] == "new")
                rndpnlRecords.Visible = false;
            formlayoutEmpInfo_E8.Focus();
        }

        Int32 getEmployeeNumber(OracleCommand cmd)
        {
            Int32 id = -1;

            cmd.Parameters.Clear();

            try
            {
                cmd.CommandText = "SELECT MAX(EMP_NO) + 1 FROM EMP_INFO";
                using (OracleDataReader dr = cmd.ExecuteReader())
                {
                    while (dr.Read())
                    {
                        id = dr.GetInt32(0);
                    }
                }
            }
            catch (Exception)
            {

            }

            return id;
        }

        String newUserID(OracleCommand cmd)
        {
            string userId = string.Empty;


            cmd.Parameters.Clear();

            try
            {
                cmd.CommandText = "SELECT RAWTOHEX(SYS_GUID()) FROM DUAL";
                using (OracleDataReader dr = cmd.ExecuteReader())
                {
                    while (dr.Read())
                    {
                        userId = dr.GetString(0);
                    }
                }
            }
            catch (Exception)
            {

            }


            return userId;
        }

        Object FLValue(ASPxFormLayout form, String fieldname)
        {
            return form.GetNestedControlValueByFieldName(fieldname);
        }

        String fullname(object lName, object fName, object mName, object extName)
        {
            string fullname = string.Empty;

            string lastname = Module1.strToUpNATrim(lName);
            string firstname = Module1.strToUpNATrim(fName);
            string middlename = Module1.strToUpNATrim(mName);
            string extensionname = Module1.strToUpNATrim(extName);

            if (!string.IsNullOrWhiteSpace(lastname))
            {
                fullname += lastname + ", ";
            }

            if (!string.IsNullOrWhiteSpace(firstname))
            {
                fullname += firstname + " ";
            }

            if (!string.IsNullOrWhiteSpace(middlename))
            {
                fullname += middlename.Substring(0, 1) + ". ";
            }

            if (!string.IsNullOrWhiteSpace(extensionname))
            {
                fullname += extensionname;
            }

            fullname = fullname.Trim();

            return fullname;
        }

        String fullname2(object lName, object fname, object mName, object extName, object dob, object sex)
        {
            // CABANGARIANECEDRICLAGUERTA19930519MALE
            DateTime bday;

            DateTime.TryParse(Module1.strToUpNATrim(dob), out bday);

            return Module1.strToUpNATrim(lName).Replace(" ", string.Empty) + Module1.strToUpNATrim(fname).Replace(" ", string.Empty) + Module1.strToUpNATrim(mName).Replace(" ", string.Empty) + Module1.strToUpNATrim(extName).Replace(" ", string.Empty) + bday.ToString("yyyyMMdd") + Module1.strToUpNATrim(sex);


        }

        protected void cboCityMun_Callback(object sender, CallbackEventArgsBase e)
        {
            SqlDataSourceResCityMun.SelectParameters[0].DefaultValue = e.Parameter;
            SqlDataSourcePermaCityMun.SelectParameters[0].DefaultValue = e.Parameter;

            ((ASPxComboBox)sender).DataBind();
        }

        protected void cboBrgy_Callback(object sender, CallbackEventArgsBase e)
        {
            SqlDataSourceResBrgy.SelectParameters[0].DefaultValue = e.Parameter;
            SqlDataSourcePermaBrgy.SelectParameters[0].DefaultValue = e.Parameter;
            ((ASPxComboBox)sender).DataBind();
        }

        protected void Gridview_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
        }

        protected void Gridview_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }

            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];

            e.NewValues["USER_ID"] = Request.QueryString["id"];
        }

        protected void Gridview_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }

            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }

        protected void gridviewIPCR_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            e.NewValues["USER_ID"] = Request.QueryString["id"];
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
            e.NewValues["DATE_CREATED"] = DateTime.Now;
        }

        Object pdsDualCitz(Object citz, Object ctry)
        {
            if (citz == null)
                return null;
            return (citz.ToString() == "FILIPINO") ? null : ctry;
        }

        Object pdsQuestionYes(Object yesno, object yesdetail)
        {
            if (yesno == null)
                return null;

            return (yesno.ToString() == "NO") ? null : yesdetail;
        }

        protected void formlayoutPersonal_LayoutItemDataBinding(object sender, LayoutItemDataBindingEventArgs e)
        {

            string fieldname = e.LayoutItem.FieldName;

            if (fieldname == "RES_CITY_MUN")
            {
                var a = formlayoutPersonal.GetNestedControlValueByFieldName("RES_PROVINCE");
                if (a == null)
                    return;
                SqlDataSourceResCityMun.SelectParameters[0].DefaultValue = a.ToString();
            }

            if (fieldname == "RES_BRGY")
            {
                var a = formlayoutPersonal.GetNestedControlValueByFieldName("RES_CITY_MUN");
                if (a == null)
                    return;
                SqlDataSourceResBrgy.SelectParameters[0].DefaultValue = a.ToString();
            }


            if (fieldname == "PERMA_CITY_MUN")
            {
                var a = formlayoutPersonal.GetNestedControlValueByFieldName("PERMA_PROVINCE");
                if (a == null)
                    return;
                SqlDataSourcePermaCityMun.SelectParameters[0].DefaultValue = a.ToString();
            }

            if (fieldname == "PERMA_BRGY")
            {
                var a = formlayoutPersonal.GetNestedControlValueByFieldName("PERMA_CITY_MUN");
                if (a == null)
                    return;
                SqlDataSourcePermaBrgy.SelectParameters[0].DefaultValue = a.ToString();
            }



        }

        protected void formlayoutPersonal_LayoutItemDataBound(object sender, LayoutItemDataBoundEventArgs e)
        {
            var ctrl = e.LayoutItem.GetNestedControl();

            if (ctrl is ASPxTextBox)
            {
                var cTxt = (ASPxTextBox)ctrl;

                if (cTxt.Value == null)
                    cTxt.Value = "N/A";
            }
        }


        protected void cbSubmit_Callback(object source, CallbackEventArgs e)
        {
            //if (Session["USER_ID"] == null)
            //{
            //    e.Result = Module1.errorMessageHelper("Session ended", "Please reload this page.");
            //    return;
            //}

            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                }
                catch (Exception)
                {
                    e.Result = Module1.errorMessageHelper("Network connection error", "Please try again.");
                    return;
                }


                using (OracleTransaction tran = conn.BeginTransaction())
                {
                    try
                    {
                        using (OracleCommand cmd = conn.CreateCommand())
                        {
                            cmd.Transaction = tran;

                            if (Request.QueryString["process"] == "new")
                            {
                                e.Result = newEmployee(cmd);
                            }
                            else if (Request.QueryString["process"] == "edit")
                            {
                                e.Result = updateEmployee(cmd);
                            }

                            if (e.Result == "1")
                                tran.Commit();

                        }
                    }
                    catch (Exception)
                    {
                        try
                        {
                            tran.Rollback();
                            e.Result = Module1.errorMessageHelper("Record update failed.", "Please try again later.");
                            return;
                        }
                        catch (Exception)
                        {
                            e.Result = Module1.errorMessageHelper("Record update failed.", "Please try again later.");
                        }

                    }

                }
            }

        }


        // NEW EMPLOYEE >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

        String newEmployee(OracleCommand cmd)
        {
            string userid = newUserID(cmd);
            int empno = getEmployeeNumber(cmd);

            if (userid == string.Empty)
                return Module1.errorMessageHelper("Failed to create USER ID.", "Please try again later.");

            if (empno < 0)
                return Module1.errorMessageHelper("Failed to create EMPLOYEE NUMBER.", "Please try again later.");


            string fullnamee = fullname(FLValue(formlayoutPersonal, "LASTNAME"), FLValue(formlayoutPersonal, "FIRSTNAME"), FLValue(formlayoutPersonal, "MIDDLENAME"), FLValue(formlayoutPersonal, "EXTNAME"));

            string fullnamee2 = fullname2(FLValue(formlayoutPersonal, "LASTNAME"), FLValue(formlayoutPersonal, "FIRSTNAME"), FLValue(formlayoutPersonal, "MIDDLENAME"), FLValue(formlayoutPersonal, "EXTNAME"), FLValue(formlayoutPersonal, "BIRTHDATE"), FLValue(formlayoutPersonal, "SEX"));
           
            string usernameNpassword = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "LASTNAME")) + Module1.strToUpNATrim(FLValue(formlayoutPersonal, "FIRSTNAME")).Substring(0, 1) + DateTime.Now.ToString("MMddssff");

            insertEmpInfo(cmd, userid, fullnamee, empno);
            insertPDSPersonal(cmd, userid, fullnamee);
            insertPDSQuestion(cmd, userid);
            updatePDSMultiDataUserId(cmd, userid);
            insertPDSBiometrics(cmd, userid);

           
            createUserAccount(userid, usernameNpassword, usernameNpassword, Module1.strToUpNATrim(FLValue(formlayoutPersonal, "LASTNAME")), fullnamee);

            createPayrollData(userid);

            createPayrollParticulars(userid);

            createPayrollParticularsOT(userid);


            var helper = new BISystemCentralHelper(new Uri(ConfigurationManager.AppSettings["BI_SYSTEM_CENTRAL_URI"]));
            helper.Register(new BISystemCentralHelper.RegisterModel(userid, usernameNpassword, usernameNpassword, Module1.strToUpNATrim(FLValue(formlayoutPersonal, "LASTNAME")), true));
            return "1";

        }

        void insertEmpInfo(OracleCommand cmd, String userId, String fullname, int empNo)
        {
            cmd.Parameters.Clear();

            cmd.CommandText = "INSERT INTO EMP_INFO (USER_ID, FULLNAME, EMP_NO, EMP_ID_NO, PRESENT_DIV_CLUSTER, PREV_DIV_CLUSTER, NATURE_APPOINT, EMPLOY_STATUS, MOTHER_UNIT, PLANTILLA, DESIGNATION, PREV_DESIGNATION, ADDITIONAL_DUTIES, DATE_APPOINT, UP_BY_USER_ID, UP_BY_FULLNAME) VALUES (:FULLNAME, :USER_ID, :EMP_NO, :EMP_ID_NO, :PRESENT_DIV_CLUSTER, :PREV_DIV_CLUSTER, :NATURE_APPOINT, :EMPLOY_STATUS, :MOTHER_UNIT, :PLANTILLA, :DESIGNATION, :PREV_DESIGNATION, :ADDITIONAL_DUTIES, :DATE_APPOINT, :UP_BY_USER_ID, :UP_BY_FULLNAME)";

            cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = userId;
            cmd.Parameters.Add("FULLNAME", OracleDbType.Varchar2).Value = fullname;

            cmd.Parameters.Add("EMP_NO", OracleDbType.Decimal).Value = empNo;
            cmd.Parameters.Add("EMP_ID_NO", OracleDbType.Varchar2).Value = Module1.strNATrim(FLValue(formlayoutEmpInfo, "EMP_ID_NO"));

            cmd.Parameters.Add("PRESENT_DIV_CLUSTER", OracleDbType.Varchar2).Value = FLValue(formlayoutEmpInfo, "PRESENT_DIV_CLUSTER");
            cmd.Parameters.Add("PREV_DIV_CLUSTER", OracleDbType.Varchar2).Value = FLValue(formlayoutEmpInfo, "PREV_DIV_CLUSTER");
            cmd.Parameters.Add("NATURE_APPOINT", OracleDbType.Varchar2).Value = FLValue(formlayoutEmpInfo, "NATURE_APPOINT");

            cmd.Parameters.Add("EMPLOY_STATUS", OracleDbType.Varchar2).Value = FLValue(formlayoutEmpInfo, "EMPLOY_STATUS");
            cmd.Parameters.Add("MOTHER_UNIT", OracleDbType.Varchar2).Value = FLValue(formlayoutEmpInfo, "MOTHER_UNIT");

            cmd.Parameters.Add("PLANTILLA", OracleDbType.Varchar2).Value = FLValue(formlayoutEmpInfo, "PLANTILLA");
            cmd.Parameters.Add("DESIGNATION", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutEmpInfo, "DESIGNATION"));
            cmd.Parameters.Add("PREV_DESIGNATION", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutEmpInfo, "PREV_DESIGNATION"));
            cmd.Parameters.Add("ADDITIONAL_DUTIES", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutEmpInfo, "ADDITIONAL_DUTIES"));

            cmd.Parameters.Add("DATE_APPOINT", OracleDbType.Date).Value = FLValue(formlayoutEmpInfo, "DATE_APPOINT");

            cmd.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
            cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];

            cmd.ExecuteNonQuery();

        }

        void insertPDSPersonal(OracleCommand cmd, String userId, String fullname)
        {
            cmd.Parameters.Clear();
            cmd.CommandText = "INSERT INTO PDS_PERSONAL (USER_ID, FULLNAME, LASTNAME, FIRSTNAME, MIDDLENAME, EXTNAME, BIRTHDATE, BIRTHPLACE, SEX, CIVIL_STATUS, CITIZENSHIP, CITZ_DUAL_CTRY, EMAIL, MOBILE_NO, TEL_NO, WEIGHT, HEIGHT, BLOOD_TYPE, GSIS_NO, PAGIBIG_NO, PHILHEALTH_NO, SSS_NO, TIN, AGENCY_EMP_NO, RES_PROVINCE, RES_CITY_MUN, RES_BRGY, RES_ADDRESS, RES_ZIPCODE, PERMA_PROVINCE, PERMA_CITY_MUN, PERMA_ADDRESS, PERMA_BRGY, PERMA_ZIPCODE, SPO_LASTNAME, SPO_FIRSTNAME, SPO_MIDDLENAME, SPO_EXTNAME, SPO_OCCUPATION, SPO_COMP_NAME, SPO_COMP_ADDRESS, SPO_COMP_CONTACT_NO, FATHER_LASTNAME, FATHER_FIRSTNAME, FATHER_MIDDLENAME, FATHER_NAME_EXT, MOTHER_LASTNAME, MOTHER_FIRSTNAME, MOTHER_MIDDLENAME, GOVT_ID, GOVT_ID_NO, GOVT_ID_ISSUE, UP_BY_USER_ID, UP_BY_FULLNAME) VALUES (:USER_ID, :FULLNAME, :LASTNAME, :FIRSTNAME, :MIDDLENAME, :EXTNAME, :BIRTHDATE, :BIRTHPLACE, :SEX, :CIVIL_STATUS, :CITIZENSHIP, :CITZ_DUAL_CTRY, :EMAIL, :MOBILE_NO, :TEL_NO, :WEIGHT, :HEIGHT, :BLOOD_TYPE, :GSIS_NO, :PAGIBIG_NO, :PHILHEALTH_NO, :SSS_NO, :TIN, :AGENCY_EMP_NO, :RES_PROVINCE, :RES_CITY_MUN, :RES_BRGY, :RES_ADDRESS, :RES_ZIPCODE, :PERMA_PROVINCE, :PERMA_CITY_MUN, :PERMA_ADDRESS, :PERMA_BRGY, :PERMA_ZIPCODE, :SPO_LASTNAME, :SPO_FIRSTNAME, :SPO_MIDDLENAME, :SPO_EXTNAME, :SPO_OCCUPATION, :SPO_COMP_NAME, :SPO_COMP_ADDRESS, :SPO_COMP_CONTACT_NO, :FATHER_LASTNAME, :FATHER_FIRSTNAME, :FATHER_MIDDLENAME, :FATHER_NAME_EXT, :MOTHER_LASTNAME, :MOTHER_FIRSTNAME, :MOTHER_MIDDLENAME, :GOVT_ID, :GOVT_ID_NO, :GOVT_ID_ISSUE, :UP_BY_USER_ID, :UP_BY_FULLNAME)";

            cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = userId;

            cmd.Parameters.Add("FULLNAME", OracleDbType.Varchar2).Value = fullname;
            cmd.Parameters.Add("LASTNAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "LASTNAME"));
            cmd.Parameters.Add("FIRSTNAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "FIRSTNAME"));
            cmd.Parameters.Add("MIDDLENAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "MIDDLENAME"));
            cmd.Parameters.Add("EXTNAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "EXTNAME"));

            cmd.Parameters.Add("BIRTHDATE", OracleDbType.Date).Value = FLValue(formlayoutPersonal, "BIRTHDATE");
            cmd.Parameters.Add("BIRTHPLACE", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "BIRTHPLACE"));
            cmd.Parameters.Add("SEX", OracleDbType.Varchar2).Value = FLValue(formlayoutPersonal, "SEX");

            cmd.Parameters.Add("CIVIL_STATUS", OracleDbType.Varchar2).Value = FLValue(formlayoutPersonal, "CIVIL_STATUS");
            cmd.Parameters.Add("CITIZENSHIP", OracleDbType.Varchar2).Value = FLValue(formlayoutPersonal, "CITIZENSHIP");
            cmd.Parameters.Add("CITZ_DUAL_CTRY", OracleDbType.Varchar2).Value = pdsDualCitz(FLValue(formlayoutPersonal, "CITIZENSHIP"), FLValue(formlayoutPersonal, "CITZ_DUAL_CTRY"));

            cmd.Parameters.Add("EMAIL", OracleDbType.Varchar2).Value = Module1.strNATrim(FLValue(formlayoutPersonal, "EMAIL"));
            cmd.Parameters.Add("MOBILE_NO", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "MOBILE_NO"));
            cmd.Parameters.Add("TEL_NO", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "TEL_NO"));

            cmd.Parameters.Add("WEIGHT", OracleDbType.Double).Value = FLValue(formlayoutPersonal, "WEIGHT");
            cmd.Parameters.Add("HEIGHT", OracleDbType.Double).Value = FLValue(formlayoutPersonal, "HEIGHT");
            cmd.Parameters.Add("BLOOD_TYPE", OracleDbType.Varchar2).Value = FLValue(formlayoutPersonal, "BLOOD_TYPE");

            cmd.Parameters.Add("GSIS_NO", OracleDbType.Varchar2).Value = Module1.strNATrim(FLValue(formlayoutPersonal, "GSIS_NO"));
            cmd.Parameters.Add("PAGIBIG_NO", OracleDbType.Varchar2).Value = Module1.strNATrim(FLValue(formlayoutPersonal, "PAGIBIG_NO"));
            cmd.Parameters.Add("PHILHEALTH_NO", OracleDbType.Varchar2).Value = Module1.strNATrim(FLValue(formlayoutPersonal, "PHILHEALTH_NO"));
            cmd.Parameters.Add("SSS_NO", OracleDbType.Varchar2).Value = Module1.strNATrim(FLValue(formlayoutPersonal, "SSS_NO"));
            cmd.Parameters.Add("TIN", OracleDbType.Varchar2).Value = Module1.strNATrim(FLValue(formlayoutPersonal, "TIN"));
            cmd.Parameters.Add("AGENCY_EMP_NO", OracleDbType.Varchar2).Value = Module1.strNATrim(FLValue(formlayoutPersonal, "AGENCY_EMP_NO"));

            cmd.Parameters.Add("RES_PROVINCE", OracleDbType.Varchar2).Value = FLValue(formlayoutPersonal, "RES_PROVINCE"); ;
            cmd.Parameters.Add("RES_CITY_MUN", OracleDbType.Varchar2).Value = FLValue(formlayoutPersonal, "RES_CITY_MUN"); ;
            cmd.Parameters.Add("RES_BRGY", OracleDbType.Varchar2).Value = FLValue(formlayoutPersonal, "RES_BRGY"); ;
            cmd.Parameters.Add("RES_ADDRESS", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "RES_ADDRESS"));
            cmd.Parameters.Add("RES_ZIPCODE", OracleDbType.Varchar2).Value = Module1.strNATrim(FLValue(formlayoutPersonal, "RES_ZIPCODE"));

            cmd.Parameters.Add("PERMA_PROVINCE", OracleDbType.Varchar2).Value = FLValue(formlayoutPersonal, "PERMA_PROVINCE"); ;
            cmd.Parameters.Add("PERMA_CITY_MUN", OracleDbType.Varchar2).Value = FLValue(formlayoutPersonal, "PERMA_CITY_MUN"); ;
            cmd.Parameters.Add("PERMA_ADDRESS", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "PERMA_ADDRESS"));
            cmd.Parameters.Add("PERMA_BRGY", OracleDbType.Varchar2).Value = FLValue(formlayoutPersonal, "PERMA_BRGY"); ;
            cmd.Parameters.Add("PERMA_ZIPCODE", OracleDbType.Varchar2).Value = Module1.strNATrim(FLValue(formlayoutPersonal, "PERMA_ZIPCODE"));

            cmd.Parameters.Add("SPO_LASTNAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "SPO_LASTNAME"));
            cmd.Parameters.Add("SPO_FIRSTNAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "SPO_FIRSTNAME"));
            cmd.Parameters.Add("SPO_MIDDLENAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "SPO_MIDDLENAME"));
            cmd.Parameters.Add("SPO_EXTNAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "SPO_EXTNAME"));
            cmd.Parameters.Add("SPO_OCCUPATION", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "SPO_OCCUPATION"));
            cmd.Parameters.Add("SPO_COMP_NAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "SPO_COMP_NAME"));
            cmd.Parameters.Add("SPO_COMP_ADDRESS", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "SPO_COMP_ADDRESS"));
            cmd.Parameters.Add("SPO_COMP_CONTACT_NO", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "SPO_COMP_CONTACT_NO"));

            cmd.Parameters.Add("FATHER_LASTNAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "FATHER_LASTNAME"));
            cmd.Parameters.Add("FATHER_FIRSTNAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "FATHER_FIRSTNAME"));
            cmd.Parameters.Add("FATHER_MIDDLENAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "FATHER_MIDDLENAME"));
            cmd.Parameters.Add("FATHER_NAME_EXT", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "FATHER_NAME_EXT"));

            cmd.Parameters.Add("MOTHER_LASTNAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "MOTHER_LASTNAME"));
            cmd.Parameters.Add("MOTHER_FIRSTNAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "MOTHER_FIRSTNAME"));
            cmd.Parameters.Add("MOTHER_MIDDLENAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "MOTHER_MIDDLENAME"));

            cmd.Parameters.Add("GOVT_ID", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "GOVT_ID"));
            cmd.Parameters.Add("GOVT_ID_NO", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "GOVT_ID_NO"));
            cmd.Parameters.Add("GOVT_ID_ISSUE", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "GOVT_ID_ISSUE"));



            cmd.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
            cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];

            cmd.ExecuteNonQuery();

        }

        void insertPDSQuestion(OracleCommand cmd, String userId)
        {
            cmd.Parameters.Clear();

            cmd.CommandText = "INSERT INTO PDS_QUESTION (USER_ID, AFFINITY_3RD, AFFINITY_3RD_YES, AFFINITY_4TH, AFFINITY_4TH_YES, ADMINISTRATIVE_OFFENSE, ADMINISTRATIVE_OFFENSE_YES, CRIMINALLY_CHARGED, CRIMINALLY_CHARGED_YES, CONVICTED, CONVICTED_YES, SEPARATE_SERVICE, SEPARATE_SERVICE_YES, CANDIDATE, CANDIDATE_YES, RESIGNED, RESIGNED_YES, IMMIG_PERMA, IMMIG_PERMA_YES, INDIGENOUS, INDIGENOUS_YES, DISABILITY, DISABILITY_YES, SOLO_PARENT, SOLO_PARENT_YES, UP_BY_USER_ID, UP_BY_FULLNAME) VALUES (:USER_ID, :AFFINITY_3RD, :AFFINITY_3RD_YES, :AFFINITY_4TH, :AFFINITY_4TH_YES, :ADMINISTRATIVE_OFFENSE, :ADMINISTRATIVE_OFFENSE_YES, :CRIMINALLY_CHARGED, :CRIMINALLY_CHARGED_YES, :CONVICTED, :CONVICTED_YES, :SEPARATE_SERVICE, :SEPARATE_SERVICE_YES, :CANDIDATE, :CANDIDATE_YES, :RESIGNED, :RESIGNED_YES, :IMMIG_PERMA, :IMMIG_PERMA_YES, :INDIGENOUS, :INDIGENOUS_YES, :DISABILITY, :DISABILITY_YES, :SOLO_PARENT, :SOLO_PARENT_YES, :UP_BY_USER_ID, :UP_BY_FULLNAME)";

            cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = userId;

            cmd.Parameters.Add("AFFINITY_3RD", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "AFFINITY_3RD");
            cmd.Parameters.Add("AFFINITY_3RD_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "AFFINITY_3RD"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "AFFINITY_3RD_YES")));

            cmd.Parameters.Add("AFFINITY_4TH", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "AFFINITY_4TH");
            cmd.Parameters.Add("AFFINITY_4TH_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "AFFINITY_4TH"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "AFFINITY_4TH_YES"))); ;

            cmd.Parameters.Add("ADMINISTRATIVE_OFFENSE", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "ADMINISTRATIVE_OFFENSE");
            cmd.Parameters.Add("ADMINISTRATIVE_OFFENSE_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "ADMINISTRATIVE_OFFENSE"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "ADMINISTRATIVE_OFFENSE_YES"))); ;

            cmd.Parameters.Add("CRIMINALLY_CHARGED", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "CRIMINALLY_CHARGED");
            cmd.Parameters.Add("CRIMINALLY_CHARGED_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "CRIMINALLY_CHARGED"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "CRIMINALLY_CHARGED_YES"))); ;

            cmd.Parameters.Add("CONVICTED", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "CONVICTED");
            cmd.Parameters.Add("CONVICTED_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "CONVICTED"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "CONVICTED_YES"))); ;

            cmd.Parameters.Add("SEPARATE_SERVICE", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "SEPARATE_SERVICE");
            cmd.Parameters.Add("SEPARATE_SERVICE_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "SEPARATE_SERVICE"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "SEPARATE_SERVICE_YES"))); ;

            cmd.Parameters.Add("CANDIDATE", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "CANDIDATE");
            cmd.Parameters.Add("CANDIDATE_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "CANDIDATE"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "CANDIDATE_YES"))); ;


            cmd.Parameters.Add("RESIGNED", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "RESIGNED");
            cmd.Parameters.Add("RESIGNED_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "RESIGNED"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "RESIGNED_YES")));

            cmd.Parameters.Add("IMMIG_PERMA", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "IMMIG_PERMA");
            cmd.Parameters.Add("IMMIG_PERMA_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "IMMIG_PERMA"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "IMMIG_PERMA_YES")));

            cmd.Parameters.Add("INDIGENOUS", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "INDIGENOUS");
            cmd.Parameters.Add("INDIGENOUS_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "INDIGENOUS"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "INDIGENOUS_YES")));

            cmd.Parameters.Add("DISABILITY", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "DISABILITY");
            cmd.Parameters.Add("DISABILITY_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "DISABILITY"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "DISABILITY_YES")));

            cmd.Parameters.Add("SOLO_PARENT", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "SOLO_PARENT");
            cmd.Parameters.Add("SOLO_PARENT_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "SOLO_PARENT"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "SOLO_PARENT_YES")));

            cmd.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
            cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];

            cmd.ExecuteNonQuery();
        }

        void updatePDSMultiDataUserId(OracleCommand cmd, String userId)
        {
            cmd.Parameters.Clear();

            string[] tables = new string[] { "PDS_CHAR_REF", "PDS_CHILDREN", "PDS_ELIGIBILITY", "PDS_MEMBERSHIP", "PDS_NON_ACADEMIC", "PDS_SKILLS", "PDS_STUDY", "PDS_TRAINING", "PDS_VOL_WORK", "PDS_WORK_EXP" };

            string oldID = Request.QueryString["id"];

            foreach (string t in tables)
            {
                cmd.CommandText = string.Format("UPDATE {0} SET USER_ID = '{1}' WHERE USER_ID = '{2}'", t, userId, oldID);
                cmd.ExecuteNonQuery();
            }

        }

        void insertPDSBiometrics(OracleCommand cmd, String userId)
        {
            cmd.Parameters.Clear();

            cmd.CommandText = "INSERT INTO PDS_BIOMETRICS (USER_ID, PHOTO, F_R_THUMB, SIGNATURE, UP_BY_USER_ID, UP_BY_FULLNAME) VALUES (:USER_ID, :PHOTO, :F_R_THUMB, :SIGNATURE, :UP_BY_USER_ID, :UP_BY_FULLNAME)";

            cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = userId;

            cmd.Parameters.Add("PHOTO", OracleDbType.Blob).Value = FLValue(formlayoutUpload, "PHOTO");
            cmd.Parameters.Add("F_R_THUMB", OracleDbType.Blob).Value = FLValue(formlayoutUpload, "F_R_THUMB");
            cmd.Parameters.Add("SIGNATURE", OracleDbType.Blob).Value = FLValue(formlayoutUpload, "SIGNATURE");

            cmd.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
            cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];

            cmd.ExecuteNonQuery();
        }

        void createUserAccount(string userID, string username, string password, string displayName, string fullname)
        {
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_PORTAL_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        // OLD ENCRYPTION
                        // DATA_ENCRYPTION.BI_SYSTEM_ENCRYPTION bi = new DATA_ENCRYPTION.BI_SYSTEM_ENCRYPTION();
                        // var encryptedPassword= bi.EncryptData(password);


                        // NEW ENCRYPTION 
                        var ph = new Microsoft.AspNet.Identity.PasswordHasher();
                        var encryptedPassword = ph.HashPassword(password);

                        cmd.CommandText = "INSERT INTO USER_ACCOUNTS (USER_ID, USERNAME, PASSWORD, STATUS, DISPLAY_NAME, FULLNAME, UP_BY_USER_ID, UP_BY_FULLNAME) VALUES (:USER_ID, :USERNAME, :PASSWORD, :STATUS, :DISPLAY_NAME, :FULLNAME, :UP_BY_USER_ID, :UP_BY_FULLNAME)";

                        cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = userID;
                        cmd.Parameters.Add("USERNAME", OracleDbType.Varchar2).Value = username;
                        cmd.Parameters.Add("PASSWORD", OracleDbType.Varchar2).Value = encryptedPassword;
                        cmd.Parameters.Add("STATUS", OracleDbType.Varchar2).Value = "ENABLED";
                        cmd.Parameters.Add("DISPLAY_NAME", OracleDbType.Varchar2).Value = displayName;
                        cmd.Parameters.Add("FULLNAME", OracleDbType.Varchar2).Value = fullname;
                        cmd.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                        cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];

                        cmd.ExecuteNonQuery();
                    }

                }
                catch (Exception)
                {

                }

            }

        }

        void createPayrollData(string userID)
        {
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.CommandText = "INSERT INTO PYRL_EMP_RATES (USER_ID, CREATED_BY, DATE_CREATED, UP_BY_USER_ID, UP_BY_FULLNAME, UP_DATE) VALUES (:USER_ID, :CREATED_BY, :DATE_CREATED, :UP_BY_USER_ID, :UP_BY_FULLNAME, :UP_DATE)";

                        cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = userID;
                        cmd.Parameters.Add("CREATED_BY", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                        cmd.Parameters.Add("DATE_CREATED", OracleDbType.TimeStamp).Value = DateTime.Now;
                        cmd.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                        cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                        cmd.Parameters.Add("UP_DATE", OracleDbType.TimeStamp).Value = DateTime.Now;
                        cmd.ExecuteNonQuery();
                    }

                }
                catch (Exception)
                {
                }
            }
        }

        void createPayrollParticulars(string userID)
        {
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        //insert particulars {Tax, GSIS, PhilHealth, Pag-IBIG, Gross Salary, Buklod, Coop } into EMP_PARTICULARS
                        string[] prtclrsID = { "06C4703CA1DE4C9D9CDAC8589C70CEE0", "A5FAA1C19DB64084AF5E9D05E9C25EA5", "D967FD68CE654CA9B2C53AC88FCC0079", "007609D74D954579B833E6B1323D6BF5", "F1792621569847699AED9F34C4698AEC", "B1731D9D292640A880E5FA528CA48608", "BF5308F6BA154085A960AE49B25DC708" };
                        foreach (string i in prtclrsID)
                        {
                            cmd.Parameters.Clear();
                            cmd.CommandText = "SELECT ID, SHORT_CODE, LONG_CODE, SHORT_DESC, LONG_DESC, TYPE, TAXABLE, MANDATORY FROM PYRL_PARTICULARS WHERE ID = :ID";
                            cmd.Parameters.Add("ID", OracleDbType.Varchar2).Value = i;
                            using (OracleDataReader dr = cmd.ExecuteReader())
                            {
                                while (dr.Read())
                                {
                                    using (OracleCommand cmd2 = conn.CreateCommand())
                                    {
                                        cmd2.Parameters.Clear();
                                        cmd2.CommandText = "INSERT INTO PYRL_EMP_PARTICULARS (USER_ID, PARTICULAR_ID, PARTICULAR, LONG_DESC, SHORT_CODE, LONG_CODE, TYPE, TAXABLE, MANDATORY, CREATED_BY, DATE_CREATED, UP_BY_USER_ID, UP_BY_FULLNAME, UP_DATE) VALUES (:USER_ID, :PARTICULAR_ID, :PARTICULAR, :LONG_DESC, :SHORT_CODE, :LONG_CODE, :TYPE, :TAXABLE, :MANDATORY, :CREATED_BY, :DATE_CREATED, :UP_BY_USER_ID, :UP_BY_FULLNAME, :UP_DATE)";
                                        cmd2.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = userID;
                                        cmd2.Parameters.Add("PARTICULAR_ID", OracleDbType.Varchar2).Value = dr.IsDBNull(0) ? string.Empty : dr.GetString(0);
                                        cmd2.Parameters.Add("PARTICULAR", OracleDbType.Varchar2).Value = dr.IsDBNull(3) ? string.Empty : dr.GetString(3);
                                        cmd2.Parameters.Add("LONG_DESC", OracleDbType.Varchar2).Value = dr.IsDBNull(4) ? string.Empty : dr.GetString(4);
                                        cmd2.Parameters.Add("SHORT_CODE", OracleDbType.Varchar2).Value = dr.IsDBNull(1) ? string.Empty : dr.GetString(1);
                                        cmd2.Parameters.Add("LONG_CODE", OracleDbType.Varchar2).Value = dr.IsDBNull(2) ? string.Empty : dr.GetString(2);
                                        cmd2.Parameters.Add("TYPE", OracleDbType.Varchar2).Value = dr.IsDBNull(5) ? string.Empty : dr.GetString(5);
                                        cmd2.Parameters.Add("TAXABLE", OracleDbType.Varchar2).Value = dr.IsDBNull(6) ? string.Empty : dr.GetString(6);
                                        cmd2.Parameters.Add("MANDATORY", OracleDbType.Varchar2).Value = dr.IsDBNull(7) ? string.Empty : dr.GetString(7);
                                        cmd2.Parameters.Add("CREATED_BY", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                                        cmd2.Parameters.Add("DATE_CREATED", OracleDbType.Date).Value = System.DateTime.Now;
                                        cmd2.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                                        cmd2.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                                        cmd2.Parameters.Add("UP_DATE", OracleDbType.Date).Value = System.DateTime.Now;
                                        cmd2.ExecuteNonQuery();
                                    }
                                }
                            }
                        }
                    }

                }
                catch (Exception)
                {
                }
            }
        }

        void createPayrollParticularsOT(string userID)
        {
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd3 = conn.CreateCommand())
                    {
                        //insert particulars {OT, BUKLOD, COOP, TAX} into EMP_PARTICULARS_OT
                        string[] prtclrsOTID = { "762F7C5B3EE44B829E8C474A5C2C191F", "B1731D9D292640A880E5FA528CA48608", "BF5308F6BA154085A960AE49B25DC708", "06C4703CA1DE4C9D9CDAC8589C70CEE0" };
                        foreach (string iot in prtclrsOTID)
                        {
                            cmd3.Parameters.Clear();
                            cmd3.CommandText = "SELECT ID, SHORT_CODE, LONG_CODE, SHORT_DESC, LONG_DESC, TYPE, TAXABLE, MANDATORY FROM PYRL_PARTICULARS_OT WHERE ID = :ID";
                            cmd3.Parameters.Add("ID", OracleDbType.Varchar2).Value = iot;
                            using (OracleDataReader dr2 = cmd3.ExecuteReader())
                            {
                                while (dr2.Read())
                                {
                                    using (OracleCommand cmd4 = conn.CreateCommand())
                                    {
                                        cmd4.Parameters.Clear();
                                        cmd4.CommandText = "INSERT INTO PYRL_EMP_PARTICULARS_OT (USER_ID, PARTICULAR_ID, PARTICULAR, LONG_DESC, SHORT_CODE, LONG_CODE, TYPE, TAXABLE, MANDATORY, CREATED_BY, DATE_CREATED, UP_BY_USER_ID, UP_BY_FULLNAME, UP_DATE) VALUES (:USER_ID, :PARTICULAR_ID, :PARTICULAR, :LONG_DESC, :SHORT_CODE, :LONG_CODE, :TYPE, :TAXABLE, :MANDATORY, :CREATED_BY, :DATE_CREATED, :UP_BY_USER_ID, :UP_BY_FULLNAME, :UP_DATE)";
                                        cmd4.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = userID;
                                        cmd4.Parameters.Add("PARTICULAR_ID", OracleDbType.Varchar2).Value = dr2.IsDBNull(0) ? string.Empty : dr2.GetString(0);
                                        cmd4.Parameters.Add("PARTICULAR", OracleDbType.Varchar2).Value = dr2.IsDBNull(3) ? string.Empty : dr2.GetString(3);
                                        cmd4.Parameters.Add("LONG_DESC", OracleDbType.Varchar2).Value = dr2.IsDBNull(4) ? string.Empty : dr2.GetString(4);
                                        cmd4.Parameters.Add("SHORT_CODE", OracleDbType.Varchar2).Value = dr2.IsDBNull(1) ? string.Empty : dr2.GetString(1);
                                        cmd4.Parameters.Add("LONG_CODE", OracleDbType.Varchar2).Value = dr2.IsDBNull(2) ? string.Empty : dr2.GetString(2);
                                        cmd4.Parameters.Add("TYPE", OracleDbType.Varchar2).Value = dr2.IsDBNull(5) ? string.Empty : dr2.GetString(5);
                                        cmd4.Parameters.Add("TAXABLE", OracleDbType.Varchar2).Value = dr2.IsDBNull(6) ? string.Empty : dr2.GetString(6);
                                        cmd4.Parameters.Add("MANDATORY", OracleDbType.Varchar2).Value = dr2.IsDBNull(7) ? string.Empty : dr2.GetString(7);
                                        cmd4.Parameters.Add("CREATED_BY", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                                        cmd4.Parameters.Add("DATE_CREATED", OracleDbType.Date).Value = System.DateTime.Now;
                                        cmd4.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                                        cmd4.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                                        cmd4.Parameters.Add("UP_DATE", OracleDbType.Date).Value = System.DateTime.Now;
                                        cmd4.ExecuteNonQuery();
                                    }
                                }
                            }
                        }
                    }

                }
                catch (Exception)
                {
                }
            }
        }

        // NEW EMPLOYEE <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<


        // UPDATE EMPLOYEE >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

        String updateEmployee(OracleCommand cmd)
        {
            string userid = Request.QueryString["id"];

            string fullnamee = fullname(FLValue(formlayoutPersonal, "LASTNAME"), FLValue(formlayoutPersonal, "FIRSTNAME"), FLValue(formlayoutPersonal, "MIDDLENAME"), FLValue(formlayoutPersonal, "EXTNAME"));

            string fullnamee2 = fullname2(FLValue(formlayoutPersonal, "LASTNAME"), FLValue(formlayoutPersonal, "FIRSTNAME"), FLValue(formlayoutPersonal, "MIDDLENAME"), FLValue(formlayoutPersonal, "EXTNAME"), FLValue(formlayoutPersonal, "BIRTHDATE"), FLValue(formlayoutPersonal, "SEX"));


            if (updateEmpInfo(cmd, userid, fullnamee) < 1)
                return Module1.errorMessageHelper("Concurrency error encountered.", "Please try again later.");

            if (updatePDSPersonal(cmd, userid, fullnamee) < 1)
                return Module1.errorMessageHelper("Concurrency error encountered.", "Please try again later.");

            if (updatePDSQuestion(cmd, userid, fullnamee) < 1)
                return Module1.errorMessageHelper("Concurrency error encountered.", "Please try again later.");

            updatePDSBiometrics(cmd, userid);

            return "1";
        }

        int updateEmpInfo(OracleCommand cmd, String userID, String fullname)
        {
            DateTime concurrency = DateTime.Now;
            DateTime.TryParse(Module1.strNATrim(FLValue(formlayoutEmpInfo, "UP_DATE")), out concurrency);


            cmd.Parameters.Clear();

            cmd.CommandText = "UPDATE EMP_INFO SET FULLNAME = :FULLNAME, EMP_ID_NO = :EMP_ID_NO, PRESENT_DIV_CLUSTER = :PRESENT_DIV_CLUSTER, PREV_DIV_CLUSTER = :PREV_DIV_CLUSTER, NATURE_APPOINT = :NATURE_APPOINT, EMPLOY_STATUS = :EMPLOY_STATUS, MOTHER_UNIT = :MOTHER_UNIT, PLANTILLA = :PLANTILLA, DESIGNATION = :DESIGNATION, PREV_DESIGNATION = :PREV_DESIGNATION, DATE_APPOINT = :DATE_APPOINT, ADDITIONAL_DUTIES = :ADDITIONAL_DUTIES, UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME, UP_DATE = :UP_DATE WHERE USER_ID = :USER_ID AND TO_CHAR(UP_DATE, 'MM/DD/YYYY HH24:MI:SS') = :CONCURRENCY ";

            cmd.Parameters.Add("FULLNAME", OracleDbType.Varchar2).Value = fullname;
            cmd.Parameters.Add("EMP_ID_NO", OracleDbType.Varchar2).Value = Module1.strNATrim(FLValue(formlayoutEmpInfo, "EMP_ID_NO"));
            cmd.Parameters.Add("PRESENT_DIV_CLUSTER", OracleDbType.Varchar2).Value = FLValue(formlayoutEmpInfo, "PRESENT_DIV_CLUSTER");
            cmd.Parameters.Add("PREV_DIV_CLUSTER", OracleDbType.Varchar2).Value = FLValue(formlayoutEmpInfo, "PREV_DIV_CLUSTER");
            cmd.Parameters.Add("NATURE_APPOINT", OracleDbType.Varchar2).Value = FLValue(formlayoutEmpInfo, "NATURE_APPOINT");
            cmd.Parameters.Add("EMPLOY_STATUS", OracleDbType.Varchar2).Value = FLValue(formlayoutEmpInfo, "EMPLOY_STATUS");
            cmd.Parameters.Add("MOTHER_UNIT", OracleDbType.Varchar2).Value = FLValue(formlayoutEmpInfo, "MOTHER_UNIT");
            cmd.Parameters.Add("PLANTILLA", OracleDbType.Varchar2).Value = FLValue(formlayoutEmpInfo, "PLANTILLA");
            cmd.Parameters.Add("DESIGNATION", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutEmpInfo, "DESIGNATION"));
            cmd.Parameters.Add("PREV_DESIGNATION", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutEmpInfo, "PREV_DESIGNATION"));
            cmd.Parameters.Add("DATE_APPOINT", OracleDbType.Date).Value = FLValue(formlayoutEmpInfo, "DATE_APPOINT");
            cmd.Parameters.Add("ADDITIONAL_DUTIES", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutEmpInfo, "ADDITIONAL_DUTIES"));

            cmd.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
            cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
            cmd.Parameters.Add("UP_DATE", OracleDbType.TimeStamp).Value = DateTime.Now;

            cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = userID;
            cmd.Parameters.Add("CONCURRENCY", OracleDbType.Varchar2).Value = concurrency.ToString("MM/dd/yyyy HH:mm:ss");


            return cmd.ExecuteNonQuery();
        }

        int updatePDSPersonal(OracleCommand cmd, String userID, String fullname)
        {
            DateTime concurrency = DateTime.Now;
            DateTime.TryParse(Module1.strNATrim(FLValue(formlayoutPersonal, "UP_DATE")), out concurrency);

            cmd.Parameters.Clear();

            cmd.CommandText = "UPDATE PDS_PERSONAL SET FULLNAME = :FULLNAME, LASTNAME = :LASTNAME, FIRSTNAME = :FIRSTNAME, MIDDLENAME = :MIDDLENAME, EXTNAME = :EXTNAME, BIRTHDATE = :BIRTHDATE, BIRTHPLACE = :BIRTHPLACE, SEX = :SEX, CIVIL_STATUS = :CIVIL_STATUS, CITIZENSHIP = :CITIZENSHIP, CITZ_DUAL_CTRY = :CITZ_DUAL_CTRY, EMAIL = :EMAIL, MOBILE_NO = :MOBILE_NO, TEL_NO = :TEL_NO, WEIGHT = :WEIGHT, HEIGHT = :HEIGHT, BLOOD_TYPE = :BLOOD_TYPE, GSIS_NO = :GSIS_NO, PAGIBIG_NO = :PAGIBIG_NO, PHILHEALTH_NO = :PHILHEALTH_NO, SSS_NO = :SSS_NO, TIN = :TIN, AGENCY_EMP_NO = :AGENCY_EMP_NO, RES_PROVINCE = :RES_PROVINCE, RES_CITY_MUN = :RES_CITY_MUN, RES_BRGY = :RES_BRGY, RES_ADDRESS = :RES_ADDRESS, RES_ZIPCODE = :RES_ZIPCODE, PERMA_PROVINCE = :PERMA_PROVINCE, PERMA_CITY_MUN = :PERMA_CITY_MUN, PERMA_ADDRESS = :PERMA_ADDRESS, PERMA_BRGY = :PERMA_BRGY, PERMA_ZIPCODE = :PERMA_ZIPCODE, SPO_LASTNAME = :SPO_LASTNAME, SPO_FIRSTNAME = :SPO_FIRSTNAME, SPO_MIDDLENAME = :SPO_MIDDLENAME, SPO_EXTNAME = :SPO_EXTNAME, SPO_OCCUPATION = :SPO_OCCUPATION, SPO_COMP_NAME = :SPO_COMP_NAME, SPO_COMP_ADDRESS = :SPO_COMP_ADDRESS, SPO_COMP_CONTACT_NO = :SPO_COMP_CONTACT_NO, FATHER_LASTNAME = :FATHER_LASTNAME, FATHER_FIRSTNAME = :FATHER_FIRSTNAME, FATHER_MIDDLENAME = :FATHER_MIDDLENAME, FATHER_NAME_EXT = :FATHER_NAME_EXT, MOTHER_LASTNAME = :MOTHER_LASTNAME, MOTHER_FIRSTNAME = :MOTHER_FIRSTNAME, MOTHER_MIDDLENAME = :MOTHER_MIDDLENAME, GOVT_ID = :GOVT_ID, GOVT_ID_NO = :GOVT_ID_NO, GOVT_ID_ISSUE =  :GOVT_ID_ISSUE, UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME, UP_DATE = :UP_DATE WHERE USER_ID = :USER_ID AND TO_CHAR(UP_DATE, 'MM/DD/YYYY HH24:MI:SS') = :CONCURRENCY";

            cmd.Parameters.Add("FULLNAME", OracleDbType.Varchar2).Value = fullname;
            cmd.Parameters.Add("LASTNAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "LASTNAME"));
            cmd.Parameters.Add("FIRSTNAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "FIRSTNAME"));
            cmd.Parameters.Add("MIDDLENAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "MIDDLENAME"));
            cmd.Parameters.Add("EXTNAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "EXTNAME"));
            cmd.Parameters.Add("BIRTHDATE", OracleDbType.Date).Value = FLValue(formlayoutPersonal, "BIRTHDATE");
            cmd.Parameters.Add("BIRTHPLACE", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "BIRTHPLACE"));
            cmd.Parameters.Add("SEX", OracleDbType.Varchar2).Value = FLValue(formlayoutPersonal, "SEX");
            cmd.Parameters.Add("CIVIL_STATUS", OracleDbType.Varchar2).Value = FLValue(formlayoutPersonal, "CIVIL_STATUS");
            cmd.Parameters.Add("CITIZENSHIP", OracleDbType.Varchar2).Value = FLValue(formlayoutPersonal, "CITIZENSHIP");
            cmd.Parameters.Add("CITZ_DUAL_CTRY", OracleDbType.Varchar2).Value = pdsDualCitz(FLValue(formlayoutPersonal, "CITIZENSHIP"), FLValue(formlayoutPersonal, "CITZ_DUAL_CTRY"));
            cmd.Parameters.Add("EMAIL", OracleDbType.Varchar2).Value = Module1.strNATrim(FLValue(formlayoutPersonal, "EMAIL"));
            cmd.Parameters.Add("MOBILE_NO", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "MOBILE_NO"));
            cmd.Parameters.Add("TEL_NO", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "TEL_NO"));
            cmd.Parameters.Add("WEIGHT", OracleDbType.Double).Value = FLValue(formlayoutPersonal, "WEIGHT");
            cmd.Parameters.Add("HEIGHT", OracleDbType.Double).Value = FLValue(formlayoutPersonal, "HEIGHT");
            cmd.Parameters.Add("BLOOD_TYPE", OracleDbType.Varchar2).Value = FLValue(formlayoutPersonal, "BLOOD_TYPE");
            cmd.Parameters.Add("GSIS_NO", OracleDbType.Varchar2).Value = Module1.strNATrim(FLValue(formlayoutPersonal, "GSIS_NO"));
            cmd.Parameters.Add("PAGIBIG_NO", OracleDbType.Varchar2).Value = Module1.strNATrim(FLValue(formlayoutPersonal, "PAGIBIG_NO"));
            cmd.Parameters.Add("PHILHEALTH_NO", OracleDbType.Varchar2).Value = Module1.strNATrim(FLValue(formlayoutPersonal, "PHILHEALTH_NO"));
            cmd.Parameters.Add("SSS_NO", OracleDbType.Varchar2).Value = Module1.strNATrim(FLValue(formlayoutPersonal, "SSS_NO"));
            cmd.Parameters.Add("TIN", OracleDbType.Varchar2).Value = Module1.strNATrim(FLValue(formlayoutPersonal, "TIN"));
            cmd.Parameters.Add("AGENCY_EMP_NO", OracleDbType.Varchar2).Value = Module1.strNATrim(FLValue(formlayoutPersonal, "AGENCY_EMP_NO"));
            cmd.Parameters.Add("RES_PROVINCE", OracleDbType.Varchar2).Value = FLValue(formlayoutPersonal, "RES_PROVINCE"); ;
            cmd.Parameters.Add("RES_CITY_MUN", OracleDbType.Varchar2).Value = FLValue(formlayoutPersonal, "RES_CITY_MUN"); ;
            cmd.Parameters.Add("RES_BRGY", OracleDbType.Varchar2).Value = FLValue(formlayoutPersonal, "RES_BRGY"); ;
            cmd.Parameters.Add("RES_ADDRESS", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "RES_ADDRESS"));
            cmd.Parameters.Add("RES_ZIPCODE", OracleDbType.Varchar2).Value = Module1.strNATrim(FLValue(formlayoutPersonal, "RES_ZIPCODE"));
            cmd.Parameters.Add("PERMA_PROVINCE", OracleDbType.Varchar2).Value = FLValue(formlayoutPersonal, "PERMA_PROVINCE"); ;
            cmd.Parameters.Add("PERMA_CITY_MUN", OracleDbType.Varchar2).Value = FLValue(formlayoutPersonal, "PERMA_CITY_MUN"); ;
            cmd.Parameters.Add("PERMA_ADDRESS", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "PERMA_ADDRESS"));
            cmd.Parameters.Add("PERMA_BRGY", OracleDbType.Varchar2).Value = FLValue(formlayoutPersonal, "PERMA_BRGY"); ;
            cmd.Parameters.Add("PERMA_ZIPCODE", OracleDbType.Varchar2).Value = Module1.strNATrim(FLValue(formlayoutPersonal, "PERMA_ZIPCODE"));
            cmd.Parameters.Add("SPO_LASTNAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "SPO_LASTNAME"));
            cmd.Parameters.Add("SPO_FIRSTNAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "SPO_FIRSTNAME"));
            cmd.Parameters.Add("SPO_MIDDLENAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "SPO_MIDDLENAME"));
            cmd.Parameters.Add("SPO_EXTNAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "SPO_EXTNAME"));
            cmd.Parameters.Add("SPO_OCCUPATION", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "SPO_OCCUPATION"));
            cmd.Parameters.Add("SPO_COMP_NAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "SPO_COMP_NAME"));
            cmd.Parameters.Add("SPO_COMP_ADDRESS", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "SPO_COMP_ADDRESS"));
            cmd.Parameters.Add("SPO_COMP_CONTACT_NO", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "SPO_COMP_CONTACT_NO"));
            cmd.Parameters.Add("FATHER_LASTNAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "FATHER_LASTNAME"));
            cmd.Parameters.Add("FATHER_FIRSTNAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "FATHER_FIRSTNAME"));
            cmd.Parameters.Add("FATHER_MIDDLENAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "FATHER_MIDDLENAME"));
            cmd.Parameters.Add("FATHER_NAME_EXT", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "FATHER_NAME_EXT"));
            cmd.Parameters.Add("MOTHER_LASTNAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "MOTHER_LASTNAME"));
            cmd.Parameters.Add("MOTHER_FIRSTNAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "MOTHER_FIRSTNAME"));
            cmd.Parameters.Add("MOTHER_MIDDLENAME", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "MOTHER_MIDDLENAME"));
            cmd.Parameters.Add("GOVT_ID", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "GOVT_ID"));
            cmd.Parameters.Add("GOVT_ID_NO", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "GOVT_ID_NO"));
            cmd.Parameters.Add("GOVT_ID_ISSUE", OracleDbType.Varchar2).Value = Module1.strToUpNATrim(FLValue(formlayoutPersonal, "GOVT_ID_ISSUE"));



            cmd.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
            cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
            cmd.Parameters.Add("UP_DATE", OracleDbType.TimeStamp).Value = DateTime.Now;

            cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = userID;
            cmd.Parameters.Add("CONCURRENCY", OracleDbType.Varchar2).Value = concurrency.ToString("MM/dd/yyyy HH:mm:ss");

            return cmd.ExecuteNonQuery();

        }

        int updatePDSQuestion(OracleCommand cmd, String userID, String fullname)
        {
            DateTime concurrency = DateTime.Now;
            DateTime.TryParse(Module1.strNATrim(FLValue(formlayoutPDSQuestion, "UP_DATE")), out concurrency);
            cmd.Parameters.Clear();

            cmd.CommandText = "UPDATE PDS_QUESTION SET AFFINITY_3RD = :AFFINITY_3RD, AFFINITY_3RD_YES = :AFFINITY_3RD_YES, AFFINITY_4TH = :AFFINITY_4TH, AFFINITY_4TH_YES = :AFFINITY_4TH_YES, ADMINISTRATIVE_OFFENSE = :ADMINISTRATIVE_OFFENSE, ADMINISTRATIVE_OFFENSE_YES = :ADMINISTRATIVE_OFFENSE_YES, CRIMINALLY_CHARGED = :CRIMINALLY_CHARGED, CRIMINALLY_CHARGED_YES = :CRIMINALLY_CHARGED_YES, CONVICTED = :CONVICTED, CONVICTED_YES = :CONVICTED_YES, SEPARATE_SERVICE = :SEPARATE_SERVICE, SEPARATE_SERVICE_YES = :SEPARATE_SERVICE_YES, CANDIDATE = :CANDIDATE, CANDIDATE_YES = :CANDIDATE_YES, RESIGNED = :RESIGNED, RESIGNED_YES = :RESIGNED_YES, IMMIG_PERMA = :IMMIG_PERMA, IMMIG_PERMA_YES = :IMMIG_PERMA_YES, INDIGENOUS = :INDIGENOUS, INDIGENOUS_YES = :INDIGENOUS_YES, DISABILITY = :DISABILITY, DISABILITY_YES = :DISABILITY_YES, SOLO_PARENT = :SOLO_PARENT, SOLO_PARENT_YES = :SOLO_PARENT_YES, UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME, UP_DATE = :UP_DATE WHERE USER_ID = :USER_ID AND TO_CHAR(UP_DATE, 'MM/DD/YYYY HH24:MI:SS') = :CONCURRENCY";

            cmd.Parameters.Add("AFFINITY_3RD", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "AFFINITY_3RD");
            cmd.Parameters.Add("AFFINITY_3RD_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "AFFINITY_3RD"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "AFFINITY_3RD_YES")));

            cmd.Parameters.Add("AFFINITY_4TH", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "AFFINITY_4TH");
            cmd.Parameters.Add("AFFINITY_4TH_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "AFFINITY_4TH"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "AFFINITY_4TH_YES"))); ;

            cmd.Parameters.Add("ADMINISTRATIVE_OFFENSE", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "ADMINISTRATIVE_OFFENSE");
            cmd.Parameters.Add("ADMINISTRATIVE_OFFENSE_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "ADMINISTRATIVE_OFFENSE"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "ADMINISTRATIVE_OFFENSE_YES"))); ;

            cmd.Parameters.Add("CRIMINALLY_CHARGED", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "CRIMINALLY_CHARGED");
            cmd.Parameters.Add("CRIMINALLY_CHARGED_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "CRIMINALLY_CHARGED"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "CRIMINALLY_CHARGED_YES"))); ;

            cmd.Parameters.Add("CONVICTED", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "CONVICTED");
            cmd.Parameters.Add("CONVICTED_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "CONVICTED"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "CONVICTED_YES"))); ;

            cmd.Parameters.Add("SEPARATE_SERVICE", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "SEPARATE_SERVICE");
            cmd.Parameters.Add("SEPARATE_SERVICE_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "SEPARATE_SERVICE"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "SEPARATE_SERVICE_YES"))); ;

            cmd.Parameters.Add("CANDIDATE", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "CANDIDATE");
            cmd.Parameters.Add("CANDIDATE_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "CANDIDATE"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "CANDIDATE_YES"))); ;


            cmd.Parameters.Add("RESIGNED", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "RESIGNED");
            cmd.Parameters.Add("RESIGNED_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "RESIGNED"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "RESIGNED_YES")));

            cmd.Parameters.Add("IMMIG_PERMA", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "IMMIG_PERMA");
            cmd.Parameters.Add("IMMIG_PERMA_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "IMMIG_PERMA"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "IMMIG_PERMA_YES")));

            cmd.Parameters.Add("INDIGENOUS", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "INDIGENOUS");
            cmd.Parameters.Add("INDIGENOUS_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "INDIGENOUS"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "INDIGENOUS_YES")));

            cmd.Parameters.Add("DISABILITY", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "DISABILITY");
            cmd.Parameters.Add("DISABILITY_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "DISABILITY"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "DISABILITY_YES")));

            cmd.Parameters.Add("SOLO_PARENT", OracleDbType.Varchar2).Value = FLValue(formlayoutPDSQuestion, "SOLO_PARENT");
            cmd.Parameters.Add("SOLO_PARENT_YES", OracleDbType.Varchar2).Value = pdsQuestionYes(FLValue(formlayoutPDSQuestion, "SOLO_PARENT"), Module1.strNATrim(FLValue(formlayoutPDSQuestion, "SOLO_PARENT_YES")));


            cmd.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
            cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
            cmd.Parameters.Add("UP_DATE", OracleDbType.TimeStamp).Value = DateTime.Now;

            cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = userID;
            cmd.Parameters.Add("CONCURRENCY", OracleDbType.Varchar2).Value = concurrency.ToString("MM/dd/yyyy HH:mm:ss");

            return cmd.ExecuteNonQuery();
        }

        int updatePDSBiometrics(OracleCommand cmd, String userID)
        {
            cmd.Parameters.Clear();

            cmd.CommandText = "UPDATE PDS_BIOMETRICS SET PHOTO = :PHOTO, F_R_THUMB = :F_R_THUMB, SIGNATURE = :SIGNATURE, UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME, UP_DATE = :UP_DATE WHERE USER_ID = :USER_ID ";


            cmd.Parameters.Add("PHOTO", OracleDbType.Blob).Value = FLValue(formlayoutUpload, "PHOTO");
            cmd.Parameters.Add("F_R_THUMB", OracleDbType.Blob).Value = FLValue(formlayoutUpload, "F_R_THUMB");
            cmd.Parameters.Add("SIGNATURE", OracleDbType.Blob).Value = FLValue(formlayoutUpload, "SIGNATURE");

            cmd.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
            cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
            cmd.Parameters.Add("UP_DATE", OracleDbType.TimeStamp).Value = DateTime.Now;

            cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = userID;

            return cmd.ExecuteNonQuery(); ;
        }



        // UPDATE EMPLOYEE <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<


        // ADD IPCR <<<<<<<
        protected void clbkpnlIPCR_Callback(object sender, CallbackEventArgsBase e)
        {
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "INSERT INTO EMP_IPCR (USER_ID, FILE_UPLOAD, RATING, REMARKS, UP_BY_USER_ID, UP_BY_FULLNAME, UP_DATE, DATE_CREATED) VALUES (:USER_ID, :FILE_UPLOAD, :RATING, :REMARKS, :UP_BY_USER_ID, :UP_BY_FULLNAME, :UP_DATE, :DATE_CREATED)";
                        cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Request.QueryString["id"];
                        cmd.Parameters.Add("FILE_UPLOAD", OracleDbType.Blob).Value = FLValue(frmlytIPCR, "FILE_UPLOAD");
                        cmd.Parameters.Add("RATING", OracleDbType.Int32).Value = FLValue(frmlytIPCR, "RATING");
                        cmd.Parameters.Add("REMARKS", OracleDbType.Varchar2).Value = FLValue(frmlytIPCR, "REMARKS");
                        cmd.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                        cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                        cmd.Parameters.Add("UP_DATE", OracleDbType.TimeStamp).Value = DateTime.Now;
                        cmd.Parameters.Add("DATE_CREATED", OracleDbType.TimeStamp).Value = DateTime.Now;
                        cmd.ExecuteNonQuery();
                    }
                    ASPxEdit.ClearEditorsInContainer(frmlytIPCR);
                    gridviewIPCR.DataBind();
                }
                catch (Exception)
                {

                }
            }
        }
        // ADD IPCR >>>>>>>

    }
}