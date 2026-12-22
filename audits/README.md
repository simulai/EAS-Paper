[中文版 (Chinese version)](README.zh-CN.md)

# EAS Audit Reports — What Was Checked, What Held Up, and What Did Not

This folder contains an independent audit of the EAS project in this
repository, carried out between 20 and 22 December 2026. It is written
for readers who may not know the project, the mathematics, or the
proof software involved, so this page explains the background first,
then walks through each report and each finding in plain language.
The individual reports linked below contain the detailed evidence
(line numbers, theorem statements, compiler output).

The short version: **the Lean code in this repository really does
compile, and that is a genuine result. But "the code compiles" turns
out to be a much weaker statement than "the theory in the paper has
been proved."** Most of this audit is about the distance between
those two statements, theorem by theorem.

Nothing here claims that "EAS has been proved," and nothing here
claims the research direction is worthless. The aim is narrower and,
we think, more useful: to state precisely which parts are proved,
which parts are not, and which parts were weakened when checked
closely — so that future work builds on the solid parts.

## Background: what is EAS?

EAS stands for the **Epistemic Axiomatic System**. The main paper in
this repository, `EAS-Single-Axiom-Foundation.md`, proposes a
mathematical foundation for cognition built from a single starting
assumption, called **axiom A1**:

> No finite cognitive system can be isomorphic to its environment.

In everyday terms: a system with finitely many internal states
cannot contain a perfect, structure-preserving copy of a larger
environment. The axiom has two layers: a counting layer (if the
system has fewer states than the environment, two different
environment states must be represented identically — the pigeonhole
principle) and a dynamical layer (even setting counting aside, the
system's internal dynamics cannot mirror the environment's dynamics
exactly).

From that one axiom, the paper derives a chain of eight theorems,
numbered **T0 through T7**, each claiming that some familiar feature
of cognition is not optional but forced:

- **T0 — Distinction is inevitable.** A finite system must treat some
  different things as the same.
- **T1 — Compression is necessary.** Representing a larger
  environment in fewer states necessarily loses information.
- **T2 — Concepts are stable equivalence classes.** Repeated
  distinction-making converges to stable groupings ("concepts").
- **T3 — Laws are invariant distinctions.** Regularities correspond
  to distinctions that stay fixed under transformation.
- **T4 — Truth is fixed-point convergence.** A model is "true" when
  applying it again stops changing it, subject to consistency,
  invariance, and prediction conditions. A related result, **T4.2
  (self-validation impossibility)**, claims no finite system can
  fully verify its own models.
- **T5 — Three functional streams.** The paper's centerpiece. **T5a**
  claims any persistently adapting system must contain three
  functionally separable streams — a Generator (long-term structural
  modeling), an Executor (online reactive action), and a Verifier
  (error attribution) — satisfying three mathematical conditions.
  **T5b** claims the minimum number of such streams, written χ
  (chi), is exactly 3: χ ≥ 3 and χ_min = 3.
- **T6 — Intelligence as loss reduction.** Intelligence is defined
  in terms of how fast a quantity called cognitive loss decreases.
- **T7 — Cognitive capacity bound.** Cognitive loss, and hence the
  defined intelligence quantity, has an upper bound (m², where m is
  the environment size).

The paper also states that "the entire derivation chain has been
mechanically verified in Lean 4." **Lean 4** is a proof assistant:
software in which mathematical definitions and proofs are written as
code, and a small trusted checker (the "kernel") verifies every
logical step. The Lean project in this repository is called
**EasLean4** (the `EasLean4/` folder, about 1,755 lines across ten
files: `Basic.lean`, `Axiom.lean`, and `T0.lean`–`T6.lean`; the T7
code lives inside `T6.lean`). A second public repository,
`simulai/EAS-ML-Foundation`, contains related papers and one
additional Lean file discussed below.

That verification claim is what this audit set out to check.

## Why an audit? Three different questions that are easy to confuse

When a paper says a result is "mechanically verified," at least
three separate questions are bundled together. They have different
answers, and a "yes" to one does not imply a "yes" to the others.
The audit keeps them separate throughout, and gives them short
labels — but the labels only make sense with the plain-language
versions first:

