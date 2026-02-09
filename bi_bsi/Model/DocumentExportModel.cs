using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using Exportable.Attribute;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class DocumentExportModel
    {
        //[Exportable(1, "Firstname", Exportable.Models.FieldValueType.Text)]
        //public string FIRST_NAME { get; set; }

        //[Exportable(2, "MiddleName", Exportable.Models.FieldValueType.Text)]
        //public string MIDDLE_NAME { get; set; }

        //[Exportable(3, "LastName", Exportable.Models.FieldValueType.Text)]
        //public string LAST_NAME { get; set; }

        [Exportable(1, "Fullname", Exportable.Models.FieldValueType.Text)]
        public string FULLNAME { get; set; }
        [Exportable(2, "Birthplace", Exportable.Models.FieldValueType.Text)]
        public string BIRTH_PLACE { get; set; }
        [Exportable(4, "BirthDate", Exportable.Models.FieldValueType.Text)]
        public string DOB { get; set; }
        [Exportable(5, "Passport No", Exportable.Models.FieldValueType.Text)]
        public string PASSPORT_NO { get; set; }
        [Exportable(6, "Gender", Exportable.Models.FieldValueType.Text)]
        public string GENDER { get; set; }
        [Exportable(7, "Citizenship", Exportable.Models.FieldValueType.Text)]
        public string COUNTRY_NAME { get; set; }
        [Exportable(8, "Docket Number", Exportable.Models.FieldValueType.Text)]
        public string DOCKET_NO { get; set; }
        [Exportable(9, "CRR Number", Exportable.Models.FieldValueType.Text)]
        public string CRR_NO { get; set; }
        [Exportable(10, "Date of Petition", Exportable.Models.FieldValueType.Text)]
        public string DATE_CREATED { get; set; }
        [Exportable(11, "Receipt No. 1", Exportable.Models.FieldValueType.Text)]
        public string ORMISC { get; set; }
        [Exportable(12, "Receipt No. 2", Exportable.Models.FieldValueType.Text)]
        public string OREXPR { get; set; }
        [Exportable(11, "Date of Payment", Exportable.Models.FieldValueType.Text)]
        public string ORDATE { get; set; }
        [Exportable(13, "Proof of Natural Born", Exportable.Models.FieldValueType.Text)]
        public string PROOF_OF_NATURAL_BORN { get; set; }
        [Exportable(14, "Document Number", Exportable.Models.FieldValueType.Text)]
        public string DOCUMENT_NUMBER { get; set; }
        [Exportable(15, "Issuing Authority of Natural Born Document", Exportable.Models.FieldValueType.Text)]
        public string NATURAL_BORN_ISSUING_AUTHORITY { get; set; }
        [Exportable(16, "Father`s Name", Exportable.Models.FieldValueType.Text)]
        public string FATHER_NAME { get; set; }
        [Exportable(17, "Mother`s Name", Exportable.Models.FieldValueType.Text)]
        public string MOTHER_NAME { get; set; }
        [Exportable(18, "Father`s Citizenship", Exportable.Models.FieldValueType.Text)]
        public string FATHERS { get; set; }
        [Exportable(19, "Mother`s Citizenship", Exportable.Models.FieldValueType.Text)]
        public string MOTHERS { get; set; }
        [Exportable(20, "1935/ 1973/ 1987 Constitution", Exportable.Models.FieldValueType.Text)]
        public string CONSTITUTION { get; set; }
        [Exportable(21, "Date of Acquisition", Exportable.Models.FieldValueType.Text)]
        public string ACQUISITION { get; set; }
        [Exportable(22, "Acquired Citizenship", Exportable.Models.FieldValueType.Text)]
        public string ACQUIRED_CITIZENSHIP { get; set; }
        [Exportable(23, "Naturalization Document", Exportable.Models.FieldValueType.Text)]
        public string NATURALIZATION { get; set; }
        [Exportable(24, "Naturalization Document Number", Exportable.Models.FieldValueType.Text)]
        public string NATURAL_DOCUMENT_NUMBER { get; set; }
        [Exportable(25, "Issuing Authority of Naturalization Document", Exportable.Models.FieldValueType.Text)]
        public string ISSUING_AUTHORITY { get; set; }
        [Exportable(26, "Passport Issuing Authority", Exportable.Models.FieldValueType.Text)]
        public string FOREIGN_PASSPORT_ISSUING_AUTHORITY{ get; set; }
        [Exportable(27, "Foreign Passport No.", Exportable.Models.FieldValueType.Text)]
        public string FOREIGN_PASSPORT_NO { get; set; }
        [Exportable(28, "Foreign Passport Validity", Exportable.Models.FieldValueType.Text)]
        public string FOREIGN_PASSPORT_VALIDITY { get; set; }
        [Exportable(29, "Re-Acquired / Retained", Exportable.Models.FieldValueType.Text)]
        public string RETAINED { get; set; }
        [Exportable(30, "Acr Number", Exportable.Models.FieldValueType.Text)]
        public string ACR { get; set; }

    }
}