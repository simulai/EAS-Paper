[中文版 (Chinese version)](README.zh-CN.md)

# EAS Formalization Audit (2026-12-21/22)

## Abstract

This directory contains a read-only audit of the mechanical
formalization claims made for the Epistemic Axiomatic System (EAS),
in which a single axiom A1 — no finite cognitive system is
isomorphic to its environment — is claimed to yield theorems
T0–T7, with the entire derivation chain "mechanically verified in
Lean 4." The audit separates three questions that the claim
conflates: whether the Lean code compiles (L1), whether the
mathematics stated in code and paper is valid (L2), and whether
the code proves the propositions stated in the paper (L3).
Principal findings: the EasLean4 project in this repository builds
successfully under Lean 4.7.0 with zero `sorry` and one explicit
axiom, which is eliminable; proposition-level correspondence is
established only for the mathematical cores of T0 and T1. T6 has
definitional correspondence, but its theorem does not establish
the proposition stated in the paper; the paper's T5 argument does not establish its
three conditions; and no Phase 7 material was located within the
audited scope. The whole-chain verification claim is therefore
stronger than the evidence supports. Reports are drafts (DRAFT)
recording evidence and reasoning for independent re-checking; no
repository source or paper text was modified during the audit.

## 1. Scope and method

**Materials.** `simulai/EAS-Paper` at commit `45bc5bfe` (main
paper `EAS-Single-Axiom-Foundation.md`; Lean project `EasLean4/`,
1,755 lines in ten files, T7 code located in `T6.lean`) and
`simulai/EAS-ML-Foundation` at commit `209849ad` (related papers;
standalone file `EAS-ML-Foundation/T5_TwoStream_Impossibility.lean`).
This repository also contains a different standalone file,
`EAS-Paper/T5_TwoStream_Impossibility.lean` (163 lines), which
compiles independently but is outside `lake build` and CI; see
the erratum of 2026-12-23 appended to
`2026-12-21/eas_paper_verification.md`. Toolchain:
Lean 4.7.0, as pinned in `lean-toolchain`.

**Levels.** Findings are reported at three non-substitutable
levels:

- **L1 — mechanical correctness.** The code compiles and every
  proof is closed by the Lean kernel (no `sorry`, no unfinished
  goals). Verified by execution, not keyword counting.
- **L2 — mathematical correctness.** Definitions, assumptions, and
  derivations are valid: no conclusion presupposed in a
  hypothesis, no definitional restatement presented as a
  derivation, no invalid implication in the paper argument.
- **L3 — paper correspondence.** The proposition proved in code
  is the proposition stated in the paper, under matching
  definitions, assumptions, and conclusion.

Audit principle: formalization coverage is judged by a
proposition's definitions, assumptions, conclusion, and dependency
relations — never by file names, theorem names, topical
similarity, or compilation success. An L1 pass does not transfer
to L2 or L3.

**Method.** (i) Locate and build the Lean project; inventory
`sorry` and `axiom` declarations; inspect axiom dependencies with
`#print axioms`. (ii) Compare A1 and T0–T7 statement by statement
between paper and code. (iii) Classify each major paper claim by
disposition. (iv) Audit the paper's T5a/T5b argument on its own
terms and account for the two code versions separately. (v) Trace
T7, Phase 7, and Bridge Theorem B; consolidate a claims status
table. Negative results distinguish proposition failure, proof
failure, definition failure, and missing evidence.

## 2. Summary of findings

**Build (L1).** `lake build` exits 0; all 11 targets pass
(~8 s); zero `sorry`. One explicit axiom,
`no_dynamical_isomorphism`, is declared. It is eliminable:
`card_constraint : n < m` in the project's own definitions,
together with its pigeonhole principle, proves the axiom's
statement; a scratch proof confirms the affected theorems then
depend only on the standard axioms `propext`, `Classical.choice`,
`Quot.sound`. The elimination has not been merged into the
repository source. The paper's "no classical choice" is
inaccurate: `Classical.choice` is among the dependencies.

**Correspondence and validity (L2/L3), by object:**

