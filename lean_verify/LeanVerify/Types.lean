-- Grounded in gamegate-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gamegate_gateUnitCostWei : Nat := 100000
def gamegate_gateMaxCap : Nat := 10000
def gamegate_gateDecimals : Nat := 18
inductive GamegateGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
