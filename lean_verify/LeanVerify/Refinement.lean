import LeanVerify.Correctness
namespace LeanVerify
def cabalInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cabalMint cabalInit 2 (2 * cabalUnitCostWei)).isSome = true := by decide
example : cabalMint { cabalInit with locked := 2 } 1 cabalUnitCostWei = none := by decide
example : cabalAcceptOwner cabalInit 0 = none := by decide
end LeanVerify