| Object | Finding | Report |
|---|---|---|
| A1 | Partial correspondence; equal-cardinality case not representable in the `Fin n`/`Fin m` model; explicit axiom eliminable (scratch) | verification; correspondence |
| T0 | Mathematical core corresponds (pigeonhole distinction); interpretive layer not formalized | correspondence |
| T1 | Mathematical core corresponds (compression as non-injectivity); interpretive layer not formalized | correspondence |
| T2 | Code proves a generic finite stabilization lemma; equivalence-class structure of "concept" not established — weaker than the paper claim | correspondence |
| T3 | Definitional statement; no substantive derivation | correspondence |
| T4 | Different proposition: code proves a compression fixed-point result, one of the paper's three conditions | correspondence |
| T4.2 | No code counterpart; as T5's supporting lemma its proof chain does not hold; not independently audited as a whole | T5 audit |
| T5a | Code and paper are different propositions (joint injectivity ⇒ determinacy vs. necessary existence of three streams). Paper argument: none of the three conditions validly derived; condition 2 rests on a false implication (zero conditional mutual information establishes conditional independence, not functional dependence; an independent-noise construction provides a counterexample to the claimed implication); ε, probability structure, parameterization, and "persistent adaptation" undefined; roles presupposed — definitional circle. Classified as architectural claim | T5 audit |
| T5b | No code counterpart. χ ≥ 3 is a definitional consequence conditional on T5a; χ_min = 3 unproved and in conflict with the current definition of χ; time-scale separation asserted, not derived. Architectural claim | T5 audit |
| T6 | Definitions correspond; theorem is a different proposition | correspondence |
| T7 | Paper: arithmetic layer valid, definitional layer unproved (`predictionError`, `compressionCost` stipulated). Code: the bound `hf₁` is assumed, i.e. premise substituted for the conclusion. Recovery proof (scratch, this directory) derives `cognitiveLoss m n ≤ m * m` and the intelligence bound from the definitions, depending only on `propext`; the recovery establishes the arithmetic bound for the stipulated loss definitions; it does not establish that those definitions adequately model cognitive loss | T7/Phase 7 audit |
| Bridge B | "Not full" holds under current definitions; "faithful" has a proof gap and a counterexample (compatibility constrains only the image of `f₁`; off-image freedom remains), plus a well-definedness defect (`P*_f` need not sum to 1 when `f` is not surjective). No code counterpart | T7/Phase 7 audit |
| Phase 7 | Not located: full-text search of both public repositories finds Phase 1–5 material, no Phase 7 statement, code, or plan, and no "essentially surjective" claim | T7/Phase 7 audit |
| TwoStream files | Three artifacts, accounted separately (erratum 2026-12-23): `EasLean4/T5.lean` compiles in `lake build`/CI; `EAS-Paper/T5_TwoStream_Impossibility.lean` (163 lines) compiles standalone, outside `lake build`/CI, with `hm`/`hInd` unused by the proof terms; `EAS-ML-Foundation/T5_TwoStream_Impossibility.lean` (183 lines) does not compile (two unsolved goals, one unknown tactic). All state a different proposition from paper T5 | T5 audit; erratum in verification report |

**Derivation chain.** Theorem names cover T0–T7; proposition
coverage does not. Several modules import only `Basic`, not
`Axiom`, so the code contains no A1 → T0 → … → T7 dependency
chain. Of 23 paper claims inventoried: 4 retainable as written
(one with a scope qualifier), 12 requiring downgrade, 7
restorable only by new formalization, with the missing component
identified per claim.

## 3. Status classification

- **Verified** — reproducible mechanical or mathematical evidence
  is available: the EasLean4 build at the audited commit; zero
  `sorry`; axiom eliminability (scratch); T0/T1 mathematical
  cores; the T7 defined-quantity bound (scratch).
- **Audited / Downgraded** — the original claim has been
  examined, but the available evidence does not support its
  original wording, or a definite defect was identified: whole-chain
  verification claim; "no classical choice"; T2 (weaker lemma);
  T3 (definitional); T4, T5a, T6 (different proposition); T5b
  (no code, definitional conflict); T7 as originally coded (bound
  assumed); Bridge B "faithful" under current definitions.
