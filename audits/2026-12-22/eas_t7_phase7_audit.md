> English translation of the Chinese audit original (2026-12-22). Audit status: DRAFT.

# EAS T7 / Phase 7 Tracing Audit — DRAFT

2026-12-22. Read-only: no repository modified, nothing pushed, nothing automatically folded into the total audit.
Inputs (not re-judged): the merged canonical correspondence audit `eas_correspondence_audit_merged_20261222.md`, the claims list `eas_claims_revision_list_20261222.md` (355 lines, including the T5 reconciliation addendum), and the T5 dual-version audit. Materials: the two clones `eas_paper/` and `eas_external/`. L1/L2/L3 do not substitute for one another; formalization coverage is assessed at the level of a proposition's definition, assumptions, conclusion, and dependency relations.

## 1. T7 paper version, L2

Statement (main text:521-527, eas_paper version): with environment size m and representation size n<m, I(S)≤m². The proof has two steps: (a) cognitiveLoss(m,n) = m(m-1)+(m-n) ≤ m²; (b) intelligence(L₁,L₂)=L₁−L₂ ≤ L₁ ≤ m².

The verdict splits into two layers:

- **The arithmetic layer holds.** (a) is an elementary inequality after unfolding the definition: m(m-1)+(m-n)=m²−n≤m² (n≥0; under truncated subtraction it also holds when m=0). (b) truncated subtraction ≤ the minuend, trivial. Given the definitions, the derivation is correct.
- **The definition layer is not proved.** What is load-bearing is the definition itself: predictionError(m)≜m(m-1) (main text:491) and compressionCost(m,n)≜m−n (main text:492) are direct stipulations, not quantities derived from the system dynamics (T_E,T_R,f). The three steps of the Proof Elaboration (main text:528-540) are a motivational narrative: Step 2 says the number of collision pairs is "proportional to … O(m(m-1)) in the worst case", but the definition takes the full number of ordered pairs m(m-1), unrelated to the actual encoding f's collision structure — when f is near-injective the actual collision pairs are far fewer than m(m-1), and the definition does not vary with f. Main text:588 itself concedes that cognitiveLoss depends only on (m,n), not on (T,f), and :586 concedes that predictionError is an upper bound rather than an exact count. That is: the upper bound m² constrains a quantity capped by definition, and the substantive content of I(S)≤m² lies entirely in the step "loss is defined this way"; the theorem itself is an arithmetic corollary of the definitions.
- **The n<m assumption is not load-bearing.** The inequality holds for all n (when n≥m, m−n truncates to 0 and is smaller still); the A1 cardinality constraint plays no actual role in T7's proof, of the same type as the T5 audit's "A1 is not used anywhere".
- **T7.2 architecture independence** (main text:542-544): the proof is "bound is a function of (m,n) alone" — a synonymous restatement of the definition; "architecture" has no formal definition, and whether different architectures' L₁ all equal cognitiveLoss(m,n) is not argued. A definitional assertion, not a theorem.
- **The gap in the falsifiability claim**: F4 (main text:1053) says that measuring I>C·m² would falsify T7; but I is capped within the definition by cognitiveLoss, so an empirical measurement exceeding the bound could only show that the empirical quantity ≠ the defined quantity; it cannot falsify an arithmetic corollary. The bridge between the defined quantity and the empirical quantity (operationalization) is not established; prediction P3 (main text:839) is the same.

Conclusion: the paper version of T7 = a definitional upper bound + an arithmetic corollary. This is not a proof error; rather, the entire proof burden is shifted forward onto the reasonableness of the definitions, and that burden has not been borne (motivational narrative ≠ derivation).

## 2. T7 code version, separate accounting

`EasLean4/T6.lean:40-60`, namespace T7, two theorems:

- `T7_cognitive_capacity (m _n) (f₁Loss f₂Loss) (hf₁ : f₁Loss ≤ m*m) : intelligence f₁Loss f₂Loss ≤ m*m` (:43-47). The assumption hf₁ is the very upper bound to be proved; _n is unused; f₁Loss has no hook to cognitiveLoss.
- `T7_architecture_independent` (:50-58): the same theorem used twice, with dual assumptions hf₁/hg₁; "architecture" does not exist in the signature, only two sets of free variables.

