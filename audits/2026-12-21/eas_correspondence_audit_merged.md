> English translation of the Chinese audit original (2026-12-22). Audit status: DRAFT.

# EAS Correspondence-Layer Audit (Merged Canonical Version) — DRAFT

Merged on 2026-12-22. Formed by merging two audits of the same name according to the reconciliation terms;
the user approved the merge on 2026-12-22 and its incorporation into Appendix 3 of the total audit:

- Version A (217 lines): `eas_correspondence_audit_20261221.md`
  — the L1/L2/L3 three-layer structure and the master table are taken from this version.
- Version B (272 lines):
  `proactivity/eas_correspondence_audit_20261221.md`
  — the item-by-item verdicts, the §5 claim check, and the ledger-revision recommendations are taken from this version.
- Reconciliation note:
  `proactivity/eas_correspondence_audit_reconciliation_20261221.md`
  — the merge decisions follow it: no factual conflicts; the differences are label thresholds /
  granularity / coverage; T4 is recorded as "different proposition" (only one leg of the three conditions remains and
  the Truth type has changed, so recording partial correspondence would overstate it); T0/T1 are recorded as
  "mathematical core identical, interpretation layer not formalized"; T5b is listed separately with no code
  correspondence. Both originals are retained, not deleted.

Object: `~/workspace/eas_paper/` (simulai/EAS-Paper,
commit 45bc5bfe); paper `EAS-Single-Axiom-Foundation.md`
(1,156 lines, cited below as "paper:line"; its diff against the eas_external version
is only §1.4, and the theorem statements agree); code `EasLean4/`, 10 files,
1,744 lines, + root `EasLean4.lean`, 11 lines, = 1,755 lines.
L1 mechanical correctness, L2 mathematical correctness, and L3 paper correspondence are three layers that
do not substitute for one another; identical names do not constitute grounds for correspondence. The compilation status follows the test in
`eas_paper_verification_20261221.md` (Lean 4.7.0,
`lake build` exit 0, sorry 0, 1 axiom, shown eliminable in a scratch test — a scratch proof is not a revised repository; this is the build result for the current repository version as tested),
and this audit checks whether the propositions are item-by-item identical.

## Conclusions first

1. **Code compiling ≠ the paper's theorems being verified.** After item-by-item comparison, the only propositions
   identical to the paper's are the mathematical cores of T0 and T1; T2 is a generic finite
   stabilization lemma with a weakened conclusion; T3 is a definitional unfolding; T4, T5a, T5b, and T6 correspond in theme
   but are different propositions; T4.1 (capacity version), T4.2, T4.3, and the trichotomy/iff version of T6 have no code
   correspondence; T7/T7.2 have same-named code but put the upper bound to be proved into the hypotheses.
2. **One point in the earlier report must be corrected**: "no T7 code" does not hold — `T6.lean:40-58`
   contains `T7_cognitive_capacity` and `T7_architecture_independent`, and
   Appendix A of the paper, "T6 and T7 in the same file" (paper:1123),
   is true at the file level. But both theorems assume `hf₁ : f₁Loss ≤ m * m`,
   i.e. the upper bound itself is assumed, not derived from the definition of `cognitiveLoss` (that definition
   occurs in the whole project only on its definition line, `T6.lean:21`, and is referenced by no theorem).
   Hence "T7 compiled" is true at the file/naming layer and false at the proposition layer.
3. **The derivation chain does not exist in the code.** Measured dependencies: only T0 and T1 reference
   A1's lemmas (`T0.lean:51`, `T1.lean:20,34`), and T6 references T5's
   single-function impossibility (`T6.lean:30`); T2–T5 import only Basic,
   do not take `CognitiveSystem`, do not use n<m, and do not use the previous link's conclusion.
   The A1(b) axiom is referenced only once in the whole project, by `finitude`, and no
   T0–T7 theorem depends on it. "The A1 → T0 → … → T7 derivation chain has been mechanically verified"
   (paper:11, 37, 555, 1116) does not hold at the correspondence layer.
4. §5.2.5 of the paper (paper:594-597) in fact concedes that the information-theoretic conditions
   (T5a conditions 1–3) are a "semantic overlay (not Lean-internal)" and that
   Lean verifies only the "combinatorial skeleton". But the abstract/introduction/§5.1 claim
   "entire derivation chain has been mechanically verified"
   carries no such qualification — the standards are inconsistent within the same paper, the strong version first, the weak version later.

