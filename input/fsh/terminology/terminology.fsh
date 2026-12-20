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
