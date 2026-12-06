-- Grounded in super-human-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def super_human_aiUnitCostWei : Nat := 1
def super_human_aiMaxCap : Nat := 10000
def super_human_aiDecimals : Nat := 9
inductive SuperHumanAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
