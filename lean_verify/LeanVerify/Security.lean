import LeanVerify.Invariants
namespace LeanVerify
theorem kadem_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kadem_lensMint st amt val = none := by
  simp [kadem_lensMint, hLock]

theorem kadem_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kadem_lensUnitCostWei) : kadem_lensMint st amt val = none := by
  unfold kadem_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem kadem_lens_zero_owner_rejected (st : ContractState) :
    kadem_lensAcceptOwner st 0 = none := by
  simp [kadem_lensAcceptOwner]
end LeanVerify
