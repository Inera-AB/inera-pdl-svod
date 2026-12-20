CodeSystem: PdlAktorstypCS
Id: pdl-aktorstyp
Title: "Aktörstyp enligt PDL och SVOD"
Description: "Typ av aktör i ägarskapet för en uppgift: den personuppgiftsansvariga vård- eller omsorgsgivaren, den ansvariga enheten och den personal som dokumenterade."
* ^status = #draft
* ^experimental = true
* ^publisher = "Inera AB"
* ^caseSensitive = true
* #personuppgiftsansvarig "Personuppgiftsansvarig vård- eller omsorgsgivare"
  "Den vård- eller omsorgsgivare som är personuppgiftsansvarig för uppgiften."
* #ansvarig-enhet "Ansvarig vård- eller omsorgsenhet"
  "Den vård- eller omsorgsenhet där uppgiften dokumenterades. Används vid spärrkontroll."
* #dokumenterande "Dokumenterande personal"
  "Den personal som dokumenterade uppgiften."

ValueSet: PdlAktorstypVS
Id: pdl-aktorstyp-vs
Title: "Aktörstyp enligt PDL och SVOD"
Description: "Tillåtna typer av aktörer i Inera PDL Provenance."
* ^status = #draft
* ^experimental = true
* ^publisher = "Inera AB"
* include codes from system PdlAktorstypCS

CodeSystem: InvanarvisningCS
Id: invanarvisning
Title: "Visning för invånaren"
Description: "Säkerhetsmärkning i meta.security som anger om en uppgift får visas för invånaren."
* ^status = #draft
* ^experimental = true
* ^publisher = "Inera AB"
* ^caseSensitive = true
* #ej-for-invanare "Får inte visas för invånaren"
  "Uppgiften får inte visas för invånaren, till exempel för att den inte är vidimerad eller för att vårdgivaren har beslutat det. Motsvarar approvedForPatient = false i RIV-TA."

ValueSet: InvanarvisningVS
Id: invanarvisning-vs
Title: "Visning för invånaren"
Description: "Säkerhetsmärkningar som en tjänste-IG binder meta.security till när tjänsten visar information för invånaren."
* ^status = #draft
* ^experimental = true
* ^publisher = "Inera AB"
* include codes from system InvanarvisningCS
