Profile: IneraPdlProvenance
Parent: Provenance
Id: inera-pdl-provenance
Title: "Inera PDL Provenance"
Description: "Ägarskap för en uppgift enligt PDL och SVOD: personuppgiftsansvarig vård- eller omsorgsgivare, ansvarig enhet och dokumentationstidpunkt. Underlag för spärrkontroll och åtkomst inom sammanhållen vård- och omsorgsdokumentation."
* ^status = #draft
* ^publisher = "Inera AB"

* target 1..* MS
* target ^short = "Uppgifter som ägarskapet gäller"

* recorded 1..1 MS
* recorded ^short = "Dokumentationstidpunkt"
* recorded ^definition = "Tidpunkt då uppgiften dokumenterades. Används vid spärrkontroll för att avgöra om en spärr gäller uppgiften."

* agent MS
* agent ^slicing.discriminator.type = #value
* agent ^slicing.discriminator.path = "type"
* agent ^slicing.rules = #open
* agent ^slicing.description = "Aktörer enligt PDL och SVOD"
* agent contains
    personuppgiftsansvarig 1..1 MS and
    ansvarigEnhet 1..1 MS and
    dokumenterande 0..1 MS

* agent[personuppgiftsansvarig].type = PdlAktorstypCS#personuppgiftsansvarig
* agent[personuppgiftsansvarig].who only Reference(IneraCoreOrganization)
* agent[personuppgiftsansvarig] ^short = "Personuppgiftsansvarig vård- eller omsorgsgivare"

* agent[ansvarigEnhet].type = PdlAktorstypCS#ansvarig-enhet
* agent[ansvarigEnhet].who only Reference(IneraCoreOrganization)
* agent[ansvarigEnhet] ^short = "Ansvarig vård- eller omsorgsenhet"

* agent[dokumenterande].type = PdlAktorstypCS#dokumenterande
* agent[dokumenterande].who only Reference(IneraCorePractitionerRole)
* agent[dokumenterande] ^short = "Dokumenterande personal"
