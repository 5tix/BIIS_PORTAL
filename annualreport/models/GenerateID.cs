using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using Dapper;
using BIIS_PORTAL.ecc_approval.Helper;
using Oracle.ManagedDataAccess.Client;
using RestSharp;

namespace BIIS_PORTAL.annualreport.models
{
    public class GenerateID
    {
        ConnectionString Connstring = new ConnectionString();
        OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2_OracleDataAccessClient"].ConnectionString);

        public string GenerateNewApplicID(string appCode, string seqName, string userLocCode)
        {
            try
            {
                string getSequenceSql = string.Format("SELECT TO_NCHAR(" + seqName + ".NEXTVAL) FROM DUAL", DateTime.Now.Year);

                string yy = DateTime.Now.ToString("yy");

                string random3Digits = RandomString(3);

                string currentSequence = null;

                currentSequence = conn.ExecuteScalar(getSequenceSql).ToString();

                return yy + userLocCode + appCode + random3Digits + currentSequence + GenerateCheckDigit(string.Concat(yy + userLocCode + random3Digits + currentSequence));
            }
            catch (Exception ex)
            {
                return null;
            }
        }

        public string GenerateNewOPSNumber(string appCode, string seqName, string userLocCode)
        {
            try
            {
                string getSequenceSql = string.Format("SELECT TO_NCHAR(" + seqName + ".NEXTVAL) FROM DUAL", DateTime.Now.Year);

                string yy = DateTime.Now.ToString("yy");

                string currentSequence = null;

                currentSequence = conn.ExecuteScalar(getSequenceSql).ToString();

                return yy + userLocCode + appCode + currentSequence + GenerateCheckDigit(string.Concat(yy + userLocCode + currentSequence));
            }
            catch (Exception ex)
            {
                return null;
            }
        }

        public string GenerateNewORNumber(string appCode, string seqName, string userLocCode)
        {
            try
            {
                string getSequenceSql = string.Format("SELECT TO_NCHAR(" + seqName + ".NEXTVAL) FROM DUAL", DateTime.Now.Year);

                string yy = DateTime.Now.ToString("yy");

                string currentSequence = null;

                currentSequence = conn.ExecuteScalar(getSequenceSql).ToString();

                return yy + userLocCode + appCode + currentSequence + GenerateCheckDigit(string.Concat(yy + userLocCode + currentSequence));
            }
            catch (Exception ex)
            {
                return null;
            }
        }

        public string RandomString(int length)
        {
            Random random = new Random();
            const string chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
            return new string(Enumerable.Repeat(chars, length)
              .Select(s => s[random.Next(s.Length)]).ToArray());
        }

        private int GenerateCheckDigit(string idWithoutCheckdigit)
        {

            // allowable characters within identifier
            const string validChars = "0123456789ABCDEFGHIJKLMNOPQRSTUVYWXZ_";

            // remove leading or trailing whitespace, convert to uppercase
            idWithoutCheckdigit = idWithoutCheckdigit.Trim().ToUpper();

            // this will be a running total
            int sum = 0;

            // loop through digits from right to left
            for (int i = 0; i < idWithoutCheckdigit.Length; i++)
            {

                //set ch to "current" character to be processed
                char ch = idWithoutCheckdigit[idWithoutCheckdigit.Length - i - 1];

                // throw exception for invalid characters
                if (validChars.IndexOf(ch) == -1)
                    throw new Exception(ch + " is an invalid character");

                // our "digit" is calculated using ASCII value - 48
                int digit = (int)ch - 48;

                // weight will be the current digit's contribution to
                // the running total
                int weight;
                if (i % 2 == 0)
                {

                    // for alternating digits starting with the rightmost, we
                    // use our formula this is the same as multiplying x 2 and
                    // adding digits together for values 0 to 9.  Using the
                    // following formula allows us to gracefully calculate a
                    // weight for non-numeric "digits" as well (from their
                    // ASCII value - 48).
                    weight = (2 * digit) - (int)(digit / 5) * 9;
                }
                else
                {
                    // even-positioned digits just contribute their ascii
                    // value minus 48
                    weight = digit;
                }

                // keep a running total of weights
                sum += weight;

            }

            // avoid sum less than 10 (if characters below "0" allowed,
            // this could happen)
            sum = Math.Abs(sum) + 10;

            // check digit is amount needed to reach next number
            // divisible by ten
            return (10 - (sum % 10)) % 10;

        }

    }
}