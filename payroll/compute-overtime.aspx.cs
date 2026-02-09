using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;


namespace BIIS_PORTAL.payroll
{
    public partial class compute_overtime : System.Web.UI.Page
    {
        public decimal getOT(decimal empOT) // ayyy lmao
        {
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "SELECT MON_OT FROM PYRL_EMP_RATES WHERE USER_ID = :USER_ID";
                        cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["MULT_EMP_USERID"];
                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                empOT = dr.IsDBNull(0) ? 0 : dr.GetDecimal(0);
                            }
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Temporary error encountered. Please try again later. Details: " + ex.Message;
                }
            }
            return empOT;
        }

        public decimal getOTTax(decimal dueOTTax)
        {
            dueOTTax = getOT(0) * getOTTaxRate(0);
            return dueOTTax;
        }

        public decimal getOTTaxRate(decimal empOTTaxRate)
        {
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "SELECT OT_TAX_RATE FROM PYRL_EMP_RATES WHERE USER_ID = :USER_ID";
                        cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["MULT_EMP_USERID"];
                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                empOTTaxRate = dr.IsDBNull(0) ? 0 : dr.GetDecimal(0);
                            }
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Temporary error encountered. Please try again later. Details: " + ex.Message;
                }
            }
            return empOTTaxRate;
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

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void grdvwEmpParticulars_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Session["EXP_EMP_USERID"] = (sender as ASPxGridView).GetMasterRowKeyValue();
            datasrcParticulars.SelectCommand = string.Format("SELECT ID, SHORT_CODE, LONG_CODE, SHORT_DESC, TYPE, TAXABLE, MANDATORY FROM PYRL_PARTICULARS_OT WHERE ID NOT IN (SELECT PARTICULAR_ID FROM PYRL_EMP_PARTICULARS_OT WHERE USER_ID = '{0}') ORDER BY SHORT_DESC", Session["EXP_EMP_USERID"]);
        }        

        protected void grdvwPayrollRatesBasic_RowUpdated(object sender, DevExpress.Web.Data.ASPxDataUpdatedEventArgs e)
        {
            DateTime rn = DateTime.Now;
            e.NewValues["UP_DATE"] = rn;

            Session["MULT_EMP_USERID"] = e.Keys["USER_ID"];

            //update PYRL_EMP_RATES
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "UPDATE PYRL_EMP_RATES SET UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME, UP_DATE = :UP_DATE WHERE USER_ID = :USER_ID";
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
            using (OracleConnection conn2 = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn2.Open();
                    using (OracleCommand cmd2 = conn2.CreateCommand())
                    {
                        //update particulars OT, BUKLOD, COOP in PYRL_EMP_PARTICULARS_OT
                        cmd2.Parameters.Clear();
                        cmd2.CommandText = "UPDATE PYRL_EMP_PARTICULARS_OT SET AMOUNT = (CASE WHEN PARTICULAR_ID = :OT_PART_ID THEN :OT_AMNT WHEN PARTICULAR_ID = :BUKLOD_PART_ID THEN :BUKLOD_AMNT WHEN PARTICULAR_ID = :COOP_PART_ID THEN :COOP_AMNT ELSE AMOUNT END), UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME, UP_DATE = :UP_DATE WHERE USER_ID = :USER_ID";
                        cmd2.Parameters.Add("OT_PART_ID", OracleDbType.Varchar2).Value = "762F7C5B3EE44B829E8C474A5C2C191F";
                        cmd2.Parameters.Add("OT_AMNT", OracleDbType.Decimal).Value = getOT(0);
                        cmd2.Parameters.Add("BUKLOD_PART_ID", OracleDbType.Varchar2).Value = "B1731D9D292640A880E5FA528CA48608";
                        cmd2.Parameters.Add("BUKLOD_AMNT", OracleDbType.Decimal).Value = getBuklod(0);
                        cmd2.Parameters.Add("COOP_PART_ID", OracleDbType.Varchar2).Value = "BF5308F6BA154085A960AE49B25DC708";
                        cmd2.Parameters.Add("COOP_AMNT", OracleDbType.Decimal).Value = getCoop(0);
                        cmd2.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                        cmd2.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                        cmd2.Parameters.Add("UP_DATE", OracleDbType.Date).Value = rn;
                        cmd2.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["MULT_EMP_USERID"];
                        cmd2.ExecuteNonQuery();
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
                        cmd.CommandText = "SELECT SHORT_CODE, LONG_CODE, SHORT_DESC, LONG_DESC, TYPE, TAXABLE, MANDATORY FROM PYRL_PARTICULARS_OT WHERE ID = :ID";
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
                                e.NewValues["MANDATORY"] = dr.IsDBNull(5) ? "" : dr.GetString(6);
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
                // clear existing basic particulars from PYRL_EMP_PARTICULARS_OT
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "DELETE FROM PYRL_EMP_PARTICULARS_OT WHERE USER_ID = :USER_ID AND MANDATORY = 'YES'";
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

                //insert basic particulars {OT, Buklod, Coop, Tax } into EMP_PARTICULARS_OT
                try
                {
                    using (OracleCommand cmd2 = conn.CreateCommand())
                    {
                        cmd2.Parameters.Clear();
                        string[] prtclrsID = { "762F7C5B3EE44B829E8C474A5C2C191F", "B1731D9D292640A880E5FA528CA48608", "BF5308F6BA154085A960AE49B25DC708", "06C4703CA1DE4C9D9CDAC8589C70CEE0" };
                        foreach (string i in prtclrsID)
                        {
                            cmd2.Parameters.Clear();
                            cmd2.CommandText = "SELECT ID, SHORT_CODE, LONG_CODE, SHORT_DESC, LONG_DESC, TYPE, TAXABLE, MANDATORY FROM PYRL_PARTICULARS_OT WHERE ID = :ID";
                            cmd2.Parameters.Add("ID", OracleDbType.Varchar2).Value = i;
                            using (OracleDataReader dr = cmd2.ExecuteReader())
                            {
                                while (dr.Read())
                                {
                                    using (OracleCommand cmd3 = conn.CreateCommand())
                                    {
                                        cmd3.Parameters.Clear();
                                        cmd3.CommandText = "INSERT INTO PYRL_EMP_PARTICULARS_OT (USER_ID, PARTICULAR_ID, PARTICULAR, LONG_DESC, SHORT_CODE, LONG_CODE, TYPE, TAXABLE, MANDATORY, CREATED_BY, DATE_CREATED, UP_BY_USER_ID, UP_BY_FULLNAME, UP_DATE) VALUES (:USER_ID, :PARTICULAR_ID, :PARTICULAR, :LONG_DESC, :SHORT_CODE, :LONG_CODE, :TYPE, :TAXABLE, :MANDATORY, :CREATED_BY, :DATE_CREATED, :UP_BY_USER_ID, :UP_BY_FULLNAME, :UP_DATE)";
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
                        //update particulars OT, BUKLOD, COOP in PYRL_EMP_PARTICULARS_OT
                        cmd4.Parameters.Clear();
                        cmd4.CommandText = "UPDATE PYRL_EMP_PARTICULARS_OT SET AMOUNT = (CASE WHEN PARTICULAR_ID = :OT_PART_ID THEN :OT_AMNT WHEN PARTICULAR_ID = :BUKLOD_PART_ID THEN :BUKLOD_AMNT WHEN PARTICULAR_ID = :COOP_PART_ID THEN :COOP_AMNT ELSE AMOUNT END), UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME, UP_DATE = :UP_DATE WHERE USER_ID = :USER_ID";
                        cmd4.Parameters.Add("OT_PART_ID", OracleDbType.Varchar2).Value = "762F7C5B3EE44B829E8C474A5C2C191F";
                        cmd4.Parameters.Add("OT_AMNT", OracleDbType.Decimal).Value = getOT(0);
                        cmd4.Parameters.Add("BUKLOD_PART_ID", OracleDbType.Varchar2).Value = "B1731D9D292640A880E5FA528CA48608";
                        cmd4.Parameters.Add("BUKLOD_AMNT", OracleDbType.Decimal).Value = getBuklod(0);
                        cmd4.Parameters.Add("COOP_PART_ID", OracleDbType.Varchar2).Value = "BF5308F6BA154085A960AE49B25DC708";
                        cmd4.Parameters.Add("COOP_AMNT", OracleDbType.Decimal).Value = getCoop(0);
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
                // clear existing data PYRL_PAYSLIP_OT
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = "DELETE FROM PYRL_PAYSLIP_OT WHERE PERIOD = :PERIOD";
                        cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["MULT_EMP_USERID"];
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

                // insert into PYRL_PAYSLIP_OT
                try
                {
                    using (OracleCommand cmd2 = conn.CreateCommand())
                    {
                        cmd2.Parameters.Clear();
                        cmd2.CommandText = "SELECT PARTICULAR_ID, PARTICULAR, LONG_DESC, SHORT_CODE, LONG_CODE, TYPE, AMOUNT, TAXABLE, MANDATORY FROM PYRL_EMP_PARTICULARS_OT WHERE USER_ID = :USER_ID";
                        cmd2.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["MULT_EMP_USERID"];

                        using (OracleDataReader dr = cmd2.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                using (OracleCommand cmd3 = conn.CreateCommand())
                                {
                                    cmd3.CommandText = "INSERT INTO PYRL_PAYSLIP_OT (USER_ID, PERIOD, PARTICULAR_ID, PARTICULAR, LONG_DESC, SHORT_CODE, LONG_CODE, TYPE, AMOUNT, TAXABLE, MANDATORY, CREATED_BY, DATE_CREATED, UP_BY_USER_ID) VALUES (:USER_ID, :PERIOD, :PARTICULAR_ID, :PARTICULAR, :LONG_DESC, :SHORT_CODE, :LONG_CODE, :TYPE, :AMOUNT, :TAXABLE, :MANDATORY, :CREATED_BY, :DATE_CREATED, :UP_BY_USER_ID)";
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

                // clear existing data PYRL_NETPAY_OT
                try
                {
                    using (OracleCommand cmd4 = conn.CreateCommand())
                    {
                        cmd4.Parameters.Clear();
                        cmd4.CommandText = "DELETE FROM PYRL_NETPAY_OT WHERE USER_ID = :USER_ID AND PERIOD = :PERIOD";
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

                // insert into PYRL_NETPAY_OT
                try
                {
                    using (OracleCommand cmd5 = conn.CreateCommand())
                    {
                        cmd5.Parameters.Clear();
                        cmd5.CommandText = "SELECT USER_ID, PERIOD, ((SELECT SUM(AMOUNT) FROM PYRL_PAYSLIP_OT WHERE TYPE = 'EARNING' AND USER_ID = :USER_ID AND PERIOD = :PERIOD) - (SELECT SUM(AMOUNT) FROM PYRL_PAYSLIP_OT WHERE TYPE = 'DEDUCTION' AND USER_ID = :USER_ID AND PERIOD = :PERIOD)) AS NET_PAY FROM PYRL_PAYSLIP_OT WHERE USER_ID = :USER_ID AND PERIOD = :PERIOD GROUP BY USER_ID, PERIOD";
                        cmd5.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["MULT_EMP_USERID"];
                        cmd5.Parameters.Add("PERIOD", OracleDbType.Date).Value = clndrPeriodComp.SelectedDate;
                        using (OracleDataReader dr2 = cmd5.ExecuteReader())
                        {
                            while (dr2.Read())
                            {
                                using (OracleCommand cmd6 = conn.CreateCommand())
                                {
                                    cmd6.CommandText = "INSERT INTO PYRL_NETPAY_OT (USER_ID, PERIOD, MON_NET, CREATED_BY, DATE_CREATED, UP_BY_USER_ID) VALUES (:USER_ID, :PERIOD, :MON_NET, :CREATED_BY, :DATE_CREATED, :UP_BY_USER_ID)";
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
        }
    }
}