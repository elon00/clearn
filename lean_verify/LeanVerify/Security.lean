import LeanVerify.Invariants
namespace LeanVerify
theorem clearn_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : clearnMint st amt val = none := by
  simp [clearnMint, hLock]

theorem clearn_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * clearnUnitCostWei) : clearnMint st amt val = none := by
  unfold clearnMint
  simp [Nat.not_le_of_lt hUnder]

theorem clearn_zero_owner_rejected (st : ContractState) :
    clearnAcceptOwner st 0 = none := by
  simp [clearnAcceptOwner]
end LeanVerify
