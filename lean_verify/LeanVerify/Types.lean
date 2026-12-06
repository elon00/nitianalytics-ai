-- Grounded in nitianalytics-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def nitianalytics_aiQuotaCap : Nat := 10000
def nitianalytics_aiEpochUnit : Nat := 100000
inductive NitianalyticsAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
