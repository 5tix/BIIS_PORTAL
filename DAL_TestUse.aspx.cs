using BIIS_PORTAL.DAL;
using BIIS_PORTAL.DAL.Repository.BI_ARP;
using BIIS_PORTAL.DAL.Repository.Common;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL
{
    public partial class DAL_TestUse : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            var connStr = ConfigurationManager.ConnectionStrings[""].ConnectionString;



            using (var uow = new UnitOfWork(connStr))
            {
               
                var repo = new ProfileRepository(uow);
                repo.Add(new DAL.Models.BI_ARP.Profile());
            }

            using (var uow = new UnitOfWork(connStr))
            {
                try
                {
                    uow.BeginTransaction();
                    var repo = new ProfileRepository(uow);
                    repo.Add(new DAL.Models.BI_ARP.Profile());

                    uow.CommitTransaction();
                }
                catch (Exception ex)
                {
                    uow.RollbackTransaction();
                }

               
            }





        }
    }
}