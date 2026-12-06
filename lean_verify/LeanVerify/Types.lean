-- Grounded in jaljeevan-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def jaljeevan_aiQuotaCap : Nat := 10000
def jaljeevan_aiEpochUnit : Nat := 100000
inductive JaljeevanAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
