window.artifactsTableData = {
  "sv": {
    "labels": {
      "type":        "Typ",
      "category":    "Kategori",
      "useGrouping": "Använd gruppering",
      "clearAll":      "Rensa alla",
      "linkToSection": "Länk till detta avsnitt",
      "headings":      "Rubriker",
      "headingsFull":  "Fullständiga",
      "headingsTitle": "Titel",
      "headingsNone":  "Inga"
    },
    "groupDescriptions": {
      "-str-profile": "<p>Dessa definierar begränsningar på FHIR-resurser för system som följer denna implementationsguide.</p>\n"
      ,"-term-valueset": "<p>Dessa definierar uppsättningar av koder som används av system som följer denna implementationsguide.</p>\n"
      ,"-ex-example": "<p>Detta är exempelinstanser som visar hur data som produceras och konsumeras av system som följer denna implementationsguide kan se ut.</p>\n"
    },
    "rows": [
      { "p":1, "gid":"-str-profile", "g":"Strukturer: Resursprofiler", "n":"Inera PDL AuditEvent", "i":"inera-pdl-auditevent", "t":"StructureDefinition", "u":"StructureDefinition-inera-pdl-auditevent.html", "r":"StructureDefinition/inera-pdl-auditevent", "d":"<p>Loggpost för åtkomst till uppgifter om en invånare enligt PDL och SVOD. Loggen ska kunna visas för invånaren.</p>" },
      { "p":1, "gid":"-str-profile", "g":"Strukturer: Resursprofiler", "n":"Inera PDL Provenance", "i":"inera-pdl-provenance", "t":"StructureDefinition", "u":"StructureDefinition-inera-pdl-provenance.html", "r":"StructureDefinition/inera-pdl-provenance", "d":"<p>Följesedel för en uppgift enligt PDL och SVOD: informationsägare (vårdenhet och vårdgivare) och dokumentationstidpunkt. Ersätter accessControlHeader i RIV-TA och är underlag för spärrkontroll och åtkomst.</p>" },
      { "p":2, "gid":"-term-valueset", "g":"Terminologi: Värdemängder", "n":"Visning för invånaren", "i":"invanarvisning-vs", "t":"ValueSet", "u":"ValueSet-invanarvisning-vs.html", "r":"ValueSet/invanarvisning-vs", "d":"<p>Säkerhetsmärkningar i meta.security som styr om en uppgift får visas för invånaren. NOPAT anger att uppgiften inte får visas för invånaren.</p>" },
      { "p":3, "gid":"-ex-example", "g":"Exempel: Exempelinstanser", "n":"Följesedel för en fast kontakt", "i":"ExampleProvenanceFastKontakt", "t":"Provenance", "u":"Provenance-ExampleProvenanceFastKontakt.html", "r":"Provenance/ExampleProvenanceFastKontakt", "d":"<p>Ägarskap för exemplet på en fast kontakt i JoL-on-FHIR.</p>" },
      { "p":3, "gid":"-ex-example", "g":"Exempel: Exempelinstanser", "n":"Loggpost för läsning", "i":"ExampleAuditEventLasning", "t":"AuditEvent", "u":"AuditEvent-ExampleAuditEventLasning.html", "r":"AuditEvent/ExampleAuditEventLasning", "d":"<p>Sjuksköterskan läser invånarens fasta kontakter.</p>" }
    ]
  }
};
