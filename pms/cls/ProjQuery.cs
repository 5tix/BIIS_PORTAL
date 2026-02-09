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
using static BIIS_PORTAL.pms.cls.ProjModel;
using static BIIS_PORTAL.pms.cls.ProjConnection;

namespace BIIS_PORTAL.pms.cls
{
    public class ProjQuery
    {
        ProjModel pm = new ProjModel();
        ProjConnection pc = new ProjConnection();

        public async Task<IEnumerable<csGridLists>> GetMainGridLists()
        {
            using (IDbConnection connection = GetConnectionPMSStatic())
                //return await connection.QueryAsync<csGridLists>(sql: @"SELECT a.ID, b.TYPE_NAME AS PROJECT_TYPE, a.PROJECT_NAME, a.PROJECT_DESC ,a.PRIORITY, ps.STATUS, a.DATE_CREATED, a.CREATED_BY_FULLNAME, a.IS_DELETED FROM PROJECTS a LEFT JOIN PROJ_TYPE b ON b.ID = a.PROJECT_TYPE_ID LEFT JOIN PROJ_STATUS ps ON ps.ID = a.STATUS WHERE a.STATUS = :STATUS ORDER BY a.DATE_CREATED DESC ", new { STATUS = val });
                return await connection.QueryAsync<csGridLists>(sql: @"SELECT a.ID, b.TYPE_NAME AS PROJECT_TYPE, a.PROJECT_NAME, a.PROJECT_DESC ,a.PRIORITY, ps.STATUS, a.DATE_CREATED, a.CREATED_BY_FULLNAME, a.IS_DELETED FROM PROJECTS a LEFT JOIN PROJ_TYPE b ON b.ID = a.PROJECT_TYPE_ID LEFT JOIN PROJ_STATUS ps ON ps.ID = a.STATUS ORDER BY a.DATE_CREATED DESC ");
        }
        public async Task<IEnumerable<csGridAttachments>> GetAttachments(string val)
        {
            using (IDbConnection connection = GetConnectionPMSStatic())
                return await connection.QueryAsync<csGridAttachments>(sql: @"SELECT * FROM PROJ_ATTACH WHERE PROJECT_ID = :PROJECT_ID AND STATUS=1", new { PROJECT_ID = val });
        }

        public async Task<IEnumerable<csGridLists1>> GetMainGridLists_Approval(string val)
        {
            using (IDbConnection connection = GetConnectionPMSStatic())
                //return await connection.QueryAsync<csGridLists1>(sql: @"SELECT a.ID, a.PROJECT_TYPE_ID, b.TYPE_NAME AS PROJECT_TYPE, a.PROJECT_NAME, a.PROJECT_DESC, ps.STATUS, a.DATE_CREATED, a.CREATED_BY_FULLNAME, a.IS_DELETED FROM PROJECTS a LEFT JOIN PROJ_TYPE b ON b.ID = a.PROJECT_TYPE_ID LEFT JOIN PROJ_STATUS ps ON ps.ID = a.STATUS WHERE a.STATUS IN (0,1,2) ORDER BY a.DATE_CREATED DESC ");
                return await connection.QueryAsync<csGridLists1>(sql: @"SELECT a.ID, a.PROJECT_TYPE_ID, b.TYPE_NAME AS PROJECT_TYPE, a.PROJECT_NAME, a.PROJECT_DESC, ps.STATUS, a.DATE_CREATED, a.CREATED_BY_FULLNAME, a.IS_DELETED FROM PROJECTS a LEFT JOIN PROJ_TYPE b ON b.ID = a.PROJECT_TYPE_ID LEFT JOIN PROJ_STATUS ps ON ps.ID = a.STATUS ORDER BY a.DATE_CREATED DESC ");
        }
        public async Task<IEnumerable<csGridActivities>> GetActivities(string val)
        {
            using (IDbConnection connection = GetConnectionPMSStatic())
                return await connection.QueryAsync<csGridActivities>(sql: @"SELECT * FROM PROJ_ACTIONS pa WHERE pa.PROJECT_ID = :PROJECT_ID ORDER BY pa.ACTION_DATE DESC", new { PROJECT_ID = val });
        }
        public async Task<IEnumerable<csGridTaskOwners>> GetTaskOwners(string projId, string taskId)
        {
            using (IDbConnection connection = GetConnectionPMSStatic())
                return await connection.QueryAsync<csGridTaskOwners>(sql: @"SELECT ID, USER_ID, FULLNAME FROM PROJ_TASK_OWNERS pto WHERE pto.PROJ_ID=:PROJ_ID AND pto.TASK_ID=:TASK_ID AND pto.IS_DELETED='0'", new { PROJ_ID = projId, TASK_ID = taskId });
        }

