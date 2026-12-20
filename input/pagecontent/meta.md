Om en uppgift inte får visas för invånaren märks den i `meta.security` med koden `ej-for-invanare` från kodsystemet [Visning för invånaren](CodeSystem-invanarvisning.html):

```json
"meta": {
  "security": [
    {
      "system": "https://fhir.inera.se/ig/inera-pdl-svod/CodeSystem/invanarvisning",
      "code": "ej-for-invanare"
    }
  ]
}
```

- Saknas märkningen får uppgiften visas för invånaren, om inte annat följer av tjänstens regler.
- En konsument som visar information för invånaren SKA inte visa uppgifter med märkningen.
- En tjänste-IG anger om märkningen gäller i tjänsten, och binder `meta.security` till [Visning för invånaren](ValueSet-invanarvisning-vs.html) i sina profiler.

Märkningar för invånarens egna skyddade personuppgifter (sekretessmarkering, skyddad folkbokföring) hör till Patient och beskrivs i Inera Core.
