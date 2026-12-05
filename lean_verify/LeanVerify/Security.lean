import LeanVerify.Invariants
namespace LeanVerify
theorem omnigate_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : omnigate_kitMint st amt val = none := by
  simp [omnigate_kitMint, hLock]

theorem omnigate_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * omnigate_kitUnitCostWei) : omnigate_kitMint st amt val = none := by
  unfold omnigate_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem omnigate_kit_zero_owner_rejected (st : ContractState) :
    omnigate_kitAcceptOwner st 0 = none := by
  simp [omnigate_kitAcceptOwner]
end LeanVerify
