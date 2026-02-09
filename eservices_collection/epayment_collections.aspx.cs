using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Text.RegularExpressions;
using System.Threading.Tasks;
using System.Web.UI;
using Dapper;
using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;

namespace BIIS_PORTAL.eservices_collection
{
    public partial class epayment_collections : Page
    {
        protected async void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                deDateFrom.Value = new DateTime(DateTime.Now.Year, DateTime.Now.Month, 1);
                deDateTo.Value = new DateTime(DateTime.Now.Year, DateTime.Now.Month, DateTime.Now.Day);
            }

            await PopulateGridAsync(pcTransactionTypes.ActiveTabIndex);

        }

        async Task PopulateGridAsync(int transactionTypeTabIndex)
        {
            switch (transactionTypeTabIndex)
            {
                case 0:
                    VisaWaiverMiscellanousContentControl1.GvVisaWaiverMiscCollections.DataSource = await EPaymentCollectionsRepository.GetAllMiscellaneousItmFeesByAppNameCreatedFromAndCreatedToAsync("VISA WAIVER (ONLINE)", Convert.ToDateTime(deDateFrom.Value), Convert.ToDateTime(deDateTo.Value));

                    VisaWaiverExpressContentControl1.GvVisaWaiverExpressCollections.DataSource =
                        await EPaymentCollectionsRepository.GetAllExpressItmFeesByAppNameCreatedFromAndCreatedToAsync("VISA WAIVER (ONLINE)",
                            Convert.ToDateTime(deDateFrom.Value), Convert.ToDateTime(deDateTo.Value));

                    VisaWaiverMiscellanousContentControl1.GvVisaWaiverMiscCollections.DataBind();
                    VisaWaiverExpressContentControl1.GvVisaWaiverExpressCollections.DataBind();
                    break;
                case 1:
                    EccBMiscellaneousContentControl1.GvEccBMiscCollections.DataSource = await EPaymentCollectionsRepository.GetAllMiscellaneousItmFeesByAppNameCreatedFromAndCreatedToAsync("ECC B (ONLINE)", Convert.ToDateTime(deDateFrom.Value), Convert.ToDateTime(deDateTo.Value));
                    EccBExpressContentControl1.GvEccBExpressCollections.DataSource =
                        await EPaymentCollectionsRepository.GetAllExpressItmFeesByAppNameCreatedFromAndCreatedToAsync("ECC B (ONLINE)",
                            Convert.ToDateTime(deDateFrom.Value), Convert.ToDateTime(deDateTo.Value));
                    EccBMiscellaneousContentControl1.GvEccBMiscCollections.DataBind();
                    EccBExpressContentControl1.GvEccBExpressCollections.DataBind();
                    break;
                case 2:
                    WegMiscContentControl1.GvWegMiscCollections.DataSource = await EPaymentCollectionsRepository.GetAllExpressItmFeesByAppNameCreatedFromAndCreatedToAsync("WEG (ONLINE)", Convert.ToDateTime(deDateFrom.Value), Convert.ToDateTime(deDateTo.Value));
                    WegExpressContentControl1.GvWegExpressCollections.DataSource =
                        await EPaymentCollectionsRepository.GetAllExpressItmFeesByAppNameCreatedFromAndCreatedToAsync("WEG (ONLINE)",
                            Convert.ToDateTime(deDateFrom.Value), Convert.ToDateTime(deDateTo.Value));
                    WegMiscContentControl1.GvWegMiscCollections.DataBind();
                    WegExpressContentControl1.GvWegExpressCollections.DataBind();
                    break;
            }
        }

        protected async void cpCollections_OnCallback(object sender, CallbackEventArgsBase e)
        {
            string[] action = e.Parameter.Split(';');
            switch (action[0])
            {
                case "search":
                    await PopulateGridAsync(pcTransactionTypes.ActiveTabIndex);
                    break;
            }
        }

        protected async void pcTransactionTypes_OnActiveTabChanged(object source, TabControlEventArgs e)
        {
            await PopulateGridAsync(e.Tab.Index);
        }
    }

    public class EPaymentCollectionsModel
    {
        public string ID { get; set; }
        public string OR_ID { get; set; }
        public string EOR_ID { get; set; }
        public string APP_NAME { get; set; }
        public string APPTYPE_ID { get; set; }
        public string REF_NO { get; set; }
        public string FIRSTNAME { get; set; }
        public string LASTNAME { get; set; }
        public string MIDDLENAME { get; set; }
        public string PAYOR_NAME => $"{LASTNAME}, {FIRSTNAME}";
        public string EPAYMENT_RECEIPTNO { get; set; }
        public string PAYMENT_CHANNEL { get; set; }

        private string responsibilityCenterCode;
        public string RESPONSIBILITY_CENTER_CODE
        {
            get => string.IsNullOrEmpty(responsibilityCenterCode) ? "15-003-00-00000" : responsibilityCenterCode;
            set => responsibilityCenterCode = value;
        }

        private string prexcPap;

        public string PREXC_PAP
        {
            get => string.IsNullOrEmpty(prexcPap) ? "3000000000000000" : prexcPap;
            set => prexcPap = value;
        }

        private string _particulars;

        public string PARTICULARS
        {
            get => string.IsNullOrEmpty(_particulars) ? "Standard Immigration Fees" : _particulars;
            set => _particulars = value;
        }

        public int? QTY { get; set; }
        public string ITEM_FEE { get; set; }
        public DateTime? CREATED { get; set; }
        public string ITM_ID { get; set; }
        public double P_0003 { get; set; }
        public double P_0010 { get; set; }
        public double P_0019 { get; set; }
        public double P_0020 { get; set; }
        public double P_20001 { get; set; }
        public double P_20002 { get; set; }
        public double P_20010 { get; set; }
        public double P_20011 { get; set; }
        public double P_20014 { get; set; }
        public double P_20015 { get; set; }
        public double P_20017 { get; set; }
        public double P_20102 { get; set; }
        public double P_30006 { get; set; }
        public double P_88888 { get; set; }
        public double P_99999 { get; set; }

        public double SUBTOTAL_MISC => P_0003 + P_0010 + P_0019 + P_20001 + P_20002 + P_20010 + P_20011 + P_20014 + P_20015 + P_20017 + P_20102 + P_30006 + P_99999;
        public double SUBTOTAL_EXPRESS => P_0020 + P_88888;
        public double TOTAL_PER_AR => SUBTOTAL_MISC + SUBTOTAL_EXPRESS;
    }

    public abstract class EPaymentCollectionsRepository
    {
        public static void GetDatesFromQuery(string query, out DateTime startDate, out DateTime endDate)
        {
            // Regex pattern to match the date strings
            string pattern = @"#(\d{4}-\d{2}-\d{2})#";

            // Use Regex.Match to find the two date strings in the query
            var matches = Regex.Matches(query, pattern);

            if (matches.Count != 2)
            {
                throw new ArgumentException("Query must contain exactly two date strings in the format '#YYYY-MM-DD#'");
            }

            // Parse the matched strings into DateTime objects
            startDate = DateTime.ParseExact(matches[0].Groups[1].Value, "yyyy-MM-dd", null);
            endDate = DateTime.ParseExact(matches[1].Groups[1].Value, "yyyy-MM-dd", null);
        }

        private static async Task<T> StaticWithConnectionAsync<T>(Func<IDbConnection, Task<T>> getData, string connectionStringName = "BI_VAIS_2")
        {
            try
            {
                using (IDbConnection connection = new OracleConnection(ConfigurationManager.ConnectionStrings[connectionStringName].ConnectionString))
                {
                    return await getData(connection);
                }
            }
            catch (OracleException exception)
            {
                throw new Exception("WithConnection() experienced a database exception (not a timeout)", exception);
            }
            catch (Exception exception)
            {
                throw new Exception("Exception has been occurred.", exception);
            }
        }

        public static async Task<IEnumerable<EPaymentCollectionsModel>> GetAllExpressItmFeesByAppNameCreatedFromAndCreatedToAsync(string appName, DateTime createdFrom, DateTime createdTo)
        {
            return await StaticWithConnectionAsync(async connection => await connection.QueryAsync<EPaymentCollectionsModel>(
                @"SELECT * FROM 
(SELECT A.ITEM_FEE, A.QTY, B.ID ITM_ID, C.ID, C.OR_ID, C.EOR_ID, C.APP_NAME, C.APPTYPE_ID, C.REF_NO, C.CREATED, D.LASTNAME, D.FIRSTNAME, D.MIDDLENAME, E.EPAYMENT_RECEIPTNO, E.PAYMENT_CHANNEL
FROM BI_VAIS_2.APP_FEES A
INNER JOIN BI_VAIS_2.ITM_FEES B ON A.ITMFEE_ID = B.ID
INNER JOIN BI_VAIS_2.APPS C ON C.ID = A.APP_ID 
INNER JOIN BI_VAIS_2.APP_PROFILES D ON C.ID = D.APP_ID 
INNER JOIN BI_ESERVICES.EPAYMENT_TRANSACTION E ON E.REFNO = A.APP_ID 
WHERE C.APP_NAME = :APP_NAME AND C.CREATED >= :CREATED_FROM AND C.CREATED <= :CREATED_TO AND C.OR_ID IS NOT NULL AND B.LBP_ACCT = 'ELF')
PIVOT (SUM(ITEM_FEE * QTY) FOR ITM_ID IN ('0020' P_0020, '88888' P_88888))", new { APP_NAME = appName, CREATED_FROM = createdFrom, CREATED_TO = createdTo }));
        }

        public static async Task<IEnumerable<EPaymentCollectionsModel>> GetAllMiscellaneousItmFeesByAppNameCreatedFromAndCreatedToAsync(string appName, DateTime createdFrom, DateTime createdTo)
        {
            return await StaticWithConnectionAsync(async connection => await connection.QueryAsync<EPaymentCollectionsModel>(
                @"SELECT * FROM 
                    (SELECT A.ITEM_FEE, A.QTY, B.ID ITM_ID, C.ID, C.OR_ID, C.EOR_ID, C.APP_NAME, C.APPTYPE_ID, C.REF_NO, C.CREATED, D.LASTNAME, D.FIRSTNAME, D.MIDDLENAME, E.EPAYMENT_RECEIPTNO, E.PAYMENT_CHANNEL
            FROM BI_VAIS_2.APP_FEES A
            INNER JOIN BI_VAIS_2.ITM_FEES B ON A.ITMFEE_ID = B.ID
            INNER JOIN BI_VAIS_2.APPS C ON C.ID = A.APP_ID
            INNER JOIN BI_VAIS_2.APP_PROFILES D ON C.ID = D.APP_ID
            INNER JOIN BI_ESERVICES.EPAYMENT_TRANSACTION E ON E.REFNO = A.APP_ID
            WHERE C.APP_NAME = :APP_NAME AND C.CREATED >= :CREATED_FROM AND C.CREATED <= :CREATED_TO AND C.OR_ID IS NOT NULL AND B.LBP_ACCT != 'ELF')
            PIVOT(SUM(ITEM_FEE * QTY) FOR ITM_ID IN('0003' P_0003, '0010' P_0010, '0019' P_0019, '20001' P_20001, '20002' P_20002, '20010' P_20010, '20011' P_20011, '20014' P_20014, '20015' P_20015, '20017' P_20017, '20102' P_20102, '30006' P_30006, '99999' P_99999))", new { APP_NAME = appName, CREATED_FROM = createdFrom, CREATED_TO = createdTo }));
        }

        public static async Task<IEnumerable<EPaymentCollectionsModel>> GetAllItmFeesByAppNameCreatedFromAndCreatedToAsync(string appName, DateTime createdFrom, DateTime createdTo)
        {
            return await StaticWithConnectionAsync(async connection => await connection.QueryAsync<EPaymentCollectionsModel>(
                @"SELECT * FROM 
                    (SELECT A.ITEM_FEE, A.QTY, B.ID ITM_ID, C.ID, C.OR_ID, C.EOR_ID, C.APP_NAME, C.APPTYPE_ID, C.REF_NO, C.CREATED, D.LASTNAME, D.FIRSTNAME, D.MIDDLENAME, E.EPAYMENT_RECEIPTNO, E.PAYMENT_CHANNEL
            FROM BI_VAIS_2.APP_FEES A
            INNER JOIN BI_VAIS_2.ITM_FEES B ON A.ITMFEE_ID = B.ID
            INNER JOIN BI_VAIS_2.APPS C ON C.ID = A.APP_ID
            INNER JOIN BI_VAIS_2.APP_PROFILES D ON C.ID = D.APP_ID
            INNER JOIN BI_ESERVICES.EPAYMENT_TRANSACTION E ON E.REFNO = A.APP_ID
            WHERE C.APP_NAME = :APP_NAME AND C.CREATED >= :CREATED_FROM AND C.CREATED <= :CREATED_TO AND C.OR_ID IS NOT NULL)
            PIVOT(SUM(ITEM_FEE * QTY) FOR ITM_ID IN('0003' P_0003, '0010' P_0010, '0019' P_0019, '0020' P_0020, '20001' P_20001, '20002' P_20002, '20010' P_20010, '20011' P_20011, '20014' P_20014, '20015' P_20015, '20017' P_20017, '20102' P_20102, '30006' P_30006, '88888' P_88888, '99999' P_99999))", new { APP_NAME = appName, CREATED_FROM = createdFrom, CREATED_TO = createdTo }));
        }


    }
}