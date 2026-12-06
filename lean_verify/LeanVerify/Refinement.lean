import LeanVerify.Correctness
namespace LeanVerify
def paypos_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (paypos_gateMint paypos_gateInit 2 (2 * paypos_gateUnitCostWei)).isSome = true := by decide
example : paypos_gateMint { paypos_gateInit with locked := 2 } 1 paypos_gateUnitCostWei = none := by decide
example : paypos_gateAcceptOwner paypos_gateInit 0 = none := by decide
end LeanVerify
