using DPUruNet;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.Biometrics
{
    public class DigitalPersonaModules
    {

        public static DataResult<Fmd> ExtractFeatures(byte[] rawImage)
        {

            return FeatureExtraction.CreateFmdFromRaw(rawImage, 0, 3407615, 357, 392, 500, DPUruNet.Constants.Formats.Fmd.ANSI);
        }

        public static IEnumerable<Fmd> GenerateTenFingerFmd(IEnumerable<byte[]> rawTenFmds, Constants.Formats.Fmd formatIn, Constants.Formats.Fmd formatOut)
        {
            var result = new List<Fmd>();

            foreach(var raw in rawTenFmds)
            {
                var impRes = ImportRawFmd(raw, formatIn, formatOut);

                if(impRes.ResultCode == Constants.ResultCode.DP_SUCCESS)
                {
                    result.Add(impRes.Data);
                }
                else
                {
                    result.Add(null);
                }

            }
            return result;
        }


        public static DataResult<Fmd> ImportRawFmd(byte[] rawFmd, Constants.Formats.Fmd formatIn, Constants.Formats.Fmd formatOut)
        {
            return Importer.ImportFmd(rawFmd, formatIn, formatOut);
        }

        public static CompareResult Compare(Fmd fmd1, Fmd fmd2, int fmd1Index = 0, int fmd2Index = 0)
        {
            return Comparison.Compare(fmd1, fmd1Index, fmd2, fmd2Index);
        }

    }
}