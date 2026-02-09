using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Threading.Tasks;
using BI_Domain.Domain.bi_eservices.Models;
using Dapper;
using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using RestSharp;
using Vais2.Domain.Models;

namespace BIIS_PORTAL.oas_v2
{
    public partial class ManageTransactions : System.Web.UI.Page
    {
        protected async void Page_Load(object sender, EventArgs e)
        {
            gvTransactions.DataSource = await ManageTransactionsRepository.GetAllAppTransactionsByReferenceNoOrEmailAddressAsync(txtReferenceNo.Text, txtEmailAddress.Text);
            gvTransactions.DataBind();
        }

        protected async void cpUpdateStatus_OnCallback(object sender, CallbackEventArgsBase e)
        {
            string userId = Convert.ToString(Session["USER_ID"]);
            DateTime now = DateTime.Now;
            string transactionId = Convert.ToString(hdnUpdateStatusId.Get("TRANSACTION_ID"));
            string newStatus = Convert.ToString(cmbUpdateStatusStatus.Value);
            string referenceNo = txtUpdateStatusReferenceNo.Text.ToUpper().Trim();

            if (newStatus == "3")
            {
                var client = new RestClient("https://www.lbp-eservices.com/linkbiz/rs/inquirestatus");

                string secretKey = @"N\HWJUKFHQX";
                string username = "LandBankGenEPS";
                string password = "L@nDBanK_2021";

                string concantenatedSHA = "0320" + referenceNo + username + password + secretKey;

                string hash = Sha256Hash(concantenatedSHA);

                var request = new RestRequest();
                request.Method = Method.POST;

                request.AddQueryParameter("merchantcode", "0320");
                request.AddQueryParameter("refnum", "");
                request.AddQueryParameter("trandetail1", referenceNo);
                request.AddQueryParameter("checksum", hash);
                request.AddQueryParameter("username", username);
                request.AddQueryParameter("password", password);

                System.Net.ServicePointManager.SecurityProtocol = System.Net.SecurityProtocolType.Tls12;
                var response = client.Execute(request);

                if (response.StatusCode != System.Net.HttpStatusCode.OK)
                {
                    cpUpdateStatus.JSProperties["cpMessage"] = "Land bank payment not found.";
                    return;
                }

                string[] split = response.Content.Split('|');

                string[] lbperrors = LBPErrorCodes().Split(new string[] { Environment.NewLine },
                    StringSplitOptions.None);

                string lbpError = lbperrors.FirstOrDefault(f => f.Contains(split[1]));

                if (lbpError == "0000 Transaction Completed Successfully")
                {
                    var transactionModel = new Transactions()
                    {
                        TRANSACTION_ID = transactionId,
                        STATUS_ID = newStatus,
                        DATE_UPDATED = now
                    };
                    var appModel = new Apps()
                    {
                        REF_NO = referenceNo,
                        STATUS = newStatus,
                        MODIFIED = now
                    };
                    var systemLogsModel = new SystemLogs()
                    {
                        USER_ID = userId,
                        APP_NAME = "BIIS_PORTAL",
                        MODULE_NAME = "BIOAS",
                        SECTION_NAME = "MANAGE TRANSACTIONS",
                        ACTION_TAKEN = $"{referenceNo} - UPDATE STATUS FROM {txtUpdateStatusCurrentStatus.Text} TO {cmbUpdateStatusStatus.Value}",
                        CREATED_BY = userId,
                        CREATED_AT = now
                    };
                    await ManageTransactionsRepository.UpdateTransactionsAsync(transactionModel);
                    await ManageTransactionsRepository.UpdateAppsAsync(appModel);
                    await ManageTransactionsRepository.InsertSystemLogsAsync(systemLogsModel);
                    cpUpdateStatus.JSProperties["cpMessage"] = "Status has been successfully updated.";
                    return;
                }

                cpUpdateStatus.JSProperties["cpMessage"] = "Land bank payment not found.";
            }
            else
            {
                var transactionModel = new Transactions()
                {
                    TRANSACTION_ID = transactionId,
                    STATUS_ID = newStatus,
                    DATE_UPDATED = now
                };
                var appModel = new Apps()
                {
                    REF_NO = referenceNo,
                    STATUS = newStatus,
                    MODIFIED = now
                };
                var systemLogsModel = new SystemLogs()
                {
                    USER_ID = userId,
                    APP_NAME = "BIIS_PORTAL",
                    MODULE_NAME = "BIOAS",
                    SECTION_NAME = "MANAGE TRANSACTIONS",
                    ACTION_TAKEN = $"{referenceNo} - UPDATE STATUS FROM {txtUpdateStatusCurrentStatus.Text} TO {cmbUpdateStatusStatus.Value}",
                    CREATED_BY = userId,
                    CREATED_AT = now
                };
                await ManageTransactionsRepository.UpdateTransactionsAsync(transactionModel);
                await ManageTransactionsRepository.UpdateAppsAsync(appModel);
                await ManageTransactionsRepository.InsertSystemLogsAsync(systemLogsModel);
                cpUpdateStatus.JSProperties["cpMessage"] = "Status has been successfully updated.";
            }
        }

