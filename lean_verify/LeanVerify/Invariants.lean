import LeanVerify.Transitions
namespace LeanVerify
def algoflow_x402WithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= algoflow_x402QuotaCap
end LeanVerify
