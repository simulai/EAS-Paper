/-
EAS T7 recovery proof (scratch artifact, 2026-12-22).
Scope: proves the bound for the defined quantity cognitiveLoss and the
resulting intelligence bound, against the current EasLean4 definitions.
It does not prove the definitions of predictionError/compressionCost are
the right ones, nor architecture-independence (T7.2). Not merged into
the EasLean4 project; original T7 code unchanged.
Build: Lean 4.7.0, lake env lean audits/2026-12-22/eas_t7_recovery_proof.lean
#print axioms T7_restored depends on propext only.
-/
import EasLean4.T6
open EAS
theorem cognitiveLoss_le (m n : Nat) : T6.cognitiveLoss m n ≤ m * m := by
  unfold T6.cognitiveLoss T6.predictionError T6.compressionCost
  cases m with
  | zero => simp
  | succ k =>
    show (k+1) * ((k+1) - 1) + ((k+1) - n) ≤ (k+1) * (k+1)
    rw [Nat.add_sub_cancel, Nat.mul_succ]
    exact Nat.add_le_add_left (Nat.sub_le _ _) _
theorem T7_restored (m n f₂Loss : Nat) :
    T6.intelligence (T6.cognitiveLoss m n) f₂Loss ≤ m * m :=
  Nat.le_trans (Nat.sub_le _ _) (cognitiveLoss_le m n)
#print axioms T7_restored
