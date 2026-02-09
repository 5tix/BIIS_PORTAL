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
using BIIS_PORTAL.personal_record.model;
using BIIS_PORTAL.personal_record.Helper;
using BIIS_PORTAL.user.Helper;
using BIIS_PORTAL.user.model;

namespace BIIS_PORTAL.personal_record.personal_main
{
    public partial class personal_detail : System.Web.UI.Page
    {
        connectionstring constring = new connectionstring();
        personalcode personcode = new personalcode();
        static string USER_ID;
        string DeclaredItems;
        string Answer;
        string UpdateAnswer;
        string FULLNAME;
        string ID_DETAILS;
        string USER_ID_DETAILS;
        string STATUS;
        string DOCUMENT_TYPE;
        string DOCUMENT_PERIOD;
        string CREATED_BY;


        protected async void Page_Load(object sender, EventArgs e)
        {
            //USER_ID = "39E45C8BA0BC49ED81D3EE3364FAF427";
            USER_ID = Session["USER_ID"].ToString();
            try
            {
                if (!IsPostBack)
                {
                    PersonalInformationGrid.DataSource = await GetPersonalInformation();
                    PersonalInformationGrid.DataBind();
                    mycourselist.DataSource = await GetMedicalInformation();
                    mycourselist.DataBind();
                   
                    grdvwProcessing.DataBind();
                    grdvwReleased.DataSource = await GetReleasedInformation();
                    grdvwReleased.DataBind();
                    if (DeclarationDoneCheck() == "0")
                    {
                        ASPxFormLayout2.ClientVisible = true;
                        AfterSubmit.ClientVisible = false;
                        ASPxButton1.Text = "SUBMIT INFORMATION";
                    }
                    else
                    {
                        ASPxFormLayout2.ClientVisible = false;
                        AfterSubmit.ClientVisible = true;
                        ASPxButton1.Text = "SAVE INFORMATION";

                    }
                }
            }
            catch (Exception ex) { }

        }


        protected void personalinformation_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
            {
                personcode.AsyncUpdateProfileInformation(PopulatePersonalInformation());

            }
            catch (Exception ex) { }


        }

