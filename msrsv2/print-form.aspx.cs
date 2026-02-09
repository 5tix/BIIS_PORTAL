using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.msrsv2
{
    public partial class print_form : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //if (Session["msrs_id"] != null)
            //{
            //    xmsr_print xtrareport = new xmsr_print();
            //    xtrareport.xrtc_request_id.Text = Session["msrs_id"].ToString();
            //    xtrareport.xrtc_request_method.Text = Session["MSR_CONTTYPE"].ToString();
            //    xtrareport.xrtc_document_date.Text = Session["MSR_DATEREQUEST"].ToString();
            //    xtrareport.xrtc_office.Text = Session["MSR_REQUESTOFF"].ToString();
            //    xtrareport.xrtc_request_by.Text = Session["MSR_REQUESTBY"].ToString();
            //    xtrareport.xrtc_request_method.Text = Session["MSR_CONTTYPE"].ToString();
            //    xtrareport.xtrc_receiver_name.Text = Session["MSR_RECEIVEBY"].ToString();
            //    xtrareport.xrtc_concern_type.Text = Session["MSR_CONCTYPE"].ToString();
            //    xtrareport.xrtc_assigned.Text = Session["MSR_ASSIGNED"].ToString();
            //    xtrareport.xrtc_details.Text = Session["MSR_DETAILS"].ToString();
            //    xtrareport.CreateDocument();
            //    dv_msr.OpenReport(xtrareport);
            //}
            if (Request.QueryString["val1"] != null)
            {
                xmsr_print xtrareport = new xmsr_print();
                xtrareport.xrtc_request_id.Text = Request.QueryString["val1"];
                xtrareport.xrtc_document_date2.Text = Request.QueryString["val10"];
                xtrareport.xrtc_request_method.Text = Request.QueryString["val2"];
                xtrareport.xrtc_document_date.Text = Request.QueryString["val3"];
                xtrareport.xrtc_office.Text = Request.QueryString["val4"];
                xtrareport.xrtc_request_by.Text = Request.QueryString["val5"];
                xtrareport.xtrc_receiver_name.Text = Request.QueryString["val6"];
                xtrareport.xrtc_concern_type.Text = Request.QueryString["val7"];
                xtrareport.xrtc_assigned.Text = Request.QueryString["val8"];
                xtrareport.xrtc_details.Text = Request.QueryString["val9"];
                xtrareport.CreateDocument();
                dv_msr.OpenReport(xtrareport);
            }
        }
    }
}