## Master verdict table (L1/L2/L3)

| Object | L1 compilation | L2 mathematics | L3 correspondence verdict |
|---|---|---|---|
| A1 | Pass | (a) definitionally inserted as a structure field; (b) axiom redundant and eliminable | Partial correspondence: (a) is an entry condition, not an axiom/theorem, and the embedding S⊂E is not formalized; (b) has the same form but its domain is truncated by n<m, so the equipotent case is not representable |
| T0 | Pass | Valid; rosen_constraint is a definitional tautology | Mathematical core identical, interpretation layer not formalized (the theorem name cited in the paper, T0_distinction_inevitable, does not exist; the quotient space has no Quotient counterpart) |
| T1 | Pass | Valid, definitional | Mathematical core identical, interpretation layer not formalized ("compression" = naming non-injectivity, with no entropy/code-length definition) |
| T2 | Pass | Valid; rel is not required to be an equivalence relation | Weakened version: a generic finite stabilization lemma; Concept is not proved to be an equivalence class; not connected to A1/T0 |
| T3 | Pass | Definitional truth (the group axioms are not used) | Definitional: as in the paper, a definition-style statement; not connected to the T2 concept |
| T4 | Pass | Valid; the integer-metric contraction condition is extremely strong (in fact the constant-map case) | Different proposition: only the contraction-consistency leg of the three conditions remains, and Truth changes from a set intersection to a single point |
| T4.1 truth version | Pass | As above | Weakened version: only the corner "contraction ⇒ a fixed point exists" remains |
| T4.1 capacity version | — | — | No code correspondence (neither the product bound n≥n_G·n_E·n_V nor singular perturbation; same name as the truth version, different meaning) |
| T4.2 | — | — | No code correspondence (no Error/alignment/blind-spot statement) |
| T4.3 | — | — | No code correspondence (no Jacobian/rank/observable) |
| T5a | Pass | Joint injectivity pre-loads determinacy, near-tautological; _hm/_hInd unused | Different proposition: the code proves determinacy in the reverse direction, the paper asserts three-stream existence; no sustained adaptation/decoding maps/mutual information/χ |
| T5b | — | — | No code correspondence (χ undefined; neither timescale separation nor χ≤3 present) |
| T6 | Pass | The theorem is unrelated to intelligence | Definition corresponds, theorem is a different proposition (no iff/trichotomy/persistence; the theorem restates T5's single-function impossibility) |
| T7/T7.2 | Pass | The upper bound is put into the hypothesis hf₁ | Definitional/hypothesis-loaded: cognitiveLoss≤m² is not proved and that definition is referenced by no theorem; the code is at T6.lean:40-58, namespace T7 |
| Bridge B | — | — | No code correspondence under the existing definitions (the statement is in Bridge text §4.2, line 337, faithful but not full; EasLean4 has no category/functor definitions) |
| Derivation chain A1→T7 | — | — | Does not exist: T2–T5 import only Basic and use neither n<m nor the previous link's conclusion; no T theorem depends on the A1(b) axiom |

Naming coverage is T0–T7; proposition coverage is only the T0/T1 mathematical cores and the T6
definition layer. No L3 item corresponds completely.

## Item-by-item grounds

### A1: (a) inserted into the definition, (b) thereby made redundant

Paper A1 (:112-116) has two layers: (a) card(R_S)<card(E); (b) there is no
bijection f with f∘T_R=T_E∘f, and the argumentative point of (b) is precisely the equipotent case
(:120, "Even if card(R_S)=card(E)"). The code's
`CognitiveSystem` (Basic.lean:17-23) makes `card_constraint : n < m`
a structure field — any term of that type presupposes (a) at construction time,
and the physical embedding S⊂E has no counterpart. The axiom `no_dynamical_isomorphism`
(Axiom.lean:51-53) is stated only for such a system already containing n<m, where
a bijection Fin n→Fin m is impossible by cardinality alone, so the axiom is provable rather than load-bearing
(consistent with the existing report); the equipotent case is not representable under this type, so the case that paper (b)
really intends to cover is exactly what the encoding excludes. `finitude` (Axiom.lean:60-66)
restates (a) as "∀f, ¬Injective f" (a corollary, not cardinality itself) alongside (b).
Also: Bijective plus pointwise commutation is equivalent to the paper's "bijective homomorphism whose inverse is also a homomorphism"
(the inverse commutes automatically); there is no difference on this point.

### T0 / T1: mathematical core identical, semantic layer not formalized

T0 code (T0.lean:17-28): given a CognitiveSystem, f:Fin m→Fin n,
f non-constant, there exists rel that is an equivalence relation, with some x≠y such that rel x y, some pair with
¬rel, and rel x y ↔ f x = f y. This agrees with the proof points at paper:134-136
(pigeonhole ⇒ the kernel relation is nontrivial; non-degeneracy excludes the constant case). Two small differences:
paper:136 gives the Lean theorem name as `T0_distinction_inevitable`,
whereas it is actually `EAS.T0.distinction_inevitable`, and that name does not exist in the code;
the "quotient space E/~_f" has no Quotient-type counterpart, only the relation itself.
In addition, `rosen_constraint` (T0.lean:87-96): the hypothesis h_no_iso and
the homomorphism condition are both unused, and the conclusion ¬Bijective→¬Injective∨¬Surjective
is a direct unfolding of the definition of Bijective, hence definitional; the paper has no corresponding T0.1 statement.
`dynamical_stability` (T0.lean:118-125) corresponds to the step "equivalence classes are preserved under the dynamics"
in the paper's T2 proof sketch, and is itself correct.

T1 code (T1.lean:15-34) is A1.noninjective and the existence of a collision pair,
identical in mathematical content to paper:144-146; "compression in the information-theoretic sense"
has no entropy/code-length definition and belongs to the interpretation layer (the paper's proof itself also has only this step).

### T2: generic stabilization, conceptual status not guaranteed

`iterateDistinction` (T2.lean:14-17) is defined as per-generation conjunctive refinement;
`concept_convergence` (T2.lean:247-250): for any
T:Fin m→Fin m and any binary relation rel, there exists N after which the iterated relation
is pointwise equivalent. This is a generic fact about monotone decreasing chains of relations on a finite set, and the proof
(witness-pair count ≤m²) is one of the most substantial combinatorial arguments in the project. But the differences from paper
T2 (:150-154): (1) rel is not assumed to be an equivalence relation, and the limit
`Concept` (T2.lean:363-367, taking N via Classical.choose)
is not guaranteed reflexive/symmetric/transitive, i.e. not guaranteed to be an "equivalence class"; (2) A1, f,
the homomorphism condition, and a "structured environment" are not assumed, and there is no interface with T0's output;
(3) the paper says "refines the partition until fixed point", and
the code's refinement direction agrees with that, but the first half of the paper's proof sketch is about
equivalence classes being preserved by the dynamics (preservation in the coarsening direction), and the two are not aligned within the paper.
Verdict: weakened version — stabilization is true, but "concept = stable equivalence class" is not stated by the code.

### T3: definitional

`InvariantDistinction` (T3.lean:39-41) is defined as
∀g x y, rel x y ↔ rel (g•x) (g•y); the conclusion of `law_theorem`
(T3.lean:48-53) is its forward direction, proved by `h_invar g x y |>.mp`.
The home-made Group/GroupAction (T3.lean:18-30, lacking mul_one/right inverse,
though left inverse + associativity + left identity suffice to yield the group structure) is not used by the theorem;
rel is not required to be an equivalence relation; there is no interface with the T2 concept. Paper T3 (:158-166)
is itself also a definition-style statement (Law := the set of invariant distinctions), so code and
paper here are "both definitions" — but that means T3 is a proved theorem on neither side.
`TInvariant_all_steps` (T3.lean:101-119) is the induction from one-step invariance to all-steps invariance, genuine but trivial.

### T4: contraction fixed point ≠ three-condition intersection

Paper T4 (:173-182): Truth := Fix({V_i}) ∩ Invariant(G) ∩
Predictive(ε), and T4.1 (:184) asserts Truth≠∅ under a contraction verifier + a rich verifier family +
a compact group + a finite prediction window. The whole of code T4.lean is
the integer distance dist=|x−y| on Fin m (:52-53), Contraction
∃k≥2, k·dist(fx,fy)≤dist x y (:93-94), a Banach-type existence-and-uniqueness
fixed point (:325-333), Truth defined as the point taken by Classical.choose
(:337-338, noncomputable def), and geometric decay of iteration
(:353-372). Differences: the verifier family, group invariance, prediction tolerance ε, d>0, and
A1/CognitiveSystem are all absent; Truth changes from a set intersection to a single point.
Note also that this Contraction is extremely strong on the integer metric: adjacent points are at distance 1,
forcing f to take the same value at adjacent points, so f is in fact a constant map — the code proves
a degenerate case far stronger than the usual Banach hypotheses (the conclusion remains true).
Verdict: thematic correspondence (fixed point) but a different proposition; for T4.1 only
the corner "contraction ⇒ a fixed point exists" is retained.

Name collision: the paper has two T4.1s — :184, the truth version, and :253, the capacity version
(Lemma T4.1, semantic capacity bound n≥n_G·n_E·n_V). The latter, its singular-perturbation
strengthening, T4.2 (:300-312), and T4.3 (:318-322) have
no corresponding statements in the code (grep: no Error/Jacobian/rank/product bound).

### T5: the code proves determinacy, the paper asserts existence; direction and object both differ

Paper T5a (:221-239): a sustainably adaptive system must admit three decoding maps satisfying
(1) pairwise mutual information <ε, (2) I(Z_V;W|Z_G,Z_E)>0, (3) Jacobian
rank ≥3; T5b (:354-374): χ≥3 and χ_min=3, timescale separation.
The actual content of code T5.lean:
- Definition layer (:30-63): FactorsThrough, StreamIndependent
  (mutual non-factorization), StreamFaithful, JointlyInjective,
  FunctionallyIndependent (each variable not determined by the other two,
  stated via existence of witness pairs). No probability/mutual information/χ/decoding-map types.
- `faithful_joint_determinacy` (:71-76) and
  `faithful_implies_V_determined` (:87-92): if f₁,f₂
  are jointly injective and G,P faithfully (kernel-refiningly) encode them respectively, then (G,P)
  determines x, and hence determines any V. The proof uses only the
  second component of StreamFaithful; the FactorsThrough component is unused. This is near-tautological:
  joint injectivity by definition means (f₁,f₂) determines x, and faithfulness transfers
  determinacy to (G,P).
- `two_stream_impossibility` (:112-119): on this basis,
  G,P,V:Fin m→Fin 2 cannot be FunctionallyIndependent.
  The hypotheses `_hm : 3 ≤ m` and `_hInd : StreamIndependent` are both
  unused; there is no n<m, no A1, no cardinality gap. This is a different proposition from the
  "two-stream impossibility" cited at paper:340-346 (n<m pigeonhole ⇒ the collision set is nonempty with a size lower bound):
  the paper version relies on insufficient cardinality, the code version on assuming joint losslessness
  — the assumptions point in nearly opposite directions. Paper:340 calls this result "formally
  verified in Lean 4"; that does not hold at the correspondence layer.
- `T5_impossibility` (:201-204): when T is injective, there is no single
  function f that is simultaneously IsGenerator (¬injective), IsPredictor, and
  IsVerifier (:155-164, home-made definitions). When T is injective, IsVerifier alone
  already implies f is injective, directly conflicting with IsGenerator;
  the Predictor component and `_hT_nontrivial` are both redundant; this is incompatibility
  between definitions, not trichotomy existence.
Conclusion: the code at most excludes two degenerate configurations (a single function in three roles; jointly
lossless two streams + an independent third observable); it does not prove three-stream existence, does not prove χ≥3,
does not prove χ≤3, and does not prove timescales. T5a/T5b verdict: thematic correspondence but different proposition /
no code correspondence. The §5.2.5 concession (see Conclusion 4) is consistent with this, but conflicts with
the abstract's "χ≥3 being a combinatorial necessity… mechanically
verified" (paper:11).

### T6: theorem name decoupled from statement

Paper T6 has three versions: the iff on sustained loss decrease (:483), sustained positive intelligence
⇒χ≥3 (:510-512), and a list of five necessary-and-sufficient conditions (:514-519, including
χ≥3 and a causal chain). The code's `T6_intelligence_requires_OEV`
(T6.lean:27-30) states: when T is injective and nontrivial, there is no single
function in all three roles — i.e. a verbatim restatement of T5_impossibility;
`intelligence`, `cognitiveLoss`, loss decrease, persistence,
internal attribution, and χ do not occur in the statement. The definitions
predictionError/compressionCost/cognitiveLoss/intelligence
(T6.lean:15-24) agree verbatim with the Lean-version definitions at paper:493-496,
but cognitiveLoss is referenced by no theorem, and intelligence occurs only in
the two T7 theorems. Verdict: definition corresponds, theorem is a different proposition.

### T7 / T7.2: the upper bound is assumed

Paper T7 (:521-527) derives I≤m² from cognitiveLoss(m,n)=m(m−1)+(m−n)≤m².
Code `T7_cognitive_capacity` (T6.lean:43-47):
assumes `hf₁ : f₁Loss ≤ m * m` and concludes intelligence f₁Loss f₂Loss
≤ m*m, proved by Nat.sub_le and transitivity. The step cognitiveLoss≤m²
(the entire content of the paper's proof) does not occur in the code; f₁Loss is an arbitrary
Nat with no link to cognitiveLoss; n occurs as `_n`, unused;
n<m is not assumed. `T7_architecture_independent` (:50-58) is
the same assumption applied to two sets of losses; "architecture" is not formalized. Verdict: definitional /
hypothesis-loaded. Note: paper:594 classes T7 among the "bounding theorems
formalized in Lean"; at the correspondence layer this should be downgraded to "a trivial bound for truncated subtraction".

### Basic.lean home-made definitions vs. standard definitions

`Injective/Surjective/Bijective` (Basic.lean:67-76) agree in content with
Mathlib/Lean core's Function.Injective etc.
(∀x y, f x = f y → x = y; surjective; bijective = injective + surjective); only
binder explicitness differs, which does not change the propositions' meaning. The comment "the standard library has no
Function.Injective etc." (Basic.lean:63) is inaccurate (core has them),
but because the definitions are equivalent, this affects no proposition's truth value, only interoperability with
external lemmas. Distinction (Basic.lean:39) is merely
an alias for E→E→Prop with no equivalence requirement — this is the source of rel in T2/T3
not being guaranteed to be an equivalence class.

## Claim-by-claim check of §5 and Appendix A

| Claim | Source | Measured | Verdict |
|---|---|---|---|
| The complete chain A1→…→T7 has been formally verified | :37, :555, :1116 | The files are complete (T7 is inside T6.lean); proposition correspondence is as in the master table; the dependency chain does not exist | True at the file layer, false at the proposition layer |
| Single axiom | :37, :581, :1131 | 1 axiom declaration (Axiom.lean:51) | True at the text layer; but the card_constraint field is an assumption presupposed by every instance, so there is more than one load-bearing assumption; and that axiom is redundant, referenced only by finitude |
| single proof obligation | :11, :37, :580 | The axiom is assumed, not a proof obligation discharged; the pigeonhole principle is proved (Basic.lean:250) | Misleading wording: the obligation is assumed away, and what is assumed is the trivial case |
| no classical choice / no extra axioms | :37, :584 | Classical.em/choose in several places (T0.lean:34; T2.lean:193,252,365, etc.); the existing `#print axioms` includes Classical.choice/propext/Quot.sound | False |
| No external libraries, no Mathlib | :576, :1130 | Imports are only Init.Data.Fin/Nat.Basic and intra-project modules; the lakefile has no dependencies | True |
| File list | :560-572 | EasLean4.lean is in fact a repository-root file, not inside EasLean4/; pairEncode is at T2.lean:93, not Basic.lean; Main.lean has no main function, imports only Basic/Axiom/T0/T1, and describes itself as "phase one" (Main.lean:1-18) — not an entry point | Three discrepancies |
| T5: G ∩ P ∩ M = ∅ | :568 | The code has no such formula and no M; the roles are Generator/Predictor/Verifier (T5.lean:155-164), and Executor does not occur (only the T6 theorem name contains OEV) | Does not match (suspected residue of an older version) |
| Phases 1–5 all Compiled | :601-607 | Consistent with the existing `lake build` test | True (compilation layer); the phase table has no Phase 7, consistent with the existing finding that Phase 7 was not found within the audited scope (zero hits) |
| 11 source files | :1116 | EasLean4/ 10 files + root EasLean4.lean = 11 (the Appendix list :1121-1125 omits the root file and lists the lakefile instead) | The count can stand, but the list and the counting basis are inconsistent |
| ~800 lines of proof | :1116, :1132 | EasLean4/ totals 1744 lines; the T0–T6 files total 1338 lines (wc measurement) | Does not match (underreported by about half; not an exaggeration in direction) |
| Basic.lean contains generator/executor/verifier/credit assignment definitions | :1121 | None are in Basic.lean (role definitions are at T5.lean:155-164; Executor absent) | False |
| T6 and T7 in the same file | :1123 | T6.lean:40-58 does contain the two theorems in namespace T7 | True (file layer); proposition layer as in the T7 row |
| zero sorry | :1116 | grep finds 0 in EasLean4/ (existing test); the standalone root T5_TwoStream_Impossibility.lean is not in the build and not within this basis | True within that basis |
| GitHub Actions verifies automatically on every commit | :1126, :1133 | .github/workflows/lean4-build.yml exists and runs `lake build` + sorry/axiom grep; its actual run results on GitHub were not checked locally | Configuration exists, results unchecked |
| §5.2.5 skeleton/semantics layering concession | :594-597 | Broadly consistent with the code measurement (mutual information etc. are indeed not formalized) | True, and in conflict with the abstract's strong standard (see Conclusion 4) |
| T6 requires χ≥3 and the T7 upper bound are proved supported by the simplified definitions | :590 | The T6 theorem mentions neither χ nor loss; the T7 upper bound is assumed | False |

## Recommended revisions to the results ledger (incorporated into Appendix 3 of the total audit and executed on 2026-12-22 with the user's approval)

1. "EAS single axiom → T0–T7 mechanically verified" should be recorded in three tiers:
   (i) compilation layer: the whole EasLean4 project passes `lake build`, zero sorry,
   1 axiom declaration — experimentally verified (existing test; the build result for the current repository version as tested);
   (ii) correspondence layer: only the T0 and T1 mathematical cores are identical to the paper's; T2 weakened,
   T3 definitional, T4/T5a/T6 different propositions, T7 hypothesis-loaded —
   "formalized" must be marked item by item and must not be recorded for the whole chain;
   (iii) T4.1 capacity version, T4.2, T4.3, T5b, T6 iff/trichotomy version, and
   Bridge B (under its existing definitions): no code correspondence; they remain not located / unverified within the audited scope.
2. The existing report's "no T7 code, coverage T0–T6" should be corrected to
   "the same-named T7/T7.2 theorems are inside T6.lean, but the upper bound is assumed and
   cognitiveLoss is not referenced"; the dispute over the coverage of "T0–T7 compiled"
   should be restated as naming coverage T0–T7, proposition coverage only T0–T1 (cores).
3. "single axiom" should be annotated: 1 in the text and redundant; the actual load-bearing
   assumptions include the CognitiveSystem.card_constraint field and standard axioms such as
   Classical.choice; "no classical choice"
   (paper:37) is false.
4. The Lean support for T5a/T4.2 as central results (paper:11) should be recorded as
   none: the code's two-stream theorem assumes joint injectivity and is a different proposition from the paper's
   cardinality-gap version; paper:340's "formally verified in Lean 4"
   does not hold at the correspondence layer.
5. The weak standard in paper §5.2.5 may be cited as the author's own concession, recorded alongside the abstract's strong
   standard; neither should be used to conceal the other.

## Limitations

- Only the main text's statements and the code's signatures/definitions were checked; proof interiors were
  not audited line by line (L1 compilation was tested, proof correctness is guaranteed by the Lean kernel,
  and this audit does not repeat it; L1, L2, and L3 do not substitute for one another).
- The T-numbered statements in the paper's other files (the OEV series, Duality Proof) were not included; if their statements differ from the main text's, the correspondence
  verdicts must be redone.
- Empirical validation (§4.6.6–4.6.7) is outside this
  audit's scope.
- The GitHub Actions configuration exists; its actual
  run results on GitHub were not checked locally.
