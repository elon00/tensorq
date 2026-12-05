import LeanVerify.Invariants
namespace LeanVerify
theorem tensorq_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tensorqMint st amt val = none := by
  simp [tensorqMint, hLock]

theorem tensorq_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tensorqUnitCostWei) : tensorqMint st amt val = none := by
  unfold tensorqMint
  simp [Nat.not_le_of_lt hUnder]

theorem tensorq_zero_owner_rejected (st : ContractState) :
    tensorqAcceptOwner st 0 = none := by
  simp [tensorqAcceptOwner]
end LeanVerify
