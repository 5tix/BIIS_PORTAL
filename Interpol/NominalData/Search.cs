using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BIIS_PORTAL.Interpol.Nominal
{

    
// NOTE: Generated code may require at least .NET Framework 4.5 or .NET Core/Standard 2.0.
/// <remarks/>
[System.SerializableAttribute()]
[System.ComponentModel.DesignerCategoryAttribute("code")]
[System.Xml.Serialization.XmlTypeAttribute(AnonymousType=true, Namespace="urn:interpol:find:nominal:search:response")]
[System.Xml.Serialization.XmlRootAttribute(Namespace="urn:interpol:find:nominal:search:response", IsNullable=false)]
public partial class IPSGDatas {
    
    private IPSGDatasHeader headerField;
    
    private IPSGDatasDatas datasField;
    
    /// <remarks/>
    public IPSGDatasHeader header {
        get {
            return this.headerField;
        }
        set {
            this.headerField = value;
        }
    }
    
    /// <remarks/>
    public IPSGDatasDatas datas {
        get {
            return this.datasField;
        }
        set {
            this.datasField = value;
        }
    }
}

/// <remarks/>
[System.SerializableAttribute()]
[System.ComponentModel.DesignerCategoryAttribute("code")]
[System.Xml.Serialization.XmlTypeAttribute(AnonymousType=true, Namespace="urn:interpol:find:nominal:search:response")]
public partial class IPSGDatasHeader {
    
    private object schema_versionField;
    
    private string generatorField;
    
    private string generator_versionField;
    
    /// <remarks/>
    [System.Xml.Serialization.XmlElementAttribute(IsNullable=true)]
    public object schema_version {
        get {
            return this.schema_versionField;
        }
        set {
            this.schema_versionField = value;
        }
    }
    
    /// <remarks/>
    public string generator {
        get {
            return this.generatorField;
        }
        set {
            this.generatorField = value;
        }
    }
    
    /// <remarks/>
    public string generator_version {
        get {
            return this.generator_versionField;
        }
        set {
            this.generator_versionField = value;
        }
    }
}

/// <remarks/>
[System.SerializableAttribute()]
[System.ComponentModel.DesignerCategoryAttribute("code")]
[System.Xml.Serialization.XmlTypeAttribute(AnonymousType=true, Namespace="urn:interpol:find:nominal:search:response")]
public partial class IPSGDatasDatas {
    
    private IPSGDatasDatasSearch searchField;
    
    /// <remarks/>
    public IPSGDatasDatasSearch search {
        get {
            return this.searchField;
        }
        set {
            this.searchField = value;
        }
    }
}

/// <remarks/>
[System.SerializableAttribute()]
[System.ComponentModel.DesignerCategoryAttribute("code")]
[System.Xml.Serialization.XmlTypeAttribute(AnonymousType=true, Namespace="urn:interpol:find:nominal:search:response")]
public partial class IPSGDatasDatasSearch {
    
    private IPSGDatasDatasSearchQuery_score query_scoreField;
    
    private IPSGDatasDatasSearchOrigin[] originField;
    
    private string queryField;
    
    private string item_idField;
    
    private bool mergedField;
    
    /// <remarks/>
    public IPSGDatasDatasSearchQuery_score query_score {
        get {
            return this.query_scoreField;
        }
        set {
            this.query_scoreField = value;
        }
    }
    
    /// <remarks/>
    [System.Xml.Serialization.XmlElementAttribute("origin")]
    public IPSGDatasDatasSearchOrigin[] origin {
        get {
            return this.originField;
        }
        set {
            this.originField = value;
        }
    }
    
    /// <remarks/>
    public string query {
        get {
            return this.queryField;
        }
        set {
            this.queryField = value;
        }
    }
    
    /// <remarks/>
    [System.Xml.Serialization.XmlAttributeAttribute()]
    public string item_id {
        get {
            return this.item_idField;
        }
        set {
            this.item_idField = value;
        }
    }
    
    /// <remarks/>
    [System.Xml.Serialization.XmlAttributeAttribute()]
    public bool merged {
        get {
            return this.mergedField;
        }
        set {
            this.mergedField = value;
        }
    }
}

/// <remarks/>
[System.SerializableAttribute()]
[System.ComponentModel.DesignerCategoryAttribute("code")]
[System.Xml.Serialization.XmlTypeAttribute(AnonymousType=true, Namespace="urn:interpol:find:nominal:search:response")]
public partial class IPSGDatasDatasSearchQuery_score {
    
    private string valueField;
    
    private string reasonField;
    
    /// <remarks/>
    public string value {
        get {
            return this.valueField;
        }
        set {
            this.valueField = value;
        }
    }
    
    /// <remarks/>
    public string reason {
        get {
            return this.reasonField;
        }
        set {
            this.reasonField = value;
        }
    }
}

/// <remarks/>
[System.SerializableAttribute()]
[System.ComponentModel.DesignerCategoryAttribute("code")]
[System.Xml.Serialization.XmlTypeAttribute(AnonymousType=true, Namespace="urn:interpol:find:nominal:search:response")]
public partial class IPSGDatasDatasSearchOrigin {
    
    private IPSGDatasDatasSearchOriginQuery_score query_scoreField;
    
    private IPSGDatasDatasSearchOriginNominal[] nominalField;
    
    private string status_idField;
    
    private string other_statusField;
    
    private string nameField;
    
    private string item_idField;
    
    private bool mergedField;
    
    /// <remarks/>
    public IPSGDatasDatasSearchOriginQuery_score query_score {
        get {
            return this.query_scoreField;
        }
        set {
            this.query_scoreField = value;
        }
    }
    
    /// <remarks/>
    [System.Xml.Serialization.XmlElementAttribute("nominal")]
    public IPSGDatasDatasSearchOriginNominal[] nominal {
        get {
            return this.nominalField;
        }
        set {
            this.nominalField = value;
        }
    }
    
    /// <remarks/>
    public string status_id {
        get {
            return this.status_idField;
        }
        set {
            this.status_idField = value;
        }
    }
    
    /// <remarks/>
    [System.Xml.Serialization.XmlElementAttribute(DataType="integer")]
    public string other_status {
        get {
            return this.other_statusField;
        }
        set {
            this.other_statusField = value;
        }
    }
    
    /// <remarks/>
    public string name {
        get {
            return this.nameField;
        }
        set {
            this.nameField = value;
        }
    }
    
    /// <remarks/>
    [System.Xml.Serialization.XmlAttributeAttribute()]
    public string item_id {
        get {
            return this.item_idField;
        }
        set {
            this.item_idField = value;
        }
    }
    
    /// <remarks/>
    [System.Xml.Serialization.XmlAttributeAttribute()]
    public bool merged {
        get {
            return this.mergedField;
        }
        set {
            this.mergedField = value;
        }
    }
}

/// <remarks/>
[System.SerializableAttribute()]
[System.ComponentModel.DesignerCategoryAttribute("code")]
[System.Xml.Serialization.XmlTypeAttribute(AnonymousType=true, Namespace="urn:interpol:find:nominal:search:response")]
public partial class IPSGDatasDatasSearchOriginQuery_score {
    
    private string valueField;
    
    private string reasonField;
    
    /// <remarks/>
    [System.Xml.Serialization.XmlElementAttribute(DataType="integer")]
    public string value {
        get {
            return this.valueField;
        }
        set {
            this.valueField = value;
        }
    }
    
    /// <remarks/>
    public string reason {
        get {
            return this.reasonField;
        }
        set {
            this.reasonField = value;
        }
    }
}

/// <remarks/>
[System.SerializableAttribute()]
[System.ComponentModel.DesignerCategoryAttribute("code")]
[System.Xml.Serialization.XmlTypeAttribute(AnonymousType=true, Namespace="urn:interpol:find:nominal:search:response")]
public partial class IPSGDatasDatasSearchOriginNominal {
    
    private IPSGDatasDatasSearchOriginNominalQuery_score query_scoreField;
    
    private IPSGDatasDatasSearchOriginNominalCaution[] cautionField;
    
    private IPSGDatasDatasSearchOriginNominalEvent eventField;
    
    private IPSGDatasDatasSearchOriginNominalCitizen_of[] nationalitiesField;
    
    private string nameField;
    
    private string forenameField;
    
    private string date_of_birthField;
    
    private string main_status_idField;
    
    private string[] main_purpose_idField;
    
    private string owner_office_idField;
    
    private string item_idField;
    
    private bool mergedField;
    
    /// <remarks/>
    public IPSGDatasDatasSearchOriginNominalQuery_score query_score {
        get {
            return this.query_scoreField;
        }
        set {
            this.query_scoreField = value;
        }
    }
    
    /// <remarks/>
    [System.Xml.Serialization.XmlElementAttribute("caution")]
    public IPSGDatasDatasSearchOriginNominalCaution[] caution {
        get {
            return this.cautionField;
        }
        set {
            this.cautionField = value;
        }
    }
    
    /// <remarks/>
    public IPSGDatasDatasSearchOriginNominalEvent @event {
        get {
            return this.eventField;
        }
        set {
            this.eventField = value;
        }
    }
    
    /// <remarks/>
    [System.Xml.Serialization.XmlArrayItemAttribute("citizen_of", IsNullable=false)]
    public IPSGDatasDatasSearchOriginNominalCitizen_of[] nationalities {
        get {
            return this.nationalitiesField;
        }
        set {
            this.nationalitiesField = value;
        }
    }
    
    /// <remarks/>
    public string name {
        get {
            return this.nameField;
        }
        set {
            this.nameField = value;
        }
    }
    
    /// <remarks/>
    public string forename {
        get {
            return this.forenameField;
        }
        set {
            this.forenameField = value;
        }
    }
    
    /// <remarks/>
    public string date_of_birth {
        get {
            return this.date_of_birthField;
        }
        set {
            this.date_of_birthField = value;
        }
    }
    
    /// <remarks/>
    public string main_status_id {
        get {
            return this.main_status_idField;
        }
        set {
            this.main_status_idField = value;
        }
    }
    
    /// <remarks/>
    [System.Xml.Serialization.XmlElementAttribute("main_purpose_id")]
    public string[] main_purpose_id {
        get {
            return this.main_purpose_idField;
        }
        set {
            this.main_purpose_idField = value;
        }
    }
    
    /// <remarks/>
    public string owner_office_id {
        get {
            return this.owner_office_idField;
        }
        set {
            this.owner_office_idField = value;
        }
    }
    
    /// <remarks/>
    [System.Xml.Serialization.XmlAttributeAttribute()]
    public string item_id {
        get {
            return this.item_idField;
        }
        set {
            this.item_idField = value;
        }
    }
    
    /// <remarks/>
    [System.Xml.Serialization.XmlAttributeAttribute()]
    public bool merged {
        get {
            return this.mergedField;
        }
        set {
            this.mergedField = value;
        }
    }
}

/// <remarks/>
[System.SerializableAttribute()]
[System.ComponentModel.DesignerCategoryAttribute("code")]
[System.Xml.Serialization.XmlTypeAttribute(AnonymousType=true, Namespace="urn:interpol:find:nominal:search:response")]
public partial class IPSGDatasDatasSearchOriginNominalQuery_score {
    
    private string valueField;
    
    private string reasonField;
    
    /// <remarks/>
    [System.Xml.Serialization.XmlElementAttribute(DataType="integer")]
    public string value {
        get {
            return this.valueField;
        }
        set {
            this.valueField = value;
        }
    }
    
    /// <remarks/>
    public string reason {
        get {
            return this.reasonField;
        }
        set {
            this.reasonField = value;
        }
    }
}

/// <remarks/>
[System.SerializableAttribute()]
[System.ComponentModel.DesignerCategoryAttribute("code")]
[System.Xml.Serialization.XmlTypeAttribute(AnonymousType=true, Namespace="urn:interpol:find:nominal:search:response")]
public partial class IPSGDatasDatasSearchOriginNominalCaution {
    
    private string cautionField;
    
    private string caution_idField;
    
    /// <remarks/>
    public string caution {
        get {
            return this.cautionField;
        }
        set {
            this.cautionField = value;
        }
    }
    
    /// <remarks/>
    public string caution_id {
        get {
            return this.caution_idField;
        }
        set {
            this.caution_idField = value;
        }
    }
}

/// <remarks/>
[System.SerializableAttribute()]
[System.ComponentModel.DesignerCategoryAttribute("code")]
[System.Xml.Serialization.XmlTypeAttribute(AnonymousType=true, Namespace="urn:interpol:find:nominal:search:response")]
public partial class IPSGDatasDatasSearchOriginNominalEvent {
    
    private IPSGDatasDatasSearchOriginNominalEventQuery_score query_scoreField;
    
    private IPSGDatasDatasSearchOriginNominalEventProduct[] productField;
    
    private string item_idField;
    
    private bool mergedField;
    
    /// <remarks/>
    public IPSGDatasDatasSearchOriginNominalEventQuery_score query_score {
        get {
            return this.query_scoreField;
        }
        set {
            this.query_scoreField = value;
        }
    }
    
    /// <remarks/>
    [System.Xml.Serialization.XmlElementAttribute("product")]
    public IPSGDatasDatasSearchOriginNominalEventProduct[] product {
        get {
            return this.productField;
        }
        set {
            this.productField = value;
        }
    }
    
    /// <remarks/>
    [System.Xml.Serialization.XmlAttributeAttribute()]
    public string item_id {
        get {
            return this.item_idField;
        }
        set {
            this.item_idField = value;
        }
    }
    
    /// <remarks/>
    [System.Xml.Serialization.XmlAttributeAttribute()]
    public bool merged {
        get {
            return this.mergedField;
        }
        set {
            this.mergedField = value;
        }
    }
}

/// <remarks/>
[System.SerializableAttribute()]
[System.ComponentModel.DesignerCategoryAttribute("code")]
[System.Xml.Serialization.XmlTypeAttribute(AnonymousType=true, Namespace="urn:interpol:find:nominal:search:response")]
public partial class IPSGDatasDatasSearchOriginNominalEventQuery_score {
    
    private string valueField;
    
    private string reasonField;
    
    /// <remarks/>
    [System.Xml.Serialization.XmlElementAttribute(DataType="integer")]
    public string value {
        get {
            return this.valueField;
        }
        set {
            this.valueField = value;
        }
    }
    
    /// <remarks/>
    public string reason {
        get {
            return this.reasonField;
        }
        set {
            this.reasonField = value;
        }
    }
}

/// <remarks/>
[System.SerializableAttribute()]
[System.ComponentModel.DesignerCategoryAttribute("code")]
[System.Xml.Serialization.XmlTypeAttribute(AnonymousType=true, Namespace="urn:interpol:find:nominal:search:response")]
public partial class IPSGDatasDatasSearchOriginNominalEventProduct {
    
    private IPSGDatasDatasSearchOriginNominalEventProductQuery_score query_scoreField;
    
    private IPSGDatasDatasSearchOriginNominalEventProductOffence[] offenceField;
    
    private string item_idField;
    
    private bool mergedField;
    
    /// <remarks/>
    public IPSGDatasDatasSearchOriginNominalEventProductQuery_score query_score {
        get {
            return this.query_scoreField;
        }
        set {
            this.query_scoreField = value;
        }
    }
    
    /// <remarks/>
    [System.Xml.Serialization.XmlElementAttribute("offence")]
    public IPSGDatasDatasSearchOriginNominalEventProductOffence[] offence {
        get {
            return this.offenceField;
        }
        set {
            this.offenceField = value;
        }
    }
    
    /// <remarks/>
    [System.Xml.Serialization.XmlAttributeAttribute()]
    public string item_id {
        get {
            return this.item_idField;
        }
        set {
            this.item_idField = value;
        }
    }
    
    /// <remarks/>
    [System.Xml.Serialization.XmlAttributeAttribute()]
    public bool merged {
        get {
            return this.mergedField;
        }
        set {
            this.mergedField = value;
        }
    }
}

/// <remarks/>
[System.SerializableAttribute()]
[System.ComponentModel.DesignerCategoryAttribute("code")]
[System.Xml.Serialization.XmlTypeAttribute(AnonymousType=true, Namespace="urn:interpol:find:nominal:search:response")]
public partial class IPSGDatasDatasSearchOriginNominalEventProductQuery_score {
    
    private string valueField;
    
    private string reasonField;
    
    /// <remarks/>
    [System.Xml.Serialization.XmlElementAttribute(DataType="integer")]
    public string value {
        get {
            return this.valueField;
        }
        set {
            this.valueField = value;
        }
    }
    
    /// <remarks/>
    public string reason {
        get {
            return this.reasonField;
        }
        set {
            this.reasonField = value;
        }
    }
}

/// <remarks/>
[System.SerializableAttribute()]
[System.ComponentModel.DesignerCategoryAttribute("code")]
[System.Xml.Serialization.XmlTypeAttribute(AnonymousType=true, Namespace="urn:interpol:find:nominal:search:response")]
public partial class IPSGDatasDatasSearchOriginNominalEventProductOffence {
    
    private IPSGDatasDatasSearchOriginNominalEventProductOffenceQuery_score query_scoreField;
    
    private string offence_idField;
    
    private string item_idField;
    
    private bool mergedField;
    
    /// <remarks/>
    public IPSGDatasDatasSearchOriginNominalEventProductOffenceQuery_score query_score {
        get {
            return this.query_scoreField;
        }
        set {
            this.query_scoreField = value;
        }
    }
    
    /// <remarks/>
    public string offence_id {
        get {
            return this.offence_idField;
        }
        set {
            this.offence_idField = value;
        }
    }
    
    /// <remarks/>
    [System.Xml.Serialization.XmlAttributeAttribute()]
    public string item_id {
        get {
            return this.item_idField;
        }
        set {
            this.item_idField = value;
        }
    }
    
    /// <remarks/>
    [System.Xml.Serialization.XmlAttributeAttribute()]
    public bool merged {
        get {
            return this.mergedField;
        }
        set {
            this.mergedField = value;
        }
    }
}

/// <remarks/>
[System.SerializableAttribute()]
[System.ComponentModel.DesignerCategoryAttribute("code")]
[System.Xml.Serialization.XmlTypeAttribute(AnonymousType=true, Namespace="urn:interpol:find:nominal:search:response")]
public partial class IPSGDatasDatasSearchOriginNominalEventProductOffenceQuery_score {
    
    private string valueField;
    
    private string reasonField;
    
    /// <remarks/>
    [System.Xml.Serialization.XmlElementAttribute(DataType="integer")]
    public string value {
        get {
            return this.valueField;
        }
        set {
            this.valueField = value;
        }
    }
    
    /// <remarks/>
    public string reason {
        get {
            return this.reasonField;
        }
        set {
            this.reasonField = value;
        }
    }
}

/// <remarks/>
[System.SerializableAttribute()]
[System.ComponentModel.DesignerCategoryAttribute("code")]
[System.Xml.Serialization.XmlTypeAttribute(AnonymousType=true, Namespace="urn:interpol:find:nominal:search:response")]
public partial class IPSGDatasDatasSearchOriginNominalCitizen_of {
    
    private string country_idField;
    
    /// <remarks/>
    public string country_id {
        get {
            return this.country_idField;
        }
        set {
            this.country_idField = value;
        }
    }
}





}
