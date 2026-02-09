using BIIS_PORTAL.cmar.models;
using Dapper;
using DevExpress.XtraReports.Web;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.cmar
{
    public partial class ReportViewerCMAR : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                try
                {
                    using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["CMAR_SRC"].ConnectionString))
                    {
                        string dbCommandString = "INSERT INTO BI_CMAR_LOGS  (USER_ID, FULLNAME, ACTION, DATE_ACTION, CHANGES) VALUES(:USER_ID, :FULLNAME, :ACTION, :DATE_ACTION, :CHANGES)";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("USER_ID", Session["USER_ID"]);
                            dbCommand.Parameters.Add("FULLNAME", Session["FULLNAME"]);
                            dbCommand.Parameters.Add("ACTION", "PRINTED");
                            dbCommand.Parameters.Add("DATE_ACTION", DateTime.Now);
                            dbCommand.Parameters.Add("CHANGES", "NONE");

                            dbConnect.Open();
                            dbCommand.ExecuteNonQuery();
                            dbConnect.Close();
                        }
                    }
                }
                catch(Exception error)
                {
                }


                OFFICEhead Chief = new OFFICEhead();
                OFFICEhead SectionHead = new OFFICEhead();
                IEnumerable<cmarPrintModel> CMARlist = new List<cmarPrintModel>();

                try
                {
                    using (OracleConnection connection = new OracleConnection(ConfigurationManager.ConnectionStrings["CMAR_SRC"].ConnectionString))
                    {
                        Chief = connection.QueryFirstOrDefault<OFFICEhead>("SELECT USER_ID, FULLNAME, HEAD_DESIGNATION, TITLE FROM OFFICE_HEAD WHERE OFFICE_ID = 'BA681BBEEAD643CCA7AA11707353065D'");
                    }
                }
                catch(Exception error)
                {

                }
                try
                {
                    using (OracleConnection connection = new OracleConnection(ConfigurationManager.ConnectionStrings["CMAR_SRC"].ConnectionString))
                    {
                        SectionHead = connection.QueryFirstOrDefault<OFFICEhead>("SELECT USER_ID, FULLNAME, HEAD_DESIGNATION, TITLE FROM OFFICE_HEAD WHERE OFFICE_ID = :OFFICE_ID", new { OFFICE_ID = Session["EMP_PRESENT_DIV_CLUSTER"] });
                    }
                }
                catch (Exception error)
                {

                }
                try
                {
                    using (OracleConnection connection = new OracleConnection(ConfigurationManager.ConnectionStrings["CMAR_SRC"].ConnectionString))
                    {
                        CMARlist = connection.Query<cmarPrintModel>("SELECT ID, USER_ID, FULLNAME, PLANTILLA, EMP_NATURE_OF_APPOINTMENT, TASK_TYPE, TASK, QUANTITY, DATE_CREATED FROM BI_CMAR WHERE TO_CHAR(DATE_CREATED, 'MM/YYYY') = :DATE_INPUT AND STATUS = 'ACTIVE' AND EMP_PRESENT_DIV_CLUSTER = :EMP_PRESENT_DIV_CLUSTER", new { DATE_INPUT = Session["DATE_INPUT"], EMP_PRESENT_DIV_CLUSTER = Session["EMP_PRESENT_DIV_CLUSTER"] });
                    }
                }
                catch (Exception error)
                {

                }






                var Report_Head = new cmarReport_OH();
                var Report_Organic = new cmarReport_Organic();
                var Report_Contractual = new cmarReport_Contractual();
                var Report_JobOrder = new cmarReport_JobOrder();

                string Chief_Name = "";
                string Chief_Designation = "";
                string SectionHead_Name = "";
                string SectionHead_UserID = "";
                string Head_Designation = "";

                if (Chief != null)
                {
                    Chief_Name = Chief.FULLNAME;
                    if (string.IsNullOrEmpty(Chief.TITLE) == false)
                    {
                        var NotedByArr = Chief_Name.ToString().Split(',');
                        string NotedByName = NotedByArr[1] + " " + NotedByArr[0];
                        Chief_Name = Chief.TITLE.ToUpper() + " " + NotedByName.ToUpper();
                    }
                    Chief_Designation = Chief.HEAD_DESIGNATION;
                }

                if (SectionHead != null)
                {
                    if(string.IsNullOrEmpty(SectionHead.TITLE)== false)
                    {
                        var ReviewedByArr = SectionHead.FULLNAME.ToString().Split(',');
                        string ReviewedByName = ReviewedByArr[1] + " " + ReviewedByArr[0];
                        SectionHead_Name = SectionHead.TITLE.ToUpper() + " " + ReviewedByName.ToUpper();
                    }
                    else
                    {
                        var ReviewedByArr = SectionHead.FULLNAME.ToString().Split(',');
                        string ReviewedByName = ReviewedByArr[1] + " " + ReviewedByArr[0];
                        SectionHead_Name =  ReviewedByName;
                    }
                    Head_Designation = SectionHead.HEAD_DESIGNATION;
                    SectionHead_UserID = SectionHead.USER_ID;
                }
            
                var HeadCmar = CMARlist.Where(w => w.USER_ID.Equals(SectionHead_UserID));
                var OrganicCmar = CMARlist.Where(w => w.EMP_NATURE_OF_APPOINTMENT.Equals("PERMANENT") && w.USER_ID != SectionHead_UserID);
                var ContractualCmar = CMARlist.Where(w => w.EMP_NATURE_OF_APPOINTMENT.Equals("CONTRACTUAL") && w.USER_ID != SectionHead_UserID);
                var JobOrderCmar = CMARlist.Where(w => w.EMP_NATURE_OF_APPOINTMENT.Equals("JOB ORDER") && w.USER_ID != SectionHead_UserID);

                var PreparedByNameArr = Session["FULLNAME"].ToString().Split(',');
                string PreparedByName = PreparedByNameArr[1] +" "+ PreparedByNameArr[0];


                string DATE_INPUT = Convert.ToDateTime(Session["DATE_INPUT"]).ToString("MMMM yyyy").ToUpper();

                TextInfo textInfo = CultureInfo.CurrentCulture.TextInfo;
                string PresentDivClusterName = textInfo.ToTitleCase(Session["EMP_PRESENT_DIV_CLUSTER_NAME"].ToString().ToLower());

                Report_Head.Parameters["OH_DATE_TASK"].Value = DATE_INPUT;
                Report_Head.Parameters["OH_DATE"].Value = Session["DATE_INPUT"];
                Report_Head.Parameters["OH_EMP_PRESENT_DIV_CLUSTER"].Value = Session["EMP_PRESENT_DIV_CLUSTER_NAME"].ToString().ToUpper();
                Report_Head.Parameters["OH_EMP_PRESENT_DIV_CLUSTER_TITLE"].Value = PresentDivClusterName;
                Report_Head.Parameters["OH_PREPAREDBY"].Value = PreparedByName;
                Report_Head.Parameters["OH_PREPAREDBY_DESIGNATION"].Value = Session["EMP_PLANTILLA_NAME"];
                Report_Head.Parameters["OH_NOTEDBY"].Value = Chief_Name;
                Report_Head.Parameters["OH_NOTEDBY_DESIGNATION"].Value = Chief_Designation;
                Report_Head.objectDataSource1.DataSource = HeadCmar;


                Report_Organic.Parameters["DATE_TASK"].Value = DATE_INPUT;
                Report_Organic.Parameters["ORG_DATE"].Value = Session["DATE_INPUT"];
                Report_Organic.Parameters["EMP_PRESENT_DIV_CLUSTER"].Value = Session["EMP_PRESENT_DIV_CLUSTER_NAME"].ToString().ToUpper();
                Report_Organic.Parameters["EMP_PRESENT_DIV_CLUSTER_TITLE"].Value = PresentDivClusterName;
                Report_Organic.Parameters["PreparedBy"].Value = PreparedByName;
                Report_Organic.Parameters["PreparedBy_Designation"].Value = Session["EMP_PLANTILLA_NAME"];
                Report_Organic.Parameters["ReviewedBy"].Value = SectionHead_Name;
                Report_Organic.Parameters["ReviewedBy_Designation"].Value = Head_Designation;
                Report_Organic.Parameters["NotedBy"].Value = Chief_Name;
                Report_Organic.Parameters["NotedBy_Designation"].Value = Chief_Designation;
                Report_Organic.objectDataSource1.DataSource = OrganicCmar;


                Report_Contractual.Parameters["CO_DATE_TASK"].Value = DATE_INPUT;
                Report_Contractual.Parameters["CO_DATE"].Value = Session["DATE_INPUT"];
                Report_Contractual.Parameters["CO_EMP_PRESENT_DIV_CLUSTER"].Value = Session["EMP_PRESENT_DIV_CLUSTER_NAME"].ToString().ToUpper();
                Report_Contractual.Parameters["CO_EMP_PRESENT_DIV_CLUSTER_TITLE"].Value = PresentDivClusterName;
                Report_Contractual.Parameters["CO_PREPAREDBY"].Value = PreparedByName;
                Report_Contractual.Parameters["CO_PREPAREDBY_DESIGNATION"].Value = Session["EMP_PLANTILLA_NAME"];
                Report_Contractual.Parameters["CO_REVIEWEDBY"].Value = SectionHead_Name;
                Report_Contractual.Parameters["CO_REVIEWEDBY_DESIGNATION"].Value = Head_Designation;
                Report_Contractual.Parameters["CO_NOTEDBY"].Value = Chief_Name;
                Report_Contractual.Parameters["CO_NOTEDBY_DESIGNATION"].Value = Chief_Designation;
                Report_Contractual.objectDataSource1.DataSource = ContractualCmar;


                Report_JobOrder.Parameters["JO_DATE_TASK"].Value = DATE_INPUT;
                Report_JobOrder.Parameters["JO_DATE"].Value = Session["DATE_INPUT"];
                Report_JobOrder.Parameters["JO_EMP_PRESENT_DIV_CLUSTER"].Value = Session["EMP_PRESENT_DIV_CLUSTER_NAME"].ToString().ToUpper();
                Report_JobOrder.Parameters["JO_EMP_PRESENT_DIV_CLUSTER_TITLE"].Value = PresentDivClusterName;
                Report_JobOrder.Parameters["JO_PREPAREDBY"].Value = PreparedByName;
                Report_JobOrder.Parameters["JO_PREPAREDBY_DESIGNATION"].Value = Session["EMP_PLANTILLA_NAME"];
                Report_JobOrder.Parameters["JO_REVIEWEDBY"].Value = SectionHead_Name;
                Report_JobOrder.Parameters["JO_REVIEWEDBY_DESIGNATION"].Value = Head_Designation;
                Report_JobOrder.Parameters["JO_NOTEDBY"].Value = Chief_Name;
                Report_JobOrder.Parameters["JO_NOTEDBY_DESIGNATION"].Value = Chief_Designation;
                Report_JobOrder.objectDataSource1.DataSource = JobOrderCmar;


                Report_Organic.CreateDocument();
                Report_Head.CreateDocument();
                Report_Contractual.CreateDocument();
                Report_JobOrder.CreateDocument();
                Report_Contractual.ModifyDocument(x => { x.AddPages(Report_JobOrder.Pages); });
                Report_Organic.ModifyDocument(x => { x.AddPages(Report_Contractual.Pages); });
                Report_Head.ModifyDocument(x => { x.AddPages(Report_Organic.Pages); });



                var CacheReportSrc = new CachedReportSourceWeb(Report_Head);

                CmarReport.OpenReport(CacheReportSrc);

            }

        }
    }
}