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
using BIIS_PORTAL.pms.cls;
using static BIIS_PORTAL.E_Learning.cls.ELModels;
using static BIIS_PORTAL.E_Learning.cls.ELConnection;

namespace BIIS_PORTAL.E_Learning.cls
{
    public class ManageTrainings
    {

        ELModels eMod = new ELModels();
        ELConnection eConn = new ELConnection();

        public async Task<IEnumerable<csManageTraining_MainGrid>> GetManageTraining_MainGridLists()
        {
            using (IDbConnection connection = GetConnectionEL_Static())
                return await connection.QueryAsync<csManageTraining_MainGrid>(sql: @"SELECT * FROM TRAININGS WHERE IS_DELETED='0' ORDER BY DATE_ENCODED DESC ");
        }

        public async Task<IEnumerable<csGetModule_GridLists>> GetModule_GridLists(string TrainingId)
        {
            using (IDbConnection connection = GetConnectionEL_Static())
                return await connection.QueryAsync<csGetModule_GridLists>(sql: @"SELECT * FROM TRAINING_MODULES WHERE TRAINING_ID = '" + TrainingId + "' AND IS_DELETED='0' ORDER BY DATE_ENCODED DESC ");
        }

        public async Task<IEnumerable<csGetBatch_GridLists>> GetBatch_GridLists(string TrainingId)
        {
            using (IDbConnection connection = GetConnectionEL_Static())
                return await connection.QueryAsync<csGetBatch_GridLists>(sql: @"SELECT * FROM TRAINING_BATCHES WHERE TRAINING_ID = '" + TrainingId + "' AND IS_DELETED='0' ORDER BY DATE_ENCODED DESC ");
        }

        public async Task<IEnumerable<csGridAttachments_GridLists>> GetAttachments_GridLists(string TrainingId)
        {
            using (IDbConnection connection = GetConnectionEL_Static())
                return await connection.QueryAsync<csGridAttachments_GridLists>(sql: @"SELECT ta.ID, ta.TRAINING_ID, ta.ATTACHMENT, ta.ATTACHMENT_NAME, ta.ATTACHMENT_TYPE, ta.DOC_ACCESS_GROUP, tau.GROUP_NAME FROM TRAINING_ATTACHMENTS ta INNER JOIN TRAINING_ATTACH_ACCESSGRP tau ON ta.DOC_ACCESS_GROUP = tau.ID WHERE ta.TRAINING_ID = :TRAINING_ID AND ta.IS_DELETED=0", new { TRAINING_ID = TrainingId });
            //return await connection.QueryAsync<csGridAttachments_GridLists>(sql: @"SELECT * FROM TRAINING_ATTACHMENTS WHERE TRAINING_ID = :TRAINING_ID AND IS_DELETED=0", new { TRAINING_ID = TrainingId });
        }

        public async Task<IEnumerable<csGetParticipants_GridLists>> GetParticipants_GridLists(string TrainingId)
        {
            using (IDbConnection connection = GetConnectionEL_Static())
                return await connection.QueryAsync<csGetParticipants_GridLists>(sql: @"SELECT * FROM TRAINING_PARTICIPANTS WHERE TRAINING_ID = '" + TrainingId + "' AND IS_DELETED='0' ORDER BY PARTICIPANT_NAME ASC ");
        }

        public async Task<IEnumerable<csGetAttachmentUserGrp_GridLists>> GetAttachmentUserGrp_GridLists()
        {
            using (IDbConnection connection = GetConnectionEL_Static())
                return await connection.QueryAsync<csGetAttachmentUserGrp_GridLists>(sql: @"SELECT * FROM TRAINING_ATTACH_ACCESSGRP WHERE IS_DELETED='0' ORDER BY GROUP_NAME ASC ");
        }


        public string RandomString(int length)
        {
            Random random = new Random();
            const string chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
            return new string(Enumerable.Repeat(chars, length)
              .Select(s => s[random.Next(s.Length)]).ToArray());
        }

        public int GenerateCheckDigit(string idWithoutCheckdigit)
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

        public string sinQuery(string query)
        {
            using (var connection = GetConnectionEL_Static())
            {
                var tempResult = connection.ExecuteScalar(query);
                return Convert.ToString(tempResult);
            }
        }

    }
}