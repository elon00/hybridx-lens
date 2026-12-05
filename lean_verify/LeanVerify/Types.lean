-- Grounded in hybridx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hybridx_lensUnitCostWei : Nat := 100000
def hybridx_lensMaxCap : Nat := 10000
def hybridx_lensDecimals : Nat := 18
inductive HybridxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
