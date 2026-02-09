using BIIS_PORTAL.Biometrics;
using DPUruNet;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.IntelDivision.Table
{
    public class ProfileFingerprint
    {


        public string UpByUserId { get; set; }

        public DateTime UpByDate { get; set; }

        public DateTime DateCreated { get; set; }

        public int OptimisticLockField { get; set; }

        public int GCRecord { get; set; }

        public string ProfileId { get; set; }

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

        //public List<byte[]> FingersTemplates
        //{
        //    get
        //    {
        //        var list = new List<byte[]>();

        //        list.Add(F1T);
        //        list.Add(F2T);
        //        list.Add(F3T);
        //        list.Add(F4T);
        //        list.Add(F5T);
        //        list.Add(F6T);
        //        list.Add(F7T);
        //        list.Add(F8T);
        //        list.Add(F9T);
        //        list.Add(F10T);


        //        return list;
        //    }
        //}

        //public IEnumerable<CompareResult> Compare(Fmd fmd1)
        //{
        //    int PROBABILITY_ONE = 0x7fffffff;

        //    var fmds = new List<Fmd>();
        //    var fingerIds = new List<int>();


        //    for (int i = 0; i < FingersTemplates.Count(); i++)
        //    {
        //        if (FingersTemplates[i] == null)
        //        {
        //            continue;
        //        }

        //        try
        //        {

        //            var fmd = GetFmd(FingersTemplates[i]);
        //            if (fmd != null)
        //            {
        //                fmds.Add(fmd);
        //                fingerIds.Add(i);
        //            }
        //        }
        //        catch (Exception ex)
        //        {

        //        }
        //    }

        //    var result = new List<CompareResult>();

        //    for (int i = 0; i < fmds.Count; i++)
        //    {
        //        try
        //        {
        //            var cResult = Compare(fmd1, fmds[i], fingerIds[i]);
        //            if (cResult != null)
        //            {
        //                result.Add(cResult);
        //            }
        //        }
        //        catch (Exception)
        //        {

        //        }
        //    }

        //    return result;

        //}


        //Fmd GetFmd(byte[] fingerRaw)
        //{
        //    var dataResult = Biometrics.DigitalPersonaModules.ImportRawFmd(fingerRaw, Constants.Formats.Fmd.ISO, Constants.Formats.Fmd.ISO);
        //    if (dataResult.ResultCode == DPUruNet.Constants.ResultCode.DP_SUCCESS)
        //    {
        //        // YEHEY
        //        return dataResult.Data;
        //    }

        //    return null;
        //}

        //CompareResult Compare(Fmd fmd1, Fmd fmd2, int rowNum)
        //{
        //    var compareResult = Biometrics.DigitalPersonaModules.Compare(fmd1, fmd2);
        //    if (compareResult.ResultCode == Constants.ResultCode.DP_SUCCESS)
        //    {
        //        return new CompareResult(rowNum, compareResult.Score);
        //    }

        //    return null;
        //}


        public class CompareResult
        {
            private const int PROBABILITY_ONE = 0x7fffffff;

            public CompareResult(int index, int score)
            {
                FingerIndex = index;
                Score = score;
            }

            public int FingerIndex { get; private set; }
            public int Score { get; private set; }

            public bool IsMatch
            {
                get
                {
                    if (Score < (PROBABILITY_ONE / 100000))
                    {
                        return true;
                    }

                    return false;
                }
            }
        }

        public void ToUpper()
        {
            UpByUserId = UpByUserId.ToUpper();
            ProfileId = ProfileId.ToUpper();
        }


        //

        public bool IsAnyMatched { get; private set; }

        public List<HitFingers> HitFingersResult { get; private set; } = new List<HitFingers>();

        public void Identify(string querystring, DPUruNet.Constants.Formats.Fmd formatIn, DPUruNet.Constants.Formats.Fmd formatOut)
        {
            byte[] raw;

            try
            {
                raw = Convert.FromBase64String(querystring);
            }
            catch (Exception)
            {
                return;
            }

         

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

                                HitFingersResult.Add(new HitFingers() { Index = i, Score = compRes.Score, Image = GetFingerImage(i), MatchedTemplate = importResult.Data.Bytes });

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
            public decimal Score { get; set; }
            public byte[] Image { get; set; }
            public byte[] MatchedTemplate { get; set; }
            public string Remarks => $"Matched:index[{Index}]";
        }


    }


}