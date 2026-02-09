using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.OleDb;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using ClosedXML.Excel;
using Dapper;
using Oracle.ManagedDataAccess.Client;

namespace BIIS_PORTAL.Batch_Dero
{
    public partial class FileUpload_Dero : System.Web.UI.Page
    {
        static string ExcelPath;
        protected void Page_Load(object sender, EventArgs e)
        {

            var ds = Session["batch_dero_ds1"] as List<UploadedExcel>; ;

            if (ds != null)
            {
                GridView1.DataSource = ds;
                GridView1.DataBind();
            }

        }
        protected void cb_insert_data_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            //Open the Excel file using ClosedXML.
            using (XLWorkbook workBook = new XLWorkbook(ASPxUploadControl2.PostedFile.InputStream))
            {
                //Read the first Sheet from Excel file.
                IXLWorksheet workSheet = workBook.Worksheet(1);

                //Create a new DataTable.
                DataTable dt = new DataTable();

                //Loop through the Worksheet rows.
                bool firstRow = true;
                foreach (IXLRow row in workSheet.Rows())
                {
                    //Use the first row to add columns to DataTable.
                    if (firstRow)
                    {
                        foreach (IXLCell cell in row.Cells())
                        {
                            dt.Columns.Add(cell.Value.ToString());
                        }
                        firstRow = false;
                    }
                    else
                    {
                        //Add rows to DataTable.
                        dt.Rows.Add();
                        int i = 0;
                        foreach (IXLCell cell in row.Cells())
                        {
                            dt.Rows[dt.Rows.Count - 1][i] = cell.Value.ToString();
                            i++;
                        }
                    }
                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                }
            }

        }

        protected void ASPxUploadControl2_FileUploadComplete(object sender, DevExpress.Web.FileUploadCompleteEventArgs e)
        {
            var excelId = Guid.NewGuid().ToString();
            Session["Batch_Dero_ID"] = excelId;
            //e.UploadedFile.SaveAs(Server.MapPath("~/Batch_Dero/") + excelId + ".xlsx");

            var ds = new List<UploadedExcel>();

            using (var workbook = new XLWorkbook(e.UploadedFile.FileContent))
            {
                var sheet1 = workbook.Worksheet(1);

                using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_DERO_BATCH"].ConnectionString))
                {

                    foreach (IXLRow row in sheet1.Rows())
                    {

                        // PassportNumber // LastName // FirstName // DepartureDate // FlightNumber 

                        var d = new UploadedExcel();

                        d.PassportNumber = row.Cell(1).Value == null ? "" : row.Cell(1).Value.ToString();

                        d.LastName = row.Cell(2).Value == null ? "" : row.Cell(2).Value.ToString();

                        d.FirstName = row.Cell(3).Value == null ? "" : row.Cell(3).Value.ToString();

                        d.DepartureDate = row.Cell(4).Value == null ? "" : row.Cell(4).Value.ToString().ToUpper().Replace(" 12:00:00 AM", ""); ;

                        d.FlightNumber = row.Cell(5).Value == null ? "" : row.Cell(5).Value.ToString();


                        if (d.LastName != "" & d.FirstName != "")
                        {

                            var sql = $"select /*+ FIRST_ROWS */ COUNT(*) from DERO_FILE_ELASTIC where PASSPORT_NO = '{d.PassportNumber}' OR contains(FULLNAME, 'ndata( FULLNAME, {d.LastName} {d.FirstName}) ', 1) >= 50";
                            var count = conn.QueryFirstOrDefault<int>(sql);

                            d.Count = count;
                            ds.Add(d);
                        }



                    }

                }


            }

            Session["batch_dero_ds1"] = ds;

        }
    }

    public class UploadedExcel
    {
        public string FlightNumber { get; set; }
        public string DepartureDate { get; set; }

        public string PassportNumber { get; set; }
        public string LastName { get; set; }
        public string FirstName { get; set; }
        public int Count { get; set; }
        public DateTime? DepartureDateDate
        {
            get
            {
                try
                {
                    var t = DepartureDate.ToUpper().Replace(" 12:00:00 AM", "");
                    DateTime date = DateTime.ParseExact(t, "yyyy MM dd", System.Globalization.CultureInfo.InvariantCulture);
                    return date;
                }
                catch (Exception ex)
                {
                    return null;
                }
               

               
            }
        }

        public string Values
        {
            get
            {
                return $"{FlightNumber}-{DepartureDate}-{PassportNumber}-{LastName}-{FirstName}"; 
            }
        }
    }
}