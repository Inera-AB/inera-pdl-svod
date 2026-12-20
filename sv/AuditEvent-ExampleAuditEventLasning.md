# Loggpost för läsning - Inera PDL och SVOD v0.1.0

## Exempel AuditEvent: Loggpost för läsning

Profil: [Inera PDL AuditEvent](StructureDefinition-inera-pdl-auditevent.md)

**category**: Restful Operation

**code**: search-type

**action**: Read

**recorded**: 2026-03-02 09:15:00+0100

**authorization**: treatment

**patient**: [Anna Andersson Female, Födelsedatum: 1978-05-23 ( http://electronichealth.se/identifier/personnummer#197805232382)](file:///home/runner/work/inera-core/inera-core/output/Patient-ExamplePatient.html)

### Agents

| | | |
| :--- | :--- | :--- |
| - | **Who** | **Requestor** |
| * | [Eva Svensson (urn:oid:1.2.752.29.4.19#SE2321000016-ABC123): Sjuksköterska at Vårdcentralen Solrosen (urn:oid:1.2.752.29.4.19#SE2321000016-VC123)](file:///home/runner/work/inera-core/inera-core/output/PractitionerRole-ExamplePractitionerRole.html) | true |

### Sources

| | |
| :--- | :--- |
| - | **Observer** |
| * | [Vårdcentralen Solrosen (urn:oid:1.2.752.29.4.19#SE2321000016-VC123)](file:///home/runner/work/inera-core/inera-core/output/Organization-ExampleOrganization.html) |

### Entities

| | |
| :--- | :--- |
| - | **What** |
| * | [CareTeam/ExampleCareManager](CareTeam/ExampleCareManager) |



## Resource Content

```json
{
  "resourceType" : "AuditEvent",
  "id" : "ExampleAuditEventLasning",
  "meta" : {
    "profile" : ["https://fhir.inera.se/ig/inera-pdl-svod/StructureDefinition/inera-pdl-auditevent"]
  },
  "category" : [{
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/audit-event-type",
      "code" : "rest",
      "display" : "Restful Operation"
    }]
  }],
  "code" : {
    "coding" : [{
      "system" : "http://hl7.org/fhir/restful-interaction",
      "code" : "search-type",
      "display" : "search-type"
    }]
  },
  "action" : "R",
  "recorded" : "2026-03-02T09:15:00+01:00",
  "authorization" : [{
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v3-ActReason",
      "code" : "TREAT",
      "display" : "treatment"
    }]
  }],
  "patient" : {
    "reference" : "Patient/ExamplePatient"
  },
  "agent" : [{
    "who" : {
      "reference" : "PractitionerRole/ExamplePractitionerRole"
    },
    "requestor" : true
  }],
  "source" : {
    "observer" : {
      "reference" : "Organization/ExampleOrganization"
    }
  },
  "entity" : [{
    "what" : {
      "reference" : "CareTeam/ExampleCareManager"
    }
  }]
}

```
