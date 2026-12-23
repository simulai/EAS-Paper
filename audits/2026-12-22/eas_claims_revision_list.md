> English translation of the Chinese audit original (2026-12-22). Audit status: DRAFT.

# EAS Paper Claims Revision List — DRAFT

2026-12-22. Read-only inventory; this does not modify the paper text, modify any repository, or push anything.
Basis: the merged canonical correspondence audit `eas_correspondence_audit_merged_20261222.md` (below, "the canonical audit"), Appendix 3 of the total-audit main text (`total_audit_main_20261220.md`), and `eas_paper_verification_20261221.md` (including the scratch test of axiom elimination).

Audit principle (fixed by the user on 2026-12-22): formalization coverage is assessed at the level of a proposition's definition, assumptions, conclusion, and dependency relations; file names, theorem names, thematic similarity, or successful compilation are not a basis for coverage. L1 mechanical correctness / L2 mathematical correctness / L3 paper correspondence do not substitute for one another. The axiom question is kept in three separate layers: at the mathematical layer an elimination proof has been found; at the repository layer it has not been written back; at the build layer the current version compiles.

Objects: the main text `eas_paper/EAS-Single-Axiom-Foundation.md` (1,156 lines; below, "main text:line"); the Bridge text `eas_external/The-Static-Statistical-Bridge.md` (below, "Bridge:line").

Disposition categories: (i) may be retained; (ii) must be downgraded (with suggested downgraded wording); (iii) new formalization is required to restore the claim (stating which link is missing). Each claim is recorded under one primary category only; where an (ii) item notes the work needed to restore its original strength, it is not counted again under (iii).

## Item-by-item list

### A. Whole chain and verification wording

**A1. Abstract: the entire chain "mechanically verified"**
Location: main text:11, "The entire derivation chain has been mechanically verified in Lean 4"; claims of the same form at main text:29, 37, 555, 1116.
Evidence: L1 passes (lake build exit 0, zero sorry, 1 axiom); L2 is itemized below; at L3 nothing corresponds completely, proposition-level coverage extends only to the mathematical cores of T0/T1 and the definition layer of T6, and the derivation chain's dependency relations do not exist in the code (canonical audit, conclusions 1 and 3).
Disposition: (ii) must be downgraded. Suggested wording: "A Lean 4 formalization of the combinatorial skeleton compiles with zero sorry; proposition-level correspondence with the paper holds for the mathematical cores of T0 and T1; T2–T7 are formalized in weakened, definitional, or thematically related forms (see §5.2.5)." Restoring the original strength requires completing L3 correspondence item by item for T2–T7 and establishing an in-code dependency chain (see the C items).

**A2. "single axiom" / "single proof obligation"**
Location: main text:11, 35, 37, 580-584, 1116, 1131; title at main text:1.
Evidence: at the L1 text level, one axiom declaration is true; at L2 that axiom is redundant and eliminable (verified in scratch, not written back to the repository), but the load-bearing assumptions also include the `CognitiveSystem.card_constraint` field (presupposed in every instance) and Lean's three standard axioms; the "proof obligation" is assumed away rather than discharged, and what is assumed is the trivial n<m case, while the equal-cardinality case cannot be represented (canonical audit, A1 row and §5 checklist).
Disposition: (ii) must be downgraded. Suggested wording: "one explicit axiom declaration (mathematically eliminable given the cardinality field; elimination proved in scratch, not yet written back), plus the cardinality constraint built into the system type and Lean's standard axioms." The title "Single-Axiom Foundation" may be retained as the theory's name, but the above qualification must be added in the abstract/§5; it must not be read as saying there is only one load-bearing assumption.

**A3. "no classical choice" / "no hidden assumptions"**
Location: main text:37; main text:584, "without additional axioms".
Evidence: false at L1/L2. Classical.em/choose are used in several places, and `#print axioms` includes Classical.choice/propext/Quot.sound (canonical audit §5 checklist).
Disposition: (ii) must be downgraded (in fact, corrected). Suggested wording: "relying on Lean's standard axioms (propext, Classical.choice, Quot.sound) and one explicit axiom declaration." Delete "no classical choice" and "no hidden assumptions". Restoration would require a constructive rewrite of the whole project; not recommended as a goal.

