-- Grounded in clearing-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def clearing_lensUnitCostWei : Nat := 100000
def clearing_lensMaxCap : Nat := 10000
def clearing_lensDecimals : Nat := 18
inductive ClearingLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
