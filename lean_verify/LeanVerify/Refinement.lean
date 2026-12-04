import LeanVerify.Correctness
namespace LeanVerify
def wardenxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wardenxMint wardenxInit 2 (2 * wardenxUnitCostWei)).isSome = true := by decide
example : wardenxMint { wardenxInit with locked := 2 } 1 wardenxUnitCostWei = none := by decide
example : wardenxAcceptOwner wardenxInit 0 = none := by decide
end LeanVerify
