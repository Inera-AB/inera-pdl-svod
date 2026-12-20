# Inera PDL AuditEvent - Inera PDL och SVOD v0.1.0

## Resursprofil: Inera PDL AuditEvent 

**Användningar:**

* Exempel för denna Profil: [AuditEvent/ExampleAuditEventLasning](AuditEvent-ExampleAuditEventLasning.md)

Du kan också kontrollera [användningar i FHIR IG-statistiken](https://packages2.fhir.org/xig/resource/inera.fhir.inera-pdl-svod|current/StructureDefinition/StructureDefinition-inera-pdl-auditevent.json)

### Formella vyer av profilinnehåll

 [Beskrivningsdifferentialer, ögonblicksbilder och andra representationer](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tabell med nyckelelement](#tabs-key) 
*  [Differentialtabell](#tabs-diff) 
*  [Ögonblicksbildstabell](#tabs-snap) 
*  [Statistik/referenser](#tabs-summ) 
*  [Alla](#tabs-all) 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [AuditEvent](http://hl7.org/fhir/R5/auditevent.html) 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [AuditEvent](http://hl7.org/fhir/R5/auditevent.html) 

 **Vy med nyckelelement** 

#### Terminologibindningar

#### Begränsningar

 **Differentialvy** 

Denna struktur är härledd från [AuditEvent](http://hl7.org/fhir/R5/auditevent.html) 

 **ÖgonblicksbildsvyView** 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [AuditEvent](http://hl7.org/fhir/R5/auditevent.html) 

 

Andra representationer av profilen: [CSV](../StructureDefinition-inera-pdl-auditevent.csv), [Excel](../StructureDefinition-inera-pdl-auditevent.xlsx), [Schematron](../StructureDefinition-inera-pdl-auditevent.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "inera-pdl-auditevent",
  "url" : "https://fhir.inera.se/ig/inera-pdl-svod/StructureDefinition/inera-pdl-auditevent",
  "version" : "0.1.0",
  "name" : "IneraPdlAuditEvent",
  "title" : "Inera PDL AuditEvent",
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
  "description" : "Loggpost för åtkomst till uppgifter om en invånare enligt PDL och SVOD. Loggen ska kunna visas för invånaren.",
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
    "identity" : "dicom",
    "uri" : "http://nema.org/dicom",
    "name" : "DICOM Tag Mapping"
  },
  {
    "identity" : "w3c.prov",
    "uri" : "http://www.w3.org/ns/prov",
    "name" : "W3C PROV"
  },
  {
    "identity" : "fhirprovenance",
    "uri" : "http://hl7.org/fhir/provenance",
    "name" : "FHIR Provenance Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "AuditEvent",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/AuditEvent",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "AuditEvent",
      "path" : "AuditEvent"
    },
    {
      "id" : "AuditEvent.category",
      "path" : "AuditEvent.category",
      "mustSupport" : true
    },
    {
      "id" : "AuditEvent.code",
      "path" : "AuditEvent.code",
      "mustSupport" : true
    },
    {
      "id" : "AuditEvent.action",
      "path" : "AuditEvent.action",
      "mustSupport" : true
    },
    {
      "id" : "AuditEvent.recorded",
      "path" : "AuditEvent.recorded",
      "short" : "Tidpunkt för åtkomsten",
      "mustSupport" : true
    },
    {
      "id" : "AuditEvent.authorization",
      "path" : "AuditEvent.authorization",
      "short" : "Ändamål med åtkomsten",
      "definition" : "Ändamålet med åtkomsten, till exempel vård och behandling. Vilka ändamål som gäller anges av tjänste-IG:n.",
      "mustSupport" : true
    },
    {
      "id" : "AuditEvent.patient",
      "path" : "AuditEvent.patient",
      "short" : "Invånaren vars uppgifter åtkoms",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/inera-core/StructureDefinition/inera-core-patient"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "AuditEvent.agent",
      "path" : "AuditEvent.agent",
      "mustSupport" : true
    },
    {
      "id" : "AuditEvent.agent.who",
      "path" : "AuditEvent.agent.who",
      "short" : "Den som tog del av uppgifterna, i sin roll vid en enhet",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/inera-core/StructureDefinition/inera-core-practitionerrole",
        "https://fhir.inera.se/ig/inera-core/StructureDefinition/inera-core-organization",
        "http://hl7.org/fhir/StructureDefinition/Device"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "AuditEvent.agent.requestor",
      "path" : "AuditEvent.agent.requestor",
      "mustSupport" : true
    },
    {
      "id" : "AuditEvent.source.observer",
      "path" : "AuditEvent.source.observer",
      "short" : "System eller organisation som registrerade loggposten",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/inera-core/StructureDefinition/inera-core-organization",
        "http://hl7.org/fhir/StructureDefinition/Device"]
      }]
    },
    {
      "id" : "AuditEvent.entity",
      "path" : "AuditEvent.entity",
      "mustSupport" : true
    },
    {
      "id" : "AuditEvent.entity.what",
      "path" : "AuditEvent.entity.what",
      "short" : "Uppgifter som åtkoms",
      "mustSupport" : true
    }]
  }
}

```
