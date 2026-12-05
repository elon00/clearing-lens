import LeanVerify.Invariants
namespace LeanVerify
theorem clearing_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : clearing_lensMint st amt val = none := by
  simp [clearing_lensMint, hLock]

theorem clearing_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * clearing_lensUnitCostWei) : clearing_lensMint st amt val = none := by
  unfold clearing_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem clearing_lens_zero_owner_rejected (st : ContractState) :
    clearing_lensAcceptOwner st 0 = none := by
  simp [clearing_lensAcceptOwner]
end LeanVerify
