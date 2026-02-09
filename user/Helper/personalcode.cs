using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using DevExpress.XtraReports.UI;
using System.Net.Mail;
using DevExpress.XtraPrinting;
using DevExpress.XtraReports.Parameters;
using DevExpress.XtraReports.Expressions;
using System.Threading.Tasks;
using Dapper;
using Dapper.Oracle;
using BIIS_PORTAL.personal_record.Helper;
using BIIS_PORTAL.personal_record.model;

namespace BIIS_PORTAL.personal_record.Helper
{
    public class personalcode : connectionstring
    {
        question QuestionList = new question();
        string Question;
        string UpdateQuestion;

        public string SiQuery(string QParam, string QQuery)
        {
            using (IDbConnection connection = GetConnection())
            {
                string query = @QQuery;
                var parameters = new OracleDynamicParameters();
                parameters.Add("Qparam", QParam, OracleMappingType.NVarchar2);
                return connection.ExecuteScalar<string>(query, parameters);
            }
        }
        public async Task AsyncUpdateProfileInformation(Personalinformation Model)
        {

            using (IDbConnection connection = GetConnection())
            {
                connection.Open();
                using (var transaction = connection.BeginTransaction())
                {
                    try
                    {

                        string QStatus = "UPDATE PDS_PERSONAL SET FULLNAME = :FULLNAME ,  LASTNAME = :LASTNAME , FIRSTNAME = :FIRSTNAME , MIDDLENAME = :MIDDLENAME , BIRTHDATE = :BIRTHDATE, SEX = :SEX, EMAIL =:EMAIL , MOBILE_NO = :MOBILE_NO , PERMA_ADDRESS = :PERMA_ADDRESS WHERE (USER_ID = :USER_ID)";
                        var UpdateStatus = new OracleDynamicParameters();
                        UpdateStatus.Add("FULLNAME", Model.LASTNAME.ToUpper() + "," + " " + Model.FIRSTNAME.ToUpper() + " " + (Model.MIDDLENAME.Substring(0, 1) + ".").ToUpper(), OracleMappingType.Varchar2);
                        UpdateStatus.Add("LASTNAME", Model.LASTNAME.ToUpper(), OracleMappingType.Varchar2);
                        UpdateStatus.Add("FIRSTNAME", Model.FIRSTNAME.ToUpper(), OracleMappingType.Varchar2);
                        UpdateStatus.Add("MIDDLENAME", Model.MIDDLENAME.ToUpper(), OracleMappingType.Varchar2);
                        UpdateStatus.Add("BIRTHDATE", Model.BIRTHDATE, OracleMappingType.Date);
                        UpdateStatus.Add("SEX", Model.SEX, OracleMappingType.Varchar2);
                        UpdateStatus.Add("EMAIL", Model.EMAIL, OracleMappingType.Varchar2);
                        UpdateStatus.Add("MOBILE_NO", Model.MOBILE_NO, OracleMappingType.Varchar2);
                        UpdateStatus.Add("PERMA_ADDRESS", Model.PERMA_ADDRESS.ToUpper(), OracleMappingType.Varchar2);
                        UpdateStatus.Add("USER_ID", Model.USER_ID, OracleMappingType.Varchar2);
                        connection.ExecuteAsync(QStatus, UpdateStatus);

                        string QStatusEMP = "UPDATE EMP_INFO SET FULLNAME = :FULLNAME WHERE (USER_ID = :USER_ID)";
                        var UpdateStatusEMP = new OracleDynamicParameters();
                        UpdateStatusEMP.Add("FULLNAME", Model.LASTNAME.ToUpper() + "," + " " + Model.FIRSTNAME.ToUpper() + " " + (Model.MIDDLENAME.Substring(0, 1) + ".").ToUpper(), OracleMappingType.Varchar2);
                        UpdateStatusEMP.Add("USER_ID", Model.USER_ID, OracleMappingType.Varchar2);
                        connection.ExecuteAsync(QStatusEMP, UpdateStatusEMP);

                        await Task.Run(() => transaction.Commit());

                    }
                    catch (Exception ex)
                    {

                        transaction.Rollback();
                        throw;
                    }
                }
            }
        }

