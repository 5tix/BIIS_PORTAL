using System;

namespace BIIS_PORTAL.bi_ims.Models
{
    public class Issuances
    {
        public string ID { get; set; }
        public string REFERENCE_NO { get; set; }
        public string TITLE { get; set; }
        public string DOCUMENT_TYPE { get; set; }
        public DateTime? DATE_EFFECTIVITY { get; set; }
        public byte[] ATTACHMENT_FILE { get; set; }
        public string ATTACHMENT_FILE_NAME { get; set; }
        public string ATTACHMENT_FILE_TYPE { get; set; }
        public string STATUS { get; set; }
        public string CREATED_BY { get; set; }
        public string USER_ID { get; set; }
        public DateTime? DATE_CREATED { get; set; }
        public byte? IS_DELETED { get; set; }
        public int? LOCKFIELD_VER { get; set; }
        public string UPDATED_BY { get; set; }
        public DateTime? UPDATED_AT { get; set; }
        public string DELETED_BY { get; set; }
        public DateTime? DELETED_AT { get; set; }
    }
}