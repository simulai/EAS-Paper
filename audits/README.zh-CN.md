[English version (英文版)](README.md)

# EAS 形式化审计（2026-12-21/22）

## 摘要

本目录是对 EAS（Epistemic Axiomatic System，认识论公理系统）
机械形式化声称的只读审计。EAS 以单一公理 A1——有限认知系统
不能与环境同构——声称导出定理 T0–T7，并称整条推导链已在
Lean 4 中机械验证。审计将该声称混同的三个问题分开：Lean
代码能否编译（L1）、代码与论文中的数学是否成立（L2）、代码
证明的是否即论文陈述的命题（L3）。主要结论：本仓库的
EasLean4 项目在 Lean 4.7.0 下构建成功，零 `sorry`，含一条
可消除的显式 axiom；命题级对应仅对 T0、T1 的数学核成立。
T6 只有定义对应，其定理未建立论文陈述的命题；论文 T5 论证未建立其三条件；审计范围内未
定位到 Phase 7 材料。整链机械验证声称强于现有证据。报告为
DRAFT，记录证据与推理供独立复核；审计未修改任何仓库源码
与论文正文。

## 1. 范围与方法

**材料。** `simulai/EAS-Paper` commit `45bc5bfe`（主文
`EAS-Single-Axiom-Foundation.md`；Lean 项目 `EasLean4/`，
十个文件 1,755 行，T7 代码位于 `T6.lean`）与
`simulai/EAS-ML-Foundation` commit `209849ad`（相关论文；
独立文件 `EAS-ML-Foundation/T5_TwoStream_Impossibility.lean`）。
本仓库另有一份不同的独立文件
`EAS-Paper/T5_TwoStream_Impossibility.lean`（163 行），可独立
编译但不在 `lake build` 与 CI 覆盖内；见
`2026-12-21/eas_paper_verification.md` 所附 2026-12-23 勘误。
工具链 Lean
4.7.0，由 `lean-toolchain` 锁定。

**层级。** 结论按三个不可互替的层级报告：

- **L1 机械正确性**：代码编译通过，全部证明由 Lean 内核
  闭合（无 `sorry`、无未完成目标）。以实际运行核验，
  不以关键词计数代替。
- **L2 数学正确性**：定义、假设与推导有效——结论未被预置
  于假设、定义性重述未冒充推导、论文论证无无效蕴含。
- **L3 论文对应性**：代码所证命题与论文陈述命题在定义、
  假设、结论上逐项一致。

审计原则：形式化覆盖以命题的定义、假设、结论及依赖关系为
单位，不得以文件名、定理名、主题相似性或编译成功为依据。
L1 通过不向 L2、L3 传递。

**方法。** (i) 定位并构建 Lean 项目，清点 `sorry` 与
`axiom`，以 `#print axioms` 检查公理依赖；(ii) 逐条对照
A1 与 T0–T7 的论文陈述与代码陈述；(iii) 对论文主要主张
逐条定处置；(iv) 独立审计论文 T5a/T5b 论证，两份代码版
分别记账；(v) 追踪 T7、Phase 7 与 Bridge Theorem B，
汇总主张状态表。负面结果区分命题失败、证明失败、定义
失败与证据缺失四类。

## 2. 结论汇总

**构建（L1）。** `lake build` exit 0，11 个目标全过
（约 8 秒），零 `sorry`。显式 axiom 一条：
`no_dynamical_isomorphism`。该 axiom 可消除：项目自身定义
中的 `card_constraint : n < m` 与其鸽巢原理即可证明该
陈述，scratch 证明确认替换后相关定理仅依赖标准三公理
`propext`、`Classical.choice`、`Quot.sound`；消除证明
尚未回写仓库源码。论文「no classical choice」表述不准确：
`Classical.choice` 在依赖之中。

**对应与有效性（L2/L3），逐对象：**

