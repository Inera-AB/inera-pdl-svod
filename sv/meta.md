# Källsystem och visning för invånaren (meta) - Inera PDL och SVOD v0.1.0

## Källsystem och visning för invånaren (meta)

Två uppgifter som hör till regelverket följer med i resursens egen `meta`:

| | | |
| :--- | :--- | :--- |
| `meta.source` | Källsystemets`Endpoint`i tjänstekatalogen | `sourceSystemId` |
| `meta.security` | `NOPAT`om uppgiften inte får visas för invånaren | `approvedForPatient`= false |

### Källsystem

`meta.source` SKA anges med en URI som identifierar källsystemets `Endpoint` i tjänstekatalogen. Den används för att veta varifrån uppgiften kommer när svar från flera källsystem sammanställs.

### Visning för invånaren

Om en uppgift inte får visas för invånaren märks den med koden `NOPAT` från HL7:s kodsystem [v3-ActCode](http://terminology.hl7.org/CodeSystem/v3-ActCode):

```
"meta": {
  "source": "[tjänstekatalogens bas-URL]/Endpoint/[id]",
  "security": [
    {
      "system": "http://terminology.hl7.org/CodeSystem/v3-ActCode",
      "code": "NOPAT"
    }
  ]
}

```

* Saknas märkningen får uppgiften visas för invånaren, om inte annat följer av tjänstens regler.
* En konsument som visar information för invånaren SKA inte visa uppgifter märkta `NOPAT`.
* En tjänste-IG anger om märkningen gäller i tjänsten, och binder `meta.security` till [Visning för invånaren](ValueSet-invanarvisning-vs.md) i sina profiler.

Märkningar för invånarens egna skyddade personuppgifter (sekretessmarkering, skyddad folkbokföring) hör till Patient och beskrivs i Inera Core.

