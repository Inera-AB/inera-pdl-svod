# Motsvarighet i RIV-TA - Inera PDL och SVOD v0.1.0

## Motsvarighet i RIV-TA

Tjänstekontrakt enligt RIV-TA förmedlar PDL-information i en `accessControlHeader`. Så här motsvaras den i FHIR:

| | | |
| :--- | :--- | :--- |
| `accessControlHeader.accountableHealthcareProviderId` | `Provenance.agent[informationsagare].onBehalfOf` | Uppgiftsägande vårdgivare |
| `accessControlHeader.accountableCareUnitId` | `Provenance.agent[informationsagare].who` | Vårdenhet där uppgiften dokumenterats |
| `accessControlHeader.blockComparisonTime` | `Provenance.recorded` |   |
| `accessControlHeader.patientId` | `Provenance.target`→ resursens patient | Behöver inte förmedlas separat |
| `accessControlHeader.approvedForPatient` | `meta.security`=`NOPAT`när värdet är false |   |
| `accessControlHeader.careProcessId` | – | Hälsoärende ingår inte i denna version |
| `*Header.sourceSystemId` | `meta.source` | Källsystemets`Endpoint`i tjänstekatalogen |

HSA-id uttrycks i FHIR med `system` = `urn:oid:1.2.752.29.4.19` enligt Inera Core.