cognitiveLoss occurs in the whole project only at its definition line, T6.lean:21 (verified by grep), and no theorem references it. L1 passes; at L2 the theorems themselves are true (monotonicity of truncated subtraction); at L3, the relation to the paper proposition is that the step the paper lacks (cognitiveLoss≤m²) is exactly the step the code assumes away — premise and to-be-proved content are swapped (the canonical audit's conclusion stands).

**Restoration cost, verified by measurement**: the claims list records "add one derivation link; lowest cost", and this round's scratch test confirms it. `cognitiveLoss_le : cognitiveLoss m n ≤ m*m` and the hooked version `T7_restored : intelligence (cognitiveLoss m n) f₂ ≤ m*m` compile with exit 0 in a file outside the project, with `#print axioms` showing only [propext] (proof about 10 lines, no Mathlib). File: `eas_t7_recovery_proof_20261222.lean`. Recorded in three separate layers: at the mathematical layer a restoration proof has been found; at the repository layer it has not been written back; at the build layer the current version compiles. Note that what is restored is the proposition itself, the upper bound on the defined quantity; it does not restore §1's definitional reasonableness or architecture independence (the latter still lacks a formal definition of "architecture"). The T7 restoration scope is limited accordingly.

## 3. Phase 7 tracing

A whole-repository grep of both clones (excluding .lake/.git): "Phase" has 12 hits in total — the Phase 1–5 tables in both versions of the main text, 6 rows each (eas_paper main text:601-609, eas_external main text:632-640), plus 3 narrative occurrences of phase transitions (main text:714, external main text:745, Bridge:610). "Phase 7 / Phase7 / Phase_7 / essentially surjective" have zero hits (comparisons/, the Bridge text, and the README are all within the search scope).

Verdict: within the audited scope — the public materials of the two clones — Phase 7 was **not found**: no statement, no code, and no plan-table entry was located there. This audit says only that Phase 7 was not found in the audited scope; it does not say that Phase 7 does not exist. The main text's Phase table goes only to Phase 5 (T6+T7), and Phase is a file-grouping label: the "Compiled" for Phase 4 "T5 (functional trisection)" and Phase 5 "T7 (capacity)" asserts only that the files compile, with proposition-level coverage recorded separately per the canonical audit (the claims list's A6 downgrade stands). Any claim of the form "the Phase 7 categorical embedding is complete" has no source located within this audit's materials; if it appears in other materials, the disposition remains the claims list A6's (iii): locate the source first. What remains unexcluded is only unpublished material and the private repository eas-mathlib (not examined in depth; information-theory direction).

## 4. Bridge Theorem B, paper status

Statement: Bridge text §4.2:337, Φ faithful but not full. The complete proof is not in the Bridge text (:342 explicitly says see [Zhang, 2026c], giving only a sketch); in the same repository, `EAS-Discrete-Continuous-Duality-Proof.md` §4 (:251-330) gives the complete-version proof, and this round takes that text as the paper-audit object. No code counterpart stands (EasLean4 has no category/functor definitions).

- **Not full: holds on paper** (given the definitions). The within-fiber randomization kernel ψ (Duality:310-326) takes the value 1/2∉{0,1} and has no deterministic preimage; m>n guarantees fibers with ≥2 elements. The burden is on the definition side: ψ must be an Epipl morphism, i.e., there must exist a T-bounded program implementing it (definition 2.6, Duality:156) — "computes f(e) and uniformly samples the fiber" holds for arbitrary finite f, but how the specific bound on T aligns with Φ(A)'s T₁ is not computed; this is a fillable detail and does not harm the conclusion.
- **Faithful: the proof has a gap, and the statement is false under the existing definitions.** The proof (Duality:293-302) obtains α_E=β_E from Φ(α)=Φ(β), then claims "f₁ surjective (onto its image)", hence α_R=β_R. The wrong step: the compatibility condition α_R∘f₁=f₂∘α_E determines α_R only on the image of f₁; the object definition (Duality:142) does not require f to be surjective, and when R_{S₁}\im(f₁) is nonempty, α_R is free outside the image, so two distinct morphisms can have the same Φ image. The counterexample construction is direct: take r∉im(f₁), change α_R(r), and preserve dynamical compatibility (defining T_R suitably outside the image suffices). There are two repair paths: add surjectivity of f to the object definition (in which case the normalization problem of the fiber model P*_f also disappears; see below), or have Φ's morphism mapping simultaneously encode α_R. Under the current statement — that is, limited to the existing definitions — faithfulness does not hold.
- **Ancillary problem with the object mapping**: P*_f(e)=(1/n)(1/|f⁻¹(f(e))|) (Duality:265) sums to <1 when f is not surjective and is not a distribution; the |·| in S_T(Φ(·))=|P*_f| is undefined. Whether Φ is a well-defined functor at all must be repaired before faithful/full.
- The property name remains faithful but not full and must not be restated as essentially surjective (different properties; claims list D1 stands).

Conclusion: Bridge B's paper status = the not-full half holds, the faithful half has a proof gap and, under the existing definitions, the statement admits a counterexample, and the functor's well-definedness awaits repair. Suggested downgraded wording: "Φ is not full (within-fiber randomization); faithfulness as stated fails without surjectivity of the representation map or an enriched morphism mapping; the object mapping requires the same fix to be a distribution." Restoration requires: a definition-layer repair (f surjective, or the morphism encoding α_R) plus a re-proof of faithfulness; a mechanical-verification association still requires the full categorical formalization, remaining (iii).