| 对象 | 判定 | 依据 |
|---|---|---|
| A1 | 部分对应；等势情形在 `Fin n`/`Fin m` 模型中不可表示；显式 axiom 可消除（scratch） | 核查报告；对应审计 |
| T0 | 数学核对应（鸽巢区分）；解释层未形式化 | 对应审计 |
| T1 | 数学核对应（压缩即非单射）；解释层未形式化 | 对应审计 |
| T2 | 代码为通用有限稳定化引理；「概念」等价类结构未建立，弱于论文主张 | 对应审计 |
| T3 | 定义性陈述，无实质推导 | 对应审计 |
| T4 | 不同命题：代码证压缩不动点结果，仅论文三条件之一腿 | 对应审计 |
| T4.2 | 无代码对应；作为 T5 支撑引理其证明链不成立；整体未独立审计 | T5 审计 |
| T5a | 代码与论文不同命题（联合单射⇒决定性 vs 三流必然存在）。论文论证三条件均未有效推出；条件 2 关键蕴含为假（条件互信息为零建立的是条件独立而非函数依赖，独立噪声构造构成对该蕴含的反例）；ε、概率结构、参数化与「持续适应」未定义；三角色被预设，构成定义性循环。记架构主张 | T5 审计 |
| T5b | 无代码对应。χ ≥ 3 为给定 T5a 后的定义性推论；χ_min = 3 未证明且与现 χ 定义冲突；时间尺度分离为断言非推导。记架构主张 | T5 审计 |
| T6 | 定义对应，定理不同命题 | 对应审计 |
| T7 | 论文算术层成立、定义层未证（`predictionError`、`compressionCost` 为直接规定）。代码将上界 `hf₁` 作为假设，前提替换待证内容。恢复证明（scratch，本目录）由定义推出 `cognitiveLoss m n ≤ m * m` 及智能上界，仅依赖 `propext`；恢复证明建立的是所规定损失定义下的算术上界，不建立这些定义是否恰当刻画认知损失 | T7/Phase 7 审计 |
| Bridge B | 现定义下 not full 成立；faithful 证明有缺口且可构造反例（兼容条件仅约束 `f₁` 像，像外自由度未定），另有良定义缺陷（`f` 非满射时 `P*_f` 总和可不为 1）。无代码对应 | T7/Phase 7 审计 |
| Phase 7 | 未定位：两公开仓库全文检索只有 Phase 1–5 材料，无 Phase 7 陈述、代码或计划条目，无 essentially surjective 声称 | T7/Phase 7 审计 |
| TwoStream 文件 | 三份工件分开记账（2026-12-23 勘误）：`EasLean4/T5.lean` 在 `lake build`/CI 内编译通过；`EAS-Paper/T5_TwoStream_Impossibility.lean`（163 行）独立编译通过、不在 `lake build`/CI 内，`hm`/`hInd` 未被证明项使用；`EAS-ML-Foundation/T5_TwoStream_Impossibility.lean`（183 行）编译失败（两处 unsolved goals、一处 unknown tactic）。三者命题均与论文 T5 不同 | T5 审计；核查报告勘误 |

**推导链。** 定理命名覆盖 T0–T7，命题覆盖不然。多个模块
只 import `Basic` 不 import `Axiom`，代码中不存在
A1 → T0 → … → T7 依赖链。盘点论文主张 23 条：可保留
4 条（一须带范围限定）、必须降级 12 条、需新增形式化
才能恢复 7 条，逐条标明所缺环节。

## 3. 状态分类

- **Verified（已验证）**：有可复现的机械或数学证据——
  审计 commit 的 EasLean4 构建；零 `sorry`；axiom 可
  消除（scratch）；T0/T1 数学核；T7 定义量上界（scratch）。
- **Audited / Downgraded（已审计/已降级）**：原主张
  经过审查，但现有证据不足以支持原表述，或发现了明确
  缺陷——整链验证声称；
  「no classical choice」；T2（弱化引理）；T3（定义性）；
  T4、T5a、T6（不同命题）；T5b（无代码、定义冲突）；
  T7 原代码（上界被假设）；现定义下 Bridge B faithful。
