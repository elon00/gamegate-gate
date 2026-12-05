import LeanVerify.Correctness
namespace LeanVerify
def gamegate_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gamegate_gateMint gamegate_gateInit 2 (2 * gamegate_gateUnitCostWei)).isSome = true := by decide
example : gamegate_gateMint { gamegate_gateInit with locked := 2 } 1 gamegate_gateUnitCostWei = none := by decide
example : gamegate_gateAcceptOwner gamegate_gateInit 0 = none := by decide
end LeanVerify