        public async Task<IEnumerable<csGridTaskNotes>> GetTaskNotes(string projId, string taskId)
        {
            using (IDbConnection connection = GetConnectionPMSStatic())
                return await connection.QueryAsync<csGridTaskNotes>(sql: @"SELECT ID, NOTES, CREATED_BY_FULLNAME, CREATED FROM PROJ_TASK_NOTES ptn WHERE ptn.PROJ_ID=:PROJ_ID AND ptn.TASK_ID=:TASK_ID AND ptn.IS_DELETED='0' ORDER BY CREATED DESC", new { PROJ_ID = projId, TASK_ID = taskId });
        }


        #region "Task Management"

        public async Task<IEnumerable<csGridLists1>> GetMainGridLists_TaskOwner(string userid)
        {
            using (IDbConnection connection = GetConnectionPMSStatic())
                return await connection.QueryAsync<csGridLists1>(sql: @"SELECT a.ID, a.PROJECT_TYPE_ID, b.TYPE_NAME AS PROJECT_TYPE, a.PROJECT_NAME, ps.STATUS FROM PROJECTS a LEFT JOIN PROJ_TYPE b ON b.ID = a.PROJECT_TYPE_ID LEFT JOIN PROJ_STATUS ps ON ps.ID = a.STATUS LEFT JOIN PROJ_TASK_OWNERS pto ON pto.PROJ_ID = a.ID WHERE pto.USER_ID=:USER_ID AND pto.IS_DELETED='0' GROUP BY a.ID, a.PROJECT_TYPE_ID, b.TYPE_NAME, a.PROJECT_NAME, ps.STATUS", new { USER_ID = userid });
        }


        #endregion

        #region "Task Viewer"

        public async Task<IEnumerable<csGridTV1>> GetMainGridLists_TV1()
        {
            using (IDbConnection connection = GetConnectionPMSStatic())
                return await connection.QueryAsync<csGridTV1>(sql: @"SELECT pt.ID, pt.DATE_TO, pt.TASK_NAME, pt.PROJ_ID, p.PROJECT_NAME, a.TYPE_NAME, b.STEP_NAME, c.STATUS, pt.TASK_STATUS_ID  FROM PROJ_TASKS pt LEFT JOIN PROJECTS p ON(pt.PROJ_ID = p.ID) LEFT JOIN PROJ_TYPE a ON(pt.PROJ_TYPE_ID = a.ID) LEFT JOIN PROJ_TYPE_STEPS b ON (pt.PROJ_TYPE_STEP_ID = b.ID) LEFT JOIN TASK_STATUS c ON (pt.TASK_STATUS_ID = c.ID) WHERE pt.TASK_STATUS_ID NOT IN ('4','6') AND pt.DATE_TO >= trunc(sysdate) ORDER BY DATE_TO ASC");
        }

        #endregion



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
            using (var connection = GetConnectionPMSStatic())
            {
                var tempResult = connection.ExecuteScalar(query);
                return Convert.ToString(tempResult);
            }
        }
    }
}