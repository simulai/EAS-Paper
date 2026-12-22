[中文版](README.zh-CN.md)

# EAS Audit Reports

Independent audit of the EAS (Epistemic Axiomatic System) formalization
and paper claims, conducted 2026-12-20 to 2026-12-22. The goal of this
update is not to claim "EAS has been proved", but to state precisely
which parts have been proved, which have not, and which have been
weakened by counterexamples or definitional problems.

All audits were performed read-only against the public repositories
`simulai/EAS-Paper` (master, commit `45bc5bfe`) and
`simulai/EAS-ML-Foundation` (master, commit `209849ad`), with
Lean 4.7.0. Audit reports are DRAFT unless stated otherwise.

## Audit principle

> Formalization coverage must be judged by a proposition's definitions,
> assumptions, conclusion, and dependency relations — never by file
> names, theorem names, topical similarity, or compilation success.

Three levels are kept strictly separate and never substituted for
one another:

- **L1 — Mechanical correctness**: does the Lean code compile, are
  proofs closed?
- **L2 — Mathematical correctness**: are definitions, assumptions, and
  derivations valid, with no hidden dependencies?
- **L3 — Paper correspondence**: does the code prove the same
  proposition the paper claims?

L1 passing does not transfer to L2 or L3.

## Status labels

- **Verified** — backed by reproducible mechanical or mathematical
  evidence.
- **Audited / Downgraded** — audited; the original claim was downgraded
  or found to have problems.
- **Unresolved** — audit not completed, or unpublished material has not
  been excluded.

## Headline results

### Verified (current repository version)

- `EasLean4` builds under Lean 4.7.0 (`lake build`, exit 0, 11/11
  targets, ~8 s), zero `sorry`, one explicit axiom
  (`no_dynamical_isomorphism`).
- That axiom is eliminable: a scratch proof derives it from
  `card_constraint : n < m` via the project's own pigeonhole
  principle; `#print axioms` then shows only the standard axioms
  `propext`, `Classical.choice`, `Quot.sound`. The repository source
  has **not** yet been updated with the elimination proof — a scratch
  success is not a repository revision.
- Correspondence (L3) is clearest at the mathematical core of T0 and
  T1. Naming covers T0–T7; proposition-level coverage does not.

### Audited / Downgraded

| Item | Current audited conclusion |
|---|---|
| T2 | Generic finite stabilization lemma, weaker than the paper claim |
| T3 | Definitional statement, not a substantive theorem proof |
| T4 | Different proposition; code proves a compression fixed-point result only |
| T5a | Code and paper are different propositions; the paper's three conditions lack valid derivations (condition 2's key implication is false as stated) — architectural claim, neither mathematically proved nor mechanically verified |
| T5b | No code counterpart; χ_min = 3 conflicts with the current definition of χ — architectural claim |
| T6 | Definitions correspond; the theorem is a different proposition |
| T7 | Definitional bound and arithmetic corollary; the code assumes the bound (hf₁) instead of deriving it |
| Bridge Theorem B | "Not full" half holds under current definitions; "faithful" half has a proof gap and admits a counterexample under the current definitions; functor well-definedness (distribution normalization) needs repair first. Audit finding only — the paper text is not modified here, and the conclusion depends on the definitions in `EAS-Discrete-Continuous-Duality-Proof.md` |
| Whole-chain claim | "Entire chain mechanically verified" is stronger than the evidence; see the claims revision list |

The standalone file `T5_TwoStream_Impossibility.lean`
(in `EAS-ML-Foundation`) fails to compile (unsolved goals at
lines 104/161, unknown tactic at line 165) and is in any case a
different proposition from the paper's T5. It is accounted separately
from `EasLean4/T5.lean`.

### Unresolved

- **Phase 7**: within the audited scope of the two public clones, no
  Phase 7 statement, Phase 7 code, or "essentially surjective" claim
  was found. This does **not** establish that Phase 7 does not exist;
  private repositories and unpublished material have not been excluded.
- T4.2 as a whole has not been independently audited; only its proof
  chain as support for T5 condition 2 was found not to hold.

## Files

### 2026-12-21

- [`eas_paper_verification.md`](2026-12-21/eas_paper_verification.md) —
  EasLean4 location, build verification, axiom audit and elimination.
- [`eas_correspondence_audit_merged.md`](2026-12-21/eas_correspondence_audit_merged.md) —
  T0–T7 paper↔code correspondence audit (L1/L2/L3), merged canonical
  version.

### 2026-12-22

- [`eas_claims_revision_list.md`](2026-12-22/eas_claims_revision_list.md) —
  23 paper claims classified as retain / must downgrade / needs new
  formalization, with the T5 L2 reconciliation addendum.
- [`eas_t5_dual_version_audit.md`](2026-12-22/eas_t5_dual_version_audit.md) —
  paper T5a/T5b mathematical audit and the two code versions accounted
  separately.
- [`eas_t5_reconciliation.md`](2026-12-22/eas_t5_reconciliation.md) —
  reconciliation of claim entries C6/C7/C8/C9 after the T5 L2 audit.
- [`eas_t7_phase7_audit.md`](2026-12-22/eas_t7_phase7_audit.md) —
  T7 audit, Phase 7 tracing, Bridge Theorem B paper status, and the
  consolidated claim-status table (draft).
- [`eas_t7_recovery_proof.lean`](2026-12-22/eas_t7_recovery_proof.lean) —
  T7 recovery artifact (see below).

## T7 recovery proof — scope

`eas_t7_recovery_proof.lean` proves, in a scratch environment against
the current `EasLean4` definitions:

- `cognitiveLoss m n ≤ m * m`
- `intelligence (cognitiveLoss m n) f₂Loss ≤ m * m`

It compiles under Lean 4.7.0; `#print axioms` shows dependence on
`propext` only.

Scope limits, explicitly:

- This is a recovery proof of the **defined quantity's bound** only.
- It does not prove that the definitions of `predictionError` and
  `compressionCost` are the right ones.
- It does not prove architecture-independence (T7.2).
- It has not been merged into the `EasLean4` project; the original T7
  code is unchanged.

## What is not claimed

The following are not established by the current evidence and are not
asserted here: T5a three-stream existence and its three conditions;
the current derivations of χ ≥ 3 and χ_min = 3; T5b time-scale
separation; the whole of T4.2; the complete "faithful but not full"
Bridge Theorem B; completion of any Phase 7 categorical embedding.
This is a statement about current evidence, not a claim that the
research directions are without value. Proposition failure, proof
failure, definition failure, and missing evidence are distinct
categories and are kept distinct in the reports.
