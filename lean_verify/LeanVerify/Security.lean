import LeanVerify.Invariants
namespace LeanVerify
theorem fhegate_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fhegate_lensMint st amt val = none := by
  simp [fhegate_lensMint, hLock]

theorem fhegate_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fhegate_lensUnitCostWei) : fhegate_lensMint st amt val = none := by
  unfold fhegate_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem fhegate_lens_zero_owner_rejected (st : ContractState) :
    fhegate_lensAcceptOwner st 0 = none := by
  simp [fhegate_lensAcceptOwner]
end LeanVerify
