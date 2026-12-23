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

## Erratum (2026-12-23): three T5 artifacts, not two

The statement above (line 20) that
`T5_TwoStream_Impossibility.lean` in this repository root fails
to compile is **incorrect**. There are three distinct T5 code
artifacts; the compilation failure belongs to the same-named
file in `simulai/EAS-ML-Foundation`, not to the file in this
repository. The original verdict is retained above for the audit
record; this erratum corrects the artifact attribution. The
L2/L3 judgments on T5a/T5b are unaffected: the root file proves
JointlyInjective + StreamFaithful ⇒ V is determined by (G, P),
still a different proposition from paper T5a.

Artifact identification A = (P, H, V, C, S) — path, SHA256,
Lean version, compile command and exit status, coverage/CI:

| P | H (SHA256) | V | C | S |
|---|---|---|---|---|
| `simulai/EAS-Paper/EasLean4/T5.lean` (219 lines) | `592c839beac912c739ab97c304f15d43151ce7336b4661e88637b2aa108805f6` | 4.7.0 | `lake build`, exit 0 | In `lake build` and CI; CI sorry check scans `EasLean4/` |
| `simulai/EAS-Paper/T5_TwoStream_Impossibility.lean` (163 lines) | `c0d529db88c750b96160a6298126ed582aabc90a9135e6e330cbcf66c683cf1b` | 4.7.0 | `lean T5_TwoStream_Impossibility.lean`, exit 0, zero `sorry` | Standalone; **not** in `lake build`, **not** covered by CI |
| `simulai/EAS-ML-Foundation/T5_TwoStream_Impossibility.lean` (183 lines) | `ec92b181dc01fd61c524cf5f757afa98067a73104c160f0228583c7a5048adbc` | 4.7.0 | `lean T5_TwoStream_Impossibility.lean`, exit 1 (unsolved goals :104/:161, unknown tactic :165) | Standalone in that repository; no CI coverage established |

### L2 observation (separate from the L1 result)

In `simulai/EAS-Paper/T5_TwoStream_Impossibility.lean`, the
assumptions `hm : 3 ≤ m` and `hInd : StreamIndependent f₁ f₂`
in `two_stream_impossibility` and `two_stream_determinacy` are
not used by the proof terms (Lean unused-variable warnings at
:127/:129 and :153/:155, verified by compilation). The
load-bearing structure is JointlyInjective + StreamFaithful ⇒
V is determined by (G, P).

> The assumptions `hm : 3 ≤ m` and `hInd : StreamIndependent
> f₁ f₂` are present in the theorem signatures but are not used
> by the proof terms, as indicated by Lean's unused-variable
> warnings. The demonstrated result therefore does not establish
> that these assumptions are necessary for the stated conclusion.

> `hm` 与 `hInd` 虽出现在定理声明中，但未被证明项使用。因而，
> 该证明不能作为这两个条件对当前结论具有必要性的证据。

An unused assumption does not by itself indicate a defect in
the theorem: the conclusion may hold under weaker hypotheses,
which would itself be a mathematical fact worth establishing.
That requires checking the full definitions and dependencies
before any upgraded claim. L1 (compiles), L2 (which assumptions
the proof actually depends on), and L3 (not the paper T5a
proposition) remain independent.
