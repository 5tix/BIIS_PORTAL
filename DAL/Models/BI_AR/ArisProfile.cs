using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.DAL.Models.BI_AR
{
    [Table("ARIS_PROFILE")]
    public class ArisProfile
    {
        [Key]
        [Column("ID")]
        public string ID { get; set; }

        [Column("REG_ID")]
        public string REG_ID { get; set; }

        [Column("VISA_TYPE")]
        public string VISA_TYPE { get; set; }

        [Column("LAST_NAME")]
        public string LAST_NAME { get; set; }

        [Column("FIRST_NAME")]
        public string FIRST_NAME { get; set; }

        [Column("MIDDLE_NAME")]
        public string MIDDLE_NAME { get; set; }

        [Column("OTHER_NAME")]
        public string OTHER_NAME { get; set; }

        [Column("DOB")]
        public DateTime DOB { get; set; }

        [Column("GENDER")]
        public string GENDER { get; set; }

        [Column("CIVIL_STATUS")]
        public string CIVIL_STATUS { get; set; }

        [Column("COUNTRY_CITIZENSHIP")]
        public string COUNTRY_CITIZENSHIP { get; set; }


        public void ToUpper()
        {
            ID = ID.ToUpper();
            REG_ID = REG_ID.ToUpper();
            VISA_TYPE = VISA_TYPE.ToUpper();
            LAST_NAME = LAST_NAME.ToUpper();
            FIRST_NAME = FIRST_NAME.ToUpper();
            MIDDLE_NAME = MIDDLE_NAME.ToUpper();
            OTHER_NAME = OTHER_NAME.ToUpper();
            GENDER = GENDER.ToUpper();
            CIVIL_STATUS = CIVIL_STATUS.ToUpper();
            COUNTRY_CITIZENSHIP = COUNTRY_CITIZENSHIP.ToUpper();
        }
    }

}