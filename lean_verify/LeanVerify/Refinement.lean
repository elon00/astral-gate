import LeanVerify.Correctness
namespace LeanVerify
def astral_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (astral_gateMint astral_gateInit 2 (2 * astral_gateUnitCostWei)).isSome = true := by decide
example : astral_gateMint { astral_gateInit with locked := 2 } 1 astral_gateUnitCostWei = none := by decide
example : astral_gateAcceptOwner astral_gateInit 0 = none := by decide
end LeanVerify
