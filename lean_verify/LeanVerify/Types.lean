-- Grounded in algoflow-x402 (algoflow/__init__.py, algoflow/api/app.py, algoflow/api/__init__.py, algoflow/api/routes/bounties.py)
namespace LeanVerify
def algoflow_x402QuotaCap : Nat := 10000
def algoflow_x402EpochUnit : Nat := 100000
inductive AlgoflowX402Status where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