        public async Task<IEnumerable<Personalinformation>> GetPersonalInformation()
        {
            using (IDbConnection connection = constring.GetConnection())
            {
                string query = @constring.GetPersonalInformation();
                var parameters = new OracleDynamicParameters();
                parameters.Add("USER_ID", USER_ID, OracleMappingType.NVarchar2);
                return await connection.QueryAsync<Personalinformation>(query, parameters);
            }
        }
        Personalinformation PopulatePersonalInformation()
        {
            var PersonalInformationModel = new Personalinformation()
            {
                USER_ID = USER_ID,
                LASTNAME = txtlastname.Text,
                FIRSTNAME = txtfirstname.Text,
                MIDDLENAME = txtmiddlename.Text,
                BIRTHDATE = Convert.ToDateTime(txtbirthdate.Text),
                SEX = txtsex.Text,
                EMAIL = txtemail.Text,
                MOBILE_NO = txtmobile.Text,
                PERMA_ADDRESS = txtaddress.Text
            };
            return PersonalInformationModel;
        }
        protected void HealthDeclarationCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
            {
                string[] DeclaredList = HiddenField.Value.ToString().Split(",".ToCharArray());

                for (int a = 0; a < DeclaredList.Length; a++)
                {
                    DeclaredListItems(DeclaredList[a]);
                }
                if (DeclarationDoneCheck() != "0")
                {
                    PersonDeclarationUpdate(); 
                }
                else
                {
                    PersonDeclarationInsert();
                }
            }
            catch (Exception ex) { }
        }
        void PersonDeclarationUpdate()
        {

            for (int a = 0; a < 4; a++)
            {
                switch (a)
                {
                    case 0:
                        personcode.UpdatePersonDeclaration(a, DeclaredItems, USER_ID);
                        break;
                    case 1:
                        if (Question2.Value.ToString() == "1")
                            UpdateAnswer = "No";
                        else
                            UpdateAnswer = "Yes";
                        personcode.UpdatePersonDeclaration(a, UpdateAnswer, USER_ID);
                        break;
                    case 2:
                        if (Question1.Value.ToString() == "1")
                            UpdateAnswer = "No";
                        else
                            UpdateAnswer = "Yes";
                        personcode.UpdatePersonDeclaration(a, UpdateAnswer, USER_ID);
                        break;
                    case 3:
                        if (UpdateAnswer == "Yes")
                            personcode.UpdatePersonDeclaration(a, ASPxTextBox1.Text, USER_ID);
                        else
                            personcode.UpdatePersonDeclaration(a, null, USER_ID);
                        return;
                        break;
                }
            }
        }


        string DeclaredListItems(string Item)
        {
            DeclaredItems = Item + ";" + DeclaredItems;
            return DeclaredItems;
        }
        async void PersonDeclarationInsert()
        {

            for (int a = 0; a < 4; a++)
            {
                switch (a)
                {
                    case 0:
                        await personcode.InsertPersonDeclaration(a, DeclaredItems, USER_ID);
                        break;
                    case 1:
                        if (Question2.Value.ToString() == "1")
                            Answer = "No";
                        else
                            Answer = "Yes";
                        await personcode.InsertPersonDeclaration(a, Answer, USER_ID);
                        break;
                    case 2:
                        if (Question1.Value.ToString() == "1")
                            Answer = "No";
                        else
                            Answer = "Yes";
                        await personcode.InsertPersonDeclaration(a, Answer, USER_ID);
                        break;
                    case 3:
                        if (Answer == "Yes")
                            await personcode.InsertPersonDeclaration(a, ASPxTextBox1.Text, USER_ID);
                        else
                            await personcode.InsertPersonDeclaration(a, null, USER_ID);
                        return;
                        break;
                }
            }

        }

        string DeclarationDoneCheck()
        {
            string ReturnDate = personcode.CheckHealthDone(USER_ID);
            return ReturnDate;
        }


        public async Task<IEnumerable<MedicalInformation>> GetMedicalInformation()
        {
            using (IDbConnection connection = constring.GetConnection())
            {
                string query = @constring.GetMedicalInformation();
                var parameters = new OracleDynamicParameters();
                parameters.Add("USER_ID", USER_ID, OracleMappingType.NVarchar2);
                return await connection.QueryAsync<MedicalInformation>(query, parameters);
            }
        }

        public async Task<IEnumerable<PayrollInformation>> GetProcessingInformation()
        {
            using (IDbConnection connection = constring.GetConnection())
            {
                string query = @constring.GetProcessingInformation();
                var parameters = new OracleDynamicParameters();
                parameters.Add("USER_ID", USER_ID, OracleMappingType.NVarchar2);
                return await connection.QueryAsync<PayrollInformation>(query, parameters);
            }
        }

        public async Task<IEnumerable<PayrollInformation>> GetReleasedInformation()
        {
            using (IDbConnection connection = constring.GetConnection())
            {
                string query = @constring.GetReleasedInformation();
                var parameters = new OracleDynamicParameters();
                parameters.Add("USER_ID", USER_ID, OracleMappingType.NVarchar2);
                return await connection.QueryAsync<PayrollInformation>(query, parameters);
            }
        }

        string concatDate()
        {
            return Convert.ToDateTime(dateFrom.Value).ToString("MM/yyyy") + "-" + Convert.ToDateTime(dateTo.Value).ToString("MM/yyyy");
        }

        public async Task insertPayrollRequest(string value)
        {
            var doc_id = "";
            switch (value)
            {
                case "ITR":
                    doc_id = "0";
                    break;
                case "PHILHEALTH":
                    doc_id = "0";
                    break;
                case "PAYSLIP":
                    doc_id = "1";
                    break;
            }

            using (IDbConnection connection = constring.GetConnection())
            {
                await connection.ExecuteAsync("INSERT INTO PAYROLL_DOCSREQ(ID, USER_ID, STATUS, DOCUMENT_ID, DOCUMENT_TYPE, DOCUMENT_PERIOD , CREATED_BY) VALUES (:ID, :USER_ID, :STATUS, :DOCUMENT_ID, :DOCUMENT_TYPE, :DOCUMENT_PERIOD , :CREATED_BY)", 
                   new { ID = "PD" + System.Guid.NewGuid().ToString().Substring(0, 7).ToUpper(), USER_ID = USER_ID, STATUS = "0", DOCUMENT_ID = doc_id, DOCUMENT_TYPE = value, DOCUMENT_PERIOD = concatDate(), CREATED_BY = USER_ID});
            }
        }


    

        private async Task chkbxPayrolldoc()
        {
            

            string[] payList = payrollHidden.Value.ToString().Split(",".ToCharArray());
           
                for (int a = 0; a < payList.Length; a++)
                {

                //_EmpList.Items.Add(empList[i].ToString());
                await insertPayrollRequest(payList[a]);
                }
        }

      

        protected async void grdvwProcessing_DataBinding(object sender, EventArgs e)
        {
            grdvwProcessing.DataSource = await GetProcessingInformation();
        }

        protected async void cbpanelProcessing_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            await chkbxPayrolldoc();
        }

        protected async void cbpanelCancel_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            using (IDbConnection connection = constring.GetConnection())
            {
                await connection.ExecuteAsync("UPDATE PAYROLL_DOCSREQ SET STATUS = '2', UP_BY_USER_ID = :USER_ID, UP_BY_FULLNAME = :FULLNAME WHERE ID = :ID", new { USER_ID = USER_ID, FULLNAME = FULLNAME, ID = e.Parameter.ToString() }) ;

            }
        }
    }
}