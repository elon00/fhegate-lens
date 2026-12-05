import LeanVerify.Correctness
namespace LeanVerify
def fhegate_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fhegate_lensMint fhegate_lensInit 2 (2 * fhegate_lensUnitCostWei)).isSome = true := by decide
example : fhegate_lensMint { fhegate_lensInit with locked := 2 } 1 fhegate_lensUnitCostWei = none := by decide
example : fhegate_lensAcceptOwner fhegate_lensInit 0 = none := by decide
end LeanVerify
