using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.DAL.Models.BI_ARP
{
    [Table("Profile")]
    public class Profile
    {
        [Column("FullName")]
        public string FullName { get; set; }

        [Column("SearchName")]
        public string SearchName { get; set; }

        [Column("LocationCode")]
        public string LocationCode { get; set; }

        [Key]
        [Column("Id")]
        public string Id { get; set; }

        [Column("SSRN")]
        public string SSRN { get; set; }

        [Column("LastName")]
        public string LastName { get; set; }

        [Column("FirstName")]
        public string FirstName { get; set; }

        [Column("MiddleName")]
        public string MiddleName { get; set; }

        [Column("Suffix")]
        public string Suffix { get; set; }

        [Column("BirthDate")]
        public DateTime BirthDate { get; set; }

        [Column("Sex")]
        public string Sex { get; set; }

        [Column("Citizenship")]
        public string Citizenship { get; set; }

        [Column("CivilStatus")]
        public string CivilStatus { get; set; }

        [Column("MobileNumber")]
        public string MobileNumber { get; set; }

        [Column("EMail")]
        public string EMail { get; set; }

        [Column("BloodType")]
        public string BloodType { get; set; }

        [Column("Weight")]
        public int Weight { get; set; }

        [Column("Height")]
        public int Height { get; set; }

        [Column("HairColor")]
        public string HairColor { get; set; }

        [Column("EyeColor")]
        public string EyeColor { get; set; }

        [Column("Race")]
        public string Race { get; set; }

        [Column("Complexion")]
        public string Complexion { get; set; }

        [Column("BodyBuild")]
        public string BodyBuild { get; set; }

        [Column("BodyMarks")]
        public string BodyMarks { get; set; }

        [Column("LanguageSpoken")]
        public string LanguageSpoken { get; set; }

        [Column("Others")]
        public string Others { get; set; }

        [Column("VisaStatus")]
        public string VisaStatus { get; set; }

        [Column("ModifiedBy")]
        public string ModifiedBy { get; set; }

        [Column("Modified")]
        public DateTime Modified { get; set; }

        [Column("CreatedById")]
        public string CreatedById { get; set; }

        [Column("CreatedBy")]
        public string CreatedBy { get; set; }

        [Column("Created")]
        public DateTime Created { get; set; }

        [Column("OptimisticLockField")]
        public int OptimisticLockField { get; set; }

        [Column("GCRecord")]
        public int GCRecord { get; set; }

        [Column("SSRNTemp")]
        public string SSRNTemp { get; set; }

        [Column("CQ_SEARCH")]
        public string CQ_SEARCH { get; set; }


        public void ToUpper()
        {
            FullName = FullName.ToUpper();
            SearchName = SearchName.ToUpper();
            LocationCode = LocationCode.ToUpper();
            SSRN = SSRN.ToUpper();
            LastName = LastName.ToUpper();
            FirstName = FirstName.ToUpper();
            MiddleName = MiddleName.ToUpper();
            Suffix = Suffix.ToUpper();
            Sex = Sex.ToUpper();
            Citizenship = Citizenship.ToUpper();
            CivilStatus = CivilStatus.ToUpper();
            MobileNumber = MobileNumber.ToUpper();
            EMail = EMail.ToUpper();
            BloodType = BloodType.ToUpper();
            HairColor = HairColor.ToUpper();
            EyeColor = EyeColor.ToUpper();
            Race = Race.ToUpper();
            Complexion = Complexion.ToUpper();
            BodyBuild = BodyBuild.ToUpper();
            BodyMarks = BodyMarks.ToUpper();
            LanguageSpoken = LanguageSpoken.ToUpper();
            Others = Others.ToUpper();
            VisaStatus = VisaStatus.ToUpper();
            ModifiedBy = ModifiedBy.ToUpper();
            CreatedById = CreatedById.ToUpper();
            CreatedBy = CreatedBy.ToUpper();
            SSRNTemp = SSRNTemp.ToUpper();
            CQ_SEARCH = CQ_SEARCH.ToUpper();
        }
    }
}