1. **Does the code compile?** (label: **L1, mechanical
   correctness**.) When you run the Lean checker on the project,
   does it accept every proof, with no gaps? A gap in a Lean proof
   is usually marked with the keyword `sorry`, which means "accept
   this step without proof" — so a project with zero `sorry` and a
   successful build has no *declared* gaps. This is the easiest
   question to answer: you just run the build.
2. **Is the mathematics in the code valid?** (label: **L2,
   mathematical correctness**.) Even if the checker accepts a
   proof, the definitions might be set up so that the conclusion is
   true by definition rather than by derivation, an assumption
   might quietly contain the very thing to be proved, or a paper
   proof step might simply be wrong. The checker cannot detect any
   of that; a human has to read the statements.
3. **Does the code prove the same thing the paper claims?**
   (label: **L3, paper correspondence**.) A file named `T5.lean`
   containing a theorem about three streams is not automatically a
   proof of the paper's Theorem T5. The definitions, assumptions,
   and conclusion have to match, item by item. A theorem can be
   perfectly proved in code (L1 ✓, L2 ✓) and still be a *different
   proposition* from the one in the paper (L3 ✗).

This leads to the audit principle applied everywhere below:

> Formalization coverage must be judged by a proposition's
> definitions, assumptions, conclusion, and dependency relations —
> never by file names, theorem names, topical similarity, or
> compilation success.

A few more terms used below, defined once here:

- **Axiom** (in Lean): a statement declared true without proof,
  which later theorems may use. Every Lean proof ultimately rests
  on a few standard axioms built into the system (`propext`,
  `Classical.choice`, `Quot.sound`); anything beyond those is an
  extra assumption the project has chosen to make, and it should be
  visible and justified.
- **Mechanical verification**: the Lean kernel has checked the
  proof. It guarantees the conclusion follows from the stated
  definitions and assumptions — nothing more.
- **Proposition correspondence**: the code statement and the paper
  statement say the same thing (same definitions, same assumptions,
  same conclusion), so that verifying one verifies the other.
- **Definitional consequence**: a statement that follows just by
  unfolding how terms were defined, with no substantive derivation.
  Such statements can be true and even useful, but they are not
  evidence for the theory that motivated the definitions.
- **Architectural claim**: a claim about how a cognitive system must
  be organized (for example, "three streams are necessary") that is
  currently supported by argument and plausibility rather than by a
  completed proof. Calling something an architectural claim is not
  calling it false; it is recording what kind of support it has.
- **Downgraded**: the audit found the evidence weaker than the
  original wording, so the claim's status was lowered (for example
  from "proved" to "architectural claim"). Downgrading a claim is
  about evidence, not about whether the underlying idea has value.
- **Scratch proof**: a proof checked in a temporary file outside
  the repository. It shows something *can* be proved, but until it
  is merged into the project, the repository itself does not
  contain that proof. The audit keeps these apart carefully.

## How the audit was done

All checks were read-only: no repository files were modified during
the audit, and no paper text was changed. The audited versions are
`simulai/EAS-Paper` at commit `45bc5bfe` and
`simulai/EAS-ML-Foundation` at commit `209849ad`, using Lean
4.7.0 (the version pinned in this repository's `lean-toolchain`
file). Reports are drafts (marked DRAFT) unless stated otherwise;
they record evidence and reasoning so anyone can re-check them.

The work proceeded in steps, each producing one of the reports in
this folder:

1. First, find and build the Lean project, and check its axioms.
2. Then compare every theorem T0–T7 in the paper against the code,
   statement by statement.
3. Then list every major claim in the paper and classify what
   should happen to its wording.
4. Then examine the two versions of T5 (paper and code) in depth,
   because T5 is the paper's centerpiece.
5. Finally, trace T7, the rumored "Phase 7," and the related
   "Bridge Theorem B," and consolidate everything into one status
   table.

## What was found, in plain language

### The build is real — and its scope is specific

EasLean4 builds successfully under Lean 4.7.0: `lake build`
finishes with exit code 0, all 11 build targets pass, in about
8 seconds. There are zero occurrences of `sorry`, so there are no
declared gaps in the proofs. This part of the paper's claim is
accurate **for the current version of this repository**.

