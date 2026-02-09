using BIIS_PORTAL.ecc_approval.Helper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.ecc.Helper
{

    public class evaluationHelper
    {
        ConnectionString Connstring = new ConnectionString();
        cmn cm = new cmn();

        public string getARPSPassportNumber(string ArpsID)
        {
            string query = @"SELECT ""PassportNo"" FROM  BI_ARP.""ProfilePassport"" WHERE (""ProfileId"" = '" + ArpsID + "')";
            string tmpValue = cm.sinQuery(query);
            if (tmpValue != null)
            {
                return tmpValue;
            }
            else return null;
        }

        public string getApplicTypeIdByAppID(string ApplicID)
        {
            string query = "SELECT APPTYPE_ID FROM APPS WHERE ID = '" + ApplicID + "'";
            string tmpValue = cm.sinQuery(query);
            if (tmpValue != null)
            {
                return tmpValue;
            }
            else return "NONE";
        }

        public string getCQSearch(string ApplicID)
        {
            string query = "SELECT CQ_SEARCH FROM APPS WHERE ID = '" + ApplicID + "'";
            string tmpValue = cm.sinQuery(query);
            if (tmpValue != null)
            {
                return tmpValue;
            }
            else return "NONE";
        }

        public string getProfileVerificationRemarks(string ApplicID)
        {
            string query = "SELECT PROFILE_VERIFICATION_REMARKS FROM ECC_DETAILS WHERE APP_ID = '" + ApplicID + "'";
            string tmpValue = cm.sinQuery(query);
            if (tmpValue != null)
            {
                return tmpValue;
            }
            else return "NONE";
        }

        public bool IsECCDetailsFound(string ApplicationID)
        {
            string query = "SELECT ID FROM ECC_DETAILS WHERE APP_ID = '" + ApplicationID + "'";
            if (cm.sinQuery(query) != null) return true;
            else return false;
        }

        public bool IsOPSFound(string ApplicationID)
        {
            string query = "SELECT APP_ID FROM APP_FEES WHERE APP_ID = '" + ApplicationID + "'";
            if (cm.sinQuery(query) != null) return true;
            else return false;
        }

        public string getOPSByName(string ApplicID)
        {
            string query = "SELECT OPS_BY_FULLNAME FROM ECC_DETAILS WHERE APP_ID = '" + ApplicID + "'";
            string tmpValue = cm.sinQuery(query);
            if (tmpValue != null)
            {
                return tmpValue;
            }
            else return "";
        }

        public string getOPSByDate(string ApplicID)
        {
            string query = "SELECT to_char(OPS_DATE,'dd/mm/yyyy') FROM ECC_DETAILS WHERE APP_ID = '" + ApplicID + "'";
            string tmpValue = cm.sinQuery(query);
            if (tmpValue != null)
            {
                return tmpValue;
            }
            else return "";
        }


        public bool updateAppFeesStatus(string AppFeeID, string modifiedBy)
        {
            using (var conn = Connstring.GetConnection())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            string query = "UPDATE APP_FEES SET  MODIFIED = :MODIFIED, MODIFIED_BY = :MODIFIED_BY  WHERE ID = :ID";

                            cmd.Parameters.Clear();
                            cmd.CommandText = query;
                            cmd.Parameters.Add("MODIFIED", OracleDbType.Date).Value = DateTime.Now;
                            cmd.Parameters.Add("MODIFIED_BY", OracleDbType.NVarchar2).Value = modifiedBy;
                            cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = AppFeeID;
                            cmd.ExecuteNonQuery();


                            transaction.Commit();
                            return true;
                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                            return false;
                        }
                    }
                }
            }
        }

        public bool saveNewECCDetails(string ApplicID, string Created_By_userId, string Created_By_FULLNAME, string remarks)
        {
            using (var conn = Connstring.GetConnection())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            string query = "INSERT INTO ECC_DETAILS (ID, APP_ID, BY_DATE, BY_USERID, BY_FULLNAME, PROFILE_VERIFICATION_REMARKS) VALUES (:ID, :APP_ID, :BY_DATE, :BY_USERID, :BY_FULLNAME, :PROFILE_VERIFICATION_REMARKS)";

                            cmd.Parameters.Clear();
                            cmd.CommandText = query;
                            cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = System.Guid.NewGuid().ToString();
                            cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
                            cmd.Parameters.Add("BY_DATE", OracleDbType.Date).Value = DateTime.Now;
                            cmd.Parameters.Add("BY_USERID", OracleDbType.NVarchar2).Value = Created_By_userId;
                            cmd.Parameters.Add("BY_FULLNAME", OracleDbType.NVarchar2).Value = Created_By_FULLNAME;
                            cmd.Parameters.Add("PROFILE_VERIFICATION_REMARKS", OracleDbType.NVarchar2).Value = remarks;

                            cmd.ExecuteNonQuery();

                            transaction.Commit();
                            return true;
                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                            return false;
                        }
                    }
                }
            }
        }

        public Boolean updateECCD_Dero(string ApplicID, string REFNO, string deroAction, string deroRemarks, string deroBy, string deroByFullname)
        {
            using (var conn = Connstring.GetConnection())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            string query = "UPDATE ECC_DETAILS SET DERO_ACTION = :DERO_ACTION, DERO_REMARKS = :DERO_REMARKS, DERO_BY = :DERO_BY, DERO_BY_FULLNAME = :DERO_BY_FULLNAME, DERO_DATE = :DERO_DATE   WHERE APP_ID = :APP_ID";

                            cmd.Parameters.Clear();
                            cmd.CommandText = query;
                            cmd.Parameters.Add("DERO_ACTION", OracleDbType.NVarchar2).Value = deroAction;
                            cmd.Parameters.Add("DERO_REMARKS", OracleDbType.NVarchar2).Value = deroRemarks;
                            cmd.Parameters.Add("DERO_BY", OracleDbType.NVarchar2).Value = deroBy;
                            cmd.Parameters.Add("DERO_BY_FULLNAME", OracleDbType.NVarchar2).Value = deroByFullname;
                            cmd.Parameters.Add("DERO_DATE", OracleDbType.Date).Value = DateTime.Now;
                            cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
                            cmd.ExecuteNonQuery();


                            if (deroAction.Contains("REQUIRED"))
                            {

                                //IT WILL BE FOR PROFILING AND CUT THE EVALUATION PROCESS

                                //UPDATE APPS STATUS TO 4 "FOR COMPLIANCE"
                                string query2 = "UPDATE APPS SET STATUS = :STATUS WHERE ID = :ID";
                                cmd.Parameters.Clear();
                                cmd.CommandText = query2;
                                cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = "4";
                                cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = ApplicID;
                                cmd.ExecuteNonQuery();

                                //UPDATE ESERVICES STATUS  TO 4 "FOR COMPLIANCE"
                                string query4 = "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE REFERENCE_NO = :REFERENCE_NO";
                                cmd.Parameters.Clear();
                                cmd.CommandText = query4;
                                cmd.Parameters.Add("STATUS_ID", OracleDbType.NVarchar2).Value = "4";
                                cmd.Parameters.Add("REFERENCE_NO", OracleDbType.NVarchar2).Value = REFNO;
                                cmd.ExecuteNonQuery();

                            }
                            else
                            {
                                //UPDATE APPS STATUS TO 3 "FOR EVALUATION"
                                string query2 = "UPDATE APPS SET STATUS = :STATUS WHERE ID = :ID";
                                cmd.Parameters.Clear();
                                cmd.CommandText = query2;
                                cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = "3";
                                cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = ApplicID;
                                cmd.ExecuteNonQuery();
                            }



                            transaction.Commit();
                            return true;
                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                            return false;
                        }
                    }
                }
            }
        }

        public string GET_OPS_NUMBER()
        {
            using (var conn = Connstring.GetConnection())
            {
                conn.Open();

                string query = "select OPS_SEQ.nextval from dual";
                using (var cmd = new OracleCommand(query, conn))
                {
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        var number = Convert.ToInt32(dt.Rows[0]["NEXTVAL"].ToString());
                        var tempNumber = $"{number:000000}";

                        string opsNumber = DateTime.Now.Year.ToString() + tempNumber;
                        return opsNumber;
                    }
                }
            }
            return null;
        }

        public string GET_PROFILE_ID_VIMSOLD_PROFILESEQ()
        {

            //GET FROM OLD VIMS PROFILE SEQ
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_OLDVIMS_OracleDataAccessClient"].ToString()))
            {
                conn.Open();

                string query = "select PROFILE_SEQ.nextval from dual";
                using (var cmd = new OracleCommand(query, conn))
                {
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        var number = Convert.ToInt32(dt.Rows[0]["NEXTVAL"].ToString());
                        var tempNumber = $"{number:000000}";

                        string opsNumber = DateTime.Now.Year.ToString() + tempNumber;
                        return opsNumber;
                    }
                }
            }
            return null;
        }

        //public Boolean startSavingOPS(string ApplicID, string REFNO, string CREATED_BY, string CREATED_BY_FULLNAME)
        //{
        //    using (var conn = Connstring.GetConnection())
        //    {
        //        conn.Open();
        //        using (var transaction = conn.BeginTransaction())
        //        {
        //            using (var cmd = conn.CreateCommand())
        //            {
        //                try
        //                {
        //                    var nextStatus = "5"; //(for payment)

        //                    ////update app_fees status
        //                    //string query1 = "UPDATE APP_FEES SET STATUS = :STATUS WHERE APP_ID = :APP_ID";
        //                    //cmd.Parameters.Clear();
        //                    //cmd.CommandText = query1;
        //                    //cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = "PAID";
        //                    //cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
        //                    //cmd.ExecuteNonQuery();


        //                    //update apps status to nextStatus
        //                    //generate ops number and update cq search field
        //                    var newOPSnumber = GET_OPS_NUMBER();
        //                    //var oldCQSearch = getCQSearch(ApplicID);
        //                    //var newCQSearch = oldCQSearch + " " + newOPSnumber;
        //                    string query2 = "UPDATE APPS SET STATUS = :STATUS, OPS_ID = :OPS_ID WHERE ID = :ID";
        //                    cmd.Parameters.Clear();
        //                    cmd.CommandText = query2;
        //                    cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = nextStatus;
        //                    cmd.Parameters.Add("OPS_ID", OracleDbType.NVarchar2).Value = newOPSnumber;
        //                    //cmd.Parameters.Add("CQ_SEARCH", OracleDbType.NVarchar2).Value = newCQSearch;
        //                    cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = ApplicID;
        //                    cmd.ExecuteNonQuery();

        //                    //save into app_action (ops)
        //                    string query3 = "INSERT INTO APP_ACTIONS (ID, APP_ID, USER_ID, USER_FULLNAME, ACT_TAKEN, REMARKS, CREATED_BY) VALUES (:ID, :APP_ID, :USER_ID, :USER_FULLNAME, :ACT_TAKEN, :REMARKS, :CREATED_BY)";
        //                    cmd.Parameters.Clear();
        //                    cmd.CommandText = query3;
        //                    cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = System.Guid.NewGuid().ToString();
        //                    cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
        //                    cmd.Parameters.Add("USER_ID", OracleDbType.NVarchar2).Value = CREATED_BY;
        //                    cmd.Parameters.Add("USER_FULLNAME", OracleDbType.NVarchar2).Value = CREATED_BY_FULLNAME;
        //                    cmd.Parameters.Add("ACT_TAKEN", OracleDbType.NVarchar2).Value = "ISSUED ORDER OF PAYMENT SLIP (OPS)";
        //                    cmd.Parameters.Add("REMARKS", OracleDbType.NVarchar2).Value = ""; 
        //                    cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = CREATED_BY;
        //                    //cmd.Parameters.Add("CREATED", OracleDbType.Date).Value = DateTime.Now;
        //                    cmd.ExecuteNonQuery();

        //                    //update eservices transaction status to nextStatus
        //                    string query4 = "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE REFERENCE_NO = :REFERENCE_NO";
        //                    cmd.Parameters.Clear();
        //                    cmd.CommandText = query4;
        //                    cmd.Parameters.Add("STATUS_ID", OracleDbType.NVarchar2).Value = nextStatus;
        //                    cmd.Parameters.Add("REFERENCE_NO", OracleDbType.NVarchar2).Value = REFNO;
        //                    cmd.ExecuteNonQuery();

        //                    //UPDATE ECC DETAILS TABLE OPS SECTION
        //                    string query5 = "UPDATE ECC_DETAILS SET OPS_BY = :OPS_BY, OPS_BY_FULLNAME = :OPS_BY_FULLNAME, OPS_DATE = :OPS_DATE  WHERE APP_ID = :APP_ID";

        //                    cmd.Parameters.Clear();
        //                    cmd.CommandText = query5;
        //                    cmd.Parameters.Add("OPS_BY", OracleDbType.NVarchar2).Value = CREATED_BY;
        //                    cmd.Parameters.Add("OPS_BY_FULLNAME", OracleDbType.NVarchar2).Value = CREATED_BY_FULLNAME;
        //                    cmd.Parameters.Add("OPS_DATE", OracleDbType.Date).Value = DateTime.Now;
        //                    cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
        //                    cmd.ExecuteNonQuery();

        //                    transaction.Commit();
        //                    return true;
        //                }
        //                catch (Exception ex)
        //                {
        //                    transaction.Rollback();
        //                    return false;
        //                }
        //            }
        //        }
        //    }
        //}

        public Boolean updatePetitionerDetails(string ApplicID, string PetitionerID, string relation)
        {
            using (var conn = Connstring.GetConnection())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            string query = "UPDATE APPS SET PARENT_ID = :PARENT_ID WHERE ID = :APP_ID";

                            cmd.Parameters.Clear();
                            cmd.CommandText = query;
                            cmd.Parameters.Add("PARENT_ID", OracleDbType.NVarchar2).Value = PetitionerID;
                            cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
                            cmd.ExecuteNonQuery();

                            string query2 = "UPDATE ECC_DETAILS SET LEGAL_GUARDIAN_RELATION = :LEGAL_GUARDIAN_RELATION WHERE APP_ID = :APP_ID";

                            cmd.Parameters.Clear();
                            cmd.CommandText = query2;
                            cmd.Parameters.Add("LEGAL_GUARDIAN_RELATION", OracleDbType.NVarchar2).Value = relation;
                            cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
                            cmd.ExecuteNonQuery();

                            transaction.Commit();
                            return true;
                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                            return false;
                        }
                    }
                }
            }
        }

        public bool saveDeroLogs(string ApplicID, string DeroCtrlNo, string Created_By_userId)
        {
            using (var conn = Connstring.GetConnection())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            string query = "INSERT INTO DERO_LOGS (ID, APP_ID, DERO_CTRL_NO, CREATED_BY) VALUES (:ID, :APP_ID, :DERO_CTRL_NO, :CREATED_BY)";

                            cmd.Parameters.Clear();
                            cmd.CommandText = query;
                            cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = System.Guid.NewGuid().ToString();
                            cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
                            cmd.Parameters.Add("DERO_CTRL_NO", OracleDbType.NVarchar2).Value = DeroCtrlNo;
                            cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = Created_By_userId;

                            cmd.ExecuteNonQuery();

                            transaction.Commit();
                            return true;
                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                            return false;
                        }
                    }
                }
            }
        }


        public bool saveTravelLogs(string ApplicID, string TravelId, string Created_By_userId)
        {
            using (var conn = Connstring.GetConnection())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            string query = "INSERT INTO TRAVEL_LOGS (ID, APP_ID, TRAVEL_ID, CREATED_BY) VALUES (:ID, :APP_ID, :TRAVEL_ID, :CREATED_BY)";

                            cmd.Parameters.Clear();
                            cmd.CommandText = query;
                            cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = System.Guid.NewGuid().ToString();
                            cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
                            cmd.Parameters.Add("TRAVEL_ID", OracleDbType.NVarchar2).Value = TravelId;
                            cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = Created_By_userId;

                            cmd.ExecuteNonQuery();

                            transaction.Commit();
                            return true;
                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                            return false;
                        }
                    }
                }
            }
        }


        public double getLatest_ExchangeRate(out string ERDate)
        {
            var connStringName = "";
            bool getLiveExchangeRate = Convert.ToBoolean(cm.sinQuery("SELECT FLAG_VALUE FROM ECC_FLAG WHERE FLAG_NAME = 'getLiveExchangeRate'"));
            if (getLiveExchangeRate == true)
            {
                connStringName = "BI_OLDVIMS_OracleDataAccessClient"; //live
            }
            else
            {
                connStringName = "BI_VAIS_2_OracleDataAccessClient"; //test
            }

            string query = "SELECT EXCHANGE_RATE_AMT, EXCHANGE_RATE_DATE FROM EXCHANGE_RATE WHERE EXCHANGE_RATE_DATE = (SELECT MAX(EXCHANGE_RATE_DATE) FROM EXCHANGE_RATE)";

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings[connStringName].ToString()))
            {
                conn.Open();
                using (var cmd = new OracleCommand(query, conn))
                {
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        var tempAMT = dt.Rows[0][0].ToString();
                        var tempDATE = dt.Rows[0][1].ToString();
                        double temp1 = Convert.ToDouble(tempAMT);

                        ERDate = tempDATE;
                        return temp1;
                    }
                    else
                    {
                        ERDate = null;
                        return 0;
                    }
                }
            }
        }
    }
}