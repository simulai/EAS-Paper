> English translation of the Chinese audit original (2026-12-22). Audit status: DRAFT.

# EAS-Paper EasLean4 Verification (2026-12-21, compilation released by the user)

## Source and scope

The EasLean4 project is not in the EAS-ML-Foundation repository; it is in the sister public repository
simulai/EAS-Paper (master, commit 45bc5bfe, 2026-06-30).
The scope of the earlier conclusion "no complete chain in the public repository" must therefore be corrected to that single repository.
EasLean4 covers 10 files, 1,755 lines, across Basic/Axiom/T0–T6,
with no T7 and no Bridge Theorem B code; Phase 7 was still not found within the audited scope (zero hits).
The private repositories eas-mathlib (11 information-theory files) and EAS (0 .lean files) were not examined in depth.

## Compilation test

Lean 4.7.0 (toolchain locked to v4.7.0), `lake build` exit 0,
8 seconds, all 11 targets passed. This is the build result for the current repository version (commit 45bc5bfe) as tested.
Warnings were only for unused variables (Basic 5, T0 1,
T2 3), with no sorry warnings; text grep found 0 occurrences of sorry and 1 axiom.
This is a different file from T5_TwoStream_Impossibility.lean (in the same repository root, compilation fails);
the two are accounted for separately, unchanged.

## Axiom audit

The sole axiom is EAS.A1.no_dynamical_isomorphism (Axiom.lean:51).
The CognitiveSystem structure contains card_constraint : n < m, so a bijection Fin n →
Fin m does not exist in the first place; the axiom can therefore be proved directly from the cardinality constraint.
It is a redundant axiom, not a load-bearing assumption, and carries no inconsistency risk; its comment itself concedes that it is
"accepted as an axiom in the current version".
`#print axioms`: finitude depends on [propext, Classical.choice,
Quot.sound, no_dynamical_isomorphism]; noninjective depends only on
the standard three axioms. no_dynamical_isomorphism is referenced only once in the whole project, by finitude.

## Verdict

(a) Code layer: T0–T6 mechanically verified (zero sorry and compilation closed,
unlike the separate T5 file).
(b) Correspondence layer: whether the code propositions are item-by-item identical to the paper's T0–T6 statements
has not yet been audited; the relation between the theorems inside T5.lean (faithful_joint_determinacy, etc.)
and the paper's T5 cardinality-gap proposition remains to be checked.
(c) Complete chain: A1→T7 and Bridge B still have no code, under their existing definitions; the measured coverage of the claim
"T0–T7 compiled successfully" is T0–T6.

## Appendix: axiom-elimination audit test (2026-12-21)

In a scratch file outside the project (the repository source was not modified), the statement of
no_dynamical_isomorphism was actually proved: from the surjectivity of a bijection f : Fin n → Fin m,
Classical.choice yields a right inverse g : Fin m → Fin n;
g is injective, contradicting the project's own pigeonholePrinciple (card_constraint :
n < m). Bijective is defined as Injective ∧ Surjective
(Basic.lean:75), so it does imply an underlying bijection; this is not inferred from the name alone.
Compilation exit 0; `#print axioms` shows that the proved version and the rebuilt finitude
depend only on the standard three axioms [propext, Classical.choice, Quot.sound];
the explicit axiom dependence has actually been eliminated (at the scratch layer; the repository source still contains
the axiom, and whether to write the proof back into the repository is for the user to decide — a scratch proof is not a revised repository). Proof file:
`eas_axiom_elimination_proof_20261221.lean`.
