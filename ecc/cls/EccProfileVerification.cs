using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Net.Mail;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using RestSharp;
using Dapper;
using Dapper.Oracle;
using DevExpress.Web;
using DevExpress.XtraPrinting;
using System.Web.Services;
using System.Web.Script.Serialization;
using Newtonsoft.Json;
using System.Threading;
using System.Xml.Serialization;
using System.Xml;
using System.Text;
using Newtonsoft.Json.Linq;
using System.Net;
using BIIS_PORTAL.ecc.cls;
using static BIIS_PORTAL.ecc.cls.EccModels;
using static BIIS_PORTAL.ecc.cls.EccClass;

namespace BIIS_PORTAL.ecc.cls
{
    public class EccProfileVerification
    {
        EccModels em = new EccModels();
        EccClass ec = new EccClass();

        public bool UpdateOnlineSSRN(string ARPS_ID, string SSRN_NO, string ARPS_VERIFICATION_BY, string ARPS_VERIFICATION_BY_NAME, string PROFILE_ID)
        {
            using (var conn = ec.GetConnection_EServices2())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            string query = "UPDATE BI_ESERVICES.PROFILE_INFORMATION SET ARPS_ID = :ARPS_ID, SSRN_NO = :SSRN_NO, ARPS_VERIFICATION_BY = :ARPS_VERIFICATION_BY, ARPS_VERIFICATION_BY_NAME = :ARPS_VERIFICATION_BY_NAME, ARPS_VERIFICATION_DATE = :ARPS_VERIFICATION_DATE WHERE PROFILE_ID = :PROFILE_ID";

                            cmd.Parameters.Clear();
                            cmd.CommandText = query;
                            cmd.Parameters.Add("ARPS_ID", OracleDbType.NVarchar2).Value = ARPS_ID;
                            cmd.Parameters.Add("SSRN_NO", OracleDbType.NVarchar2).Value = SSRN_NO;
                            cmd.Parameters.Add("ARPS_VERIFICATION_BY", OracleDbType.NVarchar2).Value = ARPS_VERIFICATION_BY;
                            cmd.Parameters.Add("ARPS_VERIFICATION_BY_NAME", OracleDbType.NVarchar2).Value = ARPS_VERIFICATION_BY_NAME;
                            cmd.Parameters.Add("ARPS_VERIFICATION_DATE", OracleDbType.Date).Value = DateTime.Now;
                            cmd.Parameters.Add("PROFILE_ID", OracleDbType.NVarchar2).Value = PROFILE_ID;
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
                conn.Close();
            }
        }

