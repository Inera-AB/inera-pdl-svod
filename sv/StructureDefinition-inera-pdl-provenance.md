# Inera PDL Provenance - Inera PDL och SVOD v0.1.0

## Resursprofil: Inera PDL Provenance 

**Användningar:**

* Exempel för denna Profil: [Provenance/ExampleProvenanceFastKontakt](Provenance-ExampleProvenanceFastKontakt.md)

Du kan också kontrollera [användningar i FHIR IG-statistiken](https://packages2.fhir.org/xig/resource/inera.fhir.inera-pdl-svod|current/StructureDefinition/StructureDefinition-inera-pdl-provenance.json)

### Formella vyer av profilinnehåll

 [Beskrivningsdifferentialer, ögonblicksbilder och andra representationer](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tabell med nyckelelement](#tabs-key) 
*  [Differentialtabell](#tabs-diff) 
*  [Ögonblicksbildstabell](#tabs-snap) 
*  [Statistik/referenser](#tabs-summ) 
*  [Alla](#tabs-all) 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [Provenance](http://hl7.org/fhir/R5/provenance.html) 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [Provenance](http://hl7.org/fhir/R5/provenance.html) 

 **Vy med nyckelelement** 

#### Terminologibindningar

#### Begränsningar

 **Differentialvy** 

Denna struktur är härledd från [Provenance](http://hl7.org/fhir/R5/provenance.html) 

 **ÖgonblicksbildsvyView** 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [Provenance](http://hl7.org/fhir/R5/provenance.html) 

 

Andra representationer av profilen: [CSV](../StructureDefinition-inera-pdl-provenance.csv), [Excel](../StructureDefinition-inera-pdl-provenance.xlsx), [Schematron](../StructureDefinition-inera-pdl-provenance.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "inera-pdl-provenance",
  "url" : "https://fhir.inera.se/ig/inera-pdl-svod/StructureDefinition/inera-pdl-provenance",
  "version" : "0.1.0",
  "name" : "IneraPdlProvenance",
  "title" : "Inera PDL Provenance",
  "status" : "draft",
  "date" : "2026-12-20T09:59:49+00:00",
  "publisher" : "Inera AB",
  "contact" : [{
    "name" : "Inera AB",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.inera.se"
    }]
  }],
  "description" : "Följesedel för en uppgift enligt PDL och SVOD: informationsägare (vårdenhet och vårdgivare) och dokumentationstidpunkt. Ersätter accessControlHeader i RIV-TA och är underlag för spärrkontroll och åtkomst.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "SE",
      "display" : "Sweden"
    }]
  }],
  "fhirVersion" : "5.0.0",
  "mapping" : [{
    "identity" : "workflow",
    "uri" : "http://hl7.org/fhir/workflow",
    "name" : "Workflow Pattern"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  },
  {
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  },
  {
    "identity" : "w3c.prov",
    "uri" : "http://www.w3.org/ns/prov",
    "name" : "W3C PROV"
  },
  {
    "identity" : "fhirauditevent",
    "uri" : "http://hl7.org/fhir/auditevent",
    "name" : "FHIR AuditEvent Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Provenance",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Provenance",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Provenance",
      "path" : "Provenance"
    },
    {
      "id" : "Provenance.target",
      "path" : "Provenance.target",
      "short" : "Uppgiften som följesedeln gäller, till exempel en CareTeam",
      "mustSupport" : true
    },
    {
      "id" : "Provenance.recorded",
      "path" : "Provenance.recorded",
      "short" : "Dokumentationstidpunkt",
      "definition" : "Tidpunkt då uppgiften dokumenterades. Används vid spärrkontroll för att avgöra om en spärr gäller uppgiften. Motsvarar blockComparisonTime i RIV-TA.",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Provenance.agent",
      "path" : "Provenance.agent",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "type"
        }],
        "description" : "Aktörer enligt PDL och SVOD",
        "rules" : "open"
      },
      "mustSupport" : true
    },
    {
      "id" : "Provenance.agent:informationsagare",
      "path" : "Provenance.agent",
      "sliceName" : "informationsagare",
      "short" : "Informationsägare",
      "definition" : "Den vårdenhet där uppgiften dokumenterats, för den vårdgivare som äger uppgiften.",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Provenance.agent:informationsagare.type",
      "path" : "Provenance.agent.type",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/provenance-participant-type",
          "code" : "custodian"
        }]
      }
    },
    {
      "id" : "Provenance.agent:informationsagare.who",
      "path" : "Provenance.agent.who",
      "short" : "Vårdenhet där uppgiften dokumenterats (HSA-id)",
      "definition" : "Motsvarar accountableCareUnitId i RIV-TA.",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/inera-core/StructureDefinition/inera-core-organization"]
      }]
    },
    {
      "id" : "Provenance.agent:informationsagare.onBehalfOf",
      "path" : "Provenance.agent.onBehalfOf",
      "short" : "Uppgiftsägande vårdgivare (HSA-id)",
      "definition" : "Motsvarar accountableHealthcareProviderId i RIV-TA.",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/inera-core/StructureDefinition/inera-core-organization"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Provenance.agent:dokumenterande",
      "path" : "Provenance.agent",
      "sliceName" : "dokumenterande",
      "short" : "Dokumenterande personal",
      "min" : 0,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Provenance.agent:dokumenterande.type",
      "path" : "Provenance.agent.type",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/provenance-participant-type",
          "code" : "author"
        }]
      }
    },
    {
      "id" : "Provenance.agent:dokumenterande.who",
      "path" : "Provenance.agent.who",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/inera-core/StructureDefinition/inera-core-practitionerrole"]
      }]
    }]
  }
}

```
