using BIIS_PORTAL.Biometrics;
using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.IntelDivision.OutOnBail
{
    public partial class biometric_identification : System.Web.UI.Page
    {

        public string FingerTmp { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetNoStore();

        }

        protected void gridFingerIdentification_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {

            var fingerTmp = Request.QueryString["finger"];

            FingerTmp = HttpUtility.UrlEncode(fingerTmp);

            if (string.IsNullOrEmpty(fingerTmp))
            {
                return;
            }


            var sql = "SELECT INTEL_REPORTING.ID, INTEL_REPORTING.PROFILE_ID, \"Profile\".\"FullName\", \"Profile\".\"Alias\", \"ProfileFingerprint\".F1T, \"ProfileFingerprint\".F2T, \"ProfileFingerprint\".F3T, \"ProfileFingerprint\".F4T, \"ProfileFingerprint\".F5T, \"ProfileFingerprint\".F6T, \"ProfileFingerprint\".F7T, \"ProfileFingerprint\".F8T, \"ProfileFingerprint\".F9T, \"ProfileFingerprint\".F10T FROM \"ProfileFingerprint\" INNER JOIN \"Profile\" ON \"ProfileFingerprint\".\"ProfileId\" = \"Profile\".\"ProfileId\" INNER JOIN INTEL_REPORTING ON INTEL_REPORTING.PROFILE_ID = \"Profile\".\"ProfileId\" WHERE INTEL_REPORTING.STATUS = 'ACTIVE'";

            var ds = new List<FingerprintIdentificationResult>();

            using (var connection = new OracleConnection(ConfigurationManager.ConnectionStrings["CONN_INTEL_DIV"].ConnectionString))
            {


                using (var dr = connection.ExecuteReader(sql))
                {
                    while (dr.Read())
                    {

                        var parser = dr.GetRowParser<FingerprintIdentificationResult>();
                        var fingerData = parser(dr);

                        fingerData.Identify(fingerTmp, DPUruNet.Constants.Formats.Fmd.ISO, DPUruNet.Constants.Formats.Fmd.ISO);


                        if (fingerData.IsAnyMatched)
                        {
                            ds.Add(fingerData);
                        }
                    }
                }
            }


            gridFingerIdentification.DataSource = ds;
            gridFingerIdentification.DataBind();
        }

        protected void gridFingerIdentification_HtmlRowPrepared(object sender, DevExpress.Web.ASPxGridViewTableRowEventArgs e)
        {

        }

        protected void gridFingerIdentification_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {
            var cols = new string[] { "F1TMatched", "F2TMatched", "F3TMatched", "F4TMatched", "F5TMatched", "F6TMatched", "F7TMatched", "F8TMatched", "F9TMatched", "F10TMatched", };

            if(cols.Contains(e.DataColumn.FieldName))
            {
                var val = Convert.ToString(e.CellValue);


                if (val.ToLower() == "true")
                {
                    e.Cell.CssClass = "green";
                }
            }
            
           
        }
    }


    public class FingerprintIdentificationResult
    {
        public string ID { get; set; }
        public string PROFILE_ID { get; set; }
        public string FullName { get; set; }
        public string Alias { get; set; }

        public byte[] F1 { get; set; }
        public byte[] F2 { get; set; }
        public byte[] F3 { get; set; }
        public byte[] F4 { get; set; }
        public byte[] F5 { get; set; }
        public byte[] F6 { get; set; }
        public byte[] F7 { get; set; }
        public byte[] F8 { get; set; }
        public byte[] F9 { get; set; }
        public byte[] F10 { get; set; }

        public byte[] F1T { get; set; }
        public byte[] F2T { get; set; }
        public byte[] F3T { get; set; }
        public byte[] F4T { get; set; }
        public byte[] F5T { get; set; }
        public byte[] F6T { get; set; }
        public byte[] F7T { get; set; }
        public byte[] F8T { get; set; }
        public byte[] F9T { get; set; }
        public byte[] F10T { get; set; }


        public float F1TScore { get; private set; }
        public float F2TScore { get; private set; }
        public float F3TScore { get; private set; }
        public float F4TScore { get; private set; }
        public float F5TScore { get; private set; }
        public float F6TScore { get; private set; }
        public float F7TScore { get; private set; }
        public float F8TScore { get; private set; }
        public float F9TScore { get; private set; }
        public float F10TScore { get; private set; }


        public bool F1TMatched { get; private set; }
        public bool F2TMatched { get; private set; }
        public bool F3TMatched { get; private set; }
        public bool F4TMatched { get; private set; }
        public bool F5TMatched { get; private set; }
        public bool F6TMatched { get; private set; }
        public bool F7TMatched { get; private set; }
        public bool F8TMatched { get; private set; }
        public bool F9TMatched { get; private set; }
        public bool F10TMatched { get; private set; }

        public bool IsAnyMatched { get; private set; }

        public List<HitFingers> HitFingersResult { get; private set; } = new List<HitFingers>();

        public void Identify(string querystring, DPUruNet.Constants.Formats.Fmd formatIn, DPUruNet.Constants.Formats.Fmd formatOut)
        {


            var raw = Convert.FromBase64String(querystring);

            var importResult = DigitalPersonaModules.ImportRawFmd(raw, formatIn, formatOut);

            if (importResult.ResultCode == DPUruNet.Constants.ResultCode.DP_SUCCESS)
            {

                var rawFromDb = GetRawTenFingers();


                var fmds = DigitalPersonaModules.GenerateTenFingerFmd(rawFromDb, DPUruNet.Constants.Formats.Fmd.ISO, DPUruNet.Constants.Formats.Fmd.ISO);
                var count = fmds.Count();

                int PROBABILITY_ONE = 0x7fffffff;

                for (int i = 0; i < count; i++)
                {

                    var fmdDb = fmds.ElementAt(i);

                    if (fmdDb != null)
                    {
                        var compRes = DigitalPersonaModules.Compare(importResult.Data, fmds.ElementAt(i));


                        if (compRes.ResultCode == DPUruNet.Constants.ResultCode.DP_SUCCESS)
                        {
                            bool isMatched = compRes.Score < (PROBABILITY_ONE / 100000);

                            if (isMatched)
                            {
                                IsAnyMatched = true;

                                HitFingersResult.Add(new HitFingers() { Index = i, Score = compRes.Score, Image = GetFingerImage(i) });

                            }

                            if (i == 0)
                            {
                                F1TScore = compRes.Score;
                                F1TMatched = isMatched;
                            }
                            else if (i == 1)
                            {
                                F2TScore = compRes.Score;
                                F2TMatched = isMatched;
                            }
                            else if (i == 2)
                            {
                                F3TScore = compRes.Score;
                                F3TMatched = isMatched;
                            }
                            else if (i == 3)
                            {
                                F4TScore = compRes.Score;
                                F4TMatched = isMatched;
                            }
                            else if (i == 4)
                            {
                                F5TScore = compRes.Score;
                                F5TMatched = isMatched;
                            }
                            else if (i == 5)
                            {
                                F6TScore = compRes.Score;
                                F6TMatched = isMatched;
                            }
                            else if (i == 6)
                            {
                                F7TScore = compRes.Score;
                                F7TMatched = isMatched;
                            }
                            else if (i == 7)
                            {
                                F8TScore = compRes.Score;
                                F8TMatched = isMatched;
                            }
                            else if (i == 8)
                            {
                                F9TScore = compRes.Score;
                                F9TMatched = isMatched;
                            }
                            else if (i == 9)
                            {
                                F10TScore = compRes.Score;
                                F10TMatched = isMatched;
                            }
                        }
                    }





                }


            }

        }

        IEnumerable<byte[]> GetRawTenFingers()
        {
            return new List<byte[]>() { F1T, F2T, F3T, F4T, F5T, F6T, F7T, F8T, F9T, F10T, };
        }

        public byte[] GetFingerImage(int index)
        {
            switch (index)
            {
                case 0:
                    return F1;
                    break;
                case 1:
                    return F2;
                    break;
                case 2:
                    return F3;
                    break;
                case 3:
                    return F4;
                    break;
                case 4:
                    return F5;
                    break;
                case 5:
                    return F6;
                    break;
                case 6:
                    return F7;
                    break;
                case 7:
                    return F8;
                    break;
                case 8:
                    return F9;
                    break;
                case 9:
                    return F10;
                    break;
                default:
                    return null;
                    break;
            }
        }

        public class HitFingers
        {
            public int Index { get; set; }
            public float Score { get; set; }
            public byte[] Image { get; set; }

        }

    }

}