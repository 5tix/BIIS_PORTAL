using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;

namespace BIIS_PORTAL.payroll
{
    public partial class compute_basic_salary : System.Web.UI.Page
    {
        //Object FLValue(ASPxFormLayout form, String fieldname)
        //{
        //    return form.GetNestedControlValueByFieldName(fieldname);
        //}

        //public string getTaxStatus(string taxStatus)
        //{
        //    int numDependents = Convert.ToInt32(FLValue(grdvwEmployeeRates, "DEPENDENTS"));

        //    if (numDependents == 0)
        //    {
        //        return "ME/S";
        //    }
        //    else if (numDependents == 1)
        //    {
        //        return "ME1/S1";
        //    }
        //    else if (numDependents == 2)
        //    {
        //        return "ME2/S2";
        //    }
        //    else if (numDependents == 3)
        //    {
        //        return "ME3/S3";
        //    }
        //    else if (numDependents >= 4)
        //    {
        //        return "ME4/S4";
        //    }
        //    else
        //    {
        //        return "Z";
        //    }
        //}

        //public decimal getWithTax(decimal dueWithTax)
        //{
        //    using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
        //    {
        //        try
        //        {
        //            conn.Open();
        //            using (OracleCommand cmd = conn.CreateCommand())
        //            {
        //                cmd.Parameters.Clear();
        //                cmd.CommandText = "SELECT OVER_RATE * (:BASIC_MONTHLY - MONTHLY_SAL) + TAX_AMNT AS WITHHOLDING_TAX FROM TAX_RATES WHERE STATUS = :CIV_STATUS AND BRACKET = (SELECT MAX(BRACKET) FROM TAX_RATES WHERE :BASIC_MONTHLY >= MONTHLY_SAL AND STATUS = :CIV_STATUS)";
        //                cmd.Parameters.Add("BASIC_MONTHLY", OracleDbType.Decimal).Value = FLValue(grdvwEmployeeRates, "BASIC_MONTHLY");
        //                cmd.Parameters.Add("CIV_STATUS", OracleDbType.Varchar2).Value = getTaxStatus("");
        //                cmd.Parameters.Add("BASIC_MONTHLY", OracleDbType.Decimal).Value = FLValue(grdvwEmployeeRates, "BASIC_MONTHLY");
        //                cmd.Parameters.Add("CIV_STATUS", OracleDbType.Varchar2).Value = getTaxStatus("");

        //                using (OracleDataReader dr = cmd.ExecuteReader())
        //                {
        //                    while (dr.Read())
        //                    {
        //                        dueWithTax = dr.GetDecimal(0);
        //                    }
        //                }
        //            }
        //            return dueWithTax;
        //        }
        //        catch (Exception)
        //        {
        //            return 0;
        //        }
        //    }
        //}                    

