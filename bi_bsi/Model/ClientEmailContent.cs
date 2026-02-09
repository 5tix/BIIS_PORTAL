using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class ClientEmailContent
    {

        public string ClientEmail { get; set; }
        public string EmailContent { get; set; }
        public string ClientName { get; set; }
        public byte[] File { get; set; }
        public string File_Type { get; set; }
        public string FileName{
            get { return $"Attachment{File_Type}"; }
        }
        public string FileType {
            get { return ApplicationType(File_Type); }
        }
        public string ApplicationType(string FileType) {

            FileType = FileType == ".jpeg" ? "application/jpeg" :
                FileType == ".pdf" ? "application/pdf" :
                FileType == ".doc" ? "application/doc" : null;

            return FileType;
        }


    }
}