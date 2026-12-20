Profile: IneraPdlAuditEvent
Parent: AuditEvent
Id: inera-pdl-auditevent
Title: "Inera PDL AuditEvent"
Description: "Loggpost för åtkomst till uppgifter om en invånare enligt PDL och SVOD. Loggen ska kunna visas för invånaren."
* ^status = #draft
* ^publisher = "Inera AB"

* category MS
* code MS
* action MS
* recorded MS
* recorded ^short = "Tidpunkt för åtkomsten"

* patient 1..1 MS
* patient only Reference(IneraCorePatient)
* patient ^short = "Invånaren vars uppgifter åtkoms"

* authorization MS
* authorization ^short = "Ändamål med åtkomsten"
* authorization ^definition = "Ändamålet med åtkomsten, till exempel vård och behandling. Vilka ändamål som gäller anges av tjänste-IG:n."

* agent MS
* agent.who 1..1 MS
* agent.who only Reference(IneraCorePractitionerRole or IneraCoreOrganization or Device)
* agent.who ^short = "Den som tog del av uppgifterna, i sin roll vid en enhet"
* agent.requestor MS

* source.observer only Reference(IneraCoreOrganization or Device)
* source.observer ^short = "System eller organisation som registrerade loggposten"

* entity MS
* entity.what MS
* entity.what ^short = "Uppgifter som åtkoms"
