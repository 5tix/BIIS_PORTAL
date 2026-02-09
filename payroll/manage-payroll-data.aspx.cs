using System;

namespace BIIS_PORTAL.payroll
{
    public partial class manage_payroll_data : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        // begin Particulars Basic
        protected void grdvwParticulars_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }

            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }

        protected void grdvwParticulars_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }

            e.NewValues["CREATED_BY"] = Session["FULLNAME"];
            e.NewValues["DATE_CREATED"] = DateTime.Now;
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }

        protected void grdvwParticulars_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {

            xportr.GridViewID = "grdvwParticulars";
            xportr.FileName = "Particulars_List_" + DateTime.Now.ToString("yyyyMMdd");

            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    xportr.WritePdfToResponse();
                    break;
                case "ExportToXLS":
                    xportr.WriteXlsToResponse();
                    break;
                case "ExportToXLSX":
                    xportr.WriteXlsxToResponse();
                    break;
                default:
                    break;
            }
        }
        // end Particulars Basic

        // begin Particulars OT
        protected void grdvwParticularsOT_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }

            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }

        protected void grdvwParticularsOT_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }

            e.NewValues["CREATED_BY"] = Session["FULLNAME"];
            e.NewValues["DATE_CREATED"] = DateTime.Now;
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }

        protected void grdvwParticularsOT_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            xportr.GridViewID = "grdvwParticularsOT";
            xportr.FileName = "Particulars_OT_List_" + DateTime.Now.ToString("yyyyMMdd");

            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    xportr.WritePdfToResponse();
                    break;
                case "ExportToXLS":
                    xportr.WriteXlsToResponse();
                    break;
                case "ExportToXLSX":
                    xportr.WriteXlsxToResponse();
                    break;
                default:
                    break;
            }
        }
        // end Particulars OT

        //begin PhilHealth
        //protected void grdvwPhilhealthRates_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        //{
        //    if (Session["USER_ID"] == null)
        //    {
        //        e.Cancel = true;
        //        return;
        //    }

        //    e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
        //    e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
        //    e.NewValues["UP_DATE"] = DateTime.Now;
        //}

        //protected void grdvwPhilhealthRates_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        //{
        //    if (Session["USER_ID"] == null)
        //    {
        //        e.Cancel = true;
        //        return;
        //    }

        //    e.NewValues["CREATED_BY"] = Session["FULLNAME"];
        //    e.NewValues["DATE_CREATED"] = DateTime.Now;
        //    e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
        //    e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
        //    e.NewValues["UP_DATE"] = DateTime.Now;
        //}

        //protected void grdvwPhilhealthRates_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        //{

        //    xportr.GridViewID = "grdvwPhilhealthRates";
        //    xportr.FileName = "PhilHealth_Table_" + DateTime.Now.ToString("yyyyMMdd");

        //    switch (e.Item.Name)
        //    {
        //        case "ExportToPDF":
        //            xportr.WritePdfToResponse();
        //            break;
        //        case "ExportToXLS":
        //            xportr.WriteXlsToResponse();
        //            break;
        //        case "ExportToXLSX":
        //            xportr.WriteXlsxToResponse();
        //            break;
        //        default:
        //            break;
        //    }
        //}
        // end PhilHealth

        // begin Tax
        //protected void grdvwTaxRates_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        //{
        //    if (Session["USER_ID"] == null)
        //    {
        //        e.Cancel = true;
        //        return;
        //    }
        //    e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
        //    e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
        //    e.NewValues["UP_DATE"] = DateTime.Now;
        //}       
        //end Tax

        //begin Tax 2018
        protected void grdvwTaxRates2018_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)       // T
        {                                                                                                                  // A     
            if (Session["USER_ID"] == null)                                                                                // X     T
            {                                                                                                              // A  I  H
                e.Cancel = true;                                                                                           // T  S  E
                return;                                                                                                    // I     F
            }                                                                                                              // O     T
                                                                                                                           // N
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }

        protected void grdvwTaxRates2018_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }

            e.NewValues["CREATED_BY"] = Session["FULLNAME"];
            e.NewValues["DATE_CREATED"] = DateTime.Now;
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }        
        // end Tax 2018

        // begin PhilHealth2018
        protected void grdvwPhilhealthRates2018_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }

            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }

        protected void grdvwPhilhealthRates2018_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }

            e.NewValues["CREATED_BY"] = Session["FULLNAME"];
            e.NewValues["DATE_CREATED"] = DateTime.Now;
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }
        // end PhilHealth2018
    }
}