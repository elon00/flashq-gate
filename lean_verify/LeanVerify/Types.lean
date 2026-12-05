-- Grounded in flashq-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def flashq_gateUnitCostWei : Nat := 100000
def flashq_gateMaxCap : Nat := 10000
def flashq_gateDecimals : Nat := 18
inductive FlashqGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
