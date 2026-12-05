import LeanVerify.Invariants
namespace LeanVerify
theorem dilith_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dilith_lensMint st amt val = none := by
  simp [dilith_lensMint, hLock]

theorem dilith_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dilith_lensUnitCostWei) : dilith_lensMint st amt val = none := by
  unfold dilith_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem dilith_lens_zero_owner_rejected (st : ContractState) :
    dilith_lensAcceptOwner st 0 = none := by
  simp [dilith_lensAcceptOwner]
end LeanVerify
