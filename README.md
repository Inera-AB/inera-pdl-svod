# Inera PDL och SVOD

Gemensamt regelverksskikt i FHIR R5 för Ineras tjänster: ägarskap (Provenance), visning för invånaren (meta) och logg (AuditEvent) enligt PDL och SVOD.

- CI-bygge: https://inera-ab.github.io/inera-pdl-svod
- Canonical: `https://fhir.inera.se/ig/inera-pdl-svod`
- Paket: `inera.fhir.inera-pdl-svod`
- Beroende: [Inera Core](https://github.com/Inera-AB/inera-core)

## Plats i Ineras IG-struktur

| Skikt | IG | Innehåll |
|---|---|---|
| Tjänst | [1177-on-FHIR](https://github.com/Inera-AB/1177-on-fhir) | Påför hela eller delar av regelverksskiktet |
| Klinisk domän | [JoL-on-FHIR](https://github.com/Inera-AB/jol-on-fhir) | Kliniska profiler |
| Gemensamt | [Inera Core](https://github.com/Inera-AB/inera-core) | Grunddata |
| Gemensamt | **Inera PDL och SVOD** (detta repo) | Provenance, meta och logg |

## Bygga lokalt

```sh
sushi .
java -jar input-cache/publisher.jar -ig ig.ini -tx https://tx.fhir.org/r5
```
