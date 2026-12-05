import LeanVerify.Correctness
namespace LeanVerify
def tensorqInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tensorqMint tensorqInit 2 (2 * tensorqUnitCostWei)).isSome = true := by decide
example : tensorqMint { tensorqInit with locked := 2 } 1 tensorqUnitCostWei = none := by decide
example : tensorqAcceptOwner tensorqInit 0 = none := by decide
end LeanVerify
