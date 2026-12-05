import LeanVerify.Correctness
namespace LeanVerify
def hybridx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hybridx_lensMint hybridx_lensInit 2 (2 * hybridx_lensUnitCostWei)).isSome = true := by decide
example : hybridx_lensMint { hybridx_lensInit with locked := 2 } 1 hybridx_lensUnitCostWei = none := by decide
example : hybridx_lensAcceptOwner hybridx_lensInit 0 = none := by decide
end LeanVerify
