import LeanVerify.Invariants
namespace LeanVerify
theorem read_me_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : read_meMint st amt val = none := by
  simp [read_meMint, hLock]

theorem read_me_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * read_meUnitCostWei) : read_meMint st amt val = none := by
  unfold read_meMint
  simp [Nat.not_le_of_lt hUnder]

theorem read_me_zero_owner_rejected (st : ContractState) :
    read_meAcceptOwner st 0 = none := by
  simp [read_meAcceptOwner]
end LeanVerify
