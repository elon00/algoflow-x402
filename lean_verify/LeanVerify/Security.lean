import LeanVerify.Invariants
namespace LeanVerify
theorem algoflow_x402_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : algoflow_x402Execute st n c sig = none := by
  simp [algoflow_x402Execute, hP]

theorem algoflow_x402_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    algoflow_x402Execute st n c false = none := by
  simp [algoflow_x402Execute]

theorem algoflow_x402_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : algoflow_x402Execute st n c sig = none := by
  unfold algoflow_x402Execute
  rw [hSeen]
  simp
end LeanVerify