**A4. No external libraries, no Mathlib**
Location: main text:37, 576, 1130.
Evidence: true at L1 (imports are only the standard library and in-project modules; the lakefile has no dependencies; canonical audit §5 checklist).
Disposition: (i) may be retained.

**A5. §5.2.5 skeleton/semantics layering disclaimer**
Location: main text:594-597.
Evidence: broadly consistent with the code as measured (mutual information etc. are indeed not formalized; canonical audit conclusion 4).
Disposition: (i) may be retained, and should be moved forward: once the strong wording in the abstract and §5.1 is downgraded per A1, it should be aligned with this item, eliminating the inconsistency of wording within the same text.

**A6. Phase 1–5 all "Compiled"**
Location: main text:601-607.
Evidence: true at L1 (consistent with the lake build as measured; canonical audit §5 checklist); but the Phase labels group by file and do not amount to proposition-level coverage (Phase 4 "T5 functional trisection" does not hold at the proposition level; see C6/C7).
Disposition: (ii) must be downgraded. Suggestion: change the Status column heading to "Compiled (file level)" and add the note "compilation does not imply proposition-level correspondence; see audit table". Phase 7 has no counterpart in the main text or the code (canonical audit §5 checklist); any claim of the form "Phase 7 is complete", if it appears in other materials, is disposed as (iii): no statement and no code have been located, so its source must be located first.

**A7. File inventory and scale claims**
Location: main text:560-572 (structure diagram), 568 (T5: G ∩ P ∩ M = ∅), 1116 (11 source files, ~800 lines), 1121-1126 (Basic.lean contains generator/executor/verifier definitions; GitHub Actions automatic verification), 1132-1133.
Evidence: multiple mismatches at L1: root file location, pairEncode location, Main.lean is not an entry point and describes itself as a first stage, the G∩P∩M formula and M do not exist (suspected residue of an older version), ~800 lines measures 1,744 lines (underreported by about a factor of two, not exaggerated), Basic.lean has no role definitions, and the Actions configuration exists but its run results were not checked (canonical audit §5 checklist).
Disposition: (ii) must be downgraded (correction type). Rewrite item by item as measured; downgrade the Actions sentence to "CI configuration present; run results not independently checked".

**A8. "zero sorry"**
Location: main text:1116; main text:584.
Evidence: true at L1 within the EasLean4/ scope (grep: 0 occurrences); the standalone `T5_TwoStream_Impossibility.lean` at the repository root is outside the build and fails to compile, and is not within this scope (canonical audit §5 checklist).
Disposition: (i) may be retained, but must carry the scope qualification "within the EasLean4 library (the standalone two-stream file at repository root is outside the build and does not compile)", to prevent readers from reading zero sorry as proof completeness for the whole repository.

### B. Axiom layer

**B1. A1's two-layer statement (cardinality constraint + dynamical non-isomorphism, including the equal-cardinality case)**
Location: main text:112-116, 120, 124.
Evidence: L1 passes; at L2, (a) is put into a structure field as an entry condition and the physical embedding S⊂E is not formalized, while (b) is isomorphic in statement form but its domain of applicability is truncated by n<m, the equal-cardinality case cannot be represented, and the axiom is redundant and eliminable; L3 is a partial correspondence (canonical audit, A1 row and item-by-item basis).
Disposition: (ii) must be downgraded. Suggested wording: formalization covers "the finite-type version under the n<m premise"; the equal-cardinality case and the self-reference argument (Rice/halting analogy, main text:124) are to be labeled informal justification and must not be called formalized. Restoration requires: a type encoding that permits n=m, plus a formalization of the diagonalization argument (both the definition link and the derivation link are missing).

**B2. "Layer (b) provides the logical foundation for T5"**
Location: main text:122 (Remark).
Evidence: does not hold at L3: no T theorem depends on the A1(b) axiom, and T2–T5 do not import Axiom (canonical audit conclusion 3).
Disposition: (ii) must be downgraded. Suggestion: delete it, or restate it as a statement of theoretical motivation ("motivates"); it must not be stated as a dependency relation.