        public async Task<int> InsertPersonDeclaration(int QuestionNumber, string Answer, string USER_ID)
        {
            switch (QuestionNumber)
            {
                case 0:
                    Question = QuestionList.Question1();
                    break;
                case 1:
                    Question = QuestionList.Question2();
                    break;
                case 2:
                    Question = QuestionList.Question3();
                    break;
                case 3:
                    Question = QuestionList.Remarks();
                    break;
                default:
                    break;
            }

            using (IDbConnection connection = GetConnection())
            {
                string query = "INSERT INTO HEALTH_DECLARATION (ID , USER_ID , QUESTION, QUESTIONANSWER , BY_DATE) VALUES (:ID, :USER_ID , :QUESTION, :QUESTIONANSWER , :BY_DATE)";//Connstring.ErrorLogs();
                return await connection.ExecuteAsync(query, new { ID = System.Guid.NewGuid().ToString(), USER_ID = USER_ID, QUESTION = Question, QUESTIONANSWER = Answer, BY_DATE = DateTime.Now });
            }
        }

        public async void UpdatePersonDeclaration(int QuestionNumber, string Answer, string USER_ID)
        {
            switch (QuestionNumber)
            {
                case 0:
                    UpdateQuestion = QuestionList.Question1();
                    break;
                case 1:
                    UpdateQuestion = QuestionList.Question2();
                    break;
                case 2:
                    UpdateQuestion = QuestionList.Question3();
                    break;
                case 3:
                    UpdateQuestion = QuestionList.Remarks();
                    break;
                default:
                    break;
            }

            //string CDate = DateTime.Now.ToString("dd/MM/yyyy");
            //DateTime oDate = Convert.ToDateTime(CDate);

            using (IDbConnection connection = GetConnection())
            {
                connection.Open();
                using (var transaction = connection.BeginTransaction())
                {
                    try
                    {
                        //UPDATE STATUS
                        string QStatus = "UPDATE HEALTH_DECLARATION SET QUESTIONANSWER = :QUESTIONANSWER ,  BY_DATE = :BY_DATE WHERE (USER_ID = :USER_ID) AND (QUESTION = : QUESTION) AND (TRUNC(BY_DATE,'DDD') = TRUNC(:CURRENTDATE,'DDD')) ";
                        var UpdateStatus = new OracleDynamicParameters();
                        UpdateStatus.Add("QUESTIONANSWER", Answer, OracleMappingType.Varchar2);
                        UpdateStatus.Add("BY_DATE", DateTime.Now, OracleMappingType.Date);
                        UpdateStatus.Add("USER_ID", USER_ID, OracleMappingType.Varchar2);
                        UpdateStatus.Add("QUESTION", UpdateQuestion, OracleMappingType.Varchar2);
                        UpdateStatus.Add("CURRENTDATE", DateTime.Now, OracleMappingType.Date);
                        connection.ExecuteAsync(QStatus, UpdateStatus);
                        transaction.Commit();

                    }
                    catch (Exception ex)
                    {

                        transaction.Rollback();
                        throw;
                    }
                }
            }

        }

        public string CheckHealthDone(string USER_ID)
        {
            using (IDbConnection connection = GetConnection())
            {
                //string CDate = DateTime.Now.ToString("dd/MM/yyyy");
                //DateTime oDate = DateTime.ParseExact (CDate,  "dd/MM/yyyy" , );

                string query = "SELECT COUNT(*) FROM HEALTH_DECLARATION WHERE (USER_ID = :USER_ID) AND TRUNC(BY_DATE,'DDD') = TRUNC(:CURRENTDATE,'DDD')";
                var parameters = new OracleDynamicParameters();
                parameters.Add("USER_ID", USER_ID, OracleMappingType.NVarchar2);
                parameters.Add("CURRENTDATE", DateTime.Now, OracleMappingType.Date);
                return connection.ExecuteScalar<string>(query, parameters);
            }
        }





    }
}