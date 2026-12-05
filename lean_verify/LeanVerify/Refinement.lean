import LeanVerify.Correctness
namespace LeanVerify
def dilith_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dilith_lensMint dilith_lensInit 2 (2 * dilith_lensUnitCostWei)).isSome = true := by decide
example : dilith_lensMint { dilith_lensInit with locked := 2 } 1 dilith_lensUnitCostWei = none := by decide
example : dilith_lensAcceptOwner dilith_lensInit 0 = none := by decide
end LeanVerify
