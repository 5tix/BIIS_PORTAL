using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BIIS_PORTAL.Interpol.NomTDSltd.Detail
{


    // NOTE: Generated code may require at least .NET Framework 4.5 or .NET Core/Standard 2.0.
    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:ws:tdawnsltd:detail:response")]
    [System.Xml.Serialization.XmlRootAttribute(Namespace = "urn:interpol:ws:tdawnsltd:detail:response", IsNullable = false)]
    public partial class IPSGDatas
    {

        private IPSGDatasHeader headerField;

        private IPSGDatasOrigin[] datasField;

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
        [System.Xml.Serialization.XmlArrayItemAttribute("origin", IsNullable = false)]
        public IPSGDatasOrigin[] datas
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
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:ws:tdawnsltd:detail:response")]
    public partial class IPSGDatasHeader
    {

        private object dateField;

        private object typeField;

        private object refField;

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
        public object type
        {
            get
            {
                return this.typeField;
            }
            set
            {
                this.typeField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute(IsNullable = true)]
        public object @ref
        {
            get
            {
                return this.refField;
            }
            set
            {
                this.refField = value;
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
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:ws:tdawnsltd:detail:response")]
    public partial class IPSGDatasOrigin
    {

        private IPSGDatasOriginLink[] linkField;

        private string item_qualificationField;

        private IPSGDatasOriginDocument[] documentField;

        private string status_idField;

        private string other_statusField;

        private string nameField;

        private string item_idField;

        private string link_to_item_idField;

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("link")]
        public IPSGDatasOriginLink[] link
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
        public IPSGDatasOriginDocument[] document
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
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:ws:tdawnsltd:detail:response")]
    public partial class IPSGDatasOriginLink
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
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:ws:tdawnsltd:detail:response")]
    public partial class IPSGDatasOriginDocument
    {

        private IPSGDatasOriginDocumentLink[] linkField;

        private string item_qualificationField;

        private IPSGDatasOriginDocumentTheft theftField;

        private IPSGDatasOriginDocumentInvestigation investigationField;

        private string nrField;

        private string type_idField;

        private string place_of_issuanceField;

        private string country_of_issuance_idField;

        private string office_referenceField;

        private string batch_first_identField;

        private string batch_last_identField;

        private string batch_idField;

        private string item_idField;

        private string link_to_item_idField;

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("link")]
        public IPSGDatasOriginDocumentLink[] link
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
        public IPSGDatasOriginDocumentTheft theft
        {
            get
            {
                return this.theftField;
            }
            set
            {
                this.theftField = value;
            }
        }

        /// <remarks/>
        public IPSGDatasOriginDocumentInvestigation investigation
        {
            get
            {
                return this.investigationField;
            }
            set
            {
                this.investigationField = value;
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
        public string place_of_issuance
        {
            get
            {
                return this.place_of_issuanceField;
            }
            set
            {
                this.place_of_issuanceField = value;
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
        [System.Xml.Serialization.XmlElementAttribute(IsNullable = true)]
        public string office_reference
        {
            get
            {
                return this.office_referenceField;
            }
            set
            {
                this.office_referenceField = value;
            }
        }

        /// <remarks/>
        public string batch_first_ident
        {
            get
            {
                return this.batch_first_identField;
            }
            set
            {
                this.batch_first_identField = value;
            }
        }

        /// <remarks/>
        public string batch_last_ident
        {
            get
            {
                return this.batch_last_identField;
            }
            set
            {
                this.batch_last_identField = value;
            }
        }

        /// <remarks/>
        public string batch_id
        {
            get
            {
                return this.batch_idField;
            }
            set
            {
                this.batch_idField = value;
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
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:ws:tdawnsltd:detail:response")]
    public partial class IPSGDatasOriginDocumentLink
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
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:ws:tdawnsltd:detail:response")]
    public partial class IPSGDatasOriginDocumentTheft
    {

        private IPSGDatasOriginDocumentTheftLink[] linkField;

        private string item_qualificationField;

        private string country_idField;

        private string reporting_country_idField;

        private string dateField;

        private string place_idField;

        private string db_last_updated_onField;

        private string db_insert_onField;

        private string db_review_dateField;

        private string typeField;

        private string type_idField;

        private string item_idField;

        private string link_to_item_idField;

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("link")]
        public IPSGDatasOriginDocumentTheftLink[] link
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
        public string country_id
        {
            get
            {
                return this.country_idField;
            }
            set
            {
                this.country_idField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute(IsNullable = true)]
        public string reporting_country_id
        {
            get
            {
                return this.reporting_country_idField;
            }
            set
            {
                this.reporting_country_idField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute(IsNullable = true)]
        public string date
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
        public string place_id
        {
            get
            {
                return this.place_idField;
            }
            set
            {
                this.place_idField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute(IsNullable = true)]
        public string db_last_updated_on
        {
            get
            {
                return this.db_last_updated_onField;
            }
            set
            {
                this.db_last_updated_onField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute(IsNullable = true)]
        public string db_insert_on
        {
            get
            {
                return this.db_insert_onField;
            }
            set
            {
                this.db_insert_onField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute(IsNullable = true)]
        public string db_review_date
        {
            get
            {
                return this.db_review_dateField;
            }
            set
            {
                this.db_review_dateField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute(IsNullable = true)]
        public string type
        {
            get
            {
                return this.typeField;
            }
            set
            {
                this.typeField = value;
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
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:ws:tdawnsltd:detail:response")]
    public partial class IPSGDatasOriginDocumentTheftLink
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
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:ws:tdawnsltd:detail:response")]
    public partial class IPSGDatasOriginDocumentInvestigation
    {

        private IPSGDatasOriginDocumentInvestigationLink[] linkField;

        private string item_qualificationField;

        private IPSGDatasOriginDocumentInvestigationAdd_info add_infoField;

        private string statusField;

        private string item_idField;

        private string link_to_item_idField;

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("link")]
        public IPSGDatasOriginDocumentInvestigationLink[] link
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
        public IPSGDatasOriginDocumentInvestigationAdd_info add_info
        {
            get
            {
                return this.add_infoField;
            }
            set
            {
                this.add_infoField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute(IsNullable = true)]
        public string status
        {
            get
            {
                return this.statusField;
            }
            set
            {
                this.statusField = value;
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
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:ws:tdawnsltd:detail:response")]
    public partial class IPSGDatasOriginDocumentInvestigationLink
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
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:ws:tdawnsltd:detail:response")]
    public partial class IPSGDatasOriginDocumentInvestigationAdd_info
    {

        private IPSGDatasOriginDocumentInvestigationAdd_infoLink[] linkField;

        private string item_qualificationField;

        private string valueField;

        private string item_idField;

        private string link_to_item_idField;

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("link")]
        public IPSGDatasOriginDocumentInvestigationAdd_infoLink[] link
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
        public string value
        {
            get
            {
                return this.valueField;
            }
            set
            {
                this.valueField = value;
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
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:ws:tdawnsltd:detail:response")]
    public partial class IPSGDatasOriginDocumentInvestigationAdd_infoLink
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
