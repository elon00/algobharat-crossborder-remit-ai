-- Grounded in algobharat-crossborder-remit-ai (contracts/ABREMITProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def algobharat_crossborder_remit_aiUnitCostWei : Nat := 100000
def algobharat_crossborder_remit_aiMaxCap : Nat := 10000
def algobharat_crossborder_remit_aiDecimals : Nat := 9
inductive AlgobharatCrossborderRemitAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
