# Visning för invånaren - Inera PDL och SVOD v0.1.0

## ValueSet: Visning för invånaren (Experimentell) 

 **References** 

Denna värdemängd används inte här; den kan användas på andra ställen (t.ex. specifikationer och/eller implementationer som använder detta innehåll)

### Logisk definition (CLD)

 

### Expansion

-------

 [Beskrivning av ovanstående tabell(er)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "invanarvisning-vs",
  "url" : "https://fhir.inera.se/ig/inera-pdl-svod/ValueSet/invanarvisning-vs",
  "version" : "0.1.0",
  "name" : "InvanarvisningVS",
  "title" : "Visning för invånaren",
  "status" : "draft",
  "experimental" : true,
  "date" : "2026-12-20T09:59:49+00:00",
  "publisher" : "Inera AB",
  "contact" : [{
    "name" : "Inera AB",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.inera.se"
    }]
  }],
  "description" : "Säkerhetsmärkningar i meta.security som styr om en uppgift får visas för invånaren. NOPAT anger att uppgiften inte får visas för invånaren.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "SE",
      "display" : "Sweden"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v3-ActCode",
      "concept" : [{
        "code" : "NOPAT",
        "display" : "no disclosure to patient, family or caregivers without attending provider's authorization"
      }]
    }]
  }
}

```
