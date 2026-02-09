using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.arp.reports
{



    public class Profile
    {
        public string FullName { get; set; }
        public string SearchName { get; set; }
        public string LocationCode { get; set; }

        public string Location { get; set; }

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
        public string Weight { get; set; }
        public string Height { get; set; }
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
        public string Modified { get; set; }
        public string CreatedById { get; set; }
        public string CreatedBy { get; set; }
        public DateTime Created { get; set; }
        public int OptimisticLockField { get; set; }
        public int GCRecord { get; set; }
        public string SSRNTemp { get; set; }
        public string CQ_SEARCH { get; set; }
    }


    public class ProfileFaceImage
    {
        public string ProfileId { get; set; }
        public byte[] Face { get; set; }
        public string ModifiedBy { get; set; }
        public DateTime Modified { get; set; }
        public DateTime Created { get; set; }
        public int OptimisticLockField { get; set; }
        public int GCRecord { get; set; }
    }



    public class ProfileFingerprintRecog
    {
        public string MatchedScore { get; set; }
        public string ProfileId { get; set; }
        public byte[] F1 { get; set; }
        public byte[] F2 { get; set; }
        public byte[] F3 { get; set; }
        public byte[] F4 { get; set; }
        public byte[] F5 { get; set; }
        public byte[] F6 { get; set; }
        public byte[] F7 { get; set; }
        public byte[] F8 { get; set; }
        public byte[] F9 { get; set; }
        public byte[] F10 { get; set; }
        public byte[] F1T { get; set; }
        public byte[] F2T { get; set; }
        public byte[] F3T { get; set; }
        public byte[] F4T { get; set; }
        public byte[] F5T { get; set; }
        public byte[] F6T { get; set; }
        public byte[] F7T { get; set; }
        public byte[] F8T { get; set; }
        public byte[] F9T { get; set; }
        public byte[] F10T { get; set; }
        public string ModifiedBy { get; set; }
        public DateTime Modified { get; set; }
        public DateTime Created { get; set; }
        public int OptimisticLockField { get; set; }
        public int GCRecord { get; set; }


        public IEnumerable<byte[]> GetFingerprints()
        {
            var l = new List<byte[]>();

            l.Add(F1);
            l.Add(F2);
            l.Add(F3);
            l.Add(F4);
            l.Add(F5);
            l.Add(F6);
            l.Add(F7);
            l.Add(F8);
            l.Add(F9);
            l.Add(F10);

            return l;
        }
    }




    public class ProfilePHAddress
    {
        public string Id { get; set; }
        public string ProfileId { get; set; }
        public string Region { get; set; } = "";
        public string Province { get; set; } = "";
        public string City { get; set; } = "";

        public string Barangay { get; set; } = "";
        public string Address { get; set; } = "";
        public string ModifiedBy { get; set; }
        public DateTime Modified { get; set; }
        public DateTime Created { get; set; }
        public int OptimisticLockField { get; set; }
        public int GCRecord { get; set; }
    }



    public class ProfilePassport
    {
        public string FullName { get; set; }
        public string SearchName { get; set; }
        public string Id { get; set; }
        public string ProfileId { get; set; }
        public string LastName { get; set; }
        public string FirstName { get; set; }
        public string MiddleName { get; set; }
        public DateTime BirthDate { get; set; }
        public string Citizenship { get; set; }
        public string Sex { get; set; }
        public string PassportNo { get; set; }
        public string IssuedAt { get; set; }
        public DateTime Expiry { get; set; }
        public string Mrz { get; set; }
        public byte[] BioPage { get; set; }
        public byte[] RFImage { get; set; }
        public string ModifiedBy { get; set; }
        public DateTime Modified { get; set; }
        public DateTime Created { get; set; }
        public int OptimisticLockField { get; set; }
        public int GCRecord { get; set; }
    }



    public class ProfileSignature
    {
        public string ProfileId { get; set; }
        public byte[] Signature { get; set; }
        public string ModifiedBy { get; set; }
        public DateTime Modified { get; set; }
        public DateTime Created { get; set; }
        public int OptimisticLockField { get; set; }
        public int GCRecord { get; set; }
    }


    public class ProfileDetailsPrinting1
    {
        public Profile Profile { get; set; }

        public ProfileFaceImage FaceImage { get; set; }

        public ProfilePHAddress PHAddress { get; set; }

        public ProfileFingerprintRecog Fingerprints { get; set; }

        public ProfilePassport Passport { get; set; }

        public ProfileSignature Signature { get; set; }
    }


    

    public class V_LocationCode
    {
        public string LocationCode { get; set; }
        public string LocationName { get; set; }
    }

}