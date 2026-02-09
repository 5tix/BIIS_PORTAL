using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using Luxand;
namespace BIIS_PORTAL.LuxandModules
{
    public class Module1
    {
       public static IEnumerable<FaceTemplate> DetectFace(System.Drawing.Image imgSource)
        {

            var list = new List<FaceTemplate>();


            var cImage = new FSDK.CImage(imgSource);
            FSDK.SetFaceDetectionParameters(true, true, 500);
            FSDK.SetFaceDetectionThreshold(5);

            var TfacePosition = cImage.DetectMultipleFaces();

            if (TfacePosition.Count() > 0)
            {
                for (int i = 0; i < TfacePosition.Count(); i++)
                {
                    int left = TfacePosition[i].xc - (int)(TfacePosition[i].w * 0.6);
                    int top = TfacePosition[i].yc - (int)(TfacePosition[i].w * 0.5);
                    int w = (int)(TfacePosition[i].w * 1.2);

                    var croppped = cImage.CopyRect(left, top, w + left, w + top);

                    FSDK.GetFaceTemplateInRegion(cImage.ImageHandle, ref TfacePosition[i], out byte[] template);

                    list.Add(new FaceTemplate()
                    {
                        Template = template,
                        Image = ImageToByteArray(croppped.ToCLRImage()),

                    });
                }
            }

            return list;


        }

       public static float MatchFace(byte[] tmp1, byte[] tmp2)
        {
            float similarity = 0;
            FSDK.MatchFaces(ref tmp1, ref tmp2, ref similarity);

            return similarity;
        }

        public class FaceTemplate
        {
            public byte[] Template { get; set; }

            public byte[] Image { get; set; }
        }

        static byte[] ImageToByteArray(System.Drawing.Image img)
        {
            var ms = new System.IO.MemoryStream();
            img.Save(ms, System.Drawing.Imaging.ImageFormat.Jpeg);
            return ms.ToArray();
        }

    }
}