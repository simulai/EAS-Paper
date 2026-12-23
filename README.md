# EAS: Epistemic Axiomatic System

A single-axiom foundation for cognition and intelligence.

This repository contains Lean 4 formalizations of selected
mathematical results related to the Two-Stream Decomposition
Impossibility argument. The scope and correspondence between
individual Lean theorems and the paper's claims are documented
in the verification audits (see [Verification audits](#verification-audits)).

> 本仓库包含与双流分解不可能性论证相关的部分数学结果的 Lean 4
> 形式化。各 Lean 定理的实际证明范围及其与论文命题的对应关系，
> 以公开验证审计记录为准。

## Paper

The full paper is in [`EAS-Single-Axiom-Foundation.md`](EAS-Single-Axiom-Foundation.md).

## Lean 4 Formalization

- [`EasLean4/`](EasLean4/) — the Lean project (ten files,
  1,755 lines), built with `lake build`.
- [`T5_TwoStream_Impossibility.lean`](T5_TwoStream_Impossibility.lean)
  — a standalone file at the repository root. It compiles
  independently but is **not** part of `lake build` and is
  **not** covered by CI.

### Build

```bash
# Install elan (Lean version manager)
curl https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh -sSf | sh -s -- -y

# Build the EasLean4 project (Lean 4.7.0, pinned in lean-toolchain)
lake build

# Compile the standalone root file (independent of lake build / CI)
lean T5_TwoStream_Impossibility.lean
```

### CI Status

![Lean4 Build](https://github.com/simulai/EAS-Paper/actions/workflows/lean4-build.yml/badge.svg)

CI runs `lake build` and a `sorry` check over `EasLean4/` only.
It does not compile the standalone root file; independent
compilation of that file is a separate, manual check.

## Verification audits

An independent formalization and proposition-correspondence
audit of the public materials is published in
[`audits/`](audits/README.md) (English;
[中文版](audits/README.zh-CN.md)). It distinguishes mechanical
correctness (L1), mathematical validity (L2), and correspondence
between code and paper propositions (L3), which do not
substitute for one another.

- Audit directory: [`audits/`](audits/README.md)
- Latest erratum (2026-12-23): three T5 artifacts accounted
  separately — see the erratum appended to
  [`audits/2026-12-21/eas_paper_verification.md`](audits/2026-12-21/eas_paper_verification.md)
- Lean version: 4.7.0 (pinned in `lean-toolchain`)
- CI coverage: `lake build` plus `sorry` check over
  `EasLean4/`; the standalone root file is outside CI

## Author

**Jing Zhang** — Independent Researcher

## License

MIT
