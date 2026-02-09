using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.ELearning
{
    public partial class LearnCertificateManage : System.Web.UI.Page
    {
        private string CourseID;
        private string EmpID;
        private string EmpName;
        private string SignitureID;
        protected void Page_Load(object sender, EventArgs e)
        {
            try {
                EmpID = Session["EMP_NO"].ToString();
                EmpName = Session["FULLNAME"].ToString();
                //EmpID = "172263";
                //EmpName = "BOLA , JULIUS JOHN C.";
            }
            catch (Exception ex) { }

        }


        protected void _CertificateManage_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Session["CourseID"] = CourseID;
        }

        protected void _CourseSearch_TextChanged(object sender, EventArgs e)
        {
            Helper.IOManageCert iOManageCert = new Helper.IOManageCert();
            CourseID = iOManageCert._CourseNameToID(_CourseSearch.Text);
        }

        protected void _CertificateManage_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            Helper.IOManageCert iOManageCert = new Helper.IOManageCert();
            if (iOManageCert._CheckCertificate(CourseID))
                return;
            e.NewValues["ID"] = System.Guid.NewGuid().ToString();
            e.NewValues["COURSEID"] = CourseID;
         
            e.NewValues["ASSIGNATORY"] = System.Guid.NewGuid().ToString();
            e.NewValues["UPLOADER_NAME"] = EmpName;
            e.NewValues["UPLOADER_ID"] = EmpID;
            e.NewValues["UPLOAD_DATE"] = DateTime.Now;
        }

        protected void _CertificateSignature_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Session["CertSigniture"] = SignitureID;
        }

        protected void _CertificateSig_TextChanged(object sender, EventArgs e)
        {
            Helper.IOManageCert iOManageCert = new Helper.IOManageCert();
            SignitureID = iOManageCert.AssinatoryID(iOManageCert._CourseNameToID(_CourseSearch.Text));
        }
    }
}