- **Unresolved（未决）**：审计范围内未定——Phase 7
  （未定位，未公开材料未排除）；T4.2 整体（仅审其支撑
  T5 的角色）；私有库未查。

## 4. 目录内容

### 2026-12-21

- [`eas_paper_verification.md`](2026-12-21/eas_paper_verification.md)
  ——EasLean4 的定位与构建（在本仓库而非
  EAS-ML-Foundation）、`sorry`/`axiom` 清点、axiom
  消除证明与依赖检查。
- [`eas_correspondence_audit_merged.md`](2026-12-21/eas_correspondence_audit_merged.md)
  ——A1 与 T0–T7 论文陈述对代码陈述的 L1/L2/L3 逐条
  对照与逐对象判定。两版审计对账后的合并正本。

### 2026-12-22

- [`eas_claims_revision_list.md`](2026-12-22/eas_claims_revision_list.md)
  ——23 条主张处置（保留 4／降级 12／需新增形式化 7），
  含位置、证据等级与降级措辞建议；附 C6–C9 的 T5
  对账附录（带日期）。
- [`eas_t5_dual_version_audit.md`](2026-12-22/eas_t5_dual_version_audit.md)
  ——论文 T5a/T5b 的 L2 审计；定义性循环分析；两份
  代码版分别记账（编译状态、所证命题、与论文关系）。
- [`eas_t5_reconciliation.md`](2026-12-22/eas_t5_reconciliation.md)
  ——更正说明：主张清单四处 interim 措辞已被 T5 审计
  L2 结论取代；原文不动，附录记录更新。
- [`eas_t7_phase7_audit.md`](2026-12-22/eas_t7_phase7_audit.md)
  ——T7 前提替换与恢复范围；Phase 7 检索；Bridge
  Theorem B 反例；主张状态总表草案。
- [`eas_t7_recovery_proof.lean`](2026-12-22/eas_t7_recovery_proof.lean)
  ——T7 定义量上界的 scratch 证明；仅依赖 `propext`；
  范围限定见文件头注释。

## 5. 可复现性

工具链 Lean 4.7.0，经
[elan](https://github.com/leanprover/elan) 安装；
`lean-toolchain` 锁定 `leanprover/lean4:v4.7.0`，无需
外部库。仓库根目录执行：

```bash
lake build
lake env lean audits/2026-12-22/eas_t7_recovery_proof.lean
```

构建应 exit 0。第二条命令以已构建项目核查 T7 恢复证明，
并打印 `T7_restored` 的公理依赖（仅 `propext`）。
`#print axioms <定理名>` 列出定理的全部公理依赖，审计
全程以此暴露隐藏假设。上述构建结论对应 commit
`45bc5bfe`，后续提交须重新核验。

## 6. 局限与不作出的声称

- 构建与对应结论描述审计 commit 的当前仓库版本，
  不描述 EAS 理论本身。
- Scratch 证明（axiom 消除、T7 上界）只表明仓库外
  可证；仓库源码未改、尚不含这些证明。T7 恢复仅覆盖
  定义量上界，不含 `predictionError`/`compressionCost`
  定义合理性，不含架构无关性（T7.2）。
- Phase 7 在审计范围内未定位，不构成不存在的证明；
  私有库与未公开材料未排除。
- Bridge Theorem B 结论相对审计所据
  `EAS-Discrete-Continuous-Duality-Proof.md` 的定义；
  定义不同的源文本须重新核对。论文正文未修改。
- 现有证据未建立、本目录不声称：T5a 三流存在性及
  其三条件；χ ≥ 3 与 χ_min = 3 的现有推导；T5b
  时间尺度分离；T4.2 整体；完整的 faithful but not
  full；任何 Phase 7 范畴嵌入的完成。降级只记录证据
  状态，不断言相关研究方向无价值。
