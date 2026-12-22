> English translation of the Chinese audit original (2026-12-22). Audit status: DRAFT.

# EAS T5 Dual-Version Audit (DRAFT, 2026-12-22)

Status: DRAFT, not locked. Read-only audit; no repository was modified, nothing was pushed, and nothing is automatically folded into the total audit; whether to fold it in is a separate ruling.

Scope basis: `proactivity/t5_dual_version_audit_scope_20261222.md`. The correspondence-layer (L3) conclusions are taken as input and not re-judged: the T5a code and the paper are different propositions, and T5b has no code counterpart (`eas_correspondence_audit_merged_20261222.md`, summary table rows T5a/T5b). This round answers only the question the mapping audit did not: whether the paper version's T5a/T5b mathematical argument itself (L2) holds, and how the two pieces of code are accounted separately.

Materials: the eas_paper version of the main text, `EAS-Single-Axiom-Foundation.md` (1,156 lines; T5a :221-239, T4.1 :256-277, T4.2 :295-316, T4.3 :320-322, Why-3 :324-350, T5b :352-374, §5.2.5 semantic-overlay disclaimer :593-597); the code `eas_paper/EasLean4/T5.lean` (219 lines) and `eas_external/T5_TwoStream_Impossibility.lean` (183 lines; compilation failure verified by measurement, see `eas_t5_verification_20261220.md`). All line numbers are as measured in this round.

## 0. Overall verdict

| Object | Verdict |
|---|---|
| T5a condition 1 (pairwise mutual information <ε) | Not proved: ε and the probability structure are undefined; the argument derives independence from an independence assumption; the product bound is conditional counting, not an existence derivation |
| T5a condition 2 (conditional mutual information >0) | Not proved, and a key step is false: I(Z_V;W\|Z_G,Z_E)=0 does not imply V=f(G,E) |
| T5a condition 3 (Jacobian rank ≥3) | Not proved: θ, J_G/J_E/J_V, differentiability, and parameter dimension are all undefined; the rank condition restates the three roles' independence |
| Persistent adaptation (load-bearing assumption) | No operational definition; the three roles are already presupposed in the theorem statement, and the "three" in the conclusion comes from the "three" in the assumption |
| T5b χ≥3 | Given T5a, a definitional corollary (χ is defined as the maximum number of decodable streams, and T5a supplies 3 decoding maps) |
| T5b χ_min=3 | Not proved, and in conflict with the definition of χ: the χ≤3 argument mistakes "3 are sufficient" for "the maximum is ≤3"; by the definition, χ can be arbitrarily large |
| Time-scale separation | A definitional assertion: the τ ordering is specified in advance in the role-definition table, the singular-perturbation argument concerns only the G/E two scales, and stiffness ≠ impossibility |
| Definitional circularity | Established (see §3): role independence is first defined, then restated as mutual-information/rank conditions, and finally read out as the theorem's conclusion |
| EasLean4/T5.lean | Compiles (within the project build); the theorems are near-definitional determinacy corollaries, with load-bearing assumptions presupposing the conclusion's direction |
| TwoStream standalone file | Compilation fails (3 errors verified by measurement); the proposition is of the same family as the EasLean4 version, and the proof is not closed |

In one sentence: the paper version of T5 is currently **an architecture claim in formalized wording**, not a completed mathematical proof; none of the three conditions has a complete derivation, condition 2's core implication is false, and χ_min=3 contradicts its own definition. The code versions prove a determinacy fact in another direction (see §4) and cannot fill the paper version's gaps. An architecture claim is not a paper proof.

## 1. Premise layer: the theorem statement itself is not pinned down

Before auditing condition by condition: at the statement layer there are four undefined places, and every later "proof" is built on these gaps:

1. **"persistently adapts in an open environment" is undefined.** A full-text search finds no formal definition of this property (no adaptation-success criterion, no environment class, no time scale, no performance floor). It is load-bearing in T5a (:221), T5b (:354), and T6 (:508), but it is untestable: given a system, one cannot decide whether it satisfies the assumption, so the theorem is unfalsifiable — any counterexample can be classed as "not persistently adapting enough".
2. **The three roles are presupposed, not derived.** The statement first says "Let G, E, V denote the three cognitive functions" (:221), then asserts that three decoding maps exist. What the theorem actually needs to prove is "adaptation necessarily differentiates into these three functions", but the statement introduces the three functions as known objects, so the proof need only equip them with decoding maps — and the existence of decoding maps, when π may be chosen arbitrarily, is near-trivial (see condition 1). The "three" comes from the assumption, not the conclusion.
3. **The probability structure is missing.** I(·;·) and H(G) require Z_G, Z_E, Z_V, and W to be random variables on some probability space; in the text, R, W, and the distributions are all undefined, and whether G in H(G) is a "function" or a random variable is not distinguished. Mutual-information values depend on the unspecified distribution, so conditions 1 and 2 cannot be decided true or false at the statement layer.
4. **The ε quantifier is not pinned.** Condition 1 writes "for some ε ≪ min(H(G),H(E),H(V))" (:228): whether ε is chosen before or after π, the quantitative meaning of "≪", and how H=0 is handled are all unsettled. If ε may be taken arbitrarily large after π, condition 1 is trivial; if it must be given before the system, the proof never gives any existence argument for ε. Under either reading the proof is incomplete.

