using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BIIS_PORTAL.Interpol.Nominal.Detail
{


    // NOTE: Generated code may require at least .NET Framework 4.5 or .NET Core/Standard 2.0.
    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    [System.Xml.Serialization.XmlRootAttribute(Namespace = "urn:interpol:find:nominal:detail:response", IsNullable = false)]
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
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasHeader
    {

        private object schema_versionField;

        private string generatorField;

        private string generator_versionField;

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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatas
    {

        private IPSGDatasDatasOrigin originField;

        /// <remarks/>
        public IPSGDatasDatasOrigin origin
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOrigin
    {

        private IPSGDatasDatasOriginNominal nominalField;

        private string status_idField;

        private string other_statusField;

        private string nameField;

        private string item_idField;

        /// <remarks/>
        public IPSGDatasDatasOriginNominal nominal
        {
            get
            {
                return this.nominalField;
            }
            set
            {
                this.nominalField = value;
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominal
    {

        private IPSGDatasDatasOriginNominalAdd_info[] add_infoField;

        private IPSGDatasDatasOriginNominalAlias[] aliasField;

        private IPSGDatasDatasOriginNominalCaution[] cautionField;

        private IPSGDatasDatasOriginNominalDocument[] documentField;

        private IPSGDatasDatasOriginNominalEvent[] eventField;

        private IPSGDatasDatasOriginNominalFile[] fileField;

        private IPSGDatasDatasOriginNominalCitizen_of[] nationalitiesField;

        private IPSGDatasDatasOriginNominalVisit_place[] visit_placeField;

        private string nameField;

        private string name_at_birthField;

        private string name_original_scriptField;

        private string forenameField;

        private string forename_original_scriptField;

        private string sex_idField;

        private string date_of_birthField;

        private string place_of_birthField;

        private string country_of_birth_idField;

        private bool identity_confirmedField;

        private string height_minField;

        private string weight_minField;

        private string hair_idField;

        private string eyes_idField;

        private string build_idField;

        private IPSGDatasDatasOriginNominalFather fatherField;

        private IPSGDatasDatasOriginNominalMother motherField;

        private string deletion_modeField;

        private string owner_office_idField;

        private IPSGDatasDatasOriginNominalInterpol_informations interpol_informationsField;

        private string db_last_updated_onField;

        private string db_review_dateField;

        private string item_idField;

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("add_info")]
        public IPSGDatasDatasOriginNominalAdd_info[] add_info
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
        [System.Xml.Serialization.XmlElementAttribute("alias")]
        public IPSGDatasDatasOriginNominalAlias[] alias
        {
            get
            {
                return this.aliasField;
            }
            set
            {
                this.aliasField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("caution")]
        public IPSGDatasDatasOriginNominalCaution[] caution
        {
            get
            {
                return this.cautionField;
            }
            set
            {
                this.cautionField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("document")]
        public IPSGDatasDatasOriginNominalDocument[] document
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
        [System.Xml.Serialization.XmlElementAttribute("event")]
        public IPSGDatasDatasOriginNominalEvent[] @event
        {
            get
            {
                return this.eventField;
            }
            set
            {
                this.eventField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("file")]
        public IPSGDatasDatasOriginNominalFile[] file
        {
            get
            {
                return this.fileField;
            }
            set
            {
                this.fileField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlArrayItemAttribute("citizen_of", IsNullable = false)]
        public IPSGDatasDatasOriginNominalCitizen_of[] nationalities
        {
            get
            {
                return this.nationalitiesField;
            }
            set
            {
                this.nationalitiesField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("visit_place")]
        public IPSGDatasDatasOriginNominalVisit_place[] visit_place
        {
            get
            {
                return this.visit_placeField;
            }
            set
            {
                this.visit_placeField = value;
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
        public string name_at_birth
        {
            get
            {
                return this.name_at_birthField;
            }
            set
            {
                this.name_at_birthField = value;
            }
        }

        /// <remarks/>
        public string name_original_script
        {
            get
            {
                return this.name_original_scriptField;
            }
            set
            {
                this.name_original_scriptField = value;
            }
        }

        /// <remarks/>
        public string forename
        {
            get
            {
                return this.forenameField;
            }
            set
            {
                this.forenameField = value;
            }
        }

        /// <remarks/>
        public string forename_original_script
        {
            get
            {
                return this.forename_original_scriptField;
            }
            set
            {
                this.forename_original_scriptField = value;
            }
        }

        /// <remarks/>
        public string sex_id
        {
            get
            {
                return this.sex_idField;
            }
            set
            {
                this.sex_idField = value;
            }
        }

        /// <remarks/>
        public string date_of_birth
        {
            get
            {
                return this.date_of_birthField;
            }
            set
            {
                this.date_of_birthField = value;
            }
        }

        /// <remarks/>
        public string place_of_birth
        {
            get
            {
                return this.place_of_birthField;
            }
            set
            {
                this.place_of_birthField = value;
            }
        }

        /// <remarks/>
        public string country_of_birth_id
        {
            get
            {
                return this.country_of_birth_idField;
            }
            set
            {
                this.country_of_birth_idField = value;
            }
        }

        /// <remarks/>
        public bool identity_confirmed
        {
            get
            {
                return this.identity_confirmedField;
            }
            set
            {
                this.identity_confirmedField = value;
            }
        }

        /// <remarks/>
        public string height_min
        {
            get
            {
                return this.height_minField;
            }
            set
            {
                this.height_minField = value;
            }
        }

        /// <remarks/>
        public string weight_min
        {
            get
            {
                return this.weight_minField;
            }
            set
            {
                this.weight_minField = value;
            }
        }

        /// <remarks/>
        public string hair_id
        {
            get
            {
                return this.hair_idField;
            }
            set
            {
                this.hair_idField = value;
            }
        }

        /// <remarks/>
        public string eyes_id
        {
            get
            {
                return this.eyes_idField;
            }
            set
            {
                this.eyes_idField = value;
            }
        }

        /// <remarks/>
        public string build_id
        {
            get
            {
                return this.build_idField;
            }
            set
            {
                this.build_idField = value;
            }
        }

        /// <remarks/>
        public IPSGDatasDatasOriginNominalFather father
        {
            get
            {
                return this.fatherField;
            }
            set
            {
                this.fatherField = value;
            }
        }

        /// <remarks/>
        public IPSGDatasDatasOriginNominalMother mother
        {
            get
            {
                return this.motherField;
            }
            set
            {
                this.motherField = value;
            }
        }

        /// <remarks/>
        public string deletion_mode
        {
            get
            {
                return this.deletion_modeField;
            }
            set
            {
                this.deletion_modeField = value;
            }
        }

        /// <remarks/>
        public string owner_office_id
        {
            get
            {
                return this.owner_office_idField;
            }
            set
            {
                this.owner_office_idField = value;
            }
        }

        /// <remarks/>
        public IPSGDatasDatasOriginNominalInterpol_informations interpol_informations
        {
            get
            {
                return this.interpol_informationsField;
            }
            set
            {
                this.interpol_informationsField = value;
            }
        }

        /// <remarks/>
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalAdd_info
    {

        private string type_idField;

        private string valueField;

        private string item_idField;

        /// <remarks/>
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalAlias
    {

        private string nameField;

        private string name_at_birthField;

        private string name_original_scriptField;

        private string forenameField;

        private string forename_original_scriptField;

        private string sex_idField;

        private string date_of_birthField;

        private string place_of_birthField;

        private string country_of_birth_idField;

        private bool identity_confirmedField;

        private string qualification_idField;

        private string item_idField;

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
        public string name_at_birth
        {
            get
            {
                return this.name_at_birthField;
            }
            set
            {
                this.name_at_birthField = value;
            }
        }

        /// <remarks/>
        public string name_original_script
        {
            get
            {
                return this.name_original_scriptField;
            }
            set
            {
                this.name_original_scriptField = value;
            }
        }

        /// <remarks/>
        public string forename
        {
            get
            {
                return this.forenameField;
            }
            set
            {
                this.forenameField = value;
            }
        }

        /// <remarks/>
        public string forename_original_script
        {
            get
            {
                return this.forename_original_scriptField;
            }
            set
            {
                this.forename_original_scriptField = value;
            }
        }

        /// <remarks/>
        public string sex_id
        {
            get
            {
                return this.sex_idField;
            }
            set
            {
                this.sex_idField = value;
            }
        }

        /// <remarks/>
        public string date_of_birth
        {
            get
            {
                return this.date_of_birthField;
            }
            set
            {
                this.date_of_birthField = value;
            }
        }

        /// <remarks/>
        public string place_of_birth
        {
            get
            {
                return this.place_of_birthField;
            }
            set
            {
                this.place_of_birthField = value;
            }
        }

        /// <remarks/>
        public string country_of_birth_id
        {
            get
            {
                return this.country_of_birth_idField;
            }
            set
            {
                this.country_of_birth_idField = value;
            }
        }

        /// <remarks/>
        public bool identity_confirmed
        {
            get
            {
                return this.identity_confirmedField;
            }
            set
            {
                this.identity_confirmedField = value;
            }
        }

        /// <remarks/>
        public string qualification_id
        {
            get
            {
                return this.qualification_idField;
            }
            set
            {
                this.qualification_idField = value;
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalCaution
    {

        private string cautionField;

        private string caution_idField;

        /// <remarks/>
        public string caution
        {
            get
            {
                return this.cautionField;
            }
            set
            {
                this.cautionField = value;
            }
        }

        /// <remarks/>
        public string caution_id
        {
            get
            {
                return this.caution_idField;
            }
            set
            {
                this.caution_idField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalDocument
    {

        private string nrField;

        private string type_idField;

        private string country_of_issuance_idField;

        private string item_idField;

        /// <remarks/>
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEvent
    {

        private IPSGDatasDatasOriginNominalEventProduct[] productField;

        private string dateField;

        private string to_dateField;

        private string location_townField;

        private string location_country_idField;

        private string office_referenceField;

        private string db_last_updated_onField;

        private string db_review_dateField;

        private string item_idField;

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("product")]
        public IPSGDatasDatasOriginNominalEventProduct[] product
        {
            get
            {
                return this.productField;
            }
            set
            {
                this.productField = value;
            }
        }

        /// <remarks/>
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
        public string to_date
        {
            get
            {
                return this.to_dateField;
            }
            set
            {
                this.to_dateField = value;
            }
        }

        /// <remarks/>
        public string location_town
        {
            get
            {
                return this.location_townField;
            }
            set
            {
                this.location_townField = value;
            }
        }

        /// <remarks/>
        public string location_country_id
        {
            get
            {
                return this.location_country_idField;
            }
            set
            {
                this.location_country_idField = value;
            }
        }

        /// <remarks/>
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProduct
    {

        private IPSGDatasDatasOriginNominalEventProductFile[] fileField;

        private IPSGDatasDatasOriginNominalEventProductArrest_warrant[] arrest_warrantField;

        private IPSGDatasDatasOriginNominalEventProductPrevious_product previous_productField;

        private string requesting_office_idField;

        private string dateField;

        private string type_idField;

        private IPSGDatasDatasOriginNominalEventProductRequest_info request_infoField;

        private IPSGDatasDatasOriginNominalEventProductOffence[] offenceField;

        private string[] associated_nominal_purpose_idField;

        private string[] status_idField;

        private bool pending_publicationField;

        private string publication_dateField;

        private string item_idField;

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("file")]
        public IPSGDatasDatasOriginNominalEventProductFile[] file
        {
            get
            {
                return this.fileField;
            }
            set
            {
                this.fileField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("arrest_warrant")]
        public IPSGDatasDatasOriginNominalEventProductArrest_warrant[] arrest_warrant
        {
            get
            {
                return this.arrest_warrantField;
            }
            set
            {
                this.arrest_warrantField = value;
            }
        }

        /// <remarks/>
        public IPSGDatasDatasOriginNominalEventProductPrevious_product previous_product
        {
            get
            {
                return this.previous_productField;
            }
            set
            {
                this.previous_productField = value;
            }
        }

        /// <remarks/>
        public string requesting_office_id
        {
            get
            {
                return this.requesting_office_idField;
            }
            set
            {
                this.requesting_office_idField = value;
            }
        }

        /// <remarks/>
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
        public IPSGDatasDatasOriginNominalEventProductRequest_info request_info
        {
            get
            {
                return this.request_infoField;
            }
            set
            {
                this.request_infoField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("offence")]
        public IPSGDatasDatasOriginNominalEventProductOffence[] offence
        {
            get
            {
                return this.offenceField;
            }
            set
            {
                this.offenceField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("associated_nominal_purpose_id")]
        public string[] associated_nominal_purpose_id
        {
            get
            {
                return this.associated_nominal_purpose_idField;
            }
            set
            {
                this.associated_nominal_purpose_idField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("status_id")]
        public string[] status_id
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
        public bool pending_publication
        {
            get
            {
                return this.pending_publicationField;
            }
            set
            {
                this.pending_publicationField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute(DataType = "string")]
        public string publication_date
        {
            get
            {
                return this.publication_dateField;
            }
            set
            {
                this.publication_dateField = value;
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductFile
    {

        private string type_idField;

        private ushort language_idField;

        private string refField;

        private string item_idField;

        /// <remarks/>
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
        public ushort language_id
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

        /// <remarks/>
        public string @ref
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductArrest_warrant
    {

        private string type_idField;

        private IPSGDatasDatasOriginNominalEventProductArrest_warrantConviction convictionField;

        private IPSGDatasDatasOriginNominalEventProductArrest_warrantSentence sentenceField;

        private IPSGDatasDatasOriginNominalEventProductArrest_warrantMaximum_penalty maximum_penaltyField;

        private IPSGDatasDatasOriginNominalEventProductArrest_warrantRemainder remainderField;

        private IPSGDatasDatasOriginNominalEventProductArrest_warrantOrdering orderingField;

        private IPSGDatasDatasOriginNominalEventProductArrest_warrantEuropean_arrest_warrant european_arrest_warrantField;

        private string expiry_dateField;

        private bool no_time_limitField;

        private string chargeField;

        private string lawField;

        private string item_idField;

        /// <remarks/>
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
        public IPSGDatasDatasOriginNominalEventProductArrest_warrantConviction conviction
        {
            get
            {
                return this.convictionField;
            }
            set
            {
                this.convictionField = value;
            }
        }

        /// <remarks/>
        public IPSGDatasDatasOriginNominalEventProductArrest_warrantSentence sentence
        {
            get
            {
                return this.sentenceField;
            }
            set
            {
                this.sentenceField = value;
            }
        }

        /// <remarks/>
        public IPSGDatasDatasOriginNominalEventProductArrest_warrantMaximum_penalty maximum_penalty
        {
            get
            {
                return this.maximum_penaltyField;
            }
            set
            {
                this.maximum_penaltyField = value;
            }
        }

        /// <remarks/>
        public IPSGDatasDatasOriginNominalEventProductArrest_warrantRemainder remainder
        {
            get
            {
                return this.remainderField;
            }
            set
            {
                this.remainderField = value;
            }
        }

        /// <remarks/>
        public IPSGDatasDatasOriginNominalEventProductArrest_warrantOrdering ordering
        {
            get
            {
                return this.orderingField;
            }
            set
            {
                this.orderingField = value;
            }
        }

        /// <remarks/>
        public IPSGDatasDatasOriginNominalEventProductArrest_warrantEuropean_arrest_warrant european_arrest_warrant
        {
            get
            {
                return this.european_arrest_warrantField;
            }
            set
            {
                this.european_arrest_warrantField = value;
            }
        }

        /// <remarks/>
        public string expiry_date
        {
            get
            {
                return this.expiry_dateField;
            }
            set
            {
                this.expiry_dateField = value;
            }
        }

        /// <remarks/>
        public bool no_time_limit
        {
            get
            {
                return this.no_time_limitField;
            }
            set
            {
                this.no_time_limitField = value;
            }
        }

        /// <remarks/>
        public string charge
        {
            get
            {
                return this.chargeField;
            }
            set
            {
                this.chargeField = value;
            }
        }

        /// <remarks/>
        public string law
        {
            get
            {
                return this.lawField;
            }
            set
            {
                this.lawField = value;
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductArrest_warrantConviction
    {

        private string nrField;

        private string issued_onField;

        private string issued_byField;

        private string country_of_issue_idField;

        private string signatoryField;

        /// <remarks/>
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
        public string issued_on
        {
            get
            {
                return this.issued_onField;
            }
            set
            {
                this.issued_onField = value;
            }
        }

        /// <remarks/>
        public string issued_by
        {
            get
            {
                return this.issued_byField;
            }
            set
            {
                this.issued_byField = value;
            }
        }

        /// <remarks/>
        public string country_of_issue_id
        {
            get
            {
                return this.country_of_issue_idField;
            }
            set
            {
                this.country_of_issue_idField = value;
            }
        }

        /// <remarks/>
        public string signatory
        {
            get
            {
                return this.signatoryField;
            }
            set
            {
                this.signatoryField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductArrest_warrantSentence
    {

        private string detailsField;

        private string yearsField;

        private string monthsField;

        private string daysField;

        private string type_idField;

        /// <remarks/>
        public string details
        {
            get
            {
                return this.detailsField;
            }
            set
            {
                this.detailsField = value;
            }
        }

        /// <remarks/>
        public string years
        {
            get
            {
                return this.yearsField;
            }
            set
            {
                this.yearsField = value;
            }
        }

        /// <remarks/>
        public string months
        {
            get
            {
                return this.monthsField;
            }
            set
            {
                this.monthsField = value;
            }
        }

        /// <remarks/>
        public string days
        {
            get
            {
                return this.daysField;
            }
            set
            {
                this.daysField = value;
            }
        }

        /// <remarks/>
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductArrest_warrantMaximum_penalty
    {

        private string detailsField;

        private string yearsField;

        private string monthsField;

        private string daysField;

        private string type_idField;

        /// <remarks/>
        public string details
        {
            get
            {
                return this.detailsField;
            }
            set
            {
                this.detailsField = value;
            }
        }

        /// <remarks/>
        public string years
        {
            get
            {
                return this.yearsField;
            }
            set
            {
                this.yearsField = value;
            }
        }

        /// <remarks/>
        public string months
        {
            get
            {
                return this.monthsField;
            }
            set
            {
                this.monthsField = value;
            }
        }

        /// <remarks/>
        public string days
        {
            get
            {
                return this.daysField;
            }
            set
            {
                this.daysField = value;
            }
        }

        /// <remarks/>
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductArrest_warrantRemainder
    {

        private string detailsField;

        private string yearsField;

        private string monthsField;

        private string daysField;

        private string type_idField;

        /// <remarks/>
        public string details
        {
            get
            {
                return this.detailsField;
            }
            set
            {
                this.detailsField = value;
            }
        }

        /// <remarks/>
        public string years
        {
            get
            {
                return this.yearsField;
            }
            set
            {
                this.yearsField = value;
            }
        }

        /// <remarks/>
        public string months
        {
            get
            {
                return this.monthsField;
            }
            set
            {
                this.monthsField = value;
            }
        }

        /// <remarks/>
        public string days
        {
            get
            {
                return this.daysField;
            }
            set
            {
                this.daysField = value;
            }
        }

        /// <remarks/>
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductArrest_warrantOrdering
    {

        private string nrField;

        private string issued_onField;

        private string issued_byField;

        private string country_of_issue_idField;

        private string signatoryField;

        /// <remarks/>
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
        public string issued_on
        {
            get
            {
                return this.issued_onField;
            }
            set
            {
                this.issued_onField = value;
            }
        }

        /// <remarks/>
        public string issued_by
        {
            get
            {
                return this.issued_byField;
            }
            set
            {
                this.issued_byField = value;
            }
        }

        /// <remarks/>
        public string country_of_issue_id
        {
            get
            {
                return this.country_of_issue_idField;
            }
            set
            {
                this.country_of_issue_idField = value;
            }
        }

        /// <remarks/>
        public string signatory
        {
            get
            {
                return this.signatoryField;
            }
            set
            {
                this.signatoryField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductArrest_warrantEuropean_arrest_warrant
    {

        private string nrField;

        private string issued_onField;

        private string issued_byField;

        private string country_of_issue_idField;

        private string signatoryField;

        /// <remarks/>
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
        public string issued_on
        {
            get
            {
                return this.issued_onField;
            }
            set
            {
                this.issued_onField = value;
            }
        }

        /// <remarks/>
        public string issued_by
        {
            get
            {
                return this.issued_byField;
            }
            set
            {
                this.issued_byField = value;
            }
        }

        /// <remarks/>
        public string country_of_issue_id
        {
            get
            {
                return this.country_of_issue_idField;
            }
            set
            {
                this.country_of_issue_idField = value;
            }
        }

        /// <remarks/>
        public string signatory
        {
            get
            {
                return this.signatoryField;
            }
            set
            {
                this.signatoryField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductPrevious_product
    {

        private IPSGDatasDatasOriginNominalEventProductPrevious_productFile[] fileField;

        private IPSGDatasDatasOriginNominalEventProductPrevious_productArrest_warrant[] arrest_warrantField;

        private IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_product previous_productField;

        private string requesting_office_idField;

        private string dateField;

        private string type_idField;

        private IPSGDatasDatasOriginNominalEventProductPrevious_productRequest_info request_infoField;

        private IPSGDatasDatasOriginNominalEventProductPrevious_productOffence[] offenceField;

        private string[] associated_nominal_purpose_idField;

        private string[] status_idField;

        private bool pending_publicationField;

        private string publication_dateField;

        private string item_idField;

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("file")]
        public IPSGDatasDatasOriginNominalEventProductPrevious_productFile[] file
        {
            get
            {
                return this.fileField;
            }
            set
            {
                this.fileField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("arrest_warrant")]
        public IPSGDatasDatasOriginNominalEventProductPrevious_productArrest_warrant[] arrest_warrant
        {
            get
            {
                return this.arrest_warrantField;
            }
            set
            {
                this.arrest_warrantField = value;
            }
        }

        /// <remarks/>
        public IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_product previous_product
        {
            get
            {
                return this.previous_productField;
            }
            set
            {
                this.previous_productField = value;
            }
        }

        /// <remarks/>
        public string requesting_office_id
        {
            get
            {
                return this.requesting_office_idField;
            }
            set
            {
                this.requesting_office_idField = value;
            }
        }

        /// <remarks/>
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
        public IPSGDatasDatasOriginNominalEventProductPrevious_productRequest_info request_info
        {
            get
            {
                return this.request_infoField;
            }
            set
            {
                this.request_infoField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("offence")]
        public IPSGDatasDatasOriginNominalEventProductPrevious_productOffence[] offence
        {
            get
            {
                return this.offenceField;
            }
            set
            {
                this.offenceField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("associated_nominal_purpose_id")]
        public string[] associated_nominal_purpose_id
        {
            get
            {
                return this.associated_nominal_purpose_idField;
            }
            set
            {
                this.associated_nominal_purpose_idField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("status_id")]
        public string[] status_id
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
        public bool pending_publication
        {
            get
            {
                return this.pending_publicationField;
            }
            set
            {
                this.pending_publicationField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute(DataType = "string")]
        public string publication_date
        {
            get
            {
                return this.publication_dateField;
            }
            set
            {
                this.publication_dateField = value;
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductPrevious_productFile
    {

        private string type_idField;

        private ushort language_idField;

        private string refField;

        private string item_idField;

        /// <remarks/>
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
        public ushort language_id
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

        /// <remarks/>
        public string @ref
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductPrevious_productArrest_warrant
    {

        private string type_idField;

        private IPSGDatasDatasOriginNominalEventProductPrevious_productArrest_warrantConviction convictionField;

        private IPSGDatasDatasOriginNominalEventProductPrevious_productArrest_warrantSentence sentenceField;

        private IPSGDatasDatasOriginNominalEventProductPrevious_productArrest_warrantMaximum_penalty maximum_penaltyField;

        private IPSGDatasDatasOriginNominalEventProductPrevious_productArrest_warrantRemainder remainderField;

        private IPSGDatasDatasOriginNominalEventProductPrevious_productArrest_warrantOrdering orderingField;

        private IPSGDatasDatasOriginNominalEventProductPrevious_productArrest_warrantEuropean_arrest_warrant european_arrest_warrantField;

        private string expiry_dateField;

        private bool no_time_limitField;

        private string chargeField;

        private string lawField;

        private string item_idField;

        /// <remarks/>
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
        public IPSGDatasDatasOriginNominalEventProductPrevious_productArrest_warrantConviction conviction
        {
            get
            {
                return this.convictionField;
            }
            set
            {
                this.convictionField = value;
            }
        }

        /// <remarks/>
        public IPSGDatasDatasOriginNominalEventProductPrevious_productArrest_warrantSentence sentence
        {
            get
            {
                return this.sentenceField;
            }
            set
            {
                this.sentenceField = value;
            }
        }

        /// <remarks/>
        public IPSGDatasDatasOriginNominalEventProductPrevious_productArrest_warrantMaximum_penalty maximum_penalty
        {
            get
            {
                return this.maximum_penaltyField;
            }
            set
            {
                this.maximum_penaltyField = value;
            }
        }

        /// <remarks/>
        public IPSGDatasDatasOriginNominalEventProductPrevious_productArrest_warrantRemainder remainder
        {
            get
            {
                return this.remainderField;
            }
            set
            {
                this.remainderField = value;
            }
        }

        /// <remarks/>
        public IPSGDatasDatasOriginNominalEventProductPrevious_productArrest_warrantOrdering ordering
        {
            get
            {
                return this.orderingField;
            }
            set
            {
                this.orderingField = value;
            }
        }

        /// <remarks/>
        public IPSGDatasDatasOriginNominalEventProductPrevious_productArrest_warrantEuropean_arrest_warrant european_arrest_warrant
        {
            get
            {
                return this.european_arrest_warrantField;
            }
            set
            {
                this.european_arrest_warrantField = value;
            }
        }

        /// <remarks/>
        public string expiry_date
        {
            get
            {
                return this.expiry_dateField;
            }
            set
            {
                this.expiry_dateField = value;
            }
        }

        /// <remarks/>
        public bool no_time_limit
        {
            get
            {
                return this.no_time_limitField;
            }
            set
            {
                this.no_time_limitField = value;
            }
        }

        /// <remarks/>
        public string charge
        {
            get
            {
                return this.chargeField;
            }
            set
            {
                this.chargeField = value;
            }
        }

        /// <remarks/>
        public string law
        {
            get
            {
                return this.lawField;
            }
            set
            {
                this.lawField = value;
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductPrevious_productArrest_warrantConviction
    {

        private string nrField;

        private string issued_onField;

        private string issued_byField;

        private string country_of_issue_idField;

        private string signatoryField;

        /// <remarks/>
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
        public string issued_on
        {
            get
            {
                return this.issued_onField;
            }
            set
            {
                this.issued_onField = value;
            }
        }

        /// <remarks/>
        public string issued_by
        {
            get
            {
                return this.issued_byField;
            }
            set
            {
                this.issued_byField = value;
            }
        }

        /// <remarks/>
        public string country_of_issue_id
        {
            get
            {
                return this.country_of_issue_idField;
            }
            set
            {
                this.country_of_issue_idField = value;
            }
        }

        /// <remarks/>
        public string signatory
        {
            get
            {
                return this.signatoryField;
            }
            set
            {
                this.signatoryField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductPrevious_productArrest_warrantSentence
    {

        private string detailsField;

        private string yearsField;

        private string monthsField;

        private string daysField;

        private string type_idField;

        /// <remarks/>
        public string details
        {
            get
            {
                return this.detailsField;
            }
            set
            {
                this.detailsField = value;
            }
        }

        /// <remarks/>
        public string years
        {
            get
            {
                return this.yearsField;
            }
            set
            {
                this.yearsField = value;
            }
        }

        /// <remarks/>
        public string months
        {
            get
            {
                return this.monthsField;
            }
            set
            {
                this.monthsField = value;
            }
        }

        /// <remarks/>
        public string days
        {
            get
            {
                return this.daysField;
            }
            set
            {
                this.daysField = value;
            }
        }

        /// <remarks/>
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductPrevious_productArrest_warrantMaximum_penalty
    {

        private string detailsField;

        private string yearsField;

        private string monthsField;

        private string daysField;

        private string type_idField;

        /// <remarks/>
        public string details
        {
            get
            {
                return this.detailsField;
            }
            set
            {
                this.detailsField = value;
            }
        }

        /// <remarks/>
        public string years
        {
            get
            {
                return this.yearsField;
            }
            set
            {
                this.yearsField = value;
            }
        }

        /// <remarks/>
        public string months
        {
            get
            {
                return this.monthsField;
            }
            set
            {
                this.monthsField = value;
            }
        }

        /// <remarks/>
        public string days
        {
            get
            {
                return this.daysField;
            }
            set
            {
                this.daysField = value;
            }
        }

        /// <remarks/>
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductPrevious_productArrest_warrantRemainder
    {

        private string detailsField;

        private string yearsField;

        private string monthsField;

        private string daysField;

        private string type_idField;

        /// <remarks/>
        public string details
        {
            get
            {
                return this.detailsField;
            }
            set
            {
                this.detailsField = value;
            }
        }

        /// <remarks/>
        public string years
        {
            get
            {
                return this.yearsField;
            }
            set
            {
                this.yearsField = value;
            }
        }

        /// <remarks/>
        public string months
        {
            get
            {
                return this.monthsField;
            }
            set
            {
                this.monthsField = value;
            }
        }

        /// <remarks/>
        public string days
        {
            get
            {
                return this.daysField;
            }
            set
            {
                this.daysField = value;
            }
        }

        /// <remarks/>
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductPrevious_productArrest_warrantOrdering
    {

        private string nrField;

        private string issued_onField;

        private string issued_byField;

        private string country_of_issue_idField;

        private string signatoryField;

        /// <remarks/>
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
        public string issued_on
        {
            get
            {
                return this.issued_onField;
            }
            set
            {
                this.issued_onField = value;
            }
        }

        /// <remarks/>
        public string issued_by
        {
            get
            {
                return this.issued_byField;
            }
            set
            {
                this.issued_byField = value;
            }
        }

        /// <remarks/>
        public string country_of_issue_id
        {
            get
            {
                return this.country_of_issue_idField;
            }
            set
            {
                this.country_of_issue_idField = value;
            }
        }

        /// <remarks/>
        public string signatory
        {
            get
            {
                return this.signatoryField;
            }
            set
            {
                this.signatoryField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductPrevious_productArrest_warrantEuropean_arrest_warrant
    {

        private string nrField;

        private string issued_onField;

        private string issued_byField;

        private string country_of_issue_idField;

        private string signatoryField;

        /// <remarks/>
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
        public string issued_on
        {
            get
            {
                return this.issued_onField;
            }
            set
            {
                this.issued_onField = value;
            }
        }

        /// <remarks/>
        public string issued_by
        {
            get
            {
                return this.issued_byField;
            }
            set
            {
                this.issued_byField = value;
            }
        }

        /// <remarks/>
        public string country_of_issue_id
        {
            get
            {
                return this.country_of_issue_idField;
            }
            set
            {
                this.country_of_issue_idField = value;
            }
        }

        /// <remarks/>
        public string signatory
        {
            get
            {
                return this.signatoryField;
            }
            set
            {
                this.signatoryField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_product
    {

        private IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productFile[] fileField;

        private IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productArrest_warrant[] arrest_warrantField;

        private string requesting_office_idField;

        private string dateField;

        private string type_idField;

        private IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productRequest_info request_infoField;

        private IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productOffence[] offenceField;

        private string[] associated_nominal_purpose_idField;

        private string[] status_idField;

        private bool pending_publicationField;

        private string publication_dateField;

        private string item_idField;

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("file")]
        public IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productFile[] file
        {
            get
            {
                return this.fileField;
            }
            set
            {
                this.fileField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("arrest_warrant")]
        public IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productArrest_warrant[] arrest_warrant
        {
            get
            {
                return this.arrest_warrantField;
            }
            set
            {
                this.arrest_warrantField = value;
            }
        }

        /// <remarks/>
        public string requesting_office_id
        {
            get
            {
                return this.requesting_office_idField;
            }
            set
            {
                this.requesting_office_idField = value;
            }
        }

        /// <remarks/>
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
        public IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productRequest_info request_info
        {
            get
            {
                return this.request_infoField;
            }
            set
            {
                this.request_infoField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("offence")]
        public IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productOffence[] offence
        {
            get
            {
                return this.offenceField;
            }
            set
            {
                this.offenceField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("associated_nominal_purpose_id")]
        public string[] associated_nominal_purpose_id
        {
            get
            {
                return this.associated_nominal_purpose_idField;
            }
            set
            {
                this.associated_nominal_purpose_idField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("status_id")]
        public string[] status_id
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
        public bool pending_publication
        {
            get
            {
                return this.pending_publicationField;
            }
            set
            {
                this.pending_publicationField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute(DataType = "string")]
        public string publication_date
        {
            get
            {
                return this.publication_dateField;
            }
            set
            {
                this.publication_dateField = value;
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productFile
    {

        private string type_idField;

        private ushort language_idField;

        private string refField;

        private string item_idField;

        /// <remarks/>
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
        public ushort language_id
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

        /// <remarks/>
        public string @ref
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productArrest_warrant
    {

        private string type_idField;

        private IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productArrest_warrantConviction convictionField;

        private IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productArrest_warrantSentence sentenceField;

        private IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productArrest_warrantMaximum_penalty maximum_penaltyField;

        private IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productArrest_warrantRemainder remainderField;

        private IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productArrest_warrantOrdering orderingField;

        private IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productArrest_warrantEuropean_arrest_warrant european_arrest_warrantField;

        private string expiry_dateField;

        private bool no_time_limitField;

        private string chargeField;

        private string lawField;

        private string item_idField;

        /// <remarks/>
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
        public IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productArrest_warrantConviction conviction
        {
            get
            {
                return this.convictionField;
            }
            set
            {
                this.convictionField = value;
            }
        }

        /// <remarks/>
        public IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productArrest_warrantSentence sentence
        {
            get
            {
                return this.sentenceField;
            }
            set
            {
                this.sentenceField = value;
            }
        }

        /// <remarks/>
        public IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productArrest_warrantMaximum_penalty maximum_penalty
        {
            get
            {
                return this.maximum_penaltyField;
            }
            set
            {
                this.maximum_penaltyField = value;
            }
        }

        /// <remarks/>
        public IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productArrest_warrantRemainder remainder
        {
            get
            {
                return this.remainderField;
            }
            set
            {
                this.remainderField = value;
            }
        }

        /// <remarks/>
        public IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productArrest_warrantOrdering ordering
        {
            get
            {
                return this.orderingField;
            }
            set
            {
                this.orderingField = value;
            }
        }

        /// <remarks/>
        public IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productArrest_warrantEuropean_arrest_warrant european_arrest_warrant
        {
            get
            {
                return this.european_arrest_warrantField;
            }
            set
            {
                this.european_arrest_warrantField = value;
            }
        }

        /// <remarks/>
        public string expiry_date
        {
            get
            {
                return this.expiry_dateField;
            }
            set
            {
                this.expiry_dateField = value;
            }
        }

        /// <remarks/>
        public bool no_time_limit
        {
            get
            {
                return this.no_time_limitField;
            }
            set
            {
                this.no_time_limitField = value;
            }
        }

        /// <remarks/>
        public string charge
        {
            get
            {
                return this.chargeField;
            }
            set
            {
                this.chargeField = value;
            }
        }

        /// <remarks/>
        public string law
        {
            get
            {
                return this.lawField;
            }
            set
            {
                this.lawField = value;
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productArrest_warrantConviction
    {

        private string nrField;

        private string issued_onField;

        private string issued_byField;

        private string country_of_issue_idField;

        private string signatoryField;

        /// <remarks/>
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
        public string issued_on
        {
            get
            {
                return this.issued_onField;
            }
            set
            {
                this.issued_onField = value;
            }
        }

        /// <remarks/>
        public string issued_by
        {
            get
            {
                return this.issued_byField;
            }
            set
            {
                this.issued_byField = value;
            }
        }

        /// <remarks/>
        public string country_of_issue_id
        {
            get
            {
                return this.country_of_issue_idField;
            }
            set
            {
                this.country_of_issue_idField = value;
            }
        }

        /// <remarks/>
        public string signatory
        {
            get
            {
                return this.signatoryField;
            }
            set
            {
                this.signatoryField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productArrest_warrantSentence
    {

        private string detailsField;

        private string yearsField;

        private string monthsField;

        private string daysField;

        private string type_idField;

        /// <remarks/>
        public string details
        {
            get
            {
                return this.detailsField;
            }
            set
            {
                this.detailsField = value;
            }
        }

        /// <remarks/>
        public string years
        {
            get
            {
                return this.yearsField;
            }
            set
            {
                this.yearsField = value;
            }
        }

        /// <remarks/>
        public string months
        {
            get
            {
                return this.monthsField;
            }
            set
            {
                this.monthsField = value;
            }
        }

        /// <remarks/>
        public string days
        {
            get
            {
                return this.daysField;
            }
            set
            {
                this.daysField = value;
            }
        }

        /// <remarks/>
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productArrest_warrantMaximum_penalty
    {

        private string detailsField;

        private string yearsField;

        private string monthsField;

        private string daysField;

        private string type_idField;

        /// <remarks/>
        public string details
        {
            get
            {
                return this.detailsField;
            }
            set
            {
                this.detailsField = value;
            }
        }

        /// <remarks/>
        public string years
        {
            get
            {
                return this.yearsField;
            }
            set
            {
                this.yearsField = value;
            }
        }

        /// <remarks/>
        public string months
        {
            get
            {
                return this.monthsField;
            }
            set
            {
                this.monthsField = value;
            }
        }

        /// <remarks/>
        public string days
        {
            get
            {
                return this.daysField;
            }
            set
            {
                this.daysField = value;
            }
        }

        /// <remarks/>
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productArrest_warrantRemainder
    {

        private string detailsField;

        private string yearsField;

        private string monthsField;

        private string daysField;

        private string type_idField;

        /// <remarks/>
        public string details
        {
            get
            {
                return this.detailsField;
            }
            set
            {
                this.detailsField = value;
            }
        }

        /// <remarks/>
        public string years
        {
            get
            {
                return this.yearsField;
            }
            set
            {
                this.yearsField = value;
            }
        }

        /// <remarks/>
        public string months
        {
            get
            {
                return this.monthsField;
            }
            set
            {
                this.monthsField = value;
            }
        }

        /// <remarks/>
        public string days
        {
            get
            {
                return this.daysField;
            }
            set
            {
                this.daysField = value;
            }
        }

        /// <remarks/>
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productArrest_warrantOrdering
    {

        private string nrField;

        private string issued_onField;

        private string issued_byField;

        private string country_of_issue_idField;

        private string signatoryField;

        /// <remarks/>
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
        public string issued_on
        {
            get
            {
                return this.issued_onField;
            }
            set
            {
                this.issued_onField = value;
            }
        }

        /// <remarks/>
        public string issued_by
        {
            get
            {
                return this.issued_byField;
            }
            set
            {
                this.issued_byField = value;
            }
        }

        /// <remarks/>
        public string country_of_issue_id
        {
            get
            {
                return this.country_of_issue_idField;
            }
            set
            {
                this.country_of_issue_idField = value;
            }
        }

        /// <remarks/>
        public string signatory
        {
            get
            {
                return this.signatoryField;
            }
            set
            {
                this.signatoryField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productArrest_warrantEuropean_arrest_warrant
    {

        private string nrField;

        private string issued_onField;

        private string issued_byField;

        private string country_of_issue_idField;

        private string signatoryField;

        /// <remarks/>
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
        public string issued_on
        {
            get
            {
                return this.issued_onField;
            }
            set
            {
                this.issued_onField = value;
            }
        }

        /// <remarks/>
        public string issued_by
        {
            get
            {
                return this.issued_byField;
            }
            set
            {
                this.issued_byField = value;
            }
        }

        /// <remarks/>
        public string country_of_issue_id
        {
            get
            {
                return this.country_of_issue_idField;
            }
            set
            {
                this.country_of_issue_idField = value;
            }
        }

        /// <remarks/>
        public string signatory
        {
            get
            {
                return this.signatoryField;
            }
            set
            {
                this.signatoryField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productRequest_info
    {

        private string warning_for_asfField;

        private bool subject_to_legal_reviewField;

        /// <remarks/>
        public string warning_for_asf
        {
            get
            {
                return this.warning_for_asfField;
            }
            set
            {
                this.warning_for_asfField = value;
            }
        }

        /// <remarks/>
        public bool subject_to_legal_review
        {
            get
            {
                return this.subject_to_legal_reviewField;
            }
            set
            {
                this.subject_to_legal_reviewField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductPrevious_productPrevious_productOffence
    {

        private string offence_idField;

        private string item_idField;

        /// <remarks/>
        public string offence_id
        {
            get
            {
                return this.offence_idField;
            }
            set
            {
                this.offence_idField = value;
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductPrevious_productRequest_info
    {

        private string warning_for_asfField;

        private bool subject_to_legal_reviewField;

        /// <remarks/>
        public string warning_for_asf
        {
            get
            {
                return this.warning_for_asfField;
            }
            set
            {
                this.warning_for_asfField = value;
            }
        }

        /// <remarks/>
        public bool subject_to_legal_review
        {
            get
            {
                return this.subject_to_legal_reviewField;
            }
            set
            {
                this.subject_to_legal_reviewField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductPrevious_productOffence
    {

        private string offence_idField;

        private string item_idField;

        /// <remarks/>
        public string offence_id
        {
            get
            {
                return this.offence_idField;
            }
            set
            {
                this.offence_idField = value;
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductRequest_info
    {

        private string warning_for_asfField;

        private bool subject_to_legal_reviewField;

        /// <remarks/>
        public string warning_for_asf
        {
            get
            {
                return this.warning_for_asfField;
            }
            set
            {
                this.warning_for_asfField = value;
            }
        }

        /// <remarks/>
        public bool subject_to_legal_review
        {
            get
            {
                return this.subject_to_legal_reviewField;
            }
            set
            {
                this.subject_to_legal_reviewField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalEventProductOffence
    {

        private string offence_idField;

        private string item_idField;

        /// <remarks/>
        public string offence_id
        {
            get
            {
                return this.offence_idField;
            }
            set
            {
                this.offence_idField = value;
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalFile
    {

        private string type_idField;

        private string language_idField;

        private string refField;

        private string item_idField;

        /// <remarks/>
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

        /// <remarks/>
        public string @ref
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalCitizen_of
    {

        private string country_idField;

        private bool confirmedField;

        /// <remarks/>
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
        public bool confirmed
        {
            get
            {
                return this.confirmedField;
            }
            set
            {
                this.confirmedField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalVisit_place
    {

        private string[] areaField;

        private string[] country_idField;

        private string item_idField;

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("area")]
        public string[] area
        {
            get
            {
                return this.areaField;
            }
            set
            {
                this.areaField = value;
            }
        }

        /// <remarks/>
        [System.Xml.Serialization.XmlElementAttribute("country_id")]
        public string[] country_id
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
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalFather
    {

        private string nameField;

        private string name_at_birthField;

        private string name_original_scriptField;

        private string forenameField;

        private string forename_original_scriptField;

        private string sex_idField;

        private string date_of_birthField;

        private string place_of_birthField;

        private string country_of_birth_idField;

        private bool identity_confirmedField;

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
        public string name_at_birth
        {
            get
            {
                return this.name_at_birthField;
            }
            set
            {
                this.name_at_birthField = value;
            }
        }

        /// <remarks/>
        public string name_original_script
        {
            get
            {
                return this.name_original_scriptField;
            }
            set
            {
                this.name_original_scriptField = value;
            }
        }

        /// <remarks/>
        public string forename
        {
            get
            {
                return this.forenameField;
            }
            set
            {
                this.forenameField = value;
            }
        }

        /// <remarks/>
        public string forename_original_script
        {
            get
            {
                return this.forename_original_scriptField;
            }
            set
            {
                this.forename_original_scriptField = value;
            }
        }

        /// <remarks/>
        public string sex_id
        {
            get
            {
                return this.sex_idField;
            }
            set
            {
                this.sex_idField = value;
            }
        }

        /// <remarks/>
        public string date_of_birth
        {
            get
            {
                return this.date_of_birthField;
            }
            set
            {
                this.date_of_birthField = value;
            }
        }

        /// <remarks/>
        public string place_of_birth
        {
            get
            {
                return this.place_of_birthField;
            }
            set
            {
                this.place_of_birthField = value;
            }
        }

        /// <remarks/>
        public string country_of_birth_id
        {
            get
            {
                return this.country_of_birth_idField;
            }
            set
            {
                this.country_of_birth_idField = value;
            }
        }

        /// <remarks/>
        public bool identity_confirmed
        {
            get
            {
                return this.identity_confirmedField;
            }
            set
            {
                this.identity_confirmedField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalMother
    {

        private string nameField;

        private string name_at_birthField;

        private string name_original_scriptField;

        private string forenameField;

        private string forename_original_scriptField;

        private string sex_idField;

        private string date_of_birthField;

        private string place_of_birthField;

        private string country_of_birth_idField;

        private bool identity_confirmedField;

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
        public string name_at_birth
        {
            get
            {
                return this.name_at_birthField;
            }
            set
            {
                this.name_at_birthField = value;
            }
        }

        /// <remarks/>
        public string name_original_script
        {
            get
            {
                return this.name_original_scriptField;
            }
            set
            {
                this.name_original_scriptField = value;
            }
        }

        /// <remarks/>
        public string forename
        {
            get
            {
                return this.forenameField;
            }
            set
            {
                this.forenameField = value;
            }
        }

        /// <remarks/>
        public string forename_original_script
        {
            get
            {
                return this.forename_original_scriptField;
            }
            set
            {
                this.forename_original_scriptField = value;
            }
        }

        /// <remarks/>
        public string sex_id
        {
            get
            {
                return this.sex_idField;
            }
            set
            {
                this.sex_idField = value;
            }
        }

        /// <remarks/>
        public string date_of_birth
        {
            get
            {
                return this.date_of_birthField;
            }
            set
            {
                this.date_of_birthField = value;
            }
        }

        /// <remarks/>
        public string place_of_birth
        {
            get
            {
                return this.place_of_birthField;
            }
            set
            {
                this.place_of_birthField = value;
            }
        }

        /// <remarks/>
        public string country_of_birth_id
        {
            get
            {
                return this.country_of_birth_idField;
            }
            set
            {
                this.country_of_birth_idField = value;
            }
        }

        /// <remarks/>
        public bool identity_confirmed
        {
            get
            {
                return this.identity_confirmedField;
            }
            set
            {
                this.identity_confirmedField = value;
            }
        }
    }

    /// <remarks/>
    [System.SerializableAttribute()]
    [System.ComponentModel.DesignerCategoryAttribute("code")]
    [System.Xml.Serialization.XmlTypeAttribute(AnonymousType = true, Namespace = "urn:interpol:find:nominal:detail:response")]
    public partial class IPSGDatasDatasOriginNominalInterpol_informations
    {

        private string warning_for_asfField;

        private bool subject_to_legal_reviewField;

        /// <remarks/>
        public string warning_for_asf
        {
            get
            {
                return this.warning_for_asfField;
            }
            set
            {
                this.warning_for_asfField = value;
            }
        }

        /// <remarks/>
        public bool subject_to_legal_review
        {
            get
            {
                return this.subject_to_legal_reviewField;
            }
            set
            {
                this.subject_to_legal_reviewField = value;
            }
        }
    }




}
