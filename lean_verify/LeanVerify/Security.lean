import LeanVerify.Invariants
namespace LeanVerify
theorem guardian_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : guardian_lensMint st amt val = none := by
  simp [guardian_lensMint, hLock]

theorem guardian_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * guardian_lensUnitCostWei) : guardian_lensMint st amt val = none := by
  unfold guardian_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem guardian_lens_zero_owner_rejected (st : ContractState) :
    guardian_lensAcceptOwner st 0 = none := by
  simp [guardian_lensAcceptOwner]
end LeanVerify
