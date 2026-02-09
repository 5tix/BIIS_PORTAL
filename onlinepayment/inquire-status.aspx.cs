using RestSharp;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.onlinepayment
{
    public partial class inquire_status : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                if (string.IsNullOrEmpty(txtSearchBox.Text))
                {
                    return;
                }

                var client = new RestClient("https://www.lbp-eservices.com/linkbiz/rs/inquirestatus");

                string secretKey = @"N\HWJUKFHQX";
                string username = "LandBankGenEPS";
                string password = "L@nDBanK_2021";

                string concantenatedSHA = "0320" + txtSearchBox.Text.ToUpper().Trim() + username + password + secretKey;

                var hash = Sha256Hash(concantenatedSHA);

                var request = new RestRequest();
                request.Method = Method.POST;



                request.AddQueryParameter("merchantcode", "0320");
                request.AddQueryParameter("refnum", "");
                request.AddQueryParameter("trandetail1", txtSearchBox.Text.ToUpper().Trim());
                request.AddQueryParameter("checksum", hash);
                request.AddQueryParameter("username", username);
                request.AddQueryParameter("password", password);

                //request.AlwaysMultipartFormData = true;
                System.Net.ServicePointManager.SecurityProtocol = System.Net.SecurityProtocolType.Tls12;
                var response = client.Execute(request);

                if (response.StatusCode == System.Net.HttpStatusCode.OK)
                {
                    var split = response.Content.Split('|');


                    var apierrors = APIErrorCodes().Split(new string[] { Environment.NewLine },
    StringSplitOptions.None);
                    var lbperrors = LBPErrorCodes().Split(new string[] { Environment.NewLine },
    StringSplitOptions.None);


                    var apierror = apierrors.FirstOrDefault(f => f.Contains(split[0]));

                    var lbperror = lbperrors.FirstOrDefault(f => f.Contains(split[1]));
                   

                    var lbp = new LBPResponse()
                    {
                        ErrorCode = apierror,
                        LBPErrorCode = lbperror,
                        LBPReferenceNumber = split[2],
                        MerchantReferenceNumber = split[3],
                        LBPConfirmationNumber = split[4],
                        LBPConfirmationDate = split[5],
                        LBPConfirmationTime = split[6],
                    };


                    var ds = new List<LBPResponse>();
                    ds.Add(lbp);

                    gridResult.DataSource = ds;
                    gridResult.DataBind();
                }
                else
                {

                }



            }
        }



        string LBPErrorCodes()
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

        string APIErrorCodes()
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

        String Sha256Hash(String concantenatedSHA)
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
    }
}