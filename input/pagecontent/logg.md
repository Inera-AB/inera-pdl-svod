Åtkomst till uppgifter om en invånare loggas med [Inera PDL AuditEvent](StructureDefinition-inera-pdl-auditevent.html).

| Uppgift | Element |
|---|---|
| Invånaren | `patient` → Inera Core Patient |
| Vem som tog del av uppgifterna | `agent.who`, normalt en Inera Core PractitionerRole |
| När | `recorded` |
| Vad | `entity.what` |
| Ändamål | `authorization` |
| Vem som registrerade loggposten | `source.observer` |

Gemensam logg och korrelations-id beskrivs som tvärgående komponent på [FHIR på Inera](https://fhir.inera.se/). En tjänste-IG anger vad som loggas för tjänstens ändamål och hur invånaren får insyn i loggen.

Se exemplet [Loggpost för läsning](AuditEvent-ExampleAuditEventLasning.html).
