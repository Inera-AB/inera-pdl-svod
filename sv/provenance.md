# Ägarskap (Provenance) - Inera PDL och SVOD v0.1.0

## Ägarskap (Provenance)

I RIV-TA ligger ägaruppgifterna i `accessControlHeader`, som alltid följer med svaret. I FHIR ligger samma uppgifter i en följesedel, en [Inera PDL Provenance](StructureDefinition-inera-pdl-provenance.md), som pekar på uppgiften i `target`.

### Följesedeln

| | | | |
| :--- | :--- | :--- | :--- |
| `target` | Uppgiften, till exempel en CareTeam | – | SKA |
| `agent[informationsagare].type` | `custodian`(informationsägare) | – | SKA |
| `agent[informationsagare].who` | Vårdenhet där uppgiften dokumenterats, med HSA-id | `accountableCareUnitId` | SKA |
| `agent[informationsagare].onBehalfOf` | Uppgiftsägande vårdgivare, med HSA-id | `accountableHealthcareProviderId` | SKA |
| `recorded` | Dokumentationstidpunkt | `blockComparisonTime` | SKA |
| `agent[dokumenterande].who` | Dokumenterande personal (`type`=`author`) | – | KAN |

Agenternas typ kommer från HL7:s kodsystem [provenance-participant-type](http://terminology.hl7.org/CodeSystem/provenance-participant-type).

### Hur följesedeln förmedlas

En producent SKA kunna returnera följesedeln tillsammans med uppgifterna, till exempel med `_revinclude=Provenance:target` vid sökning. Tjänste-IG:n anger hur.

> EHDS-bryggan mappar i dag agenterna på ett annat sätt. Mappningen här är den gemensamma som tjänste-IG:erna ska följa.

Se exemplet [Följesedel för en fast kontakt](Provenance-ExampleProvenanceFastKontakt.md).

