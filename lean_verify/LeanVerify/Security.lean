import LeanVerify.Invariants
namespace LeanVerify
theorem cure_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cureMint st amt val = none := by
  simp [cureMint, hLock]

theorem cure_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cureUnitCostWei) : cureMint st amt val = none := by
  unfold cureMint
  simp [Nat.not_le_of_lt hUnder]

theorem cure_zero_owner_rejected (st : ContractState) :
    cureAcceptOwner st 0 = none := by
  simp [cureAcceptOwner]
end LeanVerify
