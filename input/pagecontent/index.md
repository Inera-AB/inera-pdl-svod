### Inera PDL och SVOD

Inera PDL och SVOD är det gemensamma regelverksskiktet för Ineras FHIR-tjänster. IG:n beskriver hur information som behövs enligt patientdatalagen (PDL) och lagen om sammanhållen vård- och omsorgsdokumentation (SVOD) uttrycks i FHIR R5:

| Del | Uttrycks med | Används till |
|---|---|---|
| [Ägarskap](provenance.html) | [Inera PDL Provenance](StructureDefinition-inera-pdl-provenance.html) | Följesedel med informationsägare (vårdenhet och vårdgivare) och dokumentationstidpunkt, som underlag för spärrkontroll och åtkomst |
| [Visning för invånaren](meta.html) | `meta.security` med [Visning för invånaren](ValueSet-invanarvisning-vs.html) | Om en uppgift får visas för invånaren |
| [Logg](logg.html) | [Inera PDL AuditEvent](StructureDefinition-inera-pdl-auditevent.html) | Loggning av åtkomst, och invånarens insyn i loggen |

---

### Plats i Ineras IG-struktur

Regelverksskiktet är gemensamt, precis som grunddata i [Inera Core](https://fhir.inera.se/ig/inera-core). En tjänste-IG, till exempel [1177-on-FHIR](https://fhir.inera.se/ig/1177-on-fhir), påför hela eller delar av regelverksskiktet och anger hur. Se [Tillämpning i en tjänste-IG](tillampning.html).

Själva spärr- och samtyckeskontrollen och federationen ligger utanför FHIR-IG:erna. De beskrivs på [FHIR på Inera](https://fhir.inera.se/).

---

### Status

IG:n är ett första utkast. Innehållet behöver stämmas av med regelverks- och informationssäkerhetsexperter innan det används.

---

### Beroenden

- HL7 FHIR R5 (5.0.0)
- [Inera Core](https://fhir.inera.se/ig/inera-core) (`inera.fhir.inera-core`)
