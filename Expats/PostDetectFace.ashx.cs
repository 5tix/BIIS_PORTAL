using BIIS_PORTAL.Biometrics;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.Expats
{
    /// <summary>
    /// Summary description for PostDetectFace
    /// </summary>
    public class PostDetectFace : IHttpHandler
    {

        public void ProcessRequest(HttpContext context)
        {
            var defaultResult = JsonConvert.SerializeObject(new List<byte[]>());

            if (String.IsNullOrEmpty(context.Request["photo"]))
            {
                context.Response.ContentType = "text/json";
                context.Response.Write(defaultResult);
                return;
            }

            try
            {
                var photo = context.Request["photo"];
                var base64 = photo.Remove(0, 22);
                var b = Convert.FromBase64String(base64);

                var res = LuxandModules.DetectFace(LuxandModules.ConvertToBitmap(b));

                var json = JsonConvert.SerializeObject(res.Select(s => Convert.ToBase64String(s.Image)));
                context.Response.ContentType = "text/json";
                context.Response.Write(json);
            }
            catch (Exception ex)
            {
                context.Response.ContentType = "text/json";
                context.Response.Write(defaultResult);
            }
        }

        public bool IsReusable
        {
            get
            {
                return false;
            }
        }
    }
}