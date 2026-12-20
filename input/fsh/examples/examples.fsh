Instance: ExampleProvenanceFastKontakt
InstanceOf: IneraPdlProvenance
Title: "Följesedel för en fast kontakt"
Description: "Ägarskap för exemplet på en fast kontakt i JoL-on-FHIR."
Usage: #example
* target[0] = Reference(CareTeam/ExampleCareManager)
* recorded = "2026-01-15T10:00:00+01:00"
* agent[informationsagare].who = Reference(Organization/ExampleOrganization)
* agent[informationsagare].who.display = "Vårdcentralen Solrosen"
* agent[informationsagare].onBehalfOf.identifier.system = "urn:oid:1.2.752.29.4.19"
* agent[informationsagare].onBehalfOf.identifier.value = "SE2321000016-0001"
* agent[informationsagare].onBehalfOf.display = "Region Exempel"
* agent[dokumenterande].who = Reference(PractitionerRole/ExamplePractitionerRole)

Instance: ExampleAuditEventLasning
InstanceOf: IneraPdlAuditEvent
Title: "Loggpost för läsning"
Description: "Sjuksköterskan läser invånarens fasta kontakter."
Usage: #example
* category = $audit-event-type#rest "Restful Operation"
* code = http://hl7.org/fhir/restful-interaction#search-type "search-type"
* action = #R
* recorded = "2026-03-02T09:15:00+01:00"
* patient = Reference(Patient/ExamplePatient)
* authorization = $v3-ActReason#TREAT "treatment"
* agent[0].who = Reference(PractitionerRole/ExamplePractitionerRole)
* agent[0].requestor = true
* source.observer = Reference(Organization/ExampleOrganization)
* entity[0].what = Reference(CareTeam/ExampleCareManager)