## 2. T5a's three conditions, item by item

### 2.1 Condition 1: pairwise mutual information <ε — not proved

The proof (:239-241) has two segments, neither of which constitutes a derivation:

- **The correlation segment**: "If I(Z_i;Z_j)≥ε, the system cannot distinguish the corresponding sources and adaptation collapses to a low-dimensional manifold." This is an assertion, not a derivation, and it is mathematically false: high mutual information does not mean indistinguishability. Counterexample: when Z_E = Z_G + small noise, I(Z_G;Z_E) is large, yet jointly the two can still distinguish sources perfectly; correlation can even arise naturally from a common environmental input W (two streams that both faithfully track the world are necessarily correlated). Condition 1 requires near-independence, which is in tension with "both track the same world"; the text does not address this.
- **The product-bound segment**: "If the three processes are functionally independent, the number of joint states is the product, n ≥ n_G·n_E·n_V" (:241, :261-265). This is a counting identity under an independence premise; it holds conditionally, but the direction is misaligned: it gives "if already independent, capacity must be large enough", whereas the theorem needs "persistent adaptation ⇒ there exist low-mutual-information decoding maps". Sufficient capacity does not imply that such decoding actually exists in a given system's representation; the n_i (each process's minimum number of states) are never defined or lower-bounded; and the relation between n itself (representation-space size) and R is unsettled.
- **T4.1 step (4)'s equivalence assertion is false** (:267): "the capacity bound is attainable if and only if there exist decoding maps with I(Z_i;Z_j)<ε", and it equates decoding failure with I(Z_V;W|Z_G,Z_E)=0 — that is condition 2's quantity, a different condition from condition 1's pairwise mutual information. Within the same passage, the two conditions are used interchangeably.
- **The trivialization by arbitrary choice of π is not excluded.** When π_G, π_E, π_V may be arbitrary functions, taking constant maps gives I=0; non-triviality rests entirely on conditions 2 and 3 and on the unformalized requirement that "Z must carry G/E/V content". The complexity remark at :287-293 is aware of this problem, and its response is "the streams must first exist as functional processes; decoding merely reveals them" — which is precisely putting the existence to be proved back into the assumption.

Verdict: condition 1 has no derivation; the product bound is counting under an independence assumption and cannot prove independence in reverse.

### 2.2 Condition 2: conditional mutual information >0 — a key step is false

The proof's (:243) first step: "If I(Z_V;W|Z_G,Z_E)=0, then V is conditionally determined by G and E, degenerating to V=f(G,E)." **This implication is false.** Zero conditional mutual information means only that Z_V and W are conditionally independent given (Z_G,Z_E); Z_V can perfectly well be noise independent of all three, in which case I=0 but Z_V is not any function of (Z_G,Z_E). In information theory, "conditional independence" and "functional determination" are different concepts; the proof substitutes the latter for the former, and the subsequent self-reference narrative of "evaluating the model with the model's own information" is built entirely on this step.

The remaining steps likewise do not constitute a proof:

