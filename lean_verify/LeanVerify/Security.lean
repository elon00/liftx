import LeanVerify.Invariants
namespace LeanVerify
theorem liftx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : liftxMint st amt val = none := by
  simp [liftxMint, hLock]

theorem liftx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * liftxUnitCostWei) : liftxMint st amt val = none := by
  unfold liftxMint
  simp [Nat.not_le_of_lt hUnder]

theorem liftx_zero_owner_rejected (st : ContractState) :
    liftxAcceptOwner st 0 = none := by
  simp [liftxAcceptOwner]
end LeanVerify
