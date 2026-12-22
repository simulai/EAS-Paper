> English translation of the Chinese audit original (2026-12-22). Audit status: DRAFT.

# T5 L2 Audit Reconciliation — Claim Revision Addendum (2026-12-22)

*Excerpted from the addendum to the EAS claims revision list (`eas_claims_revision_list_20261222.md`, 355 lines including this reconciliation addendum), translated into English as a standalone document.*

Source of new evidence: the T5 dual-version audit (`eas_t5_dual_version_audit_20261222.md`, 347 lines, DRAFT). This addendum updates the current position on C6/C7/C8/C9; the original list's verdicts and the 4/12/7 counts are not retroactively modified, and both DRAFT originals are retained. A unified new version will be issued after T7/Phase 7 is completed; that does not affect the independent validity of this reconciliation.

| Item | Old position | Current verdict | Qualification that must be retained |
|---|---|---|---|
| C6: T4.2 | L2 unchecked; may be retained as a paper claim | Partially audited; independent conclusion not yet determined | As support for T5 condition 2, the proof chain does not hold; T4.2 as a whole has not yet been independently audited |
| C7: T5a three conditions | Downgrade to a paper claim (interim) | Architecture claim, not mathematically proved or mechanically verified | All three conditions lack a valid derivation and can no longer be called a paper proof; this moves from "L2 unchecked" to "L2 checked, the existing argument does not hold" |
| C8: cardinality-difference two-stream conclusion | the cardinality version is not formalized | The existing statement is mathematically invalid | The existence condition is insufficient (without a cardinality condition, a collision pair cannot be guaranteed to exist) plus a factorization circularity (presupposing V=f(G,E)); this moves from "not formalized" to "the paper statement needs correction", and can be re-evaluated only after the condition and the factorization assumption are corrected |
| C9: χ≥3 / χ_min=3 | Downgrade to a paper claim (interim) | Architecture claim, not mathematically proved or mechanically verified | χ_min=3 conflicts with the existing definition of χ and cannot merely be downgraded to "not formalized"; this moves from "L2 unchecked" to "L2 checked, the existing argument does not hold" |

C7/C9 must not be written blanketly as "unverified": parts of the core derivations do not merely lack a proof; the existing proof routes contain mathematical problems (the condition-2 implication is false, and χ_min conflicts with the definition). Current wording for C8:

> The cardinality-based two-stream claim is neither formally
> verified nor established by the current paper argument. Its
> collision-existence condition and factorization premise
> require correction before the claim can be retained.

Counting discipline: downgrading C7/C9 to architecture claims does not automatically add to any new failure count; C8's mathematical problem is not equivalent to the research direction being without value. Four categories are distinguished: proposition failure / proof failure / definition failure / missing evidence; this reconciliation supports only a downgrade of the current arguments and evidence grades, and does not negate the related architectural ideas themselves.
