using iTextSharp.text.pdf;
using System.Collections.Generic;
using System.IO;

namespace BIIS_PORTAL.bi_ims.Helpers
{
    public class GlobalHelper
    {
        public static byte[] CombineByteArrays(byte[] first, byte[] second)
        {
            var files = new List<byte[]> { first, second };
            using (var ms = new MemoryStream())
            {
                using (var doc = new iTextSharp.text.Document())
                {
                    using (var copy = new PdfSmartCopy(doc, ms))
                    {
                        doc.Open();
                        foreach (var file in files)
                        {
                            using (var reader = new PdfReader(file))
                            {
                                PdfReader.unethicalreading = true;
                                copy.AddDocument(reader);
                            }
                        }
                    }
                }
                return ms.ToArray();
            }
        }

        
    }
}