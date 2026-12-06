import LeanVerify.State
namespace LeanVerify
def algoflow_x402Execute (st : NodeGuardState) (nonce cost : Nat) (sigValid : Bool) : Option NodeGuardState :=
  if st.paused || !sigValid || st.usedNonces.contains nonce || st.spent + cost > algoflow_x402QuotaCap then none
  else some { st with spent := st.spent + cost, usedNonces := nonce :: st.usedNonces }
end LeanVerify