The project declares one explicit axiom of its own,
`no_dynamical_isomorphism`, expressing the dynamical layer of A1.
The audit found this axiom is actually unnecessary: the project's
own definitions already assume the system has fewer states than the
environment (`card_constraint : n < m`), and from that counting
fact plus the project's own pigeonhole principle, the axiom's
statement can be *proved* rather than assumed. A scratch proof
demonstrates this; after the replacement, the affected theorems
depend only on Lean's three standard axioms. Two cautions: the
repository source still contains the axiom declaration (the
elimination proof has not been merged), and one of the standard
axioms is `Classical.choice` — so the paper's phrase "no classical
choice" is not accurate as stated.

So the honest summary of the mechanical layer is: **T0–T6 code
compiles with no gaps and one removable extra axiom; that is a
real, reproducible result. It does not by itself say the paper's
theorems have been proved**, because of the correspondence
question, which is where most of the findings lie.

### Theorem by theorem: where code and paper match, and where they don't

- **T0 and T1 — the clearest match.** The mathematical core of
  these two (distinction via the pigeonhole principle; compression
  as unavoidable information loss) is genuinely the same in paper
  and code. What is *not* formalized is the interpretive layer —
  the step from "a counting argument" to "this is what distinction
  and compression mean for cognition." The mathematics corresponds;
  the cognitive interpretation remains paper-level argument.
- **T2 — weaker in code.** The code proves a generic result about
  repeated distinctions stabilizing in a finite setting. The paper
  claims concepts *are* stable equivalence classes; the code does
  not establish the equivalence-class structure, so the code result
  is a useful lemma, weaker than the paper claim.
- **T3 — true by definition.** The code statement unpacks how
  "law" was defined rather than deriving a substantive property.
  Nothing is wrong with the code; it just isn't evidence for the
  paper's claim in the way a derived theorem would be.
- **T4 — a different proposition.** The paper's truth theorem
  combines three conditions (consistency, invariance, prediction).
  The code proves a fixed-point result about compression — related
  in theme, but only one leg of the three, so it is not the paper's
  theorem. The companion result **T4.2** (self-validation
  impossibility) has no code counterpart at all; its paper proof
  was only examined where it supports T5 (see below), and that
  supporting chain was found not to hold. T4.2 as a whole has not
  been independently audited.
- **T5a — code and paper prove different things, and the paper
  proof has a genuine error.** The code's T5 shows, roughly: *if*
  two streams jointly determine the input, *then* a third quantity
  is determined by them too. That is a correct, near-definitional
  observation about redundancy — but it assumes the joint
  determination that the paper's theorem is supposed to establish
  the necessity of. The paper's T5a instead claims three streams
  *must exist* satisfying three conditions (pairwise mutual
  information below ε; the Verifier carries information the other
  two jointly lack; a Jacobian rank of at least 3). Auditing the
  paper argument itself: none of the three conditions is validly
  derived. The first condition's ε and probability setup are never
  properly defined; the second condition rests on an implication
  that is false as stated (a quantity can carry no extra
  information about the world given the other streams and still not
  be a function of them — independent noise is a counterexample);
  the third invokes Jacobians without defining the parameterization
  or differentiability it needs. The phrase "persistently adapting
  system," which is supposed to trigger the theorem, is never given
  an operational definition, and the three roles are presupposed in
  the statement. The overall pattern is a definitional circle: the
  roles are defined as mutually irreducible, the three conditions
  restate that irreducibility in information-theoretic language,
  and the "proof" reads the definition back as a conclusion. T5a
  is therefore classified as an **architectural claim** — an
  interesting hypothesis about cognitive organization, currently
  without a valid mathematical proof or a mechanical verification.
  That is a statement about the present argument, not a proof that
  three-stream organization is wrong.
- **T5b — no code, and an internal conflict.** There is no Lean
  counterpart. On paper, χ ≥ 3 follows from T5a mostly by how χ is
  defined (a definitional consequence, conditional on T5a), while
  χ_min = 3 is not proved and actually conflicts with the current
  definition of χ, under which χ could be larger than 3. The
  accompanying time-scale separation claim is asserted in the role
  definitions rather than derived. Also architectural-claim status.
- **T6 — definitions match, theorem doesn't.** The code defines
  the same quantities (cognitive loss, intelligence) as the paper,
  which is why the T7 recovery proof below could be done against
  them; but the theorem proved in code is a different statement
  from the paper's intelligence theorem.
