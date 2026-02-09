using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using DevExpress.XtraReports.UI;
using System.Net.Mail;
using DevExpress.XtraPrinting;
using DevExpress.XtraReports.Parameters;
using DevExpress.XtraReports.Expressions;
using System.Threading.Tasks;
using BIIS_PORTAL.ELearning.Helper;

namespace BIIS_PORTAL.ELearning.Admin
{
    public partial class ctr_elearnmanageparticipants : System.Web.UI.Page
    {
        IOLearnManage learnManage = new IOLearnManage();
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void learnIDCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            _resetPage();
            IOLearnUser IdtoName = new IOLearnUser();
            ActPartlbl.Text = IdtoName._CourseIDtoName(e.Parameter.ToString()).ToUpper() + " " + "ACTVITY PARTICIPANTS";
            nominieslbl.Text = IdtoName._CourseIDtoName(e.Parameter.ToString()).ToUpper() + " " + "ACTVITY NOMINEES";
            addnomineeslbl.Text = IdtoName._CourseIDtoName(e.Parameter.ToString()).ToUpper() + " " + "ADD NOMINEES";
            Session["COURSE_ID"] = e.Parameter.ToString();
            Session["BATCH_COURSE_ID"] = e.Parameter.ToString();
            Session["BATCH_COURSE_DATE"] = DateTime.Now;
            _batchCode.DataBind();
            _elearnEmployee.DataBind();
            _elearnmainNominees.DataBind();
        }

        public void ParticipantsRemove()
        {

            string[] empList = HiddenParticipants.Value.ToString().Split(",".ToCharArray());
            for (int a = 0; a < empList.Length; a++)
            {
                var empID = empList[a].ToString();
                learnManage.RemoveEmployee(Session["COURSE_ID"].ToString(), empID);
            }
        }

        protected void removeparticipants_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            if (HiddenParticipants.Value != "")
                ParticipantsRemove();

        }

        protected void _elearnEmployee_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "STATUS")
                if (e.GetValue("STATUS").ToString() == "0")
                    e.Cell.Text = "ONGOING";
                else
                    e.Cell.Text = "FINISHED";


        }

        protected void participantsApprove_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            if ((HiddenFieldApprove.Value != "") && (e.Parameter.ToString() == "Approve"))
                ApproveParticipants();
            else if ((e.Parameter.ToString() == "Decline") && (HiddenFieldApprove.Value != ""))
                DeclineParticipants();

        }

        private void ApproveParticipants()
        {
            string[] ApprovalList = HiddenFieldApprove.Value.ToString().Split(",".ToCharArray());
            for (int a = 0; a < ApprovalList.Length; a++)
            {
                learnManage._UpdateCourseApporval(ApprovalList[a].ToString(), Session["EMP_NO"].ToString(), Session["FULLNAME"].ToString(), "APPROVE");
            }
        }
        private void DeclineParticipants()
        {
            string[] ApprovalList = HiddenFieldApprove.Value.ToString().Split(",".ToCharArray());
            for (int a = 0; a < ApprovalList.Length; a++)
            {
                learnManage._UpdateCourseApporval(ApprovalList[a].ToString(), Session["EMP_NO"].ToString(), Session["FULLNAME"].ToString(), "DECLINE");
            }
        }

        protected void addEmployeeCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            if (e.Parameter.ToString() == "Select")
                Session["EMP_ADD_ID"] = Session["COURSE_ID"].ToString();
            else if (e.Parameter.ToString() == "Add")
                if (addEmployeetoNominee.Value != null)
                    InsertingToNominees();

        }
        private void InsertingToNominees()
        {
            string[] empList = addEmployeetoNominee.Value.ToString().Split(",".ToCharArray());
            for (int a = 0; a < empList.Length; a++)
            {
                //_EmpList.Items.Add(empList[i].ToString());
                //_SelectingEmployeeList(empList[a]);
                learnManage._InsertingEmployeeListToNominies(Session["COURSE_ID"].ToString(), empList[a], _batchCode.Text, Session["FULLNAME"].ToString(), Session["EMP_NO"].ToString());
            }

        }

        private void _resetPage()
        {

            _batchCode.Text = "";
            Session["EMP_ADD_ID"] = "";
            _elearnmainParticipants.DataBind();
        }

        protected void removeParticipantsCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            if (removeNominees.Value != "")
                removeActNominees();
        }

        private void removeActNominees()
        {
            string[] RemoveList = removeNominees.Value.ToString().Split(",".ToCharArray());
            for (int a = 0; a < RemoveList.Length; a++)
            {
                learnManage.RemoveUpdateNominees(RemoveList[a]);
            }
        }

        protected void _elearnmainNominees_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "STATUS")
                if (e.GetValue("STATUS").ToString() == "0")
                    e.Cell.Text = "PENDING";
                else
                    e.Cell.Text = "FINISHED";
        }

        protected void _elearnmainParticipants_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {
            var CPlantilla = false;
            if (e.DataColumn.FieldName == "PLANTILLA")
                if (e.GetValue("PLANTILLA").ToString() == (learnManage.Plantilla(e.GetValue("PLANTILLA").ToString())))
                    e.Cell.Text = learnManage.Designation(e.GetValue("PLANTILLA").ToString());
                else
                    e.Cell.Text = " ";
        }
    }
}