### C. Theorems item by item (T0–T7 and sub-theorems)

**C1. T0, distinction inevitability**
Location: main text:132-136.
Evidence: L1 passes, L2 is valid (rosen_constraint is a definitional tautology), L3: the mathematical core is the same and the interpretive layer is not formalized; the theorem name cited in the paper, `T0_distinction_inevitable`, does not exist, and the quotient space has no Quotient counterpart (canonical audit, T0 row).
Disposition: (ii) light downgrade. The mathematical-core claim may be retained; correct the theorem name to `EAS.T0.distinction_inevitable`, and restate "quotient space" as "kernel relation" or note that Quotient is not formalized.

**C2. T1, compression theorem**
Location: main text:142-146.
Evidence: L1 passes, L2 is valid but definitional, L3: the mathematical core is the same and "compression" has no entropy/code-length definition (canonical audit, T1 row).
Disposition: (ii) light downgrade. Suggestion: note that "compression here means non-injectivity (collision existence); no entropy or code-length formalization".

**C3. T2, concept theorem (stable equivalence classes)**
Location: main text:150-154.
Evidence: L1 passes, L2 is valid; L3 is a weakened version: rel is not required to be an equivalence relation, Concept is not proved to be an equivalence class, and it is not connected to A1/T0 (canonical audit, T2 row).
Disposition: (iii) new formalization is required to restore the original strength of "concept = stable equivalence class": missing are the equivalence assumption on rel, the derivation that limits preserve equivalence, and the interface definition connecting to T0's output. Interim wording is downgraded to "finite stabilization of iterated distinctions".

**C4. T3, law theorem**
Location: main text:158-166.
Evidence: L1 passes, L2 is a definitional truth (the group axioms are not used), L3 is, like the paper, a definitional statement, and it is not connected to T2 (canonical audit, T3 row).
Disposition: (ii) must be downgraded. Suggestion: restate "Theorem" as "Definition + definitional unfolding"; restoring theorem status requires giving a non-definitional invariance conclusion (the derivation link is missing).

**C5. T4 truth theorem and the T4.1 truth version (three-condition intersection nonempty)**
Location: main text:173-184.
Evidence: L1 passes, L2 is valid but the integer-metric compression condition is extremely strong (in effect the constant-map case); L3 is a different proposition: of the three conditions only the compression-consistency leg remains, Truth changes from a set intersection to a single point, and the verifier family / group invariance / prediction tolerance are all absent (canonical audit, T4 and T4.1 truth-version rows).
Disposition: (iii) new formalization is required to restore it: missing are formal definitions of the Invariant(G) and Predictive(ε) conditions and a derivation that the intersection is nonempty, and the compression condition must be relaxed to a non-degenerate case. Interim wording is downgraded to "finitary Banach fixed-point result (consistency leg only)".

**C6. T4.1 capacity version, T4.2 self-verification impossibility, T4.3 credit-assignment bound**
Location: main text:255 (capacity version, n≥n_G·n_E·n_V), 295 (T4.2, listed in the abstract at main text:11 as a central result), 320 (T4.3).
Evidence: no code counterpart at L1/L3 (Error/alignment/blind spots and Jacobian/rank/product bound are all absent; canonical audit, corresponding rows); at L2, the paper's own proofs were not verified within this audit's scope.
Disposition: (iii) new formalization is required to restore any "mechanically verified" association claim: all three are missing both the formal-definition link and the corresponding-code link. T4.2's status as a central result in the abstract may be retained as a paper claim, but it must be unbound from the whole-chain verification claim (changed together with A1).

**C7. T5a functional decodability (three-stream existence, mutual-information and rank conditions)**
Location: main text:221-239; abstract at main text:11; introduction at main text:39.
Evidence: the L1 code passes but proves determinacy in the reverse direction (joint injectivity presupposes determinacy, near-tautological, _hm/_hInd unused); L3 is a different proposition: no persistent adaptation / decoding maps / mutual information / χ (canonical audit, T5a row); §5.2.5 itself concedes that conditions 1–3 are a semantic overlay.
Disposition: (iii) new formalization is required to restore it: missing are three links — formal definitions of probability/mutual information, definitions of persistent adaptation and decoding maps, and the existence derivation. Interim abstract wording must be downgraded to a paper claim, noting that Lean verifies only the exclusion of a degenerate configuration within the combinatorial skeleton.

