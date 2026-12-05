-- Grounded in paypos-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def paypos_gateUnitCostWei : Nat := 100000
def paypos_gateMaxCap : Nat := 10000
def paypos_gateDecimals : Nat := 18
inductive PayposGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
