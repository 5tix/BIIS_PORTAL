
using BIIS_PORTAL.WSTDAWNSLTD;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Xml;

namespace BIIS_PORTAL.Interpol
{
    public class TDAWNSLTDService
    {
        NOMTDSoapClient WSTDAWN = new NOMTDSoapClient();
        UserInformation _UserInformation;
        UsernameToken _UsernameToken;
        AdministrativeToken _AdministrativeToken;

        public TDAWNSLTDService(string user, string username, string password)
        {
            _UserInformation = new UserInformation();
            _UserInformation.Username = user;

            _UsernameToken = new UsernameToken();
            _UsernameToken.Username = username;
            _UsernameToken.Password = password;

            _AdministrativeToken = new AdministrativeToken();
            _AdministrativeToken.EnquiriesReference = "";
        }


        public class SearchResult
        {
            public string ItemId { get; set; }
            public string NR { get; set; }
            public string TypeId { get; set; }
            public string CountryOfIssuanceId { get; set; }
        }

        public BIIS_PORTAL.Interpol.NomTDSltd.IPSGDatas Search(string DIN, string CountryOfRegistration, string TypeOfDocument)
        {
            var list = new List<SearchResult>();

            var answer = WSTDAWN.Search(_AdministrativeToken, _UserInformation, _UsernameToken, DIN, CountryOfRegistration, TypeOfDocument, 20);

            if (answer.resultCode == Result.NO_ERROR)
            {


                return XMLToObject(answer.xmlData.OuterXml, typeof(BIIS_PORTAL.Interpol.NomTDSltd.IPSGDatas)) as BIIS_PORTAL.Interpol.NomTDSltd.IPSGDatas;



            }

            return null;
        }


        public BIIS_PORTAL.Interpol.Nominal.Detail.IPSGDatas GetDetail(string ItemId)
        {

            var ans = WSTDAWN.Details(_AdministrativeToken, _UserInformation, _UsernameToken, ItemId);


            if(ans.resultCode == Result.NO_ERROR)
            {
              
                return XMLToObject(ans.xmlData.OuterXml, typeof(BIIS_PORTAL.Interpol.Nominal.Detail.IPSGDatas)) as BIIS_PORTAL.Interpol.Nominal.Detail.IPSGDatas;

            }

            return null;

           
        }

        private Object XMLToObject(string xml, Type objectType)
        {
            System.IO.StringReader strReader = null;
            System.Xml.Serialization.XmlSerializer serializer = null;
            System.Xml.XmlTextReader xmlReader = null;
            Object obj = null;
            try
            {
                strReader = new System.IO.StringReader(xml);
                serializer = new System.Xml.Serialization.XmlSerializer(objectType);
                xmlReader = new System.Xml.XmlTextReader(strReader);
                obj = serializer.Deserialize(xmlReader);
            }
            catch (Exception exp)
            {
                throw new Exception("Error Sa Conversion: " + exp.Message);
            }
            finally
            {
                if (xmlReader != null)
                {
                    xmlReader.Close();
                }
                if (strReader != null)
                {
                    strReader.Close();
                }
            }
            return obj;
        }
    }
}
