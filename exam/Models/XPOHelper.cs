using DevExpress.Xpo;
using DevExpress.Xpo.DB;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BI_EXAM.Models
{
    public class XpoHelper
    {
        public static void OnSaving(object xpObject, DevExpress.Xpo.Metadata.XPClassInfo classInfo)
        {
            foreach (DevExpress.Xpo.Metadata.XPMemberInfo pp in classInfo.PersistentProperties)
            {
                if (pp.IsCollection || pp.IsReadOnly || pp.IsKey || pp.MemberType.Name != "String")
                    continue;

                object propValue = pp.GetValue(xpObject);
                if (propValue == null)
                    continue;

                //if (pp.HasAttribute(typeof(ClientProfiling.Database.Annotations.IgnoredToUpperAttribute)))
                //{
                //    propValue = propValue.ToString().Trim();
                //}
                //else
                //{
                propValue = propValue.ToString().Trim().ToUpper();
                //}

                // if (propValue.ToString() == "NA" || propValue.ToString() == "N/A")
                //  propValue = null;

                pp.SetValue(xpObject, propValue);

            }
        }

        
        public static Session GetNewSession()
        {
            return new Session(DataLayer);
        }

        public static UnitOfWork GetNewUnitOfWork()
        {
            return new UnitOfWork(DataLayer);
        }

        private readonly static object lockObject = new object();

        static volatile IDataLayer fDataLayer;
        static IDataLayer DataLayer
        {
            get
            {
                if (fDataLayer == null)
                {
                    lock (lockObject)
                    {
                        if (fDataLayer == null)
                        {
                            fDataLayer = GetDataLayer();
                        }
                    }
                }
                return fDataLayer;
            }
        }

        private static IDataLayer GetDataLayer()
        {
            XpoDefault.Session = null;

            string conn = System.Configuration.ConfigurationManager.ConnectionStrings["BI_EXAM_XPO"].ConnectionString;

            conn = XpoDefault.GetConnectionPoolString(conn);

            DevExpress.Xpo.Metadata.XPDictionary dict = new DevExpress.Xpo.Metadata.ReflectionDictionary();

            IDataStore store = XpoDefault.GetConnectionProvider(conn, AutoCreateOption.DatabaseAndSchema);

            dict.GetDataStoreSchema(ConnectionHelper.persistentTypes);

            IDataLayer dl = new ThreadSafeDataLayer(dict, store);

            return dl;
        }

    }



}