        private string Sha256Hash(string concantenatedSHA)
        {
            var Sb = new System.Text.StringBuilder();

            using (var hash = System.Security.Cryptography.SHA256.Create())
            {
                var enc = System.Text.Encoding.ASCII;
                Byte[] result = hash.ComputeHash(enc.GetBytes(concantenatedSHA));

                foreach (Byte b in result)
                    Sb.Append(b.ToString("x2"));
            }

            return Sb.ToString();
        }

        private string LBPErrorCodes()
        {
            var ss = @"0000 Transaction Completed Successfully
0205 Do not honor / error Transaction Denied, Contact your Bank
0208 Invalid IP Address
0209 Balance File Error
0212 Invalid Transaction
0213 Invalid Amount
0214 Invalid Card Number
0217 Customer Cancel
0219 System Error, Reenter transaction
0220 Invalid Response
0221 No Action Taken
0223 Unacceptable Transaction Fee
0225 Unable to locate record on file/ record for reversal not found(normal transaction, reversal was done during SSF cannot reverse transaction)
0226 Duplicate File
0230 Invalid Message Format
0231 Bank not supported by switch
0233 Expired Card Not Allowed
0236 Card is restricted
0238 Allowable PIN retries exceeded
0239 No Credit Account
0241 Lost Card
0243 Card was reported Stolen
0245 Card not valid for Credit function
0246 Invalid Discretionary Data
0248 No check activity
0249 Closing - Only Debits allowed
0250 Only Credits Allowed
0251 Denied for Insufficient Funds
0252 No Checking Account
0253 No Savings Account
0254 Expired Card
0255 Invalid Pin
0256 No Card Record
0257 Transaction Not Permitted To Issuer
0261 Exceeds withdrawal limit
0262 Restricted Card
0263 Security Violation
0264 Original Amount Incorrect
0265 Transaction Exceeds Number Limit
0267 Hot Card / Retain Card
0268 Late Response / Time Out
0269 Inactive Account
0270 Dormant Account
0271 Closed Account
0272 Terminated Account
0273 Purged Account
0274 Frozen Account
0275 Allowable Number of PIN tries exceeded
0276 Acquirer not Available
0277 PIN Key Sync Error
0278 MAC Key Sync Error
0279 Invalid Business Date
0280 System Not Available
0281 Unable to Process at this Time
0282 Switch Transaction not available
0283 Error Accessing CMSXRF file
0284 Error accessing Merchant file
0285 Unable to reverse transaction.
0291 Destination processor not available
0294 Duplicate Transmission / Double reversal(do reposting)
0296 System Error
0297 Memo I/ O error.Transaction found, reposting not possible. (reposting transaction)
0299 Could Not Process Transaction
0500 General Error Encountered
0501 Invalid Payment Message Instruction
0502 Invalid Message Type
0503 Invalid Transaction Type
0504 Invalid Payment Mode
0505 Invalid Reference Number
0506 Invalid Transaction Number
0507 Invalid Message Date
0508 Invalid Message Time
0509 Invalid Payment Date
0510 Invalid Payment Amount
0511 Invalid Payment Detail
0512 Invalid Payee Code
0513 Invalid Payee Name
0514 Invalid Payer Code
0515 Invalid Payer Name
0516 Inva22lid Control Number
0517 Invalid AccountTo Number
0518 Invalid AccountFrom Number
0527 Error parsing payment instruction message
0528 Transaction fee breakdown do not match
0530 OTP Expired
0803 Transaction Cancelled By User
0806 Transaction Timed Out
0807 Invalid Account Number
0808 Invalid Joint Account Indicator
0809 Invalid Payer User
0900 Invalid IP / IP not registered
0901 System currently not Available
0902 System is under maintenance
0903 Transaction with Merchant Currently Disabled
0904 Security Module Error Occurred
0905 Error in decryption message
0906 Encryption Error
0907 Payment instruction message control number does not match
0999 General Exception Encountered
0809 Invalid Payer User
0810 Debit Account not enrolled in bank
0811 Payer / User not enrolled in bank
0812 Allowable no. of Account No.tries exceeded
0813 Transaction Status is Pending
0833 is Expired Reference Number";
            return ss;
        }

        private string APIErrorCodes()
        {
            return @"00 Success
21 Parameter(s) missing
22 Invalid parameter length
23 Invalid parameter data type
24 Reference number not found
25 Invalid Checksum
28 Invalid Merchant Code
29 Incorrect/Invalid Transaction Type
36 Total of trandetail11-19 should be equal to trxamt (applicable for merchants with split fee/amount crediting)
37 Invalid Fee Amount
99 General Exception Encountered";
        }
    }

