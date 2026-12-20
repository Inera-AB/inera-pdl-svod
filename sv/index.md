# Hem - Inera PDL och SVOD v0.1.0

## Hem

### Inera PDL och SVOD

Inera PDL och SVOD är det gemensamma regelverksskiktet för Ineras FHIR-tjänster. IG:n beskriver hur information som behövs enligt patientdatalagen (PDL) och lagen om sammanhållen vård- och omsorgsdokumentation (SVOD) uttrycks i FHIR R5:

| | | |
| :--- | :--- | :--- |
| [Ägarskap](provenance.md) | [Inera PDL Provenance](StructureDefinition-inera-pdl-provenance.md) | Följesedel med informationsägare (vårdenhet och vårdgivare) och dokumentationstidpunkt, som underlag för spärrkontroll och åtkomst |
| [Källsystem och visning för invånaren](meta.md) | `meta.source`och`meta.security`(`NOPAT`) | Varifrån uppgiften kommer, och om den får visas för invånaren |
| [Logg](logg.md) | [Inera PDL AuditEvent](StructureDefinition-inera-pdl-auditevent.md) | Loggning av åtkomst, och invånarens insyn i loggen |

-------

### Plats i Ineras IG-struktur

Regelverksskiktet är gemensamt, precis som grunddata i [Inera Core](https://fhir.inera.se/ig/inera-core). En tjänste-IG, till exempel [1177-on-FHIR](https://fhir.inera.se/ig/1177-on-fhir), påför hela eller delar av regelverksskiktet och anger hur. Se [Tillämpning i en tjänste-IG](tillampning.md).

Spärrkontroll, syfte från åtkomsttoken och loggning görs av den som lämnar ut uppgifterna. Aggregering baserat på ett index görs i infrastrukturen. Spärr- och samtyckeskontrollen och federationen ligger utanför FHIR-IG:erna. De beskrivs på [FHIR på Inera](https://fhir.inera.se/).

-------

### Status

IG:n är ett första utkast. Innehållet behöver stämmas av med regelverks- och informationssäkerhetsexperter innan det används.

-------

### Beroenden

* HL7 FHIR R5 (5.0.0)
* [Inera Core](https://fhir.inera.se/ig/inera-core) (`inera.fhir.inera-core`)

