-- Grounded in dilith-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dilith_lensUnitCostWei : Nat := 100000
def dilith_lensMaxCap : Nat := 10000
def dilith_lensDecimals : Nat := 18
inductive DilithLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
