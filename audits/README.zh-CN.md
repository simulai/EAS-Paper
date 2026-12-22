[English version](README.md)

# EAS 审计报告

对 EAS（认识论公理系统）形式化与论文主张的独立审计，2026-12-20 至
2026-12-22。本次更新的目标不是宣称「EAS 已被证明」，而是精确说明
哪些部分已被证明、哪些没有、哪些被反例或定义问题削弱。

全部审计为只读，对象为公开仓库 `simulai/EAS-Paper`（master，
commit `45bc5bfe`）与 `simulai/EAS-ML-Foundation`（master，
commit `209849ad`），环境 Lean 4.7.0。审计报告除非另注均为 DRAFT。
审计报告正文为英文版，见各文件链接。

## 审计原则

> 形式化覆盖必须以命题的定义、假设、结论及依赖关系为单位，
> 不得以文件名、定理名、主题相似性或编译成功作为覆盖依据。

三层严格分开、不互替：

- **L1 机械正确性**：Lean 代码能否编译、证明是否闭合。
- **L2 数学正确性**：定义、假设、推导是否有效，有无隐藏依赖。
- **L3 论文对应性**：代码是否证明论文声称的同一命题。

L1 通过不向 L2、L3 自动传递。

## 状态标签

- **Verified（已验证）**：有可复现的机械或数学证据。
- **Audited / Downgraded（已审计/已降级）**：已审计，原主张被降级
  或发现问题。
- **Unresolved（未解决）**：审计未完成，或未公开材料尚未排除。

## 主要结论

### 已验证（当前仓库版本）

- `EasLean4` 在 Lean 4.7.0 下 `lake build` 成功（exit 0，11/11
  目标，约 8 秒），零 `sorry`，一条显式 axiom
  （`no_dynamical_isomorphism`）。
- 该 axiom 可消除：scratch 证明由 `card_constraint : n < m` 经项目
  自有鸽巢原理导出，`#print axioms` 只剩标准三公理 `propext`、
  `Classical.choice`、`Quot.sound`。仓库源码**尚未**回写消除证明
  ——scratch 成功不等于仓库已修订。
- L3 对应最明确的是 T0、T1 的数学核。命名覆盖 T0–T7，命题覆盖
  并非如此。

### 已审计 / 已降级

| 条目 | 现行审计结论 |
|---|---|
| T2 | 通用有限稳定化引理，弱于论文主张 |
| T3 | 定义性陈述，不是实质性定理证明 |
| T4 | 不同命题，代码只证明压缩不动点结果 |
| T5a | 代码与论文不同命题；论文三条件缺少有效推导（条件 2 核心蕴含按现陈述为假）——架构主张，未获数学证明或机械验证 |
| T5b | 无代码对应；χ_min = 3 与现 χ 定义冲突——架构主张 |
| T6 | 定义对应，定理不同命题 |
| T7 | 定义性上界与算术推论；代码把上界作为假设（hf₁）而非推出 |
| Bridge Theorem B | not full 一半在现有定义下成立；faithful 一半有证明缺口且按现有定义可构造反例；函子良定义（分布归一化）须先修复。仅为审计发现，不修改论文正文；结论依赖 `EAS-Discrete-Continuous-Duality-Proof.md` 的定义 |
| 整链声称 | 「entire chain mechanically verified」强于证据，见主张修订清单 |

独立文件 `T5_TwoStream_Impossibility.lean`（在 EAS-ML-Foundation）
编译失败（行 104/161 unsolved goals、行 165 unknown tactic），
且与论文 T5 不同命题，与 `EasLean4/T5.lean` 分开记账。

### 未解决

- **Phase 7**：在两个公开克隆的已审计范围内，未找到 Phase 7 陈述、
  Phase 7 代码或 essentially surjective 的说法。这**不**证明
  Phase 7 不存在；私有库与未公开材料尚未排除。
- T4.2 整体尚未独立审计；仅其作为 T5 条件 2 支撑的证明链被判定
  不成立。

## 文件清单

### 2026-12-21

- [`eas_paper_verification.md`](2026-12-21/eas_paper_verification.md)
  ——EasLean4 定位、编译验证、axiom 审计与消除。
- [`eas_correspondence_audit_merged.md`](2026-12-21/eas_correspondence_audit_merged.md)
  ——T0–T7 论文↔代码对应层审计（L1/L2/L3）合并正本。

### 2026-12-22

- [`eas_claims_revision_list.md`](2026-12-22/eas_claims_revision_list.md)
  ——23 条论文主张分可保留/必须降级/需新增形式化，含 T5 L2 对账附录。
- [`eas_t5_dual_version_audit.md`](2026-12-22/eas_t5_dual_version_audit.md)
  ——论文 T5a/T5b 数学审计与两份代码版分开记账。
- [`eas_t5_reconciliation.md`](2026-12-22/eas_t5_reconciliation.md)
  ——T5 L2 审计后 C6/C7/C8/C9 对账。
- [`eas_t7_phase7_audit.md`](2026-12-22/eas_t7_phase7_audit.md)
  ——T7 审计、Phase 7 追踪、Bridge B 纸面状态、主张状态总表草案。
- [`eas_t7_recovery_proof.lean`](2026-12-22/eas_t7_recovery_proof.lean)
  ——T7 恢复工件（见下）。

## T7 恢复证明——范围

`eas_t7_recovery_proof.lean` 在 scratch 环境对当前 `EasLean4` 定义
证明：`cognitiveLoss m n ≤ m * m` 与
`intelligence (cognitiveLoss m n) f₂Loss ≤ m * m`。Lean 4.7.0 编译
通过，`#print axioms` 仅依赖 `propext`。

范围限定：只是**定义量上界**的恢复证明；不证明 predictionError、
compressionCost 定义合理性；不证明架构无关性（T7.2）；尚未合并进
EasLean4 主项目，原 T7 代码未改。

## 不作出的声称

现有证据不支持、此处不声称：T5a 三流存在性及其三条件；χ ≥ 3 与
χ_min = 3 的现有推导；T5b 时间尺度分离；T4.2 整体；Bridge B 完整
faithful but not full；Phase 7 范畴嵌入已完成。这是关于当前证据的
陈述，不等于研究方向无价值。命题失败、证明失败、定义失败、证据
缺失四类在报告中严格区分。
