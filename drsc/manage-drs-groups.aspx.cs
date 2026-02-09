using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;
using System.Configuration;
using DevExpress.Web;

namespace BIIS_PORTAL.rdb
{
    public partial class manage_drs_groups : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void gv_group_list_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            string newid = getNewID();
            e.NewValues["GROUP_ID"] = newid;
            e.NewValues["GROUP_NAME"] = e.NewValues["GROUP_NAME"].ToString().ToUpper();
            //e.NewValues["GROUP_DIRECTORY"] = e.NewValues["GROUP_NAME"].ToString().ToUpper();
            e.NewValues["GROUP_DIRECTORY"] = newid;
            string fullpath = Server.MapPath("~/drsc/dashboards/");
            string foldername = String.Format(@"{0}{1}\", fullpath, newid);
            System.IO.Directory.CreateDirectory(foldername);
        }

        protected void gv_group_list_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {

        }

        private string getNewID()
        {
            string newID = "";
            string dateForID = DateTime.Now.ToString("MMddyyyy");

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_DRS_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "SELECT max(GROUP_ID) FROM GROUP_TABLE WHERE GROUP_ID LIKE :GROUP_ID";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("GROUP_ID", string.Format("{0}{1}", dateForID, '%'));

                    dbConnect.Open();
                    using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                    {
                        if (dbReader.Read())
                        {
                            if (dbReader.IsDBNull(0))
                            {
                                newID = String.Format("{0}{1}", dateForID, "0001");
                            }
                            else
                            {
                                string sID = dbReader[0].ToString().Substring(8, 4);
                                int iID = Convert.ToInt32(sID);
                                iID++;
                                newID = String.Format("{0}{1}", dateForID, iID.ToString("D4"));
                            }

                        }
                    }

                    dbConnect.Close();
                }
            }
            return newID;
        }
    }
}