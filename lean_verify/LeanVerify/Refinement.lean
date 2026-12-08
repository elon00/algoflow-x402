import LeanVerify.Correctness
namespace LeanVerify
def algoflow_x402InitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (algoflow_x402Execute algoflow_x402InitNode 101 5 true).isSome = true := by decide
example : algoflow_x402Execute algoflow_x402InitNode 101 5 false = none := by decide
example : algoflow_x402Execute { algoflow_x402InitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
