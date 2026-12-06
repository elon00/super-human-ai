import LeanVerify.Correctness
namespace LeanVerify
def super_human_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (super_human_aiMint super_human_aiInit 2 (2 * super_human_aiUnitCostWei)).isSome = true := by decide
example : super_human_aiMint { super_human_aiInit with locked := 2 } 1 super_human_aiUnitCostWei = none := by decide
example : super_human_aiAcceptOwner super_human_aiInit 0 = none := by decide
end LeanVerify
