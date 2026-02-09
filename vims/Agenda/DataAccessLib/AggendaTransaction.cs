using System;
using System.Collections.Generic;
using Oracle.ManagedDataAccess.Client;

using BIIS_PORTAL.vims.Agenda.Model;
using System.Data;

namespace BIIS_PORTAL.vims.Agenda.DataAccessLib
{
    public class AggendaTransaction
    {
        List<AggendaList> aggndList = new List<AggendaList>();
        List<AggendaORExpr> orExprList = new List<AggendaORExpr>();
        List<AggendaORMisc> orMiscList = new List<AggendaORMisc>();

        // by week
        public List<AggendaList> Get_All_AggendaList_Current(string dtFrom, string dtTo, string connection)
        {
            using (OracleConnection orclConn = new OracleConnection(connection))
            {
                orclConn.Open();
                string query = string.Format("SELECT DISTINCT FOLDER_NO, APPLIC_ID, APPLICANT_NAME, BDATE, NATIONALITY, PETITIONER, VISA_TYPE, apprvl.DATEACTION AS DATEACTION , vsIssd.ISSUEDATE as ISSUEDATE "+
                    "FROM BIVIMSDB.AGENDA_LIST angdLst INNER JOIN BIVIMSDB.VISA_ISSUED vsIssd ON angdLst.APPLIC_ID = vsIssd.APPLIC_ID INNER JOIN BIVIMSDB.APPROVAL apprvl ON angdLst.APPLIC_ID = apprvl.APPLIC_ID"+
                    " WHERE AGENDA_DATE BETWEEN TO_DATE('{0}', 'MM/dd/yyyy') AND TO_DATE('{1}', 'MM/dd/yyyy') AND apprvl.ACTION = 'APPROVED VISA'", dtFrom, dtTo);

                OracleCommand orclComm = new OracleCommand(query, orclConn);
                {
                    using (OracleDataReader orclRead = orclComm.ExecuteReader())
                    {
                        while (orclRead.Read())
                        {
                            AggendaList aggndItem = new AggendaList()
                            {
                                FOLDER_NO = orclRead.IsDBNull(orclRead.GetOrdinal("FOLDER_NO")) ? 0 : orclRead.GetDecimal(orclRead.GetOrdinal("FOLDER_NO")),
                                APPLIC_ID = orclRead.IsDBNull(orclRead.GetOrdinal("APPLIC_ID")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("APPLIC_ID")),
                                APPLICANT_NAME = orclRead.IsDBNull(orclRead.GetOrdinal("APPLICANT_NAME")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("APPLICANT_NAME")),
                                BDATE = orclRead.IsDBNull(orclRead.GetOrdinal("BDATE")) ? DateTime.MinValue : orclRead.GetDateTime(orclRead.GetOrdinal("BDATE")),
                                NATIONALITY = orclRead.IsDBNull(orclRead.GetOrdinal("NATIONALITY")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("NATIONALITY")),
                                PETITIONER = orclRead.IsDBNull(orclRead.GetOrdinal("PETITIONER")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("PETITIONER")),
                                VISA_TYPE = orclRead.IsDBNull(orclRead.GetOrdinal("VISA_TYPE")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("VISA_TYPE")),
                                DATEACTION = orclRead.IsDBNull(orclRead.GetOrdinal("DATEACTION")) ? DateTime.MinValue : orclRead.GetDateTime(orclRead.GetOrdinal("DATEACTION")),
                                ISSUEDATE = orclRead.IsDBNull(orclRead.GetOrdinal("ISSUEDATE")) ? DateTime.MinValue : orclRead.GetDateTime(orclRead.GetOrdinal("ISSUEDATE"))
                            };
                            aggndList.Add(aggndItem);
                        }
                        orclRead.Close();
                    }
                }
            }
            return aggndList;
        }
        public List<AggendaORExpr> Get_Applict_ORExpress_List(string dtFrom, string dtTo, string connection)
        {
            AggendaORExpr orExprData = null;
            using (OracleConnection orclConn = new OracleConnection(connection))
            {

                orclConn.Open();
                string query = String.Join(" ", new string[] {
                    "select APPLIC_ID" ,
                    ", EORNO" ,
                    ", EOPSNO" ,
                    ", EORDATE" ,
                    ", EORTIME" ,
                    ", EORSTAT" ,
                    ", EORAMT" ,
                    ", TELLER" ,
                    ", PAYTYPE" ,
                    ", PAYTYPENO" ,
                    ", REMARKS" ,
                    ", LUPDATE" ,
                    ", LUPD_USERID" ,
                    ", TRANS_ID" ,
                    "from BIVAIS_TEST.OREXPR ore",
                    "where ore.APPLIC_ID in (",
                    "SELECT alist.APPLIC_ID" ,
                    "from BIVAIS_TEST.AGENDA_LIST alist" ,
                    "where AGENDA_DATE BETWEEN TO_DATE(:dtFrom, 'dd/MM/yyyy') AND TO_DATE(:dtTo, 'dd/MM/yyyy'))"
                });
                using (OracleCommand orclComm = new OracleCommand(query, orclConn))
                {
                    orclComm.Connection = orclConn;
                    orclComm.BindByName = true;
                    orclComm.CommandType = CommandType.Text;
                    orclComm.Parameters.Add("dtFrom", OracleDbType.Varchar2, ParameterDirection.Input).Value = dtFrom;
                    orclComm.Parameters.Add("dtTo", OracleDbType.Varchar2, ParameterDirection.Input).Value = dtTo;

                    using (OracleDataReader orclRead = orclComm.ExecuteReader())
                    {
                        if (orclRead.HasRows)
                        {
                            while(orclRead.Read())
                            {
                                orExprData = new AggendaORExpr()
                                {
                                    APPLIC_ID = orclRead.IsDBNull(orclRead.GetOrdinal("APPLIC_ID")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("APPLIC_ID")),
                                    EORNO = orclRead.IsDBNull(orclRead.GetOrdinal("EORNO")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("EORNO")),
                                    EOPSNO = orclRead.IsDBNull(orclRead.GetOrdinal("EOPSNO")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("EOPSNO")),
                                    EORDATE = orclRead.IsDBNull(orclRead.GetOrdinal("EORDATE")) ? DateTime.MinValue : orclRead.GetDateTime(orclRead.GetOrdinal("EORDATE")),
                                    EORTIME = orclRead.IsDBNull(orclRead.GetOrdinal("EORTIME")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("EORTIME")),
                                    EORSTAT = orclRead.IsDBNull(orclRead.GetOrdinal("EORSTAT")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("EORSTAT")),
                                    EORAMT = orclRead.IsDBNull(orclRead.GetOrdinal("EORAMT")) ? 0 : orclRead.GetDecimal(orclRead.GetOrdinal("EORAMT")),
                                    TELLER = orclRead.IsDBNull(orclRead.GetOrdinal("TELLER")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("TELLER")),
                                    PAYTYPE = orclRead.IsDBNull(orclRead.GetOrdinal("PAYTYPE")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("PAYTYPE")),
                                    PAYTYPENO = orclRead.IsDBNull(orclRead.GetOrdinal("PAYTYPENO")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("PAYTYPENO")),
                                    REMARKS = orclRead.IsDBNull(orclRead.GetOrdinal("REMARKS")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("REMARKS")),
                                    LUPDATE = orclRead.IsDBNull(orclRead.GetOrdinal("LUPDATE")) ? DateTime.MinValue : orclRead.GetDateTime(orclRead.GetOrdinal("LUPDATE")),
                                    LUPD_USERID = orclRead.IsDBNull(orclRead.GetOrdinal("LUPD_USERID")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("LUPD_USERID")),
                                    TRANS_ID = orclRead.IsDBNull(orclRead.GetOrdinal("TRANS_ID")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("TRANS_ID"))
                                };
                                orExprList.Add(orExprData);
                            }                            
                        }
                        orclRead.Close();
                    }
                }
            }
            return orExprList;
        }
        public List<AggendaORMisc> Get_Applict_ORMisc_List(string dtFrom, string dtTo, string connection)
        {
            AggendaORMisc orMiscrData = null;
            using (OracleConnection orclConn = new OracleConnection(connection))
            {
                orclConn.Open();
                string query = String.Join(" ", new string[] {
                    "select APPLIC_ID" ,
                    ", MORNO" ,
                    ", MOPSNO" ,
                    ", MORDATE" ,
                    ", MORTIME" ,
                    ", MORSTAT" ,
                    ", MORAMT" ,
                    ", TELLER" ,
                    ", PAYTYPE" ,
                    ", PAYTYPENO" ,
                    ", REMARKS" ,
                    ", LUPDATE" ,
                    ", LUPD_USERID" ,
                    ", TRANS_ID" ,
                    "from BIVAIS_TEST.ORMISC orm",
                    "where orm.APPLIC_ID in (",
                    "SELECT alist.APPLIC_ID" ,
                    "from BIVAIS_TEST.AGENDA_LIST alist" ,
                    "where AGENDA_DATE BETWEEN TO_DATE(:dtFrom, 'dd/MM/yyyy') AND TO_DATE(:dtTo, 'dd/MM/yyyy'))"
                });
                using (OracleCommand orclComm = new OracleCommand(query, orclConn))
                {
                    orclComm.Connection = orclConn;
                    orclComm.BindByName = true;
                    orclComm.CommandType = CommandType.Text;
                    orclComm.Parameters.Add("dtFrom", OracleDbType.Varchar2, ParameterDirection.Input).Value = dtFrom;
                    orclComm.Parameters.Add("dtTo", OracleDbType.Varchar2, ParameterDirection.Input).Value = dtTo;

                    using (OracleDataReader orclRead = orclComm.ExecuteReader())
                    {
                        if (orclRead.HasRows)
                        {
                            while(orclRead.Read())
                            {
                                orMiscrData = new AggendaORMisc()
                                {
                                    APPLIC_ID = orclRead.IsDBNull(orclRead.GetOrdinal("APPLIC_ID")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("APPLIC_ID")),
                                    MORNO = orclRead.IsDBNull(orclRead.GetOrdinal("MORNO")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("MORNO")),
                                    MOPSNO = orclRead.IsDBNull(orclRead.GetOrdinal("MOPSNO")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("MOPSNO")),
                                    MORDATE = orclRead.IsDBNull(orclRead.GetOrdinal("MORDATE")) ? DateTime.MinValue : orclRead.GetDateTime(orclRead.GetOrdinal("MORDATE")),
                                    MORTIME = orclRead.IsDBNull(orclRead.GetOrdinal("MORTIME")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("MORTIME")),
                                    MORSTAT = orclRead.IsDBNull(orclRead.GetOrdinal("MORSTAT")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("MORSTAT")),
                                    MORAMT = orclRead.IsDBNull(orclRead.GetOrdinal("MORAMT")) ? 0 : orclRead.GetDecimal(orclRead.GetOrdinal("MORAMT")),
                                    TELLER = orclRead.IsDBNull(orclRead.GetOrdinal("TELLER")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("TELLER")),
                                    PAYTYPE = orclRead.IsDBNull(orclRead.GetOrdinal("PAYTYPE")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("PAYTYPE")),
                                    PAYTYPENO = orclRead.IsDBNull(orclRead.GetOrdinal("PAYTYPENO")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("PAYTYPENO")),
                                    REMARKS = orclRead.IsDBNull(orclRead.GetOrdinal("REMARKS")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("REMARKS")),
                                    LUPDATE = orclRead.IsDBNull(orclRead.GetOrdinal("LUPDATE")) ? DateTime.MinValue : orclRead.GetDateTime(orclRead.GetOrdinal("LUPDATE")),
                                    LUPD_USERID = orclRead.IsDBNull(orclRead.GetOrdinal("LUPD_USERID")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("LUPD_USERID")),
                                    TRANS_ID = orclRead.IsDBNull(orclRead.GetOrdinal("TRANS_ID")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("TRANS_ID"))
                                };
                                orMiscList.Add(orMiscrData);
                            }                            
                        }
                        orclRead.Close();
                    }
                }
            }        
            return orMiscList;
        }
        public AggendaORExpr Get_Applict_ORExpress(string applcID, string connection)
        {
            AggendaORExpr orExprData = null;
            using (OracleConnection orclConn = new OracleConnection(connection))
            {

                orclConn.Open();
                string query = String.Join(" ", new string[] {
                    "select APPLIC_ID" ,
                    ", EORNO" ,
                    ", EOPSNO" ,
                    ", EORDATE" ,
                    ", EORTIME" ,
                    ", EORSTAT" ,
                    ", EORAMT" ,
                    ", TELLER" ,
                    ", PAYTYPE" ,
                    ", PAYTYPENO" ,
                    ", REMARKS" ,
                    ", LUPDATE" ,
                    ", LUPD_USERID" ,
                    ", TRANS_ID" ,
                    "from BIVAIS_TEST.OREXPR",
                    "where APPLIC_ID = :applcID"
                });
                using (OracleCommand orclComm = new OracleCommand(query, orclConn))
                {
                    orclComm.Connection = orclConn;
                    orclComm.BindByName = true;
                    orclComm.CommandType = CommandType.Text;
                    orclComm.Parameters.Add("applcID", OracleDbType.Varchar2, ParameterDirection.Input).Value = applcID;
                    
                    using (OracleDataReader orclRead = orclComm.ExecuteReader())
                    {   
                        if (orclRead.HasRows)
                        {
                            orclRead.Read();
                            orExprData = new AggendaORExpr()
                            {
                                APPLIC_ID = orclRead.IsDBNull(orclRead.GetOrdinal("APPLIC_ID")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("APPLIC_ID")),
                                EORNO = orclRead.IsDBNull(orclRead.GetOrdinal("EORNO")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("EORNO")),
                                EOPSNO = orclRead.IsDBNull(orclRead.GetOrdinal("EOPSNO")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("EOPSNO")),
                                EORDATE = orclRead.IsDBNull(orclRead.GetOrdinal("EORDATE")) ? DateTime.MinValue : orclRead.GetDateTime(orclRead.GetOrdinal("EORDATE")),
                                EORTIME = orclRead.IsDBNull(orclRead.GetOrdinal("EORTIME")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("EORTIME")),
                                EORSTAT = orclRead.IsDBNull(orclRead.GetOrdinal("EORSTAT")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("EORSTAT")),
                                EORAMT = orclRead.IsDBNull(orclRead.GetOrdinal("EORAMT")) ? 0 : orclRead.GetDecimal(orclRead.GetOrdinal("EORAMT")),
                                TELLER = orclRead.IsDBNull(orclRead.GetOrdinal("TELLER")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("TELLER")),
                                PAYTYPE = orclRead.IsDBNull(orclRead.GetOrdinal("PAYTYPE")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("PAYTYPE")),
                                PAYTYPENO = orclRead.IsDBNull(orclRead.GetOrdinal("PAYTYPENO")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("PAYTYPENO")),
                                REMARKS = orclRead.IsDBNull(orclRead.GetOrdinal("REMARKS")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("REMARKS")),
                                LUPDATE = orclRead.IsDBNull(orclRead.GetOrdinal("LUPDATE")) ? DateTime.MinValue : orclRead.GetDateTime(orclRead.GetOrdinal("LUPDATE")),
                                LUPD_USERID = orclRead.IsDBNull(orclRead.GetOrdinal("LUPD_USERID")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("LUPD_USERID")),
                                TRANS_ID = orclRead.IsDBNull(orclRead.GetOrdinal("TRANS_ID")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("TRANS_ID"))
                            };
                        }   
                        orclRead.Close();
                    }
                }
            }
            return orExprData;
        }
        public AggendaORMisc Get_Applict_ORMisc(string applcID, string connection)
        {
            AggendaORMisc orMiscrData = null;
            using (OracleConnection orclConn = new OracleConnection(connection))
            {
                orclConn.Open();
                string query = String.Join(" ", new string[] {
                    "select APPLIC_ID" ,
                    ", MORNO" ,
                    ", MOPSNO" ,
                    ", MORDATE" ,
                    ", MORTIME" ,
                    ", MORSTAT" ,
                    ", MORAMT" ,
                    ", TELLER" ,
                    ", PAYTYPE" ,
                    ", PAYTYPENO" ,
                    ", REMARKS" ,
                    ", LUPDATE" ,
                    ", LUPD_USERID" ,
                    ", TRANS_ID" ,
                    "from BIVAIS_TEST.ORMISC",
                    "where APPLIC_ID = :applcID"
                });
                using (OracleCommand orclComm = new OracleCommand(query, orclConn))
                {
                    orclComm.Connection = orclConn;
                    orclComm.BindByName = true;
                    orclComm.CommandType = CommandType.Text;
                    orclComm.Parameters.Add("applcID", OracleDbType.Varchar2, ParameterDirection.Input).Value = applcID;

                    using (OracleDataReader orclRead = orclComm.ExecuteReader())
                    {
                        if (orclRead.HasRows)
                        {
                            orclRead.Read();
                            orMiscrData = new AggendaORMisc()
                            {
                                APPLIC_ID = orclRead.IsDBNull(orclRead.GetOrdinal("APPLIC_ID")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("APPLIC_ID")),
                                MORNO = orclRead.IsDBNull(orclRead.GetOrdinal("MORNO")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("MORNO")),
                                MOPSNO = orclRead.IsDBNull(orclRead.GetOrdinal("MOPSNO")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("MOPSNO")),
                                MORDATE = orclRead.IsDBNull(orclRead.GetOrdinal("MORDATE")) ? DateTime.MinValue : orclRead.GetDateTime(orclRead.GetOrdinal("MORDATE")),
                                MORTIME = orclRead.IsDBNull(orclRead.GetOrdinal("MORTIME")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("MORTIME")),
                                MORSTAT = orclRead.IsDBNull(orclRead.GetOrdinal("MORSTAT")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("MORSTAT")),
                                MORAMT = orclRead.IsDBNull(orclRead.GetOrdinal("MORAMT")) ? 0 : orclRead.GetDecimal(orclRead.GetOrdinal("MORAMT")),
                                TELLER = orclRead.IsDBNull(orclRead.GetOrdinal("TELLER")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("TELLER")),
                                PAYTYPE = orclRead.IsDBNull(orclRead.GetOrdinal("PAYTYPE")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("PAYTYPE")),
                                PAYTYPENO = orclRead.IsDBNull(orclRead.GetOrdinal("PAYTYPENO")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("PAYTYPENO")),
                                REMARKS = orclRead.IsDBNull(orclRead.GetOrdinal("REMARKS")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("REMARKS")),
                                LUPDATE = orclRead.IsDBNull(orclRead.GetOrdinal("LUPDATE")) ? DateTime.MinValue : orclRead.GetDateTime(orclRead.GetOrdinal("LUPDATE")),
                                LUPD_USERID = orclRead.IsDBNull(orclRead.GetOrdinal("LUPD_USERID")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("LUPD_USERID")),
                                TRANS_ID = orclRead.IsDBNull(orclRead.GetOrdinal("TRANS_ID")) ? String.Empty : orclRead.GetString(orclRead.GetOrdinal("TRANS_ID"))
                            };
                        }
                        orclRead.Close();
                    }
                }
            }
            return orMiscrData;
        }
        
    }
}