- **T7 — the bound was assumed, then recovered.** In the code, the
  key upper bound appears as a hypothesis (named `hf₁`) — that is,
  the code proves "if the loss is at most m², then intelligence is
  at most m²," while the paper claims the bound is *derived* from
  the definition of cognitive loss. The premise had been substituted
  for the thing to be proved. The good news: the missing step is
  small. A scratch proof (included in this folder) derives
  `cognitiveLoss m n ≤ m * m` directly from the definitions, and
  hence the intelligence bound, depending only on the standard
  axiom `propext`. Its scope is limited and stated on the file: it
  proves the bound for the quantity *as defined*; it does not show
  the definitions of prediction error and compression cost are the
  right ones, nor the architecture-independence claim (T7.2), and
  it has not been merged into EasLean4.
- **Bridge Theorem B — half holds, half has a counterexample.**
  A companion paper claims a certain mapping between discrete and
  continuous descriptions is "faithful but not full" (category-
  theory terms, roughly: it doesn't identify distinct things, but
  it also doesn't capture everything). Under the definitions as
  written, the "not full" half holds; the "faithful" half has a
  proof gap and admits a counterexample, because the definitions
  only constrain behavior on part of the space and leave freedom
  elsewhere; there is also a prior well-definedness problem (a
  purported probability distribution that need not sum to 1). This
  is an audit finding about the current definitions — if a
  different source text defines things differently, it would need
  re-checking — and the paper text has not been modified.
- **Phase 7 — not found, which is not the same as nonexistent.**
  Earlier summaries mentioned a "Phase 7" categorical embedding.
  Searching both public repositories in full found Phase 1–5
  material but no Phase 7 statement, code, or plan, and no
  "essentially surjective" claim. Within the audited scope it
  simply isn't there; private repositories and unpublished material
  were not excluded, so this audit does not claim Phase 7 does not
  exist.
- **A second T5 file, kept in a separate account.** The
  `EAS-ML-Foundation` repository contains a standalone file
  `T5_TwoStream_Impossibility.lean`. It does not compile (two
  unfinished proof goals and one unknown tactic), and its
  proposition is in any case different from the paper's T5. It
  should not be confused with `EasLean4/T5.lean`, which does
  compile. "Zero `sorry`" in that file did not mean "proof
  complete" — the proof script itself was unfinished — which is a
  good illustration of why this audit always ran the compiler
  instead of counting keywords.

### The whole-chain claim

Putting it together: theorem *names* in the code cover T0–T7, but
proposition-level correspondence with the paper is established only
at the T0/T1 mathematical core (and at T6's definitions). There is
also no derivation chain in the code in the paper's sense: several
files import only the basic definitions, not the axiom, so later
theorems do not actually depend on A1 or on earlier theorems the
way the paper's chain A1 → T0 → … → T7 suggests. The abstract's
sentence "the entire derivation chain has been mechanically
verified" is therefore stronger than the evidence. The claims
revision report below goes through 23 such claims one by one:
4 can be retained as written (one with a scope qualifier),
12 must be downgraded in wording, and 7 could only be restored by
new formalization work, with the missing piece identified for each.

## Status labels used in the reports

Every claim ends up in one of three buckets. The labels are about
evidence, not about importance or truth in some final sense:

- **Verified** — there is reproducible mechanical or mathematical
  evidence you can re-run or re-check yourself. Example: the
  EasLean4 build, the axiom-elimination scratch proof, the T7
  bound recovery proof, the T0/T1 mathematical cores.
- **Audited / Downgraded** — the claim was checked and the evidence
  turned out weaker than the wording, or a problem was found.
  Examples: T2 (weaker lemma), T3 (definitional), T4/T5a/T6
  (different proposition), T5b (no code, definitional conflict),
  T7 as originally coded (bound assumed), Bridge B "faithful"
  (counterexample under current definitions), the whole-chain
  verification sentence.
- **Unresolved** — the audit could not settle it: either the
  checking isn't finished, or material outside the audited scope
  might exist. Examples: Phase 7 (not found in scope; unpublished
  material not excluded), T4.2 as a whole (only its role supporting
  T5 was audited).

Four kinds of negative result are kept distinct in the reports,
because they call for different responses: a **proposition
failure** (the statement as written is false or self-conflicting),
a **proof failure** (the statement might be true but this argument
doesn't establish it), a **definition failure** (key terms aren't
defined stably enough to evaluate the claim), and **missing
evidence** (not enough to judge yet). T5, for instance, contains
all four in different places, which is exactly why a single label
like "unverified" would hide useful information.

## The reports in this folder, one by one

### 2026-12-21

- [`eas_paper_verification.md`](2026-12-21/eas_paper_verification.md)
  — *Finding and building the Lean project.* Where EasLean4
  actually lives (this repository, not the foundation repository —
  an earlier check of only one repository had missed it), the
  successful build, the sorry/axiom counts, and the proof that the
  one explicit axiom can be eliminated. Start here for the
  mechanical facts.
- [`eas_correspondence_audit_merged.md`](2026-12-21/eas_correspondence_audit_merged.md)
  — *The theorem-by-theorem comparison.* For each of A1 and
  T0–T7: the paper's statement, the code's statement, assumptions
  and conclusions matched item by item, and a verdict (full
  correspondence / partial / different proposition / no code).
  This is the core evidence behind the summary above.

### 2026-12-22

- [`eas_claims_revision_list.md`](2026-12-22/eas_claims_revision_list.md)
  — *What should happen to each claim's wording.* Twenty-three
  claims from the paper and the Bridge paper, each with its
  location, evidence level, and a disposition: retain (4), must
  downgrade with suggested replacement wording (12), or needs new
  formalization to restore (7). Includes a dated addendum updating
  four entries after the T5 audit deepened the findings.
- [`eas_t5_dual_version_audit.md`](2026-12-22/eas_t5_dual_version_audit.md)
  — *The T5 deep dive.* The paper's T5a three conditions and T5b
  audited as mathematics in their own right (not just compared to
  code), the definitional-circle analysis, and the two code
  versions (`EasLean4/T5.lean` and the standalone TwoStream file)
  accounted separately: compilation status, what each actually
  proves, and how each relates to the paper.
- [`eas_t5_reconciliation.md`](2026-12-22/eas_t5_reconciliation.md)
  — *A short correction note.* The claims list was written just
  before the T5 audit finished, so four of its interim wordings
  were already one notch too generous; this note reconciles them
  (for example, "paper claim" becomes "architectural claim" once
  the paper argument itself was shown not to hold). The original
  documents were left unchanged; the addendum records the update.
- [`eas_t7_phase7_audit.md`](2026-12-22/eas_t7_phase7_audit.md)
  — *T7, Phase 7, and Bridge B.* Why the T7 bound was assumed
  rather than derived and what recovering it does and doesn't
  show; the full-text search for Phase 7; the Bridge Theorem B
  counterexample; and a consolidated draft table of all 23 claims'
  current status.
- [`eas_t7_recovery_proof.lean`](2026-12-22/eas_t7_recovery_proof.lean)
  — *The T7 recovery proof itself* (24 lines of Lean). Proves the
  cognitive-loss bound and the resulting intelligence bound from
  the current definitions; depends only on `propext`. Scope limits
  are stated in the file header and repeated below.

## Reproducing the build

You need Lean 4.7.0. The standard way to install Lean is
[elan](https://github.com/leanprover/elan), the toolchain manager;
this repository's `lean-toolchain` file pins
`leanprover/lean4:v4.7.0`, so elan will fetch the right version
automatically. Then, from the repository root:

```bash
lake build
```

`lake` is Lean's build tool. A successful run prints the modules
being built and exits with code 0 (about 8 seconds on the audit
machine; no external libraries are needed, so nothing large is
downloaded). To check the T7 recovery proof against the built
project:

```bash
lake env lean audits/2026-12-22/eas_t7_recovery_proof.lean
```

It should exit with code 0 and print that `T7_restored` depends on
`propext` only. In general, `#print axioms <theorem name>` in Lean
lists every axiom a theorem ultimately depends on — the tool used
throughout this audit to make hidden assumptions visible.

## What is not claimed

The current evidence does not establish, and this folder does not
assert: the T5a three-stream existence claim and its three
conditions; the present derivations of χ ≥ 3 and χ_min = 3; T5b
time-scale separation; T4.2 as a whole; the complete "faithful but
not full" Bridge Theorem B; or the completion of any Phase 7
categorical embedding. Equally, the audit does not assert these
directions are without value. Several are precisely stated
architectural hypotheses that future work could try to prove
properly — now with a clear map of which steps are missing, which
definitions need repair, and which parts (the build, T0/T1 cores,
the removable axiom, the recovered T7 bound) are already solid
ground to build on.
