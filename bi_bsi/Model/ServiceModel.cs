using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class ServiceModel
    {
        private const string pricipal = "8002A3134C1C41AC9F72D5CF1DB97DDC";
        private const string dependent = "E2C98BD65B4E4A16B2801E1F72354B16";
        private const string inclustion = "2088BE7800E54EC58DD9A1551710EEFE";
        private const string issuance = "9C45EE401CBC4051901FEDD63CD5C860";
        private const string issuanceServicename = "Issuance of certificate of retention/reacquisition of philippine citizenship";

        public string Principal {
            get => pricipal;
        }
        public string Dependent {
            get => dependent;
        }
        public string Inclusion {
            get => inclustion;
        }
        public string Issuance {
            get => issuance;
        }
        public string IssuanceServiceName {
            get => issuanceServicename;
        }
    }
}