-- Grounded in bible-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def bible_aiUnitCostWei : Nat := 1
def bible_aiMaxCap : Nat := 10000
def bible_aiDecimals : Nat := 9
inductive BibleAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
