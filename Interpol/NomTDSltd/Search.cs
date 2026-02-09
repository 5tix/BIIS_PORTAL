using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BIIS_PORTAL.Interpol.NomTDSltd
{


    // NOTE: Generated code may require at least .NET Framework 4.5 or .NET Core/Standard 2.0.
    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:ws:tdawnsltd:search:response")]
    [System.Xml.Serialization.XmlRootAttribute(Namespace = "urn:interpol:ws:tdawnsltd:search:response", IsNullable = false)]
    public partial class IPSGDatas
    {

        private IPSGDatasHeader headerField;

        private IPSGDatasDatas datasField;

        /// <remarks/>
        public IPSGDatasHeader header
        {
            get
            {
                return this.headerField;
            }
            set
            {
                this.headerField = value;
            }
        }

        /// <remarks/>
        public IPSGDatasDatas datas
        {
            get
            {
                return this.datasField;
            }
            set
            {
                this.datasField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:ws:tdawnsltd:search:response")]
    public partial class IPSGDatasHeader
    {

        private object dateField;

        private object schema_versionField;

        private string generatorField;

        private string generator_versionField;

        private string language_idField;

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute(IsNullable = true)]
        public object date
        {
            get
            {
                return this.dateField;
            }
            set
            {
                this.dateField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute(IsNullable = true)]
        public object schema_version
        {
            get
            {
                return this.schema_versionField;
            }
            set
            {
                this.schema_versionField = value;
            }
        }

        /// <remarks/>
        public string generator
        {
            get
            {
                return this.generatorField;
            }
            set
            {
                this.generatorField = value;
            }
        }

        /// <remarks/>
        public string generator_version
        {
            get
            {
                return this.generator_versionField;
            }
            set
            {
                this.generator_versionField = value;
            }
        }

        /// <remarks/>
        public string language_id
        {
            get
            {
                return this.language_idField;
            }
            set
            {
                this.language_idField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:ws:tdawnsltd:search:response")]
    public partial class IPSGDatasDatas
    {

        private IPSGDatasDatasSearch searchField;

        /// <remarks/>
        public IPSGDatasDatasSearch search
        {
            get
            {
                return this.searchField;
            }
            set
            {
                this.searchField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:ws:tdawnsltd:search:response")]
    public partial class IPSGDatasDatasSearch
    {

        private IPSGDatasDatasSearchLink[] linkField;

        private object item_qualificationField;

        private IPSGDatasDatasSearchOrigin[] originField;

        private string domainField;

        private string queryField;

        private string item_idField;

        private string link_to_item_idField;

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("link")]
        public IPSGDatasDatasSearchLink[] link
        {
            get
            {
                return this.linkField;
            }
            set
            {
                this.linkField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute(IsNullable = true)]
        public object item_qualification
        {
            get
            {
                return this.item_qualificationField;
            }
            set
            {
                this.item_qualificationField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("origin")]
        public IPSGDatasDatasSearchOrigin[] origin
        {
            get
            {
                return this.originField;
            }
            set
            {
                this.originField = value;
            }
        }

        /// <remarks/>
        public string domain
        {
            get
            {
                return this.domainField;
            }
            set
            {
                this.domainField = value;
            }
        }

        /// <remarks/>
        public string query
        {
            get
            {
                return this.queryField;
            }
            set
            {
                this.queryField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlAttributeAttribute()]
        public string item_id
        {
            get
            {
                return this.item_idField;
            }
            set
            {
                this.item_idField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlAttributeAttribute()]
        public string link_to_item_id
        {
            get
            {
                return this.link_to_item_idField;
            }
            set
            {
                this.link_to_item_idField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:ws:tdawnsltd:search:response")]
    public partial class IPSGDatasDatasSearchLink
    {

        private string link_to_item_idField;

        private string link_qualificationField;

        /// <remarks/>
        public string link_to_item_id
        {
            get
            {
                return this.link_to_item_idField;
            }
            set
            {
                this.link_to_item_idField = value;
            }
        }

        /// <remarks/>
        public string link_qualification
        {
            get
            {
                return this.link_qualificationField;
            }
            set
            {
                this.link_qualificationField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:ws:tdawnsltd:search:response")]
    public partial class IPSGDatasDatasSearchOrigin
    {

        private IPSGDatasDatasSearchOriginLink[] linkField;

        private string item_qualificationField;

        private IPSGDatasDatasSearchOriginDocument[] documentField;

        private string status_idField;

        private string other_statusField;

        private string nameField;

        private string item_idField;

        private string link_to_item_idField;

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("link")]
        public IPSGDatasDatasSearchOriginLink[] link
        {
            get
            {
                return this.linkField;
            }
            set
            {
                this.linkField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute(IsNullable = true)]
        public string item_qualification
        {
            get
            {
                return this.item_qualificationField;
            }
            set
            {
                this.item_qualificationField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("document")]
        public IPSGDatasDatasSearchOriginDocument[] document
        {
            get
            {
                return this.documentField;
            }
            set
            {
                this.documentField = value;
            }
        }

        /// <remarks/>
        public string status_id
        {
            get
            {
                return this.status_idField;
            }
            set
            {
                this.status_idField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute(DataType = "integer")]
        public string other_status
        {
            get
            {
                return this.other_statusField;
            }
            set
            {
                this.other_statusField = value;
            }
        }

        /// <remarks/>
        public string name
        {
            get
            {
                return this.nameField;
            }
            set
            {
                this.nameField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlAttributeAttribute()]
        public string item_id
        {
            get
            {
                return this.item_idField;
            }
            set
            {
                this.item_idField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlAttributeAttribute()]
        public string link_to_item_id
        {
            get
            {
                return this.link_to_item_idField;
            }
            set
            {
                this.link_to_item_idField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:ws:tdawnsltd:search:response")]
    public partial class IPSGDatasDatasSearchOriginLink
    {

        private string link_to_item_idField;

        private string link_qualificationField;

        /// <remarks/>
        public string link_to_item_id
        {
            get
            {
                return this.link_to_item_idField;
            }
            set
            {
                this.link_to_item_idField = value;
            }
        }

        /// <remarks/>
        public string link_qualification
        {
            get
            {
                return this.link_qualificationField;
            }
            set
            {
                this.link_qualificationField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:ws:tdawnsltd:search:response")]
    public partial class IPSGDatasDatasSearchOriginDocument
    {

        private IPSGDatasDatasSearchOriginDocumentLink[] linkField;

        private string item_qualificationField;

        private string nrField;

        private string type_idField;

        private string country_of_issuance_idField;

        private string item_idField;

        private string link_to_item_idField;

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("link")]
        public IPSGDatasDatasSearchOriginDocumentLink[] link
        {
            get
            {
                return this.linkField;
            }
            set
            {
                this.linkField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute(IsNullable = true)]
        public string item_qualification
        {
            get
            {
                return this.item_qualificationField;
            }
            set
            {
                this.item_qualificationField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute(IsNullable = true)]
        public string nr
        {
            get
            {
                return this.nrField;
            }
            set
            {
                this.nrField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute(IsNullable = true)]
        public string type_id
        {
            get
            {
                return this.type_idField;
            }
            set
            {
                this.type_idField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute(IsNullable = true)]
        public string country_of_issuance_id
        {
            get
            {
                return this.country_of_issuance_idField;
            }
            set
            {
                this.country_of_issuance_idField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlAttributeAttribute()]
        public string item_id
        {
            get
            {
                return this.item_idField;
            }
            set
            {
                this.item_idField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlAttributeAttribute()]
        public string link_to_item_id
        {
            get
            {
                return this.link_to_item_idField;
            }
            set
            {
                this.link_to_item_idField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:ws:tdawnsltd:search:response")]
    public partial class IPSGDatasDatasSearchOriginDocumentLink
    {

        private string link_to_item_idField;

        private string link_qualificationField;

        /// <remarks/>
        public string link_to_item_id
        {
            get
            {
                return this.link_to_item_idField;
            }
            set
            {
                this.link_to_item_idField = value;
            }
        }

        /// <remarks/>
        public string link_qualification
        {
            get
            {
                return this.link_qualificationField;
            }
            set
            {
                this.link_qualificationField = value;
            }
        }
    }







}