- "By a diagonal argument (cf. A1(b)), self-referential evaluation on a finite domain has structurally invisible fixed points" (:243): no construction, and no accurate statement of a cited theorem; A1(b) in the code is an axiom (and has been verified by measurement to be eliminable via the cardinality constraint; see the verification report's appendix), and at the paper layer the fixed-point existence needed here is likewise not proved.
- The supporting lemma T4.2 (:308-316) has the same disease: setting Z_V=f(Z_G), it asserts a fixed point x* with V(x*)=f(G(x*))=G(x*) — the chain of equalities requires f to be of identity magnitude, which is not given; in "Error(x)≠0 while V(x)=0", the codomains and zeros of Error and V are undefined; step (3), "pigeonhole collision ⇒ structural invisibility", equates "the verification signal is the same" with "the error is undetectable", with the argument relating Error to the collision pair missing in between.
- Even granting that "V=f(G,E) is harmful", what the theorem needs is the **existence** of a decoding map satisfying I>0; the proof at most (after repair) supports "a V wholly determined by (G,E) is insufficient", and does not imply that the system contains a third stream carrying independent environmental information — the information may not be in R at all.

Verdict: condition 2 has no independent proof; its core implication is false and must be withdrawn or re-proved. This is the most serious of the three conditions, because it is not a missing step but a wrong step.

### 2.3 Condition 3: Jacobian rank ≥3 — undefined and circular

- The domains of θ (system parameters) and J_G/J_E/J_V (performance observables), their differentiability, and the parameter dimension dim θ are not given. Rank ≥3 requires dim θ≥3 and linearly independent gradients of the three observables; the theorem asserts "there exist at least three independent observables making the rank ≥3" — by whom the observables are defined and what class is allowed are unsettled. If J may be chosen arbitrarily, the rank condition can be artificially satisfied or artificially unsatisfied, unrelated to the system's structure.
- The argument (:245; T4.3 :320-322): "ΔJ is a single scalar with k unknowns; for k≥2 it is underdetermined, so three independent observables are needed." Underdetermination shows only that a single scalar observation is insufficient; it does not imply the necessity of rank ≥3: time-series observations, interventions, and structural constraints can all make attribution identifiable while the pointwise Jacobian rank is <3. Conversely, rank ≥3 does not guarantee global identifiability either (it is only local and needs regularity conditions). Neither the necessary nor the sufficient direction is proved.
- At the end of T4.3's steps, Shannon's theorem C ≥ H(G)+H(E)+H(V) is cited (:322): channel capacity C is undefined, and its logical relation to the rank condition is not established; this is a parallel citation, not a derivation.
- The definition of χ (:247) requires k maps to "pairwise satisfy conditions 1–3", but conditions 2 and 3 are not pairwise conditions (condition 2 is a ternary conditional mutual information, condition 3 a rank of three observables), and how the conditions generalize for k≠3 is undefined — the definition of χ itself is incomplete (see §2.4).

Verdict: condition 3 is a restatement of the three roles' independence in differential language, not a result derived from the adaptation assumption.

### 2.4 T5b: χ≥3 is definitional; χ_min=3 conflicts with the definition

χ is defined as "the maximum k such that there exist k decoding maps pairwise satisfying conditions 1–3" (:247). Under this definition:

- **χ≥3 is a definitional corollary of T5a.** The first segment of T5b's proof (:356) is exactly "by T5a there are three maps, hence χ≥3" — no new content; all the weight is on T5a, and T5a is not proved (§2.1–2.3).
- **χ≤3 is not proved and is in general false by the definition.** The upper-bound argument at :374 is "the three processes jointly suffice", which is functional sufficiency and does not constrain χ as defined by a maximum. Counterexample direction: if R contains many independent bits, define each bit (or each group) as a "semantic process" with identity decoding; pairwise mutual information is zero and k can be arbitrarily large; nothing in the text pins the count of "semantic processes" at an upper limit of 3. At :374 it is simultaneously conceded that recursive application produces fractal refinement (T5.1), whose relation to a top-level χ≤3 is not reconciled.
- **χ≥3 and χ_min=3 are two propositions.** The former is a lower bound on a given system's χ (conditional on T5a); the latter claims that 3 is the minimum functional dimension over all persistently adapting systems, which requires (a) a definition of χ under which a minimum is meaningful (over what set χ_min takes the min is undefined), and (b) an argument in the upper-bound direction. In the abstract (:11) and §1.2 (:39) the two are combined into one "combinatorial necessity" result; in fact only the former has a (definitional) derivation, and the latter has none.
- **The merging argument is circular** (:364-367): E=G ⇒ I≥ε, G=V ⇒ conditional mutual information zero, E=V ⇒ attribution degenerates — all three are assertions translating merging directly into condition violation, not independently proved; and at most they show "already-differentiated three streams cannot merge", not "a system necessarily differentiates into three streams".
- **Time-scale separation is a definitional assertion.** τ_G≫τ_E with τ_V in between is given as a definition in the role table (:200-207); T4.1's singular-perturbation passage (:269-275) handles only the G/E two scales, and τ_V's ordering is never derived; moreover stiffness is a step-size constraint on numerical integration, not an impossibility for a single-system representation — a stiff system can be described exactly by a single system of equations, and decomposition is computational convenience, not structural necessity. "manifests as time-scale separation" (:358) is an interpretive correspondence, not a theorem.

Verdict: T5b has no independent mathematical content beyond T5a; χ_min=3 and time-scale separation should be downgraded to architecture claims / definitional conventions and must not be recorded as theorem conclusions.

### 2.5 Ancillary check of Why-3 and two-stream impossibility (:324-350)

That section claims to give the combinatorial necessity of χ≥3; its Lean-related claims were handled in the correspondence-layer audit; the paper argument has three further problems:

- Step 1 (:330), "a single representation cannot distinguish 'I changed' from 'the world changed'", is an intuitive statement with no formalized object.
- Step 2's theorem statement (:338) is mathematically invalid: when G,E:Fin m→Fin n, the joint map lands in Fin n×Fin n, and when n²≥m it can be injective, so a collision pair need not exist; the statement does not add the condition m>n², which the proof sketch (:340) introduces midway; the collision-set size formula "≥C(m,2)−n²≥C(m,2)−n²" is a tautological repetition and wrong in magnitude. "If V is computed from the same substrate it cannot distinguish the collision pair" requires V to factor through (G,E), and "same representation substrate" is not defined as that condition — in fact an arbitrary V:Fin m→Fin k can distinguish the collision pair unless V=f(G,E) is presupposed, which is exactly what is to be proved.
- Step 3 (:344-350), "3 is the smallest integer for triangular closure", is an analogy, not a lower-bound proof; the exclusion of χ=1, 2 depends on Steps 1 and 2, neither of which holds.

## 3. Definitional-circularity verdict: established

The circularity the user specifically asked to be checked appears in full in the text; the chain is as follows:

1. The role table first defines G/E/V as functions answering three "mutually irreducible" questions, and specifies the time scales in advance (:200-209);
2. T5a's statement introduces the three functions as known objects (:221), and the three conditions are respectively the information-theoretic translation (conditions 1 and 2) and the differential translation (condition 3) of "mutually irreducible";
3. The proof restates the definitions condition by condition: "must independently track three aspects" (:239), "V must carry independent information" (:243), "three independent observables are needed" (:245) — none is derived from the adaptation assumption or from A1;
4. χ is defined as the maximum number of streams satisfying the three conditions (:247), T5b obtains χ≥3 from T5a (:356), and the abstract records this as "combinatorial necessity, not a modeling choice" (:11).

That is: independence is first written into the role definitions, then translated into mutual-information/rank conditions, and finally read out as the theorem's conclusion. A1 is not actually used anywhere in the process — T5a's proof cites no consequence of the cardinality constraint n<m (consistent with the code-layer dependency-graph evidence that T2–T5 do not import Axiom; canonical audit conclusion 3).

## 4. The two pieces of code, accounted separately

### 4.1 EasLean4/T5.lean (219 lines, within the project build, compiles)

Theorem inventory and actual assumption use (rechecked line by line in this round):

| Theorem | Location | Load-bearing assumptions | Unused/redundant |
|---|---|---|---|
| faithful_joint_determinacy | :71-83 | StreamFaithful's second component (G equal ⇒ f₁ equal) ×2, JointlyInjective | StreamFaithful's first component FactorsThrough unused |
| faithful_implies_V_determined | :87-96 | Same as above (via the previous theorem) | Same as above |
| two_stream_impossibility | :112-129 | Same as above + FunctionallyIndependent's first conjunct | _hm (3≤m), _hInd (StreamIndependent) unused; FI's last two conjuncts unused |
| two_stream_determinacy | :137-145 | Same as faithful_implies | _hm, _hInd unused |
| T5_impossibility (single-function) | :201-216 | IsGenerator (¬Injective), IsPredictor's second component, IsVerifier, T injective | _hT_nontrivial unused |

L2 verdict (the code propositions themselves):

- The determinacy chain is a near-definitional composition: JointlyInjective presupposes that (f₁,f₂) jointly determine x, StreamFaithful's second component presupposes that G and P determine f₁ and f₂ respectively, and the conclusion "(G,P) determine every V" is the direct composition of the two presuppositions. The theorems are true, but their content is "a composition of lossless encodings remains lossless", and the assumption direction is nearly opposite to the paper's T5a (three-stream existence under limited capacity): the code assumes joint losslessness, the paper asserts necessary differentiation under finite capacity.
- StreamIrreducible (:41-43) is defined and never used; StreamIndependent appears only in unused assumptions — of the three conditions claimed in the file-header comment (:10-14), in the code only "V is determined" is actually used.
- Restricting G,P,V to Fin m→Fin 2 (:116, :141) is unnecessary; determinacy holds for arbitrary codomains (the faithful_implies version already has general codomains); the restriction makes the main theorem weaker than its lemma.
- T5_impossibility's role definitions make the contradiction near-definitional: IsVerifier (:163-164) requires f to separate every pair of points separated by T, which when T is injective means requiring f to be injective, directly conflicting with IsGenerator's ¬Injective; IsPredictor's non-injectivity component is unused. What the theorem proves is "three predicates so defined cannot be satisfied simultaneously"; the correspondence of the predicates to the paper's G/E/V functions belongs to L3, already judged a different proposition and not re-judged.
- The whole file imports only Basic (:1); it uses neither A1 nor n<m.

### 4.2 T5_TwoStream_Impossibility.lean (183 lines, compilation fails)

- Same family as the EasLean4 version: the same definitions (:39-67) and the first three theorems (:83, :99, :126), plus one corollary, two_stream_no_credit_assignment (:153-181, asserting that V factors through (G,P), ∃φ). hm and hInd in this version carry no underscore but are likewise unused (compilation warnings verified by measurement).
- Three compilation failures (verified by measurement; see the verification report's appendix): :104 unsolved goals (missing rfl step after subst), :165 unknown tactic (`classical` is unavailable in the single-file environment without Mathlib), :161 unsolved goals (the ∃φ goal is not closed). The existence of φ itself is true under determinacy plus the axiom of choice; this is an unfinished proof, not a false proposition; the corollary uses Classical.choose (:169), conflicting with the main text's "no classical choice" claim (recorded in the claims list).
- Accounting: mechanical verification fails; the propositional content is the same determinacy chain as the EasLean4 version and does not constitute formalization evidence for the paper's T5; the two files must not be counted together.

### 4.3 Three-layer distinction, summary

| Object | Compilation status | Mathematical validity (its own proposition) | Relation to the paper's T5 |
|---|---|---|---|
| Paper T5a | — | None of the three conditions is proved; condition 2's core implication is false | The thing itself |
| Paper T5b | — | χ≥3 definitional; χ_min=3 conflicts with the definition; time scales are a definitional convention | The thing itself |
| EasLean4/T5.lean | Passes | True; near-definitional determinacy composition | Different proposition (input conclusion, not re-judged) |
| TwoStream standalone file | Fails | Proposition of the same family is true, proof not closed | Different proposition, and not mechanically verified |

## 5. Claim layer and ledger-revision suggestions

The abstract (:11) places χ≥3 alongside "entire derivation chain mechanically verified", while §5.2.5 (:593-597) concedes that T5a conditions 1–3 are a semantic overlay not formalized in Lean. For the ledger handling of this conflict, see claims C7/C9 of the claims list (`eas_claims_revision_list_20261222.md`); the inventory is not repeated here. This round's L2 conclusion adds a further layer to the reason for downgrading: even setting Lean aside, the paper version's own proof does not hold, and χ≥3 is currently neither mechanically verified nor a paper proof, but an architecture claim.

Suggested ledger wording (for ruling; not automatically folded in):

1. T5a: record as "a functional-trisection architecture claim (conditions 1–3 are definitional characterizations, existence not proved; condition 2's proof contains a false implication, to be withdrawn or re-proved)", and remove it from the "proved/formalized" grade.
2. T5b: record χ≥3 as "a definitional corollary of T5a"; record χ_min=3 and time-scale separation as "unproved claims in conflict with the definition of χ, pending a redefinition of χ or an added upper-bound argument".
3. Keep the two code versions in separate accounts: EasLean4/T5.lean recorded as L1 passing with determinacy-composition propositions; the TwoStream file recorded as mechanical verification failed.
4. The restoration path (if theorem status is to be restored) must add, in order: an operational definition of persistent adaptation, the probability structure and ε quantifier, a non-circular derivation of the three roles' existence, a correct argument for condition 2, and the k-generalization of χ's definition together with an upper-bound mechanism. Until then, corollaries in T6 that take χ≥3 as a premise (:508-510) are downgraded to the same grade.

## 6. Limitations

- This audit checks only the T5-related passages of the eas_paper version of the main text and the two pieces of code; the empirical validation in §4.6.6 (the SRCA experiment) was not audited, and its results, even if they hold, do not fill the proof gaps.
- "Not proved" means there is no complete derivation in the text; it does not exclude the author having an unpublished proof elsewhere; condition 2's false implication and the χ upper-bound conflict are errors decidable within the text and are unrelated to unpublished materials.
- The Bridge text and T4.2's independent status are outside this round's scope; T4.2 was checked only in passing as a supporting lemma for condition 2.
