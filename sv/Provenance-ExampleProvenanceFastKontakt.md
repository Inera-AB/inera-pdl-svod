# Följesedel för en fast kontakt - Inera PDL och SVOD v0.1.0

## Exempel Provenance: Följesedel för en fast kontakt

Profil: [Inera PDL Provenance](StructureDefinition-inera-pdl-provenance.md)

Härkomst för [CareTeam/ExampleCareManager](CareTeam/ExampleCareManager)

Sammanfattning

| | |
| :--- | :--- |
| Registrerad | 2026-01-15 10:00:00+0100 |

**Agenter**

* **Typ**: Custodian
  * **vem**: [Vårdcentralen Solrosen](file:///home/runner/work/inera-core/inera-core/output/Organization-ExampleOrganization.html)
  * **På uppdrag av**: Region Exempel (Identifier:`urn:oid:1.2.752.29.4.19`/SE2321000016-0001)
* **Typ**: Author
  * **vem**: [Eva Svensson (urn:oid:1.2.752.29.4.19#SE2321000016-ABC123): Sjuksköterska at Vårdcentralen Solrosen (urn:oid:1.2.752.29.4.19#SE2321000016-VC123)](file:///home/runner/work/inera-core/inera-core/output/PractitionerRole-ExamplePractitionerRole.html)
  * **På uppdrag av**: 



## Resource Content

```json
{
  "resourceType" : "Provenance",
  "id" : "ExampleProvenanceFastKontakt",
  "meta" : {
    "profile" : ["https://fhir.inera.se/ig/inera-pdl-svod/StructureDefinition/inera-pdl-provenance"]
  },
  "target" : [{
    "reference" : "CareTeam/ExampleCareManager"
  }],
  "recorded" : "2026-01-15T10:00:00+01:00",
  "agent" : [{
    "type" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/provenance-participant-type",
        "code" : "custodian"
      }]
    },
    "who" : {
      "reference" : "Organization/ExampleOrganization",
      "display" : "Vårdcentralen Solrosen"
    },
    "onBehalfOf" : {
      "identifier" : {
        "system" : "urn:oid:1.2.752.29.4.19",
        "value" : "SE2321000016-0001"
      },
      "display" : "Region Exempel"
    }
  },
  {
    "type" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/provenance-participant-type",
        "code" : "author"
      }]
    },
    "who" : {
      "reference" : "PractitionerRole/ExamplePractitionerRole"
    }
  }]
}

```
