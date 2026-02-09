using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class FolderModel
    {
        public string ID { get; set; }
        public string FOLDER_NAME { get; set; }
        public string REMARKS { get; set; }
        public string UP_UID { get; set; }
        public string UP_NAME { get; set; }
        public DateTime UP_DATE { get; set; }
    }

    public class FileModel {
        public string ID { get; set; }
        public string FOLDER_ID { get; set; }
        public string FILE_NAME { get; set; }
        public string REMARKS { get; set; }
        public string FILE_TYPE { get; set; }
        public byte[] FILE_BLOB { get; set; }
        public string UP_UID { get; set; }
        public string UP_NAME { get; set; }
        public DateTime UP_DATE { get; set; }
    }

}