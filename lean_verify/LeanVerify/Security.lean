import LeanVerify.Invariants
namespace LeanVerify
theorem enigmai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : enigmaiMint st amt val = none := by
  simp [enigmaiMint, hLock]

theorem enigmai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * enigmaiUnitCostWei) : enigmaiMint st amt val = none := by
  unfold enigmaiMint
  simp [Nat.not_le_of_lt hUnder]

theorem enigmai_zero_owner_rejected (st : ContractState) :
    enigmaiAcceptOwner st 0 = none := by
  simp [enigmaiAcceptOwner]
end LeanVerify
