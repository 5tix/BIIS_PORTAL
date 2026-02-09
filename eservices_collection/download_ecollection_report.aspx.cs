using System;
using System.Globalization;
using System.Linq;
using BIIS_PORTAL.eservices_collection.reporting;
using DevExpress.XtraReports.Web;

namespace BIIS_PORTAL.eservices_collection
{
    public partial class download_ecollection_report : System.Web.UI.Page
    {
        protected async void Page_Load(object sender, EventArgs e)
        {
            string app_name = Request.QueryString["app_name"];
            string type = Request.QueryString["type"];
            switch (app_name)
            {
                case "visa_waiver_online":
                    {
                        app_name = "VISA WAIVER (ONLINE)";

                        if (type == "misc")
                        {
                            DateTime createdFrom = DateTime.ParseExact(Request.QueryString["created_from"], "yyyyMMdd", CultureInfo.InvariantCulture);
                            DateTime createdTo = DateTime.ParseExact(Request.QueryString["created_to"], "yyyyMMdd", CultureInfo.InvariantCulture);
                            var collections =
                                (await EPaymentCollectionsRepository
                                    .GetAllMiscellaneousItmFeesByAppNameCreatedFromAndCreatedToAsync(app_name,
                                        createdFrom, createdTo)).ToList();
                            var reportImage = new rpt_visa_waiver_misc();
                            reportImage.Parameters["P_CREATED_FROM"].Visible = false;
                            reportImage.Parameters["P_CREATED_TO"].Visible = false;
                            reportImage.Parameters["P_CREATED_FROM"].Value = createdFrom.ToString("MMMM dd, yyyy");
                            reportImage.Parameters["P_CREATED_TO"].Value = createdTo.ToString("MMMM dd, yyyy yyyy");
                            reportImage.Parameters["P_GRAND_TOTAL"].Value = collections.Sum(s => s.TOTAL_PER_AR);
                            reportImage.objectDataSource1.DataSource = collections;
                            CachedReportSourceWeb cachedReportSource = new CachedReportSourceWeb(reportImage);
                            ASPxWebDocumentViewer1.OpenReport(cachedReportSource);
                        }
                        else
                        {
                            DateTime createdFrom = DateTime.ParseExact(Request.QueryString["created_from"], "yyyyMMdd", CultureInfo.InvariantCulture);
                            DateTime createdTo = DateTime.ParseExact(Request.QueryString["created_to"], "yyyyMMdd", CultureInfo.InvariantCulture);
                            var collections =
                                (await EPaymentCollectionsRepository
                                    .GetAllExpressItmFeesByAppNameCreatedFromAndCreatedToAsync(app_name, createdFrom,
                                        createdTo)).ToList();
                            var reportImage = new rpt_visa_waiver_express();
                            reportImage.Parameters["P_CREATED_FROM"].Visible = false;
                            reportImage.Parameters["P_CREATED_TO"].Visible = false;
                            reportImage.Parameters["P_CREATED_FROM"].Value = createdFrom.ToString("MMMM dd, yyyy");
                            reportImage.Parameters["P_CREATED_TO"].Value = createdTo.ToString("MMMM dd, yyyy");
                            reportImage.Parameters["P_GRAND_TOTAL"].Value = collections.Sum(s => s.TOTAL_PER_AR);
                            reportImage.objectDataSource1.DataSource = collections;
                            CachedReportSourceWeb cachedReportSource = new CachedReportSourceWeb(reportImage);
                            ASPxWebDocumentViewer1.OpenReport(cachedReportSource);
                        }

                        break;
                    }
                case "ecc_b_online":
                    {
                        app_name = "ECC B (ONLINE)";

                        if (type == "misc")
                        {
                            DateTime createdFrom = DateTime.ParseExact(Request.QueryString["created_from"], "yyyyMMdd", CultureInfo.InvariantCulture);
                            DateTime createdTo = DateTime.ParseExact(Request.QueryString["created_to"], "yyyyMMdd", CultureInfo.InvariantCulture);
                            var collections =
                                (await EPaymentCollectionsRepository
                                    .GetAllMiscellaneousItmFeesByAppNameCreatedFromAndCreatedToAsync(app_name,
                                        createdFrom, createdTo)).ToList();
                            var reportImage = new rpt_ecc_b_misc();
                            reportImage.Parameters["P_CREATED_FROM"].Visible = false;
                            reportImage.Parameters["P_CREATED_TO"].Visible = false;
                            reportImage.Parameters["P_CREATED_FROM"].Value = createdFrom.ToString("MMMM dd, yyyy");
                            reportImage.Parameters["P_CREATED_TO"].Value = createdTo.ToString("MMMM dd, yyyy");
                            reportImage.Parameters["P_GRAND_TOTAL"].Value = collections.Sum(s => s.TOTAL_PER_AR);
                            reportImage.objectDataSource1.DataSource = collections;
                            CachedReportSourceWeb cachedReportSource = new CachedReportSourceWeb(reportImage);
                            ASPxWebDocumentViewer1.OpenReport(cachedReportSource);
                        }
                        else
                        {
                            DateTime createdFrom = DateTime.ParseExact(Request.QueryString["created_from"], "yyyyMMdd", CultureInfo.InvariantCulture);
                            DateTime createdTo = DateTime.ParseExact(Request.QueryString["created_to"], "yyyyMMdd", CultureInfo.InvariantCulture);
                            var collections = (await EPaymentCollectionsRepository.GetAllExpressItmFeesByAppNameCreatedFromAndCreatedToAsync(app_name, createdFrom, createdTo)).ToList();
                            var reportImage = new rpt_ecc_b_express();
                            reportImage.Parameters["P_CREATED_FROM"].Visible = false;
                            reportImage.Parameters["P_CREATED_TO"].Visible = false;
                            reportImage.Parameters["P_CREATED_FROM"].Value = createdFrom.ToString("MMMM dd, yyyy");
                            reportImage.Parameters["P_CREATED_TO"].Value = createdTo.ToString("MMMM dd, yyyy");
                            reportImage.Parameters["P_GRAND_TOTAL"].Value = collections.Sum(s => s.TOTAL_PER_AR);
                            reportImage.objectDataSource1.DataSource = collections;
                            CachedReportSourceWeb cachedReportSource = new CachedReportSourceWeb(reportImage);
                            ASPxWebDocumentViewer1.OpenReport(cachedReportSource);
                        }

                        break;
                    }

                case "weg_online":
                    {
                        app_name = "WEG (ONLINE)";
                        if (type == "misc")
                        {
                            DateTime createdFrom = DateTime.ParseExact(Request.QueryString["created_from"], "yyyyMMdd", CultureInfo.InvariantCulture);
                            DateTime createdTo = DateTime.ParseExact(Request.QueryString["created_to"], "yyyyMMdd", CultureInfo.InvariantCulture);
                            var collections =
                                (await EPaymentCollectionsRepository
                                    .GetAllMiscellaneousItmFeesByAppNameCreatedFromAndCreatedToAsync(app_name,
                                        createdFrom, createdTo)).ToList();
                            var reportImage = new rpt_weg_misc();
                            reportImage.Parameters["P_CREATED_FROM"].Visible = false;
                            reportImage.Parameters["P_CREATED_TO"].Visible = false;
                            reportImage.Parameters["P_CREATED_FROM"].Value = createdFrom.ToString("MMMM dd, yyyy");
                            reportImage.Parameters["P_CREATED_TO"].Value = createdTo.ToString("MMMM dd, yyyy");
                            reportImage.Parameters["P_GRAND_TOTAL"].Value = collections.Sum(s => s.TOTAL_PER_AR);
                            reportImage.objectDataSource1.DataSource = collections;
                            CachedReportSourceWeb cachedReportSource = new CachedReportSourceWeb(reportImage);
                            ASPxWebDocumentViewer1.OpenReport(cachedReportSource);
                        }
                        else
                        {
                            DateTime createdFrom = DateTime.ParseExact(Request.QueryString["created_from"], "yyyyMMdd", CultureInfo.InvariantCulture);
                            DateTime createdTo = DateTime.ParseExact(Request.QueryString["created_to"], "yyyyMMdd", CultureInfo.InvariantCulture);
                            var collections =
                                (await EPaymentCollectionsRepository
                                    .GetAllExpressItmFeesByAppNameCreatedFromAndCreatedToAsync(app_name, createdFrom,
                                        createdTo)).ToList();
                            var reportImage = new rpt_weg_express();
                            reportImage.Parameters["P_CREATED_FROM"].Visible = false;
                            reportImage.Parameters["P_CREATED_TO"].Visible = false;
                            reportImage.Parameters["P_CREATED_FROM"].Value = createdFrom.ToString("MMMM dd, yyyy");
                            reportImage.Parameters["P_CREATED_TO"].Value = createdTo.ToString("MMMM dd, yyyy");
                            reportImage.Parameters["P_GRAND_TOTAL"].Value = collections.Sum(s => s.TOTAL_PER_AR);
                            reportImage.objectDataSource1.DataSource = collections;
                            CachedReportSourceWeb cachedReportSource = new CachedReportSourceWeb(reportImage);
                            ASPxWebDocumentViewer1.OpenReport(cachedReportSource);
                        }
                        break;
                    }
            }
        }
    }
}