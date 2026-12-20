### Läsanvisning

Den här IG:n är till för den som skriver en tjänste-IG, och för producenter och konsumenter som ska förmedla ägarskap, visningsregler och logg.

- [Ägarskap (Provenance)](provenance.html)
- [Visning för invånaren (meta)](meta.html)
- [Logg (AuditEvent)](logg.html)
- [Tillämpning i en tjänste-IG](tillampning.html) beskriver vad en tjänste-IG ska ange.
- [Motsvarighet i RIV-TA](rivta-mappning.html) visar var informationen i dagens tjänstekontrakt finns i FHIR.

### Kravnivåer

- **SKA** anger ett krav som måste uppfyllas.
- **BÖR** anger en rekommendation. Avsteg kan göras om det finns goda skäl.
- **KAN** anger något som är tillåtet men inte krävs.

### Avgränsningar i denna version

- **Hälsoärende** (`careProcessId`) ingår inte.
- **Källsystem** (`sourceSystemId`) är inte fastställt. En möjlighet är `meta.source`.
- **Spärrkontrollen** själv beskrivs inte här, bara den information som behövs för den.
