using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.BI_OPS
{
    public partial class BIFB3 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
            if (IsPostBack)
            {
                SqlDataSource1.SelectParameters["CREATED_FROM"].DefaultValue = Convert.ToString(deMainFrom.Date);
                SqlDataSource1.SelectParameters["CREATED_TO"].DefaultValue = Convert.ToString(deMainTo.Date);
                grdvwFeedback1.DataBind();


                SqlDataSource2.SelectParameters["LOCATION_ID"].DefaultValue = Convert.ToString(cmbSocMedLocation.Value);
                SqlDataSource2.SelectParameters["CREATED_FROM"].DefaultValue = Convert.ToString(deSocMedFrom.Date);
                SqlDataSource2.SelectParameters["CREATED_TO"].DefaultValue = Convert.ToString(deSocMedTo.Date);
                gvSocMed.DataBind();

                SqlDataSource3.SelectParameters["LOCATION_ID"].DefaultValue = Convert.ToString(cmbAirportLocation.Value);
                SqlDataSource3.SelectParameters["CREATED_FROM"].DefaultValue = Convert.ToString(deAirportFrom.Date);
                SqlDataSource3.SelectParameters["CREATED_TO"].DefaultValue = Convert.ToString(deAirportTo.Date);
                gvAirport.DataBind();

                SqlDataSource4.SelectParameters["LOCATION_ID"].DefaultValue = Convert.ToString(cmbSubportLocation.Value);
                SqlDataSource4.SelectParameters["CREATED_FROM"].DefaultValue = Convert.ToString(deSubportFrom.Date);
                SqlDataSource4.SelectParameters["CREATED_TO"].DefaultValue = Convert.ToString(deSubportTo.Date);
                gvSubport.DataBind();


                sqldatasrcDetailed.SelectParameters["CREATED_FROM"].DefaultValue = Convert.ToString(dateeditmain.Date);
                sqldatasrcDetailed.SelectParameters["CREATED_TO"].DefaultValue = Convert.ToString(dateeditmain2.Date);
                grdvwDetailedfil.DataBind();

                sqldatasrcDetailed78.SelectParameters["LOCATION_ID"].DefaultValue = Convert.ToString(ASPxComboBox1.Value);
                sqldatasrcDetailed78.SelectParameters["CREATED_FROM"].DefaultValue = Convert.ToString(ASPxDateEdit1.Date);
                sqldatasrcDetailed78.SelectParameters["CREATED_TO"].DefaultValue = Convert.ToString(ASPxDateEdit2.Date);
                grdvwSocMedfil.DataBind();

                sqldatasrcDetailed28.SelectParameters["LOCATION_ID"].DefaultValue = Convert.ToString(ASPxComboBox2.Value);
                sqldatasrcDetailed28.SelectParameters["CREATED_FROM"].DefaultValue = Convert.ToString(ASPxDateEdit3.Date);
                sqldatasrcDetailed28.SelectParameters["CREATED_TO"].DefaultValue = Convert.ToString(ASPxDateEdit4.Date);
                grdvwAirportfil.DataBind();

                sqldatasrcDetailed41.SelectParameters["LOCATION_ID"].DefaultValue = Convert.ToString(ASPxComboBox3.Value);
                sqldatasrcDetailed41.SelectParameters["CREATED_FROM"].DefaultValue = Convert.ToString(ASPxDateEdit5.Date);
                sqldatasrcDetailed41.SelectParameters["CREATED_TO"].DefaultValue = Convert.ToString(ASPxDateEdit6.Date);
                grdvwSubportfil.DataBind();
            }
            
        }


        protected void gvSocMed_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            SqlDataSource2.SelectParameters["LOCATION_ID"].DefaultValue = Convert.ToString(cmbSocMedLocation.Value);
            SqlDataSource2.SelectParameters["CREATED_FROM"].DefaultValue = Convert.ToString(deSocMedFrom.Date);
            SqlDataSource2.SelectParameters["CREATED_TO"].DefaultValue = Convert.ToString(deSocMedTo.Date);
            gvSocMed.DataBind();
        }

        protected void grdvwFeedback1_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            SqlDataSource1.SelectParameters["CREATED_FROM"].DefaultValue = Convert.ToString(deMainFrom.Date);
            SqlDataSource1.SelectParameters["CREATED_TO"].DefaultValue = Convert.ToString(deMainTo.Date);
            grdvwFeedback1.DataBind();
        }

        protected void gvAirport_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            SqlDataSource3.SelectParameters["LOCATION_ID"].DefaultValue = Convert.ToString(cmbAirportLocation.Value);
            SqlDataSource3.SelectParameters["CREATED_FROM"].DefaultValue = Convert.ToString(deAirportFrom.Date);
            SqlDataSource3.SelectParameters["CREATED_TO"].DefaultValue = Convert.ToString(deAirportTo.Date);
            gvAirport.DataBind();
        }

        protected void gvSubport_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            SqlDataSource4.SelectParameters["LOCATION_ID"].DefaultValue = Convert.ToString(cmbSubportLocation.Value);
            SqlDataSource4.SelectParameters["CREATED_FROM"].DefaultValue = Convert.ToString(deSubportFrom.Date);
            SqlDataSource4.SelectParameters["CREATED_TO"].DefaultValue = Convert.ToString(deSubportTo.Date);
            gvSubport.DataBind();
        }

        protected void grdvwDetailedfil_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            sqldatasrcDetailed.SelectParameters["CREATED_FROM"].DefaultValue = Convert.ToString(dateeditmain.Date);
            sqldatasrcDetailed.SelectParameters["CREATED_TO"].DefaultValue = Convert.ToString(dateeditmain2.Date);
            grdvwDetailedfil.DataBind();
        }

        protected void grdvwSocMedfil_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            sqldatasrcDetailed78.SelectParameters["LOCATION_ID"].DefaultValue = Convert.ToString(ASPxComboBox1.Value);
            sqldatasrcDetailed78.SelectParameters["CREATED_FROM"].DefaultValue = ASPxDateEdit1.Date.ToString();
            sqldatasrcDetailed78.SelectParameters["CREATED_TO"].DefaultValue = ASPxDateEdit2.Date.ToString();
            grdvwSocMedfil.DataBind();
        }

        protected void grdvwAirportfil_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            sqldatasrcDetailed28.SelectParameters["LOCATION_ID"].DefaultValue = Convert.ToString(ASPxComboBox2.Value);
            sqldatasrcDetailed28.SelectParameters["CREATED_FROM"].DefaultValue = Convert.ToString(ASPxDateEdit3.Date);
            sqldatasrcDetailed28.SelectParameters["CREATED_TO"].DefaultValue = Convert.ToString(ASPxDateEdit4.Date);
            grdvwAirportfil.DataBind();
        }


        protected void grdvwSubportfil_CustomCallback1(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            sqldatasrcDetailed41.SelectParameters["LOCATION_ID"].DefaultValue = Convert.ToString(ASPxComboBox3.Value);
            sqldatasrcDetailed41.SelectParameters["CREATED_FROM"].DefaultValue = Convert.ToString(ASPxDateEdit5.Date);
            sqldatasrcDetailed41.SelectParameters["CREATED_TO"].DefaultValue = Convert.ToString(ASPxDateEdit6.Date);
            grdvwSubportfil.DataBind();
        }
    }
}

