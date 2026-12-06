import LeanVerify.Correctness
namespace LeanVerify
def spatialx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spatialx_lensMint spatialx_lensInit 2 (2 * spatialx_lensUnitCostWei)).isSome = true := by decide
example : spatialx_lensMint { spatialx_lensInit with locked := 2 } 1 spatialx_lensUnitCostWei = none := by decide
example : spatialx_lensAcceptOwner spatialx_lensInit 0 = none := by decide
end LeanVerify