- **Unresolved** — not settled within scope: Phase 7 (not located;
  unpublished material not excluded); T4.2 as a whole (only its
  role supporting T5 audited); private repositories not examined.

## 4. Contents

### 2026-12-21

- [`eas_paper_verification.md`](2026-12-21/eas_paper_verification.md)
  — Location and build of EasLean4 (this repository, not
  EAS-ML-Foundation), `sorry`/`axiom` inventory, axiom-elimination
  proof and dependency check.
- [`eas_correspondence_audit_merged.md`](2026-12-21/eas_correspondence_audit_merged.md)
  — Statement-by-statement L1/L2/L3 comparison of A1 and T0–T7
  between paper and code, with per-object verdicts. The merged
  canonical version of two reconciled audit drafts.

### 2026-12-22

- [`eas_claims_revision_list.md`](2026-12-22/eas_claims_revision_list.md)
  — Disposition of 23 claims (retain 4 / downgrade 12 / new
  formalization required 7), with locations, evidence levels, and
  suggested replacement wording; includes the dated T5
  reconciliation addendum for entries C6–C9.
- [`eas_t5_dual_version_audit.md`](2026-12-22/eas_t5_dual_version_audit.md)
  — L2 audit of paper T5a/T5b; definitional-circle analysis; the
  two code versions accounted separately (compilation status,
  proposition proved, relation to paper).
- [`eas_t5_reconciliation.md`](2026-12-22/eas_t5_reconciliation.md)
  — Correction note: four interim wordings in the claims list
  superseded by the T5 audit's L2 findings; originals unchanged.
- [`eas_t7_phase7_audit.md`](2026-12-22/eas_t7_phase7_audit.md)
  — T7 premise substitution and recovery scope; Phase 7 search;
  Bridge Theorem B counterexample; consolidated claims status
  table (draft).
- [`eas_t7_recovery_proof.lean`](2026-12-22/eas_t7_recovery_proof.lean)
  — Scratch proof of the T7 defined-quantity bound; depends only
  on `propext`; scope limits stated in the file header.

## 5. Reproducibility

Toolchain: Lean 4.7.0 via
[elan](https://github.com/leanprover/elan); `lean-toolchain` pins
`leanprover/lean4:v4.7.0`. No external libraries are required.
From the repository root:

```bash
lake build
lake env lean audits/2026-12-22/eas_t7_recovery_proof.lean
```

The build should exit 0. The second command checks the T7
recovery proof against the built project and prints the axiom
dependencies of `T7_restored` (`propext` only). In general,
`#print axioms <name>` lists the axioms a theorem depends on; it
was used throughout to expose hidden assumptions. Build results
above refer to commit `45bc5bfe`; later commits require
re-verification.

## 6. Limitations and non-claims

- Build and correspondence findings describe the audited commits
  of the current repository versions, not the EAS theory as such.
- Scratch proofs (axiom elimination, T7 bound) demonstrate
  provability outside the repository; the repository source is
  unmodified and does not yet contain them. The T7 recovery
  covers the bound for the quantities as defined — not the
  adequacy of the `predictionError`/`compressionCost` definitions,
  and not architecture-independence (T7.2).
- Phase 7 was not located within the audited scope; this does not
  establish nonexistence. Private repositories and unpublished
  material were not excluded.
- Bridge Theorem B findings are relative to the definitions in
  `EAS-Discrete-Continuous-Duality-Proof.md` as audited; a source
  text with different definitions would require re-checking. Paper
  text was not modified.
- Not established by current evidence, and not asserted here:
  T5a three-stream existence and its three conditions; the
  present derivations of χ ≥ 3 and χ_min = 3; T5b time-scale
  separation; T4.2 as a whole; complete "faithful but not full";
  completion of any Phase 7 categorical embedding. Downgrading a
  claim records its evidence status; it does not assert the
  underlying research direction is without value.
