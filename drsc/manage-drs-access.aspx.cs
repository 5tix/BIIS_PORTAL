using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;
using System.Configuration;
using DevExpress.Web;

namespace BIIS_PORTAL.rdb
{
    public partial class manage_drs_access : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        protected void gv_group_list_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            GridViewDataComboBoxColumn column = gv_group_list.Columns["FULLNAME"] as GridViewDataComboBoxColumn;
            string fullnametext = column.PropertiesComboBox.Items.FindByValue(e.NewValues["FULLNAME"]).Text;

            e.NewValues["ID"] = getNewID();
            e.NewValues["USER_ID"] = e.NewValues["FULLNAME"];
            e.NewValues["FULLNAME"] = fullnametext;
        }

        protected void gv_group_list_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            string test = e.Values["ID"].ToString();
        }

        private string getNewID()
        {
            string newID = "";
            string dateForID = DateTime.Now.ToString("yyyyMMdd");

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_DRS_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "SELECT max(ID) FROM USER_TABLE WHERE ID LIKE :ID";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("ID", string.Format("{0}{1}", dateForID, '%'));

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