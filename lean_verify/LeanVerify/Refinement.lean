import LeanVerify.Correctness
namespace LeanVerify
def guardian_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (guardian_lensMint guardian_lensInit 2 (2 * guardian_lensUnitCostWei)).isSome = true := by decide
example : guardian_lensMint { guardian_lensInit with locked := 2 } 1 guardian_lensUnitCostWei = none := by decide
example : guardian_lensAcceptOwner guardian_lensInit 0 = none := by decide
end LeanVerify