        public decimal getWithTax2018(decimal dueWithTax2018) //fucking TRAIN is coming 2022!
        {

            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {

                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "SELECT MAX(ROUND(CASE WHEN :TAXABLE > 90000 THEN (((((:MON_SAL - 90000) / 12) + :TAXABLE) - CL) * OVER_CL) + PMWT ELSE ((:TAXABLE - CL) * OVER_CL) + PMWT END, 2)) AS WITH_TAX FROM PYRL_TAX_RATES_2018 WHERE :TAXABLE > CL";
                        cmd.Parameters.Add("TAXABLE", OracleDbType.Decimal).Value = getTaxable(0);
                        cmd.Parameters.Add("MON_SAL", OracleDbType.Decimal).Value = getGrossSalary(0);


                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                dueWithTax2018 = dr.IsDBNull(0) ? 0 : dr.GetDecimal(0);
                            }
                        }
                    }
                    return dueWithTax2018;
                }
                catch (Exception)
                {
                    return 0;
                }
            }
        }

        //public decimal getPhilHealth(decimal duePhilHealth)
        //{
        //    using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
        //    {
        //        try
        //        {
        //            conn.Open();
        //            using (OracleCommand cmd = conn.CreateCommand())
        //            {
        //                cmd.Parameters.Clear();
        //                cmd.CommandText = "SELECT EMPLOYEE_SHARE FROM PHILHEALTH_RATES WHERE :BASIC_MONTHLY BETWEEN(SAL_MIN) AND (SAL_MAX)";
        //                cmd.Parameters.Add("BASIC_MONTHLY", OracleDbType.Decimal).Value = FLValue(grdvwEmployeeRates, "BASIC_MONTHLY");

        //                using (OracleDataReader dr = cmd.ExecuteReader())
        //                {
        //                    while (dr.Read())
        //                    {
        //                        duePhilHealth = dr.GetDecimal(0);
        //                    }
        //                }
        //            }
        //            return duePhilHealth;
        //        }
        //        catch (Exception)
        //        {
        //            return 0;
        //        }
        //    }
        //}

        public decimal getPhilHealth2018(decimal duePhilHealth2018) //fuck if I know if they will change this one too in the near future
        {
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "SELECT ROUND(CASE WHEN :MON_SAL > (SELECT MIN(MAX_MON_SAL) FROM PYRL_PHILHEALTH_RATES_2018) AND :MON_SAL  < (SELECT MAX(MIN_MON_SAL) FROM PYRL_PHILHEALTH_RATES_2018) THEN EMPLOYEE_SHARE + (RATE * :MON_SAL / 2) ELSE EMPLOYEE_SHARE END, 2) AS DUE_PHILHEALTH FROM PYRL_PHILHEALTH_RATES_2018 WHERE :MON_SAL BETWEEN MIN_MON_SAL AND MAX_MON_SAL";
                        cmd.Parameters.Add("MON_SAL", OracleDbType.Decimal).Value = getGrossSalary(0);
                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                duePhilHealth2018 = dr.IsDBNull(0) ? 0 : dr.GetDecimal(0);
                            }
                        }
                    }

                    return duePhilHealth2018;
                }
                catch (Exception)
                {
                    return 0;
                }
            }
        }

        public decimal getTaxable(decimal monTaxable)
        {
            monTaxable = getGrossSalary(0) - (getGSIS(0) + getPagIbig(0) + getPhilHealth2018(0));
            return monTaxable;
        }

        public decimal getGSIS(decimal dueGSIS)
        {
            dueGSIS = getGrossSalary(0) * getGSISRate(0);
            return dueGSIS;
        }

        public decimal getPagIbig(decimal duePagIbig) //pag ibig is just numbers lolol
        {
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "SELECT D_PAGIBIG FROM PYRL_EMP_RATES WHERE USER_ID = :USER_ID";
                        cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["MULT_EMP_USERID"];
                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                duePagIbig = dr.IsDBNull(0) ? 0 : dr.GetDecimal(0);
                            }
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Temporary error encountered. Please try again later. Details: " + ex.Message;
                }
            }
            return duePagIbig;
        }

        public decimal getBuklod(decimal dueBuklod)
        {
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "SELECT D_BUKLOD FROM PYRL_EMP_RATES WHERE USER_ID = :USER_ID";
                        cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["MULT_EMP_USERID"];
                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                dueBuklod = dr.IsDBNull(0) ? 0 : dr.GetDecimal(0);
                            }
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Temporary error encountered. Please try again later. Details: " + ex.Message;
                }
            }
            return dueBuklod;
        }

        public decimal getCoop(decimal dueCoop)
        {
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "SELECT D_COOP FROM PYRL_EMP_RATES WHERE USER_ID = :USER_ID";
                        cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["MULT_EMP_USERID"];
                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                dueCoop = dr.IsDBNull(0) ? 0 : dr.GetDecimal(0);
                            }
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Temporary error encountered. Please try again later. Details: " + ex.Message;
                }
            }
            return dueCoop;
        }

        public decimal getGrossSalary(decimal grossSalary)
        {
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "SELECT MON_SAL FROM PYRL_EMP_RATES WHERE USER_ID = :USER_ID";
                        cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["MULT_EMP_USERID"];
                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                grossSalary = dr.IsDBNull(0) ? 0 : dr.GetDecimal(0);
                            }
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Temporary error encountered. Please try again later. Details: " + ex.Message;
                }
            }
            return grossSalary;
        }

        public decimal getGSISRate(decimal empGSISRate)
        {
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "SELECT GSIS_RATE FROM PYRL_EMP_RATES WHERE USER_ID = :USER_ID";
                        cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["MULT_EMP_USERID"];
                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                empGSISRate = dr.IsDBNull(0) ? 0 : dr.GetDecimal(0);
                            }
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Temporary error encountered. Please try again later. Details: " + ex.Message;
                }
            }
            return empGSISRate;
        }

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void grdvwEmpParticulars_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Session["EXP_EMP_USERID"] = (sender as ASPxGridView).GetMasterRowKeyValue();
            datasrcParticulars.SelectCommand = string.Format("SELECT ID, SHORT_CODE, LONG_CODE, SHORT_DESC, TYPE, TAXABLE, MANDATORY FROM PYRL_PARTICULARS WHERE ID NOT IN (SELECT PARTICULAR_ID FROM PYRL_EMP_PARTICULARS WHERE USER_ID = '{0}') ORDER BY SHORT_DESC", Session["EXP_EMP_USERID"]);
        }

        protected void grdvwPayrollRatesBasic_RowUpdated(object sender, DevExpress.Web.Data.ASPxDataUpdatedEventArgs e)
        {
            DateTime rn = DateTime.Now;
            e.NewValues["UP_DATE"] = rn;

            Session["MULT_EMP_USERID"] = e.Keys["USER_ID"];

            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        //update particulars Tax, GSIS, PhilHealth, Pag-IBIG, Gross Salary, Buklod, Coop in PYRL_EMP_PARTICULARS
                        cmd.Parameters.Clear();
                        cmd.CommandText = "UPDATE PYRL_EMP_PARTICULARS SET AMOUNT = (CASE WHEN PARTICULAR_ID = :TAX_PART_ID THEN :TAX_AMNT WHEN PARTICULAR_ID = :GSIS_PART_ID THEN :GSIS_AMNT WHEN PARTICULAR_ID = :PHILHEALTH_PART_ID THEN :PHILHEALTH_AMNT WHEN PARTICULAR_ID = :PAGIBIG_PART_ID THEN :PAGIBIG_AMNT WHEN PARTICULAR_ID = :SALARY_PART_ID THEN :SALARY_AMNT WHEN PARTICULAR_ID = :BUKLOD_PART_ID THEN :BUKLOD_AMNT WHEN PARTICULAR_ID = :COOP_PART_ID THEN :COOP_AMNT ELSE AMOUNT END), UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME, UP_DATE = :UP_DATE WHERE USER_ID = :USER_ID";
                        cmd.Parameters.Add("TAX_PART_ID", OracleDbType.Varchar2).Value = "06C4703CA1DE4C9D9CDAC8589C70CEE0";
                        cmd.Parameters.Add("TAX_AMNT", OracleDbType.Decimal).Value = getWithTax2018(0);
                        cmd.Parameters.Add("GSIS_PART_ID", OracleDbType.Varchar2).Value = "A5FAA1C19DB64084AF5E9D05E9C25EA5";
                        cmd.Parameters.Add("GSIS_AMNT", OracleDbType.Decimal).Value = Convert.ToDecimal(e.NewValues["MON_SAL"]) * Convert.ToDecimal(e.NewValues["GSIS_RATE"]);
                        cmd.Parameters.Add("PHILHEALTH_PART_ID", OracleDbType.Varchar2).Value = "D967FD68CE654CA9B2C53AC88FCC0079";
                        cmd.Parameters.Add("PHILHEALTH_AMNT", OracleDbType.Decimal).Value = getPhilHealth2018(0);
                        cmd.Parameters.Add("PAGIBIG_PART_ID", OracleDbType.Varchar2).Value = "007609D74D954579B833E6B1323D6BF5";
                        cmd.Parameters.Add("PAGIBIG_AMNT", OracleDbType.Decimal).Value = e.NewValues["D_PAGIBIG"];
                        cmd.Parameters.Add("SALARY_PART_ID", OracleDbType.Varchar2).Value = "F1792621569847699AED9F34C4698AEC";
                        cmd.Parameters.Add("SALARY_AMNT", OracleDbType.Decimal).Value = e.NewValues["MON_SAL"];
                        cmd.Parameters.Add("BUKLOD_PART_ID", OracleDbType.Varchar2).Value = "B1731D9D292640A880E5FA528CA48608";
                        cmd.Parameters.Add("BUKLOD_AMNT", OracleDbType.Decimal).Value = e.NewValues["D_BUKLOD"];
                        cmd.Parameters.Add("COOP_PART_ID", OracleDbType.Varchar2).Value = "BF5308F6BA154085A960AE49B25DC708";
                        cmd.Parameters.Add("COOP_AMNT", OracleDbType.Decimal).Value = e.NewValues["D_COOP"];
                        cmd.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                        cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                        cmd.Parameters.Add("UP_DATE", OracleDbType.Date).Value = rn;
                        cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["MULT_EMP_USERID"];
                        cmd.ExecuteNonQuery();
                    }
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Temporary error encountered. Please try again later. Details: " + ex.Message;
                }
            }
        }


        protected void grdvwEmpParticulars_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }

            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {

                DateTime rn = DateTime.Now;

                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "SELECT SHORT_CODE, LONG_CODE, SHORT_DESC, LONG_DESC, TYPE, TAXABLE, MANDATORY FROM PYRL_PARTICULARS WHERE ID = :ID";
                        cmd.Parameters.Add("ID", OracleDbType.Varchar2).Value = e.NewValues["PARTICULAR_ID"];
                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                e.NewValues["USER_ID"] = Session["EXP_EMP_USERID"];
                                e.NewValues["SHORT_CODE"] = dr.IsDBNull(0) ? "" : dr.GetString(0);
                                e.NewValues["LONG_CODE"] = dr.IsDBNull(1) ? "" : dr.GetString(1);
                                e.NewValues["PARTICULAR"] = dr.IsDBNull(2) ? "" : dr.GetString(2);
                                e.NewValues["LONG_DESC"] = dr.IsDBNull(3) ? "" : dr.GetString(3);
                                e.NewValues["TYPE"] = dr.IsDBNull(4) ? "" : dr.GetString(4);
                                e.NewValues["TAXABLE"] = dr.IsDBNull(5) ? "" : dr.GetString(5);
                                e.NewValues["MANDATORY"] = dr.IsDBNull(6) ? "" : dr.GetString(6);
                                e.NewValues["CREATED_BY"] = Session["FULLNAME"];
                                e.NewValues["DATE_CREATED"] = DateTime.Now;
                                e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
                                e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
                                e.NewValues["UP_DATE"] = rn;
                            }
                        }
                    }
                }
                catch (Exception)
                {
                }
            }
        }

        protected void grdvwEmpParticulars_CellEditorInitialize(object sender, ASPxGridViewEditorEventArgs e)
        {
            ASPxGridView grid = sender as ASPxGridView;
            if (e.Column.FieldName == "PARTICULAR_ID")
                e.Editor.ReadOnly = !grid.IsNewRowEditing;
        }

        protected void grdvwEmpParticulars_HtmlCommandCellPrepared(object sender, ASPxGridViewTableCommandCellEventArgs e)
        {
            ASPxGridView gridEmpPArts = (ASPxGridView)sender;
            object id = e.KeyValue;
            string basicParticulars = gridEmpPArts.GetRowValuesByKeyValue(id, "MANDATORY").ToString();
            if (basicParticulars == "YES")
            {
                e.Cell.Controls.Clear();
            }
        }

        protected void clbckpnlResetPartic_Callback(object sender, CallbackEventArgsBase e)
        {

            Session["MULT_EMP_USERID"] = e.Parameter;

            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                DateTime rn = DateTime.Now;
                // clear existing basic particulars from PYRL_EMP_PARTICULARS
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "DELETE FROM PYRL_EMP_PARTICULARS WHERE USER_ID = :USER_ID AND MANDATORY = 'YES'";
                        cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["MULT_EMP_USERID"];
                        cmd.ExecuteNonQuery();
                    }
                }
                catch (Exception ex)
                {
                    lblMsg.CssClass = "red-text";
                    lblMsg.Text = "Temporary error encountered. Please try again later. Details: " + ex.Message;
                }
                ////

                //insert basic particulars {Tax, GSIS, PhilHealth, Pag-IBIG, Gross Salary, Buklod, Coop } into EMP_PARTICULARS
                try
                {
                    using (OracleCommand cmd2 = conn.CreateCommand())
                    {
                        cmd2.Parameters.Clear();
                        string[] prtclrsID = { "06C4703CA1DE4C9D9CDAC8589C70CEE0", "A5FAA1C19DB64084AF5E9D05E9C25EA5", "D967FD68CE654CA9B2C53AC88FCC0079", "007609D74D954579B833E6B1323D6BF5", "F1792621569847699AED9F34C4698AEC", "B1731D9D292640A880E5FA528CA48608", "BF5308F6BA154085A960AE49B25DC708" };
                        foreach (string i in prtclrsID)
                        {
                            cmd2.Parameters.Clear();
                            cmd2.CommandText = "SELECT ID, SHORT_CODE, LONG_CODE, SHORT_DESC, LONG_DESC, TYPE, TAXABLE, MANDATORY FROM PYRL_PARTICULARS WHERE ID = :ID";
                            cmd2.Parameters.Add("ID", OracleDbType.Varchar2).Value = i;
                            using (OracleDataReader dr = cmd2.ExecuteReader())
                            {
                                while (dr.Read())
                                {
                                    using (OracleCommand cmd3 = conn.CreateCommand())
                                    {
                                        cmd3.Parameters.Clear();
                                        cmd3.CommandText = "INSERT INTO PYRL_EMP_PARTICULARS (USER_ID, PARTICULAR_ID, PARTICULAR, LONG_DESC, SHORT_CODE, LONG_CODE, TYPE, TAXABLE, MANDATORY, CREATED_BY, DATE_CREATED, UP_BY_USER_ID, UP_BY_FULLNAME, UP_DATE) VALUES (:USER_ID, :PARTICULAR_ID, :PARTICULAR, :LONG_DESC, :SHORT_CODE, :LONG_CODE, :TYPE, :TAXABLE, :MANDATORY, :CREATED_BY, :DATE_CREATED, :UP_BY_USER_ID, :UP_BY_FULLNAME, :UP_DATE)";
                                        cmd3.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["MULT_EMP_USERID"];
                                        cmd3.Parameters.Add("PARTICULAR_ID", OracleDbType.Varchar2).Value = dr.IsDBNull(0) ? "" : dr.GetString(0);
                                        cmd3.Parameters.Add("PARTICULAR", OracleDbType.Varchar2).Value = dr.IsDBNull(3) ? "" : dr.GetString(3);
                                        cmd3.Parameters.Add("LONG_DESC", OracleDbType.Varchar2).Value = dr.IsDBNull(4) ? "" : dr.GetString(4);
                                        cmd3.Parameters.Add("SHORT_CODE", OracleDbType.Varchar2).Value = dr.IsDBNull(1) ? "" : dr.GetString(1);
                                        cmd3.Parameters.Add("LONG_CODE", OracleDbType.Varchar2).Value = dr.IsDBNull(2) ? "" : dr.GetString(2);
                                        cmd3.Parameters.Add("TYPE", OracleDbType.Varchar2).Value = dr.IsDBNull(5) ? "" : dr.GetString(5);
                                        cmd3.Parameters.Add("TAXABLE", OracleDbType.Varchar2).Value = dr.IsDBNull(6) ? "" : dr.GetString(6);
                                        cmd3.Parameters.Add("MANDATORY", OracleDbType.Varchar2).Value = dr.IsDBNull(7) ? "" : dr.GetString(7);
                                        cmd3.Parameters.Add("CREATED_BY", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                                        cmd3.Parameters.Add("DATE_CREATED", OracleDbType.Date).Value = rn;
                                        cmd3.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                                        cmd3.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                                        cmd3.Parameters.Add("UP_DATE", OracleDbType.Date).Value = rn;
                                        cmd3.ExecuteNonQuery();
                                    }
                                }
                            }
                        }
                    }

                }
                catch (Exception ex)
                {
                    lblMsg.CssClass = "red-text";
                    lblMsg.Text = "Temporary error encountered. Please try again later. Details: " + ex.Message;
                }
                ////

                try
                {
                    using (OracleCommand cmd4 = conn.CreateCommand())
                    {
                        //update particulars Tax, GSIS, PhilHealth, Pag-IBIG, Gross Salary, Buklod, Coop in PYRL_EMP_PARTICULARS
                        cmd4.Parameters.Clear();
                        cmd4.CommandText = "UPDATE PYRL_EMP_PARTICULARS SET AMOUNT = (CASE WHEN PARTICULAR_ID = :TAX_PART_ID THEN :TAX_AMNT WHEN PARTICULAR_ID = :GSIS_PART_ID THEN :GSIS_AMNT WHEN PARTICULAR_ID = :PHILHEALTH_PART_ID THEN :PHILHEALTH_AMNT WHEN PARTICULAR_ID = :PAGIBIG_PART_ID THEN :PAGIBIG_AMNT WHEN PARTICULAR_ID = :SALARY_PART_ID THEN :SALARY_AMNT WHEN PARTICULAR_ID = :BUKLOD_PART_ID THEN :BUKLOD_AMNT WHEN PARTICULAR_ID = :COOP_PART_ID THEN :COOP_AMNT ELSE AMOUNT END), UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME, UP_DATE = :UP_DATE WHERE USER_ID = :USER_ID";
                        cmd4.Parameters.Add("TAX_PART_ID", OracleDbType.Varchar2).Value = "06C4703CA1DE4C9D9CDAC8589C70CEE0";
                        cmd4.Parameters.Add("TAX_AMNT", OracleDbType.Decimal).Value = getWithTax2018(0);
                        cmd4.Parameters.Add("GSIS_PART_ID", OracleDbType.Varchar2).Value = "A5FAA1C19DB64084AF5E9D05E9C25EA5";
                        cmd4.Parameters.Add("GSIS_AMNT", OracleDbType.Decimal).Value = getGSIS(0);
                        cmd4.Parameters.Add("PHILHEALTH_PART_ID", OracleDbType.Varchar2).Value = "D967FD68CE654CA9B2C53AC88FCC0079";
                        cmd4.Parameters.Add("PHILHEALTH_AMNT", OracleDbType.Decimal).Value = getPhilHealth2018(0);
                        cmd4.Parameters.Add("PAGIBIG_PART_ID", OracleDbType.Varchar2).Value = "007609D74D954579B833E6B1323D6BF5";
                        cmd4.Parameters.Add("PAGIBIG_AMNT", OracleDbType.Decimal).Value = getPagIbig(0);
                        cmd4.Parameters.Add("SALARY_PART_ID", OracleDbType.Varchar2).Value = "F1792621569847699AED9F34C4698AEC";
                        cmd4.Parameters.Add("SALARY_AMNT", OracleDbType.Decimal).Value = getGrossSalary(0);
                        cmd4.Parameters.Add("BUKLOD_PART_ID", OracleDbType.Varchar2).Value = "B1731D9D292640A880E5FA528CA48608";
                        cmd4.Parameters.Add("BUKLOD_AMNT", OracleDbType.Decimal).Value = getBuklod(0);
                        cmd4.Parameters.Add("COOP_PART_ID", OracleDbType.Varchar2).Value = "BF5308F6BA154085A960AE49B25DC708";
                        cmd4.Parameters.Add("COOP_AMNT", OracleDbType.Decimal).Value = getBuklod(0);
                        cmd4.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                        cmd4.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                        cmd4.Parameters.Add("UP_DATE", OracleDbType.Date).Value = rn;
                        cmd4.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["MULT_EMP_USERID"];
                        cmd4.ExecuteNonQuery();
                    }
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Temporary error encountered. Please try again later. Details: " + ex.Message;
                }
            }

            Session["MULT_EMP_USERID"] = "";
        }

        protected void clbckpnlCompute_Callback(object sender, CallbackEventArgsBase e)
        {

            Session["MULT_EMP_USERID"] = e.Parameter;

            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                DateTime rn = DateTime.Now;

                clbckpnlCompute.SettingsLoadingPanel.Text = "Computing for " + Session["MULT_EMP_USERID"];
                // clear existing data PYRL_PAYSLIP
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "DELETE FROM PYRL_PAYSLIP WHERE PERIOD = :PERIOD";                        
                        cmd.Parameters.Add("PERIOD", OracleDbType.Date).Value = clndrPeriodComp.SelectedDate;
                        cmd.ExecuteNonQuery();
                    }
                }
                catch (Exception ex)
                {
                    lblMsg.CssClass = "red-text";
                    lblMsg.Text = "Temporary error encountered. Please try again later. Details: " + ex.Message;
                }
                ////


                // insert into PYRL_PAYSLIP
                try
                {
                    using (OracleCommand cmd2 = conn.CreateCommand())
                    {
                        cmd2.Parameters.Clear();
                        cmd2.CommandText = "SELECT PARTICULAR_ID, PARTICULAR, LONG_DESC, SHORT_CODE, LONG_CODE, TYPE, AMOUNT, TAXABLE, MANDATORY FROM PYRL_EMP_PARTICULARS WHERE USER_ID = :USER_ID";
                        cmd2.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["MULT_EMP_USERID"];
                        using (OracleDataReader dr = cmd2.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                using (OracleCommand cmd3 = conn.CreateCommand())
                                {
                                    cmd3.CommandText = "INSERT INTO PYRL_PAYSLIP (USER_ID, PERIOD, PARTICULAR_ID, PARTICULAR, LONG_DESC, SHORT_CODE, LONG_CODE, TYPE, AMOUNT, TAXABLE, MANDATORY,  CREATED_BY, DATE_CREATED, UP_BY_USER_ID) VALUES (:USER_ID, :PERIOD, :PARTICULAR_ID, :PARTICULAR, :LONG_DESC, :SHORT_CODE, :LONG_CODE, :TYPE, :AMOUNT, :TAXABLE, :MANDATORY, :CREATED_BY, :DATE_CREATED, :UP_BY_USER_ID)";
                                    cmd3.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["MULT_EMP_USERID"];
                                    cmd3.Parameters.Add("PERIOD", OracleDbType.Date).Value = clndrPeriodComp.SelectedDate;
                                    cmd3.Parameters.Add("PARTICULAR_ID", OracleDbType.Varchar2).Value = dr.GetString(0);
                                    cmd3.Parameters.Add("PARTICULAR", OracleDbType.Varchar2).Value = dr.IsDBNull(1) ? "" : dr.GetString(1);
                                    cmd3.Parameters.Add("LONG_DESC", OracleDbType.Varchar2).Value = dr.IsDBNull(2) ? "" : dr.GetString(2);
                                    cmd3.Parameters.Add("SHORT_CODE", OracleDbType.Varchar2).Value = dr.IsDBNull(3) ? "" : dr.GetString(3);
                                    cmd3.Parameters.Add("LONG_CODE", OracleDbType.Varchar2).Value = dr.IsDBNull(4) ? "" : dr.GetString(4);
                                    cmd3.Parameters.Add("TYPE", OracleDbType.Varchar2).Value = dr.IsDBNull(5) ? "" : dr.GetString(5);
                                    cmd3.Parameters.Add("AMOUNT", OracleDbType.Decimal).Value = dr.IsDBNull(6) ? 0 : dr.GetDecimal(6);
                                    cmd3.Parameters.Add("TAXABLE", OracleDbType.Varchar2).Value = dr.IsDBNull(7) ? "" : dr.GetString(7);
                                    cmd3.Parameters.Add("MANDATORY", OracleDbType.Varchar2).Value = dr.IsDBNull(8) ? "" : dr.GetString(8);
                                    cmd3.Parameters.Add("CREATED_BY", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                                    cmd3.Parameters.Add("DATE_CREATED", OracleDbType.Date).Value = rn;
                                    cmd3.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                                    cmd3.ExecuteNonQuery();
                                }
                            }
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblMsg.CssClass = "red-text";
                    lblMsg.Text = "Temporary error encountered. Please try again later. Details: " + ex.Message;
                }
                ////

                // clear existing data PYRL_NETPAY
                try
                {
                    using (OracleCommand cmd4 = conn.CreateCommand())
                    {
                        cmd4.Parameters.Clear();
                        cmd4.CommandText = "DELETE FROM PYRL_NETPAY WHERE USER_ID = :USER_ID AND PERIOD = :PERIOD";
                        cmd4.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["MULT_EMP_USERID"];
                        cmd4.Parameters.Add("PERIOD", OracleDbType.Date).Value = clndrPeriodComp.SelectedDate;
                        cmd4.ExecuteNonQuery();

                    }
                }
                catch (Exception ex)
                {
                    lblMsg.CssClass = "red-text";
                    lblMsg.Text = "Temporary error encountered. Please try again later. Details: " + ex.Message;
                }
                ////

                // insert into PYRL_NETPAY
                try
                {
                    using (OracleCommand cmd5 = conn.CreateCommand())
                    {
                        cmd5.Parameters.Clear();
                        cmd5.CommandText = "SELECT USER_ID, PERIOD, ((SELECT SUM(AMOUNT) FROM PYRL_PAYSLIP WHERE TYPE = 'EARNING' AND USER_ID = :USER_ID AND PERIOD = :PERIOD) - (SELECT SUM(AMOUNT) FROM PYRL_PAYSLIP WHERE TYPE = 'DEDUCTION' AND USER_ID = :USER_ID AND PERIOD = :PERIOD)) AS NET_PAY FROM PYRL_PAYSLIP WHERE USER_ID = :USER_ID AND PERIOD = :PERIOD GROUP BY USER_ID, PERIOD";
                        cmd5.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["MULT_EMP_USERID"];
                        cmd5.Parameters.Add("PERIOD", OracleDbType.Date).Value = clndrPeriodComp.SelectedDate;
                        using (OracleDataReader dr2 = cmd5.ExecuteReader())
                        {
                            while (dr2.Read())
                            {
                                using (OracleCommand cmd6 = conn.CreateCommand())
                                {
                                    cmd6.CommandText = "INSERT INTO PYRL_NETPAY (USER_ID, PERIOD, MON_NET, CREATED_BY, DATE_CREATED, UP_BY_USER_ID) VALUES (:USER_ID, :PERIOD, :MON_NET, :CREATED_BY, :DATE_CREATED, :UP_BY_USER_ID)";
                                    cmd6.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["MULT_EMP_USERID"];
                                    cmd6.Parameters.Add("PERIOD", OracleDbType.Date).Value = clndrPeriodComp.SelectedDate;
                                    cmd6.Parameters.Add("MON_NET", OracleDbType.Decimal).Value = dr2.IsDBNull(2) ? 0 : dr2.GetDecimal(2);
                                    cmd6.Parameters.Add("CREATED_BY", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                                    cmd6.Parameters.Add("DATE_CREATED", OracleDbType.Date).Value = rn;
                                    cmd6.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                                    cmd6.ExecuteNonQuery();
                                }
                            }
                        }

                    }

                }
                catch (Exception ex)
                {
                    lblMsg.CssClass = "red-text";
                    lblMsg.Text = "Temporary error encountered. Please try again later. Details: " + ex.Message;
                }
                ////                
            }
            //datasrcPayPeriodBasic.DataBind();
            //cmbxPayPeriodBasic.DataBind();
        }

        protected void cmbxPayPeriodBasic_Load(object sender, EventArgs e)
        {
            cmbxPayPeriodBasic.DataBind();
        }
    }
}