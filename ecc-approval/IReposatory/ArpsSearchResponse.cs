using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.ecc_approval.IReposatory
{
    public class ArpsSearchResponse
    {
        public string Id { get; set; }
        public string SSRN { get; set; }
        public string FullName { get; set; }
        public string LastName { get; set; }
        public string FirstName { get; set; }
        public string MiddleName { get; set; }
        public string Suffix { get; set; }
        public DateTime BirthDate { get; set; }
        public string Sex { get; set; }
        public string Citizenship { get; set; }
        public string CivilStatus { get; set; }
        public string VisaStatus { get; set; }

    }
}