## 5. Ledger-revision suggestions (awaiting ruling)

1. C11 (T7): maintain the (ii) downgrade; add the note that a restoration proof has been verified in scratch (propext only) and not written back to the repository; the restoration scope is limited to the upper bound on the defined quantity and does not include architecture independence or definitional reasonableness.
2. D1 (Bridge B): maintain (iii); update the paper position from "complete proof's source to be checked" to "not full holds, faithful is false under the existing definitions (non-surjective-f counterexample), functor well-definedness awaits repair".
3. Phase 7: maintain "no source located"; the ledger records "zero hits in the public materials of the two clones; unpublished material not excluded" — not recorded as completed or as refuted, and not stated as non-existent beyond the audited scope.
4. A6 Phase table: maintain the downgrade (Compiled = file level).

## Appendix: draft summary table of claim statuses (DRAFT; does not modify the claims list's original counts)

A summary of the current position combining the claims list's 23 items, the T5 reconciliation addendum, and this round's conclusions. The original 4/12/7 counts are the claims list's original disposition categories and are not retroactively modified; the "current position" column includes later audit updates.

| Item | Original disposition | Current position |
|---|---|---|
| A1 whole-chain mechanically verified | (ii) | Downgraded: the skeleton compiles; proposition coverage is the T0/T1 mathematical cores |
| A2 single axiom | (ii) | Downgraded: 1 explicit axiom (eliminable, not written back) + card_constraint + the three standard axioms |
| A3 no classical choice | (ii) | Corrected: depends on the three standard axioms; the claim is false |
| A4 no external libraries | (i) | Retained |
| A5 §5.2.5 disclaimer | (i) | Retained; moving it forward to align with the abstract is suggested |
| A6 Phase 1–5 Compiled | (ii) | Downgraded: file-level compilation; no source for Phase 7 was located (this round's recheck: zero hits in the audited scope) |
| A7 file inventory and scale | (ii) | Correction type, item by item as measured |
| A8 zero sorry | (i) | Retained, with the EasLean4/ scope qualification |
| B1 A1 two layers | (ii) | Downgraded: the n<m finite-type version; the equal-cardinality case is not formalized |
| B2 (b) as T5's logical foundation | (ii) | Downgraded: no dependency relation; restate as motivation |
| C1 T0 | (ii) light | Mathematical core retained; correct the theorem name and quotient-space wording |
| C2 T1 | (ii) light | Mathematical core retained; note compression = non-injectivity |
| C3 T2 equivalence classes | (iii) | A weakened version is formalized; restoration lacks the equivalence link |
| C4 T3 | (ii) | Restate as definition + unfolding |
| C5 T4/T4.1 truth version | (iii) | Only the consistency leg remains; restoration lacks the two conditions' definitions and derivation |
| C6 T4.1 capacity / T4.2 / T4.3 | (iii) | Partially audited, independent conclusion not yet determined (T5 reconciliation); T4.2's support chain does not hold, and it has not been independently audited as a whole |
| C7 T5a three conditions | (iii) | Architecture claim; L2 checked and the existing argument does not hold (T5 reconciliation) |
| C8 two-stream formally verified | (ii) | The existing statement is mathematically invalid; the paper statement needs correction (T5 reconciliation) |
| C9 χ≥3/χ_min=3 | (iii) | Architecture claim; χ_min=3 conflicts with the definition of χ (T5 reconciliation) |
| C10 T6 | (iii) | Definitions correspond, theorem is a different proposition; χ≥3 corollaries are downgraded to the same grade as C9 |
| C11 T7/T7.2 | (ii) | Definitional upper bound + arithmetic corollary; restoration proof verified in scratch (propext only), not written back; architecture independence is a definitional assertion (this round) |
| D1 Bridge Theorem B | (iii) | Not full holds on paper; faithful is false under the existing definitions (f non-surjective); functor well-definedness awaits repair; no code (this round) |
| D2 Bridge association claims | (i) | Retained |

Counting discipline maintained: downgrades do not automatically add to any failure count; proposition failure / proof failure / definition failure / missing evidence are kept separate. This table is a draft; issuing a new version and folding it into the total audit await the user's ruling.

## Limitations

- The Bridge B counterexample is constructed under the Duality text's definitions 2.4/2.6; if the original definitions in [Zhang, 2026c] differ (that source is not in either clone), the conclusion stands on the present materials.
- The private repositories eas-mathlib, EAS-IT, etc. were not examined in depth; the unpublished existence of Phase 7 and of Bridge code is not excluded.
- T7's definitional reasonableness (the value taken by predictionError) is a theoretical judgment; this audit marks only where the proof burden lies and does not rule on the definitions' merits.
