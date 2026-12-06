import LeanVerify.Invariants
namespace LeanVerify
theorem mirage_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mirage_runMint st amt val = none := by
  simp [mirage_runMint, hLock]

theorem mirage_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mirage_runUnitCostWei) : mirage_runMint st amt val = none := by
  unfold mirage_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem mirage_run_zero_owner_rejected (st : ContractState) :
    mirage_runAcceptOwner st 0 = none := by
  simp [mirage_runAcceptOwner]
end LeanVerify
