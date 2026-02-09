using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Unnamed_Click(object sender, EventArgs e)
        {


            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["STUD_TEST"].ConnectionString))
            {
                var sql = "SELECT ID, REFERENCE_NO, GOV_NO, AAFS_NO, SCHOOL_NAME, ACCREDITATION_DATE, REGION, PROVINCE, MUNICIPALITY, BARANGAY, ADDRESS_LINE, ZIP_CODE, SCHOOL_VALIDITY, STATUS, CQ_SEARCH, CREATED_BY, CREATED_AT, UPDATED_BY, UPDATED_AT, DELETED_BY, DELETED_AT FROM STUD_EFORMS_EXISTING_SCH_REG WHERE REFERENCE_NO = 'BI23D1AA69024'";


                var SchoolToEnroll = conn.QueryFirstOrDefault<STUD_EFORMS_EXISTING_SCH_REG>(sql);

                var sql1 = "SELECT ID, SCHOOL_ID, COURSE_NAME, COURSE_DESCRIPTION, ACCREDITATION_TYPE, ACCREDITATION_VALIDITY, APP_TYPE, CREATED_BY, CREATED_AT, UPDATED_BY, UPDATED_AT, DELETED_BY, DELETED_AT FROM STUD_EFORMS_EXIST_SCH_COURSES WHERE SCHOOL_ID = :SCH_ID";

                var CoursesToEnroll = conn.Query<STUD_EFORMS_EXIST_SCH_COURSES>(sql1, new { SCH_ID = SchoolToEnroll.ID });

                // filter selected only
                // get selected

                var selectedId = gridviewCourses.GetSelectedFieldValues("ID").Select(s => Convert.ToString(s));

                // ITO YUNG I ENROLL AT APPROVED
                var selectedCourses = CoursesToEnroll.Where(w => selectedId.Contains(w.ID));

                // ITO YUNG HINDI AT DISAPPROVED
                var unselectedCourses = CoursesToEnroll.Where(w => !selectedId.Contains(w.ID));




                var permanentSchoolId = Guid.NewGuid().ToString("N").ToUpper();

                var newschool = new STUD_SCHOOL_MSTR()
                {
                    ID = permanentSchoolId,
                    SCHOOL_NAME = SchoolToEnroll.SCHOOL_NAME,
                    ADMIN_ID = SchoolToEnroll.CREATED_BY,
                    AAFS_NO = SchoolToEnroll.AAFS_NO,
                };

                var newCourses = new List<STUD_SCHOOL_COURSES_MSTR>();

                foreach(var c in selectedCourses)
                {
                    var course = new STUD_SCHOOL_COURSES_MSTR()
                    {
                        SCHOOL_ID = newschool.ID,
                        ADMIN_ID = newschool.ADMIN_ID,
                        COURSE_NAME = c.COURSE_NAME,
                        COURSE_DESCRIPTION = c.COURSE_DESCRIPTION,
                    };

                    newCourses.Add(course);
                }


                conn.Open();

                using (var trans = conn.BeginTransaction())
                {

                    //SCHOOL MASTER
                    var sqlSchool = "INSERT INTO STUD_SCHOOL_MSTR (ID, ADMIN_ID, AAFS_NO, SCHOOL_NAME) VALUES (:ID, :ADMIN_ID, :AAFS_NO, :SCHOOL_NAME)";

                    conn.Execute(sqlSchool, newschool, transaction: trans);



                    // COURSES MASTER
                    var sqlCourses = "INSERT INTO STUD_SCHOOL_COURSES_MSTR (ADMIN_ID, SCHOOL_ID, COURSE_NAME, COURSE_DESCRIPTION) VALUES (:ADMIN_ID, :SCHOOL_ID, :COURSE_NAME, :COURSE_DESCRIPTION)";

                    conn.Execute(sqlCourses, newCourses, transaction: trans);


                    /// update eforms school
                    /// 
                    var sqlEformsSchool = "UPDATE STUD_EFORMS_EXISTING_SCH_REG SET STATUS = :STATUS WHERE ID = :ID";
                   
                    SchoolToEnroll.STATUS = "APPROVED";
                 
                    conn.Execute(sqlEformsSchool, SchoolToEnroll, transaction: trans);

                    // update eforms courses


                    trans.Commit();
                }



            }



        }
    }


    public class STUD_EFORMS_EXISTING_SCH_REG
    {

        public string ID { get; set; }

        public string REFERENCE_NO { get; set; }

        public string GOV_NO { get; set; }

        public string AAFS_NO { get; set; }

        public string SCHOOL_NAME { get; set; }

        public DateTime ACCREDITATION_DATE { get; set; }

        public string REGION { get; set; }

        public string PROVINCE { get; set; }

        public string MUNICIPALITY { get; set; }

        public string BARANGAY { get; set; }

        public string ADDRESS_LINE { get; set; }

        public string ZIP_CODE { get; set; }

        public DateTime SCHOOL_VALIDITY { get; set; }

        public string STATUS { get; set; }

        public string CQ_SEARCH { get; set; }

        public string CREATED_BY { get; set; }

        public DateTime CREATED_AT { get; set; }

        public string UPDATED_BY { get; set; }

        public DateTime UPDATED_AT { get; set; }

        public string DELETED_BY { get; set; }

        public DateTime DELETED_AT { get; set; }


        public void ToUpper()
        {
            ID = ID.ToUpper();
            REFERENCE_NO = REFERENCE_NO.ToUpper();
            GOV_NO = GOV_NO.ToUpper();
            AAFS_NO = AAFS_NO.ToUpper();
            SCHOOL_NAME = SCHOOL_NAME.ToUpper();
            REGION = REGION.ToUpper();
            PROVINCE = PROVINCE.ToUpper();
            MUNICIPALITY = MUNICIPALITY.ToUpper();
            BARANGAY = BARANGAY.ToUpper();
            ADDRESS_LINE = ADDRESS_LINE.ToUpper();
            ZIP_CODE = ZIP_CODE.ToUpper();
            STATUS = STATUS.ToUpper();
            CQ_SEARCH = CQ_SEARCH.ToUpper();
            CREATED_BY = CREATED_BY.ToUpper();
            UPDATED_BY = UPDATED_BY.ToUpper();
            DELETED_BY = DELETED_BY.ToUpper();
        }
    }

    public class STUD_EFORMS_EXIST_SCH_COURSES
    {

        public string ID { get; set; }

        public string SCHOOL_ID { get; set; }

        public string COURSE_NAME { get; set; }

        public string COURSE_DESCRIPTION { get; set; }

        public string ACCREDITATION_TYPE { get; set; }

        public DateTime ACCREDITATION_VALIDITY { get; set; }

        public string APP_TYPE { get; set; }

        public string CREATED_BY { get; set; }

        public DateTime CREATED_AT { get; set; }

        public string UPDATED_BY { get; set; }

        public DateTime UPDATED_AT { get; set; }

        public string DELETED_BY { get; set; }

        public DateTime DELETED_AT { get; set; }


        public void ToUpper()
        {
            ID = ID.ToUpper();
            SCHOOL_ID = SCHOOL_ID.ToUpper();
            COURSE_NAME = COURSE_NAME.ToUpper();
            COURSE_DESCRIPTION = COURSE_DESCRIPTION.ToUpper();
            ACCREDITATION_TYPE = ACCREDITATION_TYPE.ToUpper();
            APP_TYPE = APP_TYPE.ToUpper();
            CREATED_BY = CREATED_BY.ToUpper();
            UPDATED_BY = UPDATED_BY.ToUpper();
            DELETED_BY = DELETED_BY.ToUpper();
        }
    }

    public class STUD_SCHOOL_COURSES_MSTR
    {

        public string ID { get; set; }

        public string ADMIN_ID { get; set; }

        public string SCHOOL_ID { get; set; }

        public string COURSE_NAME { get; set; }

        public string COURSE_DESCRIPTION { get; set; }

        public string ACCREDITATION_TYPE { get; set; }

        public DateTime ACCREDITATION_VALIDITY { get; set; }

        public string APP_TYPE { get; set; }

        public string STATUS { get; set; }

        public string CREATED_BY { get; set; }

        public DateTime CREATED_AT { get; set; }

        public string UPDATED_BY { get; set; }

        public DateTime UPDATED_AT { get; set; }

        public string DELETED_BY { get; set; }

        public DateTime DELETED_AT { get; set; }


        public void ToUpper()
        {
            ID = ID.ToUpper();
            ADMIN_ID = ADMIN_ID.ToUpper();
            SCHOOL_ID = SCHOOL_ID.ToUpper();
            COURSE_NAME = COURSE_NAME.ToUpper();
            COURSE_DESCRIPTION = COURSE_DESCRIPTION.ToUpper();
            ACCREDITATION_TYPE = ACCREDITATION_TYPE.ToUpper();
            APP_TYPE = APP_TYPE.ToUpper();
            STATUS = STATUS.ToUpper();
            CREATED_BY = CREATED_BY.ToUpper();
            UPDATED_BY = UPDATED_BY.ToUpper();
            DELETED_BY = DELETED_BY.ToUpper();
        }
    }
    public class STUD_SCHOOL_MSTR
    {

        public string ID { get; set; }

        public string ADMIN_ID { get; set; }

        public string GOV_NO { get; set; }

        public string AAFS_NO { get; set; }

        public string SCHOOL_NAME { get; set; }

        public DateTime ACCREDITATION_DATE { get; set; }

        public string REGION { get; set; }

        public string PROVINCE { get; set; }

        public string MUNICIPALITY { get; set; }

        public string BARANGAY { get; set; }

        public string ADDRESS_LINE { get; set; }

        public string ZIP_CODE { get; set; }

        public DateTime SCHOOL_VALIDITY { get; set; }

        public string STATUS { get; set; }

        public string CQ_SEARCH { get; set; }

        public string CREATED_BY { get; set; }

        public DateTime CREATED_AT { get; set; }

        public string UPDATED_BY { get; set; }

        public DateTime UPDATED_AT { get; set; }

        public string DELETED_BY { get; set; }

        public DateTime DELETED_AT { get; set; }


        public void ToUpper()
        {
            ID = ID.ToUpper();
            ADMIN_ID = ADMIN_ID.ToUpper();
            GOV_NO = GOV_NO.ToUpper();
            AAFS_NO = AAFS_NO.ToUpper();
            SCHOOL_NAME = SCHOOL_NAME.ToUpper();
            REGION = REGION.ToUpper();
            PROVINCE = PROVINCE.ToUpper();
            MUNICIPALITY = MUNICIPALITY.ToUpper();
            BARANGAY = BARANGAY.ToUpper();
            ADDRESS_LINE = ADDRESS_LINE.ToUpper();
            ZIP_CODE = ZIP_CODE.ToUpper();
            STATUS = STATUS.ToUpper();
            CQ_SEARCH = CQ_SEARCH.ToUpper();
            CREATED_BY = CREATED_BY.ToUpper();
            UPDATED_BY = UPDATED_BY.ToUpper();
            DELETED_BY = DELETED_BY.ToUpper();
        }
    }




}