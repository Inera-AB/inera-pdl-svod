Profile: IneraPdlProvenance
Parent: Provenance
Id: inera-pdl-provenance
Title: "Inera PDL Provenance"
Description: "Följesedel för en uppgift enligt PDL och SVOD: informationsägare (vårdenhet och vårdgivare) och dokumentationstidpunkt. Ersätter accessControlHeader i RIV-TA och är underlag för spärrkontroll och åtkomst."
* ^status = #draft
* ^publisher = "Inera AB"

* target 1..* MS
* target ^short = "Uppgiften som följesedeln gäller, till exempel en CareTeam"

* recorded 1..1 MS
* recorded ^short = "Dokumentationstidpunkt"
* recorded ^definition = "Tidpunkt då uppgiften dokumenterades. Används vid spärrkontroll för att avgöra om en spärr gäller uppgiften. Motsvarar blockComparisonTime i RIV-TA."

* agent MS
* agent ^slicing.discriminator.type = #value
* agent ^slicing.discriminator.path = "type"
* agent ^slicing.rules = #open
* agent ^slicing.description = "Aktörer enligt PDL och SVOD"
* agent contains
    informationsagare 1..1 MS and
    dokumenterande 0..1 MS

* agent[informationsagare].type = $provenance-participant-type#custodian
* agent[informationsagare] ^short = "Informationsägare"
* agent[informationsagare] ^definition = "Den vårdenhet där uppgiften dokumenterats, för den vårdgivare som äger uppgiften."
* agent[informationsagare].who only Reference(IneraCoreOrganization)
* agent[informationsagare].who ^short = "Vårdenhet där uppgiften dokumenterats (HSA-id)"
* agent[informationsagare].who ^definition = "Motsvarar accountableCareUnitId i RIV-TA."
* agent[informationsagare].onBehalfOf 1..1 MS
* agent[informationsagare].onBehalfOf only Reference(IneraCoreOrganization)
* agent[informationsagare].onBehalfOf ^short = "Uppgiftsägande vårdgivare (HSA-id)"
* agent[informationsagare].onBehalfOf ^definition = "Motsvarar accountableHealthcareProviderId i RIV-TA."

* agent[dokumenterande].type = $provenance-participant-type#author
* agent[dokumenterande] ^short = "Dokumenterande personal"
* agent[dokumenterande].who only Reference(IneraCorePractitionerRole)