        public bool saveNewApplicationWithSteps(int saveAction, string ApplicationID, string OLTransactionID, string APPTYPE_ID, string OFFLOC_ID, string REF_NO, string SSRN, string PROFILE_ID, string CREATED_BY, string CREATED_BY_FULLNAME, string STATUS, string REMARKS, string GUARDIAN_ARPS_ID, string GUARDIAN_SSRN, string GUARDIAN_RELATION)
        {
            using (var conn = ec.GetConnection())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            var CQ_SEARCH = ApplicationID + " " + REF_NO;
                            if (saveAction == 0)
                            {
                                string query1 = "INSERT INTO APPS (ID, APPTYPE_ID, OFFLOC_ID, REF_NO, SSRN, PROFILE_ID, STATUS, CREATED_BY, CQ_SEARCH, PARENT_ID) VALUES (:ID, :APPTYPE_ID, :OFFLOC_ID, :REF_NO, :SSRN, :PROFILE_ID, :STATUS, :CREATED_BY, :CQ_SEARCH, :PARENT_ID)";
                                cmd.Parameters.Clear();
                                cmd.CommandText = query1;
                                cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = ApplicationID;
                                cmd.Parameters.Add("APPTYPE_ID", OracleDbType.NVarchar2).Value = APPTYPE_ID;
                                cmd.Parameters.Add("OFFLOC_ID", OracleDbType.NVarchar2).Value = OFFLOC_ID;
                                cmd.Parameters.Add("REF_NO", OracleDbType.NVarchar2).Value = REF_NO;
                                cmd.Parameters.Add("SSRN", OracleDbType.NVarchar2).Value = SSRN;
                                cmd.Parameters.Add("PROFILE_ID", OracleDbType.NVarchar2).Value = PROFILE_ID;
                                cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = STATUS;
                                cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = CREATED_BY;
                                cmd.Parameters.Add("CQ_SEARCH", OracleDbType.NVarchar2).Value = CQ_SEARCH;
                                cmd.Parameters.Add("PARENT_ID", OracleDbType.NVarchar2).Value = GUARDIAN_ARPS_ID;
                                cmd.ExecuteNonQuery();

                                string query2 = "INSERT INTO APP_ACTIONS (APP_ID, USER_ID, USER_FULLNAME, ACT_TAKEN, REMARKS, CREATED_BY) VALUES (:APP_ID, :USER_ID, :USER_FULLNAME, :ACT_TAKEN, :REMARKS, :CREATED_BY)";
                                cmd.Parameters.Clear();
                                cmd.CommandText = query2;
                                cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicationID;
                                cmd.Parameters.Add("USER_ID", OracleDbType.NVarchar2).Value = CREATED_BY;
                                cmd.Parameters.Add("USER_FULLNAME", OracleDbType.NVarchar2).Value = CREATED_BY_FULLNAME;
                                cmd.Parameters.Add("ACT_TAKEN", OracleDbType.NVarchar2).Value = "START NEW ECC APPLICATION";
                                cmd.Parameters.Add("REMARKS", OracleDbType.NVarchar2).Value = REMARKS;
                                cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = CREATED_BY;
                                cmd.ExecuteNonQuery();

                                string query3 = "INSERT INTO ECC_DETAILS (APP_ID, BY_USERID, BY_FULLNAME, PROFILE_VERIFICATION_REMARKS, LEGAL_GUARDIAN_SSRN, LEGAL_GUARDIAN_RELATION) VALUES (:APP_ID, :BY_USERID, :BY_FULLNAME, :PROFILE_VERIFICATION_REMARKS, :LEGAL_GUARDIAN_SSRN, :LEGAL_GUARDIAN_RELATION)";
                                cmd.Parameters.Clear();
                                cmd.CommandText = query3;
                                cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicationID;
                                cmd.Parameters.Add("BY_USERID", OracleDbType.NVarchar2).Value = CREATED_BY;
                                cmd.Parameters.Add("BY_FULLNAME", OracleDbType.NVarchar2).Value = CREATED_BY_FULLNAME;
                                cmd.Parameters.Add("PROFILE_VERIFICATION_REMARKS", OracleDbType.NVarchar2).Value = REMARKS;
                                cmd.Parameters.Add("LEGAL_GUARDIAN_SSRN", OracleDbType.NVarchar2).Value = GUARDIAN_SSRN;
                                cmd.Parameters.Add("LEGAL_GUARDIAN_RELATION", OracleDbType.NVarchar2).Value = GUARDIAN_RELATION;
                                cmd.ExecuteNonQuery();
                            }
                            else
                            {
                                string query1 = "UPDATE APPS SET SSRN = :SSRN, PARENT_ID = :PARENT_ID, MODIFIED_BY = :MODIFIED_BY, MODIFIED = :MODIFIED WHERE ID = :ID";
                                cmd.Parameters.Clear();
                                cmd.CommandText = query1;
                                cmd.Parameters.Add("SSRN", OracleDbType.NVarchar2).Value = SSRN;
                                cmd.Parameters.Add("PARENT_ID", OracleDbType.NVarchar2).Value = GUARDIAN_ARPS_ID;
                                cmd.Parameters.Add("MODIFIED_BY", OracleDbType.NVarchar2).Value = CREATED_BY;
                                cmd.Parameters.Add("MODIFIED", OracleDbType.Date).Value = DateTime.Now;
                                cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = ApplicationID;
                                cmd.ExecuteNonQuery();

                                string query2 = "INSERT INTO APP_ACTIONS (APP_ID, USER_ID, USER_FULLNAME, ACT_TAKEN, REMARKS, CREATED_BY) VALUES (:APP_ID, :USER_ID, :USER_FULLNAME, :ACT_TAKEN, :REMARKS, :CREATED_BY)";
                                cmd.Parameters.Clear();
                                cmd.CommandText = query2;
                                cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicationID;
                                cmd.Parameters.Add("USER_ID", OracleDbType.NVarchar2).Value = CREATED_BY;
                                cmd.Parameters.Add("USER_FULLNAME", OracleDbType.NVarchar2).Value = CREATED_BY_FULLNAME;
                                cmd.Parameters.Add("ACT_TAKEN", OracleDbType.NVarchar2).Value = "START NEW ECC APPLICATION.";
                                cmd.Parameters.Add("REMARKS", OracleDbType.NVarchar2).Value = REMARKS;
                                cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = CREATED_BY;
                                cmd.ExecuteNonQuery();

                                string query3 = "UPDATE ECC_DETAILS SET BY_USERID = :BY_USERID, BY_FULLNAME = :BY_FULLNAME, PROFILE_VERIFICATION_REMARKS = :PROFILE_VERIFICATION_REMARKS, LEGAL_GUARDIAN_SSRN = :LEGAL_GUARDIAN_SSRN, LEGAL_GUARDIAN_RELATION = :LEGAL_GUARDIAN_RELATION WHERE APP_ID = :APP_ID";
                                cmd.Parameters.Clear();
                                cmd.CommandText = query3;
                                cmd.Parameters.Add("BY_USERID", OracleDbType.NVarchar2).Value = CREATED_BY;
                                cmd.Parameters.Add("BY_FULLNAME", OracleDbType.NVarchar2).Value = CREATED_BY_FULLNAME;
                                cmd.Parameters.Add("PROFILE_VERIFICATION_REMARKS", OracleDbType.NVarchar2).Value = REMARKS;
                                cmd.Parameters.Add("LEGAL_GUARDIAN_SSRN", OracleDbType.NVarchar2).Value = GUARDIAN_SSRN;
                                cmd.Parameters.Add("LEGAL_GUARDIAN_RELATION", OracleDbType.NVarchar2).Value = GUARDIAN_RELATION;
                                cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicationID;
                                cmd.ExecuteNonQuery();
                            }
                            
                            string query4 = "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE TRANSACTION_ID = :TRANSACTION_ID";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query4;
                            cmd.Parameters.Add("STATUS_ID", OracleDbType.NVarchar2).Value = STATUS;
                            cmd.Parameters.Add("TRANSACTION_ID", OracleDbType.NVarchar2).Value = OLTransactionID;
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


    }
}