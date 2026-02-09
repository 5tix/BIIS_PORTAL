
using BIIS_PORTAL.WSNominals;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Xml;

namespace BIIS_PORTAL.Interpol
{
    public class NominalService
    {
        nominalsSoapClient WSNom = new nominalsSoapClient();
        UserInformation _UserInformation;
        UsernameToken _UsernameToken;
        AdministrativeToken _AdministrativeToken;

        public NominalService(string user, string username, string password)
        {
            _UserInformation = new UserInformation();
            _UserInformation.Username = user;

            _UsernameToken = new UsernameToken();
            _UsernameToken.Username = username;
            _UsernameToken.Password = password;

            _AdministrativeToken = new AdministrativeToken();
            _AdministrativeToken.EnquiriesReference = "";
        }




        public BIIS_PORTAL.Interpol.Nominal.IPSGDatas  Search(string sName, string sForename, string sAgeMin, string sAgeMax, string sDateOfBirth, string sIdentity, string sEntityId, int iNbRecord)
        {

            //var list = new List<InterpolClient.FindNominal.Nominal.IPSGDatas>();

          
            var answer = WSNom.Search(_AdministrativeToken, _UserInformation, _UsernameToken, sName, sForename, sAgeMin, sAgeMax, sDateOfBirth, sIdentity, sEntityId, iNbRecord);


            
            if (answer.resultCode == Result.NO_ERROR)
            {
                

            
                return XMLToObject(answer.xmlData.OuterXml, typeof(BIIS_PORTAL.Interpol.Nominal.IPSGDatas)) as BIIS_PORTAL.Interpol.Nominal.IPSGDatas;


            }

            return null;


        }

        public BIIS_PORTAL.Interpol.Nominal.Detail.IPSGDatas GetDetail(string ItemId)
        {


            var answer = WSNom.Details(_AdministrativeToken, _UserInformation, _UsernameToken, ItemId);


            if (answer.resultCode == Result.NO_ERROR)
            {


                return XMLToObject(answer.xmlData.OuterXml, typeof(BIIS_PORTAL.Interpol.Nominal.Detail.IPSGDatas)) as BIIS_PORTAL.Interpol.Nominal.Detail.IPSGDatas;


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

        public class SearchResult
        {
            public string ItemId { get; set; }
            public string Score { get; set; }
            public string Name { get; set; }
            public string Forename { get; set; }
            public string Dob { get; set; }
            public string Nationality { get; set; }

            public string MainStatusId { get; set; }
            public string MainPurposeId { get; set; }
            public string OwnerOfficeId { get; set; }
        }

    }
}