    public class LBPResponse
    {

        public string ErrorCode { get; set; }
        public string LBPErrorCode { get; set; }
        public string LBPReferenceNumber { get; set; }
        public string MerchantReferenceNumber { get; set; }
        public string LBPConfirmationNumber { get; set; }
        public string LBPConfirmationDate { get; set; }
        public string LBPConfirmationTime { get; set; }
    }

    public class AppProfileInformation : ProfileInformation
    {
        public string FullName => $"{LASTNAME}, {FIRSTNAME} {MIDDLENAME}";
    }

    public class AppUsers : Users
    {
        public AppProfileInformation AppProfileInformation { get; set; }
    }

    public class AppTransactions : Transactions
    {
        public AppUsers AppUser { get; set; }
    }

    public static class ManageTransactionsRepository
    {
        private static async Task<T> StaticWithConnectionAsync<T>(Func<IDbConnection, Task<T>> getData, IDbConnection dbConnection = null, string connectionStringName = "BI_OAS")
        {
            try
            {
                if (dbConnection != null)
                    return await getData(dbConnection);

                using (IDbConnection oracleConnection = new OracleConnection(ConfigurationManager.ConnectionStrings[connectionStringName].ConnectionString))
                {
                    return await getData(oracleConnection);
                }

            }
            catch (Exception exception)
            {
                throw new Exception(exception.ToString(), exception);
            }
        }

        public static async Task<IEnumerable<AppTransactions>> GetAllAppTransactionsByReferenceNoOrEmailAddressAsync(string referenceNo, string emailAddress)
        {
            return await StaticWithConnectionAsync(async connection =>
            {
                string query = !string.IsNullOrWhiteSpace(referenceNo) && !string.IsNullOrWhiteSpace(emailAddress) ?
                    "SELECT * FROM TRANSACTIONS A INNER JOIN USERS B ON A.USER_ID = B.ID INNER JOIN PROFILE_INFORMATION C ON B.ID = C.USER_ID WHERE A.REFERENCE_NO = :REFERENCE_NO AND B.USERNAME = :USERNAME" : "SELECT * FROM TRANSACTIONS A INNER JOIN USERS B ON A.USER_ID = B.ID INNER JOIN PROFILE_INFORMATION C ON B.ID = C.USER_ID WHERE A.REFERENCE_NO = :REFERENCE_NO OR B.USERNAME = :USERNAME";
                IEnumerable<AppTransactions> transactions =
                    await connection.QueryAsync<AppTransactions, AppUsers, AppProfileInformation, AppTransactions>(query,
                        (appTransaction, appUser, appProfileInformation) =>
                        {
                            appTransaction.AppUser = appUser;
                            appTransaction.AppUser.AppProfileInformation = appProfileInformation;
                            return appTransaction;
                        }, new { REFERENCE_NO = referenceNo, USERNAME = emailAddress },
                        splitOn: "TRANSACTION_ID,ID,PROFILE_ID");
                return transactions;
            });
        }

        public static async Task UpdateTransactionsAsync(Transactions model, IDbTransaction dbTransaction = null, IDbConnection dbConnection = null)
        {
            await StaticWithConnectionAsync(
                async connection =>
                    await connection.ExecuteAsync(
                        "UPDATE TRANSACTIONS SET STATUS_ID = :STATUS_ID, DATE_UPDATED = :DATE_UPDATED WHERE TRANSACTION_ID = :TRANSACTION_ID", model,
                        transaction: dbTransaction), dbConnection);
        }

        public static async Task UpdateAppsAsync(Apps model, IDbTransaction dbTransaction = null, IDbConnection dbConnection = null)
        {
            await StaticWithConnectionAsync(
                async connection =>
                    await connection.ExecuteAsync("UPDATE BI_VAIS_2.APPS SET STATUS = :STATUS, MODIFIED = :MODIFIED WHERE REF_NO = :REF_NO", model,
                        transaction: dbTransaction), dbConnection);
        }

        public static async Task InsertSystemLogsAsync(SystemLogs model, IDbTransaction dbTransaction = null,
            IDbConnection dbConnection = null)
        {
            await StaticWithConnectionAsync(async connection => await connection.ExecuteAsync("INSERT INTO SYSTEM_LOGS (USER_ID, APP_NAME, MODULE_NAME, SECTION_NAME, ACTION_TAKEN, CREATED_BY, CREATED_AT) VALUES (:USER_ID, :APP_NAME, :MODULE_NAME, :SECTION_NAME, :ACTION_TAKEN, :CREATED_BY, :CREATED_AT)", model, transaction: dbTransaction), dbConnection);
        }
    }
}