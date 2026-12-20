Ägarskapet för en uppgift uttrycks med en [Inera PDL Provenance](StructureDefinition-inera-pdl-provenance.html) som pekar på uppgiften i `target`.

### Aktörer

| Aktör | Element | Krav |
|---|---|---|
| Personuppgiftsansvarig vård- eller omsorgsgivare | `agent[personuppgiftsansvarig].who` → Inera Core Organization | SKA |
| Ansvarig vård- eller omsorgsenhet | `agent[ansvarigEnhet].who` → Inera Core Organization | SKA |
| Dokumenterande personal | `agent[dokumenterande].who` → Inera Core PractitionerRole | KAN |

Aktörerna skiljs åt med `agent.type` från kodsystemet [Aktörstyp enligt PDL och SVOD](CodeSystem-pdl-aktorstyp.html).

### Dokumentationstidpunkt

`recorded` SKA anges med tidpunkten då uppgiften dokumenterades. Den används vid spärrkontroll för att avgöra om en spärr gäller uppgiften.

### Hur Provenance förmedlas

En producent SKA kunna returnera Provenance för de uppgifter tjänsten kräver, till exempel med `_revinclude=Provenance:target` vid sökning. Tjänste-IG:n anger hur.

Se exemplet [Ägarskap för en fast kontakt](Provenance-ExampleProvenanceFastKontakt.html).
