using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using BIIS_PORTAL.ecc_approval.Helper;
using Oracle.ManagedDataAccess.Client;

namespace BIIS_PORTAL.ecc.Helper
{
    public class ProfileVerification
    {
        ConnectionString Connstring = new ConnectionString();
        cmn cm = new cmn();

        public bool IsOnlineTransactionExist(string ReferenceID)
        {
            string query = "SELECT REFERENCE_NO FROM BI_ESERVICES.TRANSACTIONS WHERE REFERENCE_NO = '" + ReferenceID + "'";
            if (cm.sinQuery(query) != null) return true;
            else return false;
        }

        public string getApplicStatus(string ReferenceID)
        {
            string query = "SELECT b.STATUS_DESC FROM APPS a LEFT JOIN APP_STATUS b ON b.ID = a. STATUS WHERE a.REF_NO = '" + ReferenceID + "'";
            string tmpValue = cm.sinQuery(query);
            if (tmpValue != null)
            {
                return tmpValue;
            }
            else return "NONE";
        }

        public string getApplicTypeTransID(string ApplicTypeID)
        {
            string query = "SELECT TRANS_ID FROM APP_TYPES WHERE ID = '" + ApplicTypeID + "'";
            string tmpValue = cm.sinQuery(query);
            if (tmpValue != null)
            {
                return tmpValue;
            }
            else return "NONE";
        }

        public string getArpsId(string IdType, string value)
        {
            string query = "";
            if (IdType == "SSRN")
            {
                query = @"SELECT ""SSRN"" FROM BI_ARP.""Profile"" WHERE (""ID"" = '" + value + "')";
            }
            else if (IdType == "ID")
            {
                query = @"SELECT ""Id"" FROM BI_ARP.""Profile"" WHERE (""SSRN"" = '" + value + "')";
            }

            
            string tmpValue = cm.sinQuery(query);
            if (tmpValue != null)
            {
                return tmpValue;
            }
            else return null;
        }

        public bool UpdateOnlineSSRN(string ARPS_ID, string SSRN_NO, string ARPS_VERIFICATION_BY, string ARPS_VERIFICATION_BY_NAME, string USER_ID)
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
                            string query = "UPDATE BI_ESERVICES.PROFILE_INFORMATION SET ARPS_ID = :ARPS_ID, SSRN_NO = :SSRN_NO, ARPS_VERIFICATION_BY = :ARPS_VERIFICATION_BY, ARPS_VERIFICATION_BY_NAME = :ARPS_VERIFICATION_BY_NAME, ARPS_VERIFICATION_DATE = :ARPS_VERIFICATION_DATE WHERE USER_ID = :USER_ID";

                            cmd.Parameters.Clear();
                            cmd.CommandText = query;
                            cmd.Parameters.Add("ARPS_ID", OracleDbType.NVarchar2).Value = ARPS_ID;
                            cmd.Parameters.Add("SSRN_NO", OracleDbType.NVarchar2).Value = SSRN_NO;
                            cmd.Parameters.Add("ARPS_VERIFICATION_BY", OracleDbType.NVarchar2).Value = ARPS_VERIFICATION_BY;
                            cmd.Parameters.Add("ARPS_VERIFICATION_BY_NAME", OracleDbType.NVarchar2).Value = ARPS_VERIFICATION_BY_NAME;
                            cmd.Parameters.Add("ARPS_VERIFICATION_DATE", OracleDbType.Date).Value = DateTime.Now;
                            cmd.Parameters.Add("USER_ID", OracleDbType.NVarchar2).Value = USER_ID;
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


        public bool saveNewApplicationWithSteps(string ApplicationID, string APPTYPE_ID, string OFFLOC_ID, string REF_NO, string PROFILE_ID, string CREATED_BY, string CREATED_BY_FULLNAME, string STATUS)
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
                            var CQ_SEARCH = ApplicationID + " " + REF_NO;
                            string query = "INSERT INTO APPS (ID, APPTYPE_ID, OFFLOC_ID, REF_NO, PROFILE_ID, STATUS, CREATED_BY, CREATED, CQ_SEARCH) VALUES (:ID, :APPTYPE_ID, :OFFLOC_ID, :REF_NO, :PROFILE_ID, :STATUS, :CREATED_BY, :CREATED, :CQ_SEARCH)";

                            cmd.Parameters.Clear();
                            cmd.CommandText = query;
                            cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = ApplicationID;
                            cmd.Parameters.Add("APPTYPE_ID", OracleDbType.NVarchar2).Value = APPTYPE_ID;
                            cmd.Parameters.Add("OFFLOC_ID", OracleDbType.NVarchar2).Value = OFFLOC_ID;
                            cmd.Parameters.Add("REF_NO", OracleDbType.NVarchar2).Value = REF_NO;
                            cmd.Parameters.Add("PROFILE_ID", OracleDbType.NVarchar2).Value = PROFILE_ID;
                            cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = STATUS;
                            cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = CREATED_BY;
                            cmd.Parameters.Add("CREATED", OracleDbType.Date).Value = DateTime.Now;
                            cmd.Parameters.Add("CQ_SEARCH", OracleDbType.NVarchar2).Value = CQ_SEARCH;
                            cmd.ExecuteNonQuery();


                            string query2 = "INSERT INTO APP_ACTIONS (ID, APP_ID, USER_ID, USER_FULLNAME, ACT_TAKEN, REMARKS, CREATED_BY) VALUES (:ID, :APP_ID, :USER_ID, :USER_FULLNAME, :ACT_TAKEN, :REMARKS, :CREATED_BY)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query2;
                            cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = System.Guid.NewGuid().ToString();
                            cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicationID;
                            cmd.Parameters.Add("USER_ID", OracleDbType.NVarchar2).Value = CREATED_BY;
                            cmd.Parameters.Add("USER_FULLNAME", OracleDbType.NVarchar2).Value = CREATED_BY_FULLNAME;
                            cmd.Parameters.Add("ACT_TAKEN", OracleDbType.NVarchar2).Value = "PROFILE VERIFICATION";
                            cmd.Parameters.Add("REMARKS", OracleDbType.NVarchar2).Value = ""; //status for verification
                            cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = CREATED_BY;
                            //cmd.Parameters.Add("CREATED", OracleDbType.Date).Value = DateTime.Now;
                            cmd.ExecuteNonQuery();


                            string query3 = "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE REFERENCE_NO = :REFERENCE_NO";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query3;
                            cmd.Parameters.Add("STATUS_ID", OracleDbType.NVarchar2).Value = STATUS;
                            cmd.Parameters.Add("REFERENCE_NO", OracleDbType.NVarchar2).Value = REF_NO;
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


        public string APPS_SEQUENCE(string applic_code)
        {
            using (var conn = Connstring.GetConnection())
            {
                string query = "";
                conn.Open();

                query = "select ECC_APPS.nextval from dual";
                using (var cmd = new OracleCommand(query, conn))
                {
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        var number = Convert.ToInt32(dt.Rows[0]["NEXTVAL"].ToString());
                        var tempNumber = $"{number:000000}";

                        string eccappsnumber = DateTime.Now.Year.ToString() + applic_code + tempNumber;
                        return eccappsnumber;
                    }
                }
            }
            return null;
        }



    }
}