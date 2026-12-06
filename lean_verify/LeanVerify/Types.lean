-- Grounded in spatialx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spatialx_lensUnitCostWei : Nat := 100000
def spatialx_lensMaxCap : Nat := 10000
def spatialx_lensDecimals : Nat := 18
inductive SpatialxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
