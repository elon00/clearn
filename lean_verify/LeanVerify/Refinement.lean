import LeanVerify.Correctness
namespace LeanVerify
def clearnInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (clearnMint clearnInit 2 (2 * clearnUnitCostWei)).isSome = true := by decide
example : clearnMint { clearnInit with locked := 2 } 1 clearnUnitCostWei = none := by decide
example : clearnAcceptOwner clearnInit 0 = none := by decide
end LeanVerify