**C8. Two-stream impossibility "formally verified in Lean 4"**
Location: main text:336-346.
Evidence: does not hold at L3: the paper version relies on a cardinality-difference pigeonhole, the code version on assuming joint losslessness; the assumption directions are nearly opposite (canonical audit, T5 item-by-item basis).
Disposition: (ii) must be downgraded. Suggestion: delete the formally verified attribution and restate as "a related determinacy statement is formalized; the cardinality version is not". Restoration requires formalizing the cardinality-difference version separately (derivation and code links).

**C9. T5b dynamical trisection χ≥3, χ_min=3, time-scale separation**
Location: main text:354-374; abstract at main text:11, "χ ≥ 3 being a combinatorial necessity"; introduction at main text:39.
Evidence: no code counterpart at L3 (χ is not defined; canonical audit, T5b row); at L2, the paper version's own proof (whether χ≥3 and χ_min=3 are two propositions, and whether time-scale separation is a theorem or a definitional assertion) was not checked, and falls within the T5 dual-version audit's scope.
Disposition: (iii) new formalization is required to restore the verification claim: missing are a formal definition of χ and corresponding code. In the interim, the abstract's "combinatorial necessity … mechanically verified" association must be dissolved and downgraded to a paper claim.

**C10. T6 intelligence theorem (iff version, χ≥3 version, five necessary-and-sufficient conditions)**
Location: main text:483, 508-519; main text:590, "T6 requires χ≥3 … supported by simplified definitions".
Evidence: L1 passes; at L2 the theorem is unrelated to intelligence; L3: definitions correspond, the theorem is a different proposition (the iff / trisection / persistence are all absent; the theorem restates T5's single-function impossibility; canonical audit, T6 row); the claim at main text:590 is false (canonical audit §5 checklist).
Disposition: (iii) new formalization is required to restore it: missing are a formal statement of sustained loss decrease and of χ, and the derivation. In the interim, downgrade to "definitional framework + single-function impossibility restated", and delete the sentence at main text:590.

**C11. T7/T7.2 cognitive-capacity upper bound I≤m², architecture independence**
Location: main text:521-527, 542; main text:594, "bounding theorems formalized in Lean".
Evidence: L1 passes; at L2 the upper bound is put into the assumption hf₁ and the cognitiveLoss definition is referenced by no theorem; L3 is definitional / assumption-loaded — premise and to-be-proved content are swapped (canonical audit, T7 row and conclusion 2).
Disposition: (ii) must be downgraded. Suggested wording: "a truncated-subtraction bound conditional on an assumed loss bound; the cognitiveLoss ≤ m² step is not formalized." The restoration cost is the lowest: adding a direct derivation of cognitiveLoss≤m² and hooking it to f₁Loss (one derivation link) restores the upper-bound proposition itself; architecture independence still requires a formal definition of "architecture".

### D. Bridge text

**D1. Theorem B, faithful but not full**
Location: Bridge:337 (§4.2), also Bridge:89, 352, 579.
Evidence: no code counterpart at L1/L3 (EasLean4 has no category/functor definitions; canonical audit, Bridge B row); at L2, a paper proof sketch is in the text (Bridge:342-350) and the complete proof cites the external source [Zhang, 2026c], which this audit did not check. Note that the property name is faithful but not full; it must not be restated as essentially surjective (the two are different properties).
Disposition: (iii) new formalization is required to restore any mechanical-verification association: missing are formal definitions of category/functor and corresponding code. The paper claim itself may be retained as a theorem claim that has not been mechanically verified, noting that the complete proof's source remains to be checked.

**D2. Bridge text's association claims with the EAS formalization**
Location: Bridge:817 (acknowledging the Lean formalization infrastructure), etc.
Evidence: the Bridge text does not claim that Theorem B has been verified in Lean (grep check: no mechanically verified attribution sentence).
Disposition: (i) may be retained; when revising, do not add unaudited verification-attribution sentences.

## Summary

Counts for the three categories (23 items in total):

- (i) May be retained: 4 items (A4 no external libraries, A5 §5.2.5 disclaimer, A8 zero sorry with scope qualification, D2 Bridge association claims).
- (ii) Must be downgraded: 12 items (A1, A2, A3, A6, A7, B1, B2, C1, C2, C4, C8, C11).
- (iii) New formalization required to restore: 7 items (C3, C5, C6, C7, C9, C10, D1).

## Suggested priority order

Highest downgrade risk, do first (readers encounter these first, and they conflict directly with measurement):

1. **A1, the abstract's whole-chain mechanically verified** (main text:11) and A3 no classical choice (main text:37): one misreports the coverage scope, the other is a directly falsifiable factual error, and both sit at the abstract/introduction level.
2. **The verification associations of C9/C7 (abstract χ≥3 and the T5a central result)** and **the binding of the C6 T4.2 central result to the whole-chain claim**: central results have no Lean support and must be unbound from the verification claims.
3. **A2 single axiom / single proof obligation**: a title-level claim; missing qualifications will keep misleading the ledger's scope.
4. **C11, the T7 upper bound assumed, and C8, two-stream formally verified**: premise-substitution errors, more serious in kind than wording problems; C11 is also the lowest-cost (ii) item to restore (add one derivation link).
5. The remaining (ii) items (A6, A7, B1, B2, C1, C2, C4) are scope and factual corrections, to be handled together with the four items above.

Suggested internal order for the (iii) items: apart from C11-style low-cost proof completion (already counted under (ii)), C3 (one equivalence link) has the lowest cost; C5 and C10 come next (missing two conditions / the statement layer); C6, C7, C9, and D1 are missing the definition layer, so an L2 paper audit must come first (the T5 dual-version audit covers the paper-version proofs of C7/C9) before formalization is discussed.

## Limitations

- This list disposes only of claims and evidence grades; it does not audit the mathematical correctness of the paper-version proofs of T4.2/T5a/T5b etc. themselves (unchecked L2 parts are noted item by item).
- Claims of the same name in other files, such as the OEV series and the Duality Proof, are not included; if their wording differs from the main text, they must be inventoried separately.
- The downgraded wordings are draft suggestions; whether to adopt them and how to rewrite the paper text await the user's ruling; this list does not constitute authorization to modify the paper.

## T5 L2 Audit Reconciliation — Claim Revision Addendum (2026-12-22)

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

## Erratum (2026-12-23): root T5 file compiles; three artifacts

Line 55 above states that the standalone
`T5_TwoStream_Impossibility.lean` at the repository root "is
outside the build and fails to compile". "Outside the build"
is correct; "fails to compile" is **incorrect** for
`simulai/EAS-Paper/T5_TwoStream_Impossibility.lean` (163 lines,
SHA256 `c0d529db88c750b96160a6298126ed582aabc90a9135e6e330cbcf66c683cf1b`),
which compiles standalone under Lean 4.7.0 (`lean
T5_TwoStream_Impossibility.lean`, exit 0, zero `sorry`) but is
not in `lake build` or CI coverage. The compilation failure
belongs to the different same-named file
`simulai/EAS-ML-Foundation/T5_TwoStream_Impossibility.lean`
(183 lines, SHA256
`ec92b181dc01fd61c524cf5f757afa98067a73104c160f0228583c7a5048adbc`,
exit 1). `simulai/EAS-Paper/EasLean4/T5.lean` (219 lines,
SHA256 `592c839beac912c739ab97c304f15d43151ce7336b4661e88637b2aa108805f6`)
compiles within `lake build` and CI. Full artifact table and
the L2 unused-assumption observation (`hm`, `hInd` not used by
the proof terms) are recorded in the erratum appended to
`../2026-12-21/eas_paper_verification.md`. No disposition in
this list changes; the zero-`sorry` claim's scope remains
`EasLean4/` as originally qualified.
