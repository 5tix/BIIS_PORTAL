using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.arp.reports
{
    public partial class profile1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["id"] == null)
                return;

            var searchId = Request.QueryString["id"].ToString();

            if (string.IsNullOrEmpty(searchId))
                return;

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ARP_CONN"].ConnectionString))
            {
                var profile = conn.QueryFirstOrDefault<Profile>("SELECT * FROM \"Profile\" Where \"Id\" = :id ", new { id = searchId });

                if (profile == null)
                    return;

                var ds = new ProfileDetailsPrinting1();


                ds.Profile = profile;

                var signature = conn.QueryFirstOrDefault<ProfileSignature>("SELECT * FROM \"ProfileSignatureImage\" Where \"ProfileId\" = :id ", new { id = searchId });

                ds.Signature = signature == null ? new ProfileSignature() : signature;

                var fingerprint = conn.QueryFirstOrDefault<ProfileFingerprintRecog>("SELECT * FROM \"ProfileFingerprintRecog\" Where \"ProfileId\" = :id ", new { id = searchId });

                ds.Fingerprints = fingerprint == null ? new ProfileFingerprintRecog() : fingerprint;


                var passport = conn.QueryFirstOrDefault<ProfilePassport>("SELECT * FROM \"ProfilePassport\" Where \"ProfileId\" = :id ", new { id = searchId });

                ds.Passport = passport == null ? new ProfilePassport() : passport;

                var address = conn.QueryFirstOrDefault<ProfilePHAddress>("SELECT \"LkPhProvince\".\"Province\", \"LkPhCityMun\".\"CityMunicipality\" as City, \"LkPhBarangay\".\"Barangay\",   \"ProfilePHAddress\".\"Address\" FROM \"ProfilePHAddress\" INNER JOIN \"LkPhProvince\" ON \"ProfilePHAddress\".\"Province\" = \"LkPhProvince\".\"Id\" INNER JOIN \"LkPhCityMun\" ON \"ProfilePHAddress\".\"City\" = \"LkPhCityMun\".\"Id\" AND \"LkPhCityMun\".\"ProvinceId\" = \"LkPhProvince\".\"Id\" INNER JOIN \"LkPhBarangay\" ON \"ProfilePHAddress\".\"Barangay\" = \"LkPhBarangay\".\"Id\" AND \"LkPhBarangay\".\"CityMunicipalityId\" = \"LkPhCityMun\".\"Id\" Where \"ProfileId\" = :id ", new { id = searchId });

                ds.PHAddress = address == null ? new ProfilePHAddress() : address;

                ds.PHAddress.Barangay = ds.PHAddress.Barangay.ToUpper();
                ds.PHAddress.Address = ds.PHAddress.Address.ToUpper();


                var location = conn.QueryFirstOrDefault<V_LocationCode>("SELECT * FROM \"V_LocationCode\" Where \"LocationCode\" = :locCode ", new { locCode = profile.LocationCode });

                ds.Profile.Location = location == null ? "" : location.LocationName;

                var report = new xrProfile1();
                var printId = Guid.NewGuid().ToString();
                var userName = Session["FULLNAME"] == null ? "" : Session["FULLNAME"].ToString();
                var userId = Session["USER_ID"] == null ? "" : Session["USER_ID"].ToString();
                var details = new
                {
                    ProfileId = profile.Id
                };


                var face = conn.QueryFirstOrDefault<ProfileFaceImage>("SELECT * FROM \"ProfileFaceImage\" Where \"ProfileId\" = :id ", new { id = searchId });
                ds.FaceImage = face;


                var arpOld = LoadOldArp(profile.Id);


                if(arpOld != null)
                {

                    if (string.IsNullOrEmpty(profile.CreatedBy))
                    {
                        profile.CreatedBy = arpOld.CreatedByName;
                        profile.Created = arpOld.DateCreated;

                        try
                        {
                            var exe1 = conn.Execute("UPDATE \"Profile\" SET \"Profile\".\"CreatedBy\" = :CreatedBy, \"Profile\".\"Created\" = :Created WHERE \"Profile\".\"Id\" = :Id  ", new { CreatedBy = profile.CreatedBy, Created = profile.Created, Id = profile.Id });
                        }
                        catch (Exception ex)
                        {

                        }


                    }



                    if (ds.FaceImage == null || ds.FaceImage.Face == null)
                    {
                        ds.FaceImage = new ProfileFaceImage() { Face = arpOld.Face };


                        try
                        {

                            var exe3 = conn.Execute("UPDATE \"ProfileFaceImage\" SET \"ProfileFaceImage\".\"Face\" = :Face WHERE \"ProfileFaceImage\".\"ProfileId\" = :ProfileId", new { Face = arpOld.Face, ProfileId = profile.Id });
                        }
                        catch (Exception ex)
                        {

                        }



                    }

                    if(ds.Fingerprints == null || ds.Fingerprints.GetFingerprints().All(all => all == null))
                    {
                        ds.Fingerprints = new ProfileFingerprintRecog()
                        {
                            F1 = arpOld.F1,
                            F2 = arpOld.F2,
                            F3 =arpOld.F3,
                            F4 = arpOld.F4,
                            F5 = arpOld.F5,
                            F6 = arpOld.F6,
                            F7 = arpOld.F7,
                            F8 = arpOld.F8,
                            F9 = arpOld.F9,
                            F10 = arpOld.F10,
                            ProfileId = profile.Id
                        };

                        try
                        {
                            var exe2 = conn.Execute("UPDATE \"ProfileFingerprintRecog\" SET F1 = :F1, F2 = :F2, F3 = :F3, F4 = :F4, F5 = :F5, F6 = :F6, F7 = :F7, F8 = :F8, F9 = :F9, F10 = :F10 WHERE \"ProfileId\" = :ProfileId", ds.Fingerprints);
                        }
                        catch (Exception ex)
                        {

                        }
                    
                    }


                }

                



             



                var list = new List<ProfileDetailsPrinting1>();
                list.Add(ds);

                report.DataSource = list;

                report.Parameters["PrintedBy"].Value = Session["FULLNAME"] == null ? "" : Session["FULLNAME"];
                report.Parameters["PID"].Value = printId;

                try
                {
                      conn.Execute("Insert Into \"Z_PrintingLogs\" (\"Id\", \"PrintByUserId\", \"PrintByUserFullName\", \"ReportType\", \"PrintId\", \"PrintDetails\") Values (:Id, :PrintByUserId, :PrintByUserFullName, :ReportType, :PrintId, :PrintDetails)", new Z_PrintingLogs() { PrintId = printId, PrintByUserFullName = userName, PrintByUserId = userId, ReportType = "Profile1", PrintDetails = Newtonsoft.Json.JsonConvert.SerializeObject(details) });
                }
                catch (Exception)
                {

                }


                ASPxWebDocumentViewer1.OpenReport(report);

            }
        }



        ProfileOld LoadOldArp(string profileId)
        {

            var personId = Guid.Parse(profileId);
            ProfileOld result = null;

            var connOLD = new SqlConnection(ConfigurationManager.ConnectionStrings["ARPConnectionString"].ConnectionString);

            try
            {
                connOLD.Open();
            }
            catch (Exception ex)
            {
                return null;
            }

            try
            {
                result = connOLD.QueryFirstOrDefault<ProfileOld>("SELECT Application.PersonId as Id, Application.Assn as SSRN, Application.LocationCode, Application.DateCreated, Application.CreatedBy, \"User\".Name as CreatedByName FROM Application LEFT JOIN \"User\"  ON Application.CreatedBy = \"User\".UserId WHERE Application.PersonId = @personId", new { personId });

                if (result == null)
                {
                    return null;
                }

                result.Face = GetImageFromOldDb(ref connOLD, result.SSRN, 1);



                result.F1 = GetImageFromOldDb(ref connOLD, result.SSRN, 35);
                result.F2 = GetImageFromOldDb(ref connOLD, result.SSRN, 34);
                result.F3 = GetImageFromOldDb(ref connOLD, result.SSRN, 33);
                result.F4 = GetImageFromOldDb(ref connOLD, result.SSRN, 32);
                result.F5 = GetImageFromOldDb(ref connOLD, result.SSRN, 31);
                result.F6 = GetImageFromOldDb(ref connOLD, result.SSRN, 40);
                result.F7 = GetImageFromOldDb(ref connOLD, result.SSRN, 39);
                result.F8 = GetImageFromOldDb(ref connOLD, result.SSRN, 38);
                result.F9 = GetImageFromOldDb(ref connOLD, result.SSRN, 37);
                result.F10 = GetImageFromOldDb(ref connOLD, result.SSRN, 36);

                try
                {
                    connOLD.Close();
                    connOLD.Dispose();


                }
                catch (Exception ex)
                {

                    throw;
                }
              
                return result;

            }
            catch (Exception ex)
            {
                return null;
            }





        }

        byte[] GetImageFromOldDb(ref SqlConnection conn, string ssrn, int imgId)
        {
            try
            {
                return conn.QueryFirstOrDefault<byte[]>("sp_GetImageFromFile", new { SSRN_ID = ssrn, IMAGE_TYPE = imgId }, commandType: System.Data.CommandType.StoredProcedure);
            }
            catch (Exception ex)
            {
                return null;
            }


        }


        public class ProfileOld

        {
            public Guid Id { get; set; }

            public string ProfileId => Id.ToString().ToLower();
            public string SSRN { get; set; }
            public string LocationCode { get; set; }
            public DateTime DateCreated { get; set; }
            public Guid CreatedBy { get; set; }
            public string CreatedByName { get; set; }

            public byte[] Face { get; set; }

            public byte[] F1 { get; set; }
            public byte[] F2 { get; set; }
            public byte[] F3 { get; set; }
            public byte[] F4 { get; set; }
            public byte[] F5 { get; set; }
            public byte[] F6 { get; set; }
            public byte[] F7 { get; set; }
            public byte[] F8 { get; set; }
            public byte[] F9 { get; set; }
            public byte[] F10 { get; set; }

        }


    }
}