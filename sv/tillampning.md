# Tillämpning i en tjänste-IG - Inera PDL och SVOD v0.1.0

## Tillämpning i en tjänste-IG

En tjänste-IG påför hela eller delar av regelverksskiktet. Den SKA ange:

| | |
| :--- | :--- |
| Vilka uppgifter kräver ägarskap? | Alla CareTeam-resurser för fasta kontakter |
| Hur förmedlas Provenance? | `_revinclude=Provenance:target`vid sökning |
| Gäller märkningen för visning för invånaren? | Ja, 1177 visar inte uppgifter märkta`NOPAT` |
| Vad loggas, och hur får invånaren insyn? | Varje sökning loggas; loggen visas i 1177 |
| Var sker spärrfiltreringen? | Hos den som lämnar ut, om tjänsten inte anger annat |

Svaren skrivs i tjänste-IG:n, till exempel på dess sida om säkerhet, behörighet och spärr.

