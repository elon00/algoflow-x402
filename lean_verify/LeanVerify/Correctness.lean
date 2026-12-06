import LeanVerify.Security
namespace LeanVerify
theorem algoflow_x402_exec_preserves_quota (st st' : NodeGuardState) (n c : Nat) (sig : Bool)
    (hOk : algoflow_x402Execute st n c sig = some st') :
    algoflow_x402WithinQuota st' ∧ st'.spent = st.spent + c := by
  unfold algoflow_x402Execute at hOk
  split at hOk
  · contradiction
  · rename_i hCond
    simp only [Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq, not_or] at hCond
    injection hOk with hEq
    subst hEq
    exact ⟨Nat.le_of_not_lt hCond.2, rfl⟩
end LeanVerify
