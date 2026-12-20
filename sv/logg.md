# Logg (AuditEvent) - Inera PDL och SVOD v0.1.0

## Logg (AuditEvent)

Loggning görs av den som lämnar ut uppgifterna, det vill säga producenten. Åtkomsten loggas med [Inera PDL AuditEvent](StructureDefinition-inera-pdl-auditevent.md).

Spärrkontroll görs också av den som lämnar ut, och syftet med åtkomsten hämtas från åtkomsttoken. Ingen av dem uttrycks i den utlämnade resursen.

| | |
| :--- | :--- |
| Invånaren | `patient`→ Inera Core Patient |
| Vem som tog del av uppgifterna | `agent.who`, normalt en Inera Core PractitionerRole |
| När | `recorded` |
| Vad | `entity.what` |
| Ändamål | `authorization`, hämtat från åtkomsttoken |
| Vem som registrerade loggposten | `source.observer` |

Gemensam logg och korrelations-id beskrivs som tvärgående komponent på [FHIR på Inera](https://fhir.inera.se/). En tjänste-IG anger vad som loggas för tjänstens ändamål och hur invånaren får insyn i loggen.

Se exemplet [Loggpost för läsning](AuditEvent-ExampleAuditEventLasning.md).

