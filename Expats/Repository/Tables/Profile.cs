using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.Expats.Repository.Tables
{
    public class Profile
    {

        public string FullName { get; set; }

        public string SearchName { get; set; }

        public string LocationCode { get; set; }

        public string Id { get; set; }

        public string SSRN { get; set; }

        public string LastName { get; set; }

        public string FirstName { get; set; }

        public string MiddleName { get; set; }

        public string Suffix { get; set; }

        public DateTime BirthDate { get; set; }

        public string Sex { get; set; }

        public string Citizenship { get; set; }

        public string CivilStatus { get; set; }

        public string MobileNumber { get; set; }

        public string EMail { get; set; }

        public string BloodType { get; set; }

        public int Weight { get; set; }

        public int Height { get; set; }

        public string HairColor { get; set; }

        public string EyeColor { get; set; }

        public string Race { get; set; }

        public string Complexion { get; set; }

        public string BodyBuild { get; set; }

        public string BodyMarks { get; set; }

        public string LanguageSpoken { get; set; }

        public string Others { get; set; }

        public string VisaStatus { get; set; }

        public string ModifiedBy { get; set; }

        public DateTime Modified { get; set; }

        public string CreatedById { get; set; }

        public string CreatedBy { get; set; }

        public DateTime Created { get; set; }

        public int OptimisticLockField { get; set; }

        public int GCRecord { get; set; }

        public string SSRNTemp { get; set; }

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