//SqlDataSource2.SelectCommand = string.Format("SELECT ft.ID, sf.SERVICE_NAME, lf.LOCATION_NAME, lf.LOCATION_CODE, ft.LOCATION_ID, ft.WINDOW_NO, ft.OUTCOME, ft.RELIABILITY, ft.RESPONSIVENESS,   ft.COMMUNICATION, ft.COSTS, ft.ACCESS_FACILITIES, ft.INTEGRITY, ft.ASSURANCE, ft.COMMENTS, ft.OVERALL, ft.DATE_CREATED, cd.CUSTOMER_NAME, cd.CUSTOMER_EMAIL, cd.CUSTOMER_CONTACTNO  FROM FEEDBACK_NEW ft JOIN FEEDBACK_CUSTOMER_DETAILS cd ON ft.ID = cd.ID  JOIN FEEDBACK_SERVICES sf ON ft.TRANS_TYPE = sf.SERVICE_ID JOIN FEEDBACK_LOCATION lf ON ft.LOCATION_ID = lf.LOCATION_ID  WHERE lf.LOCATION_CODE = :LOCATION_CODE  ORDER BY ft.DATE_CREATED DESC");
//SqlDataSource2.SelectParameters["LOCATION_CODE"].DefaultValue = ASPxComboBox1.Value.ToString();
//ASPxGridView1.DataSourceID = "SqlDataSource2";
//ASPxGridView1.DataBind();