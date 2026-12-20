Instance: ExampleProvenanceFastKontakt
InstanceOf: IneraPdlProvenance
Title: "Ägarskap för en fast kontakt"
Description: "Ägarskap för exemplet på en fast kontakt i JoL-on-FHIR."
Usage: #example
* target[0] = Reference(CareTeam/ExampleCareManager)
* recorded = "2026-01-15T10:00:00+01:00"
* agent[personuppgiftsansvarig].who = Reference(Organization/ExampleOrganization)
* agent[ansvarigEnhet].who = Reference(Organization/ExampleOrganization)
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
