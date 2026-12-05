import LeanVerify.Invariants
namespace LeanVerify
theorem wardenx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wardenxMint st amt val = none := by
  simp [wardenxMint, hLock]

theorem wardenx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wardenxUnitCostWei) : wardenxMint st amt val = none := by
  unfold wardenxMint
  simp [Nat.not_le_of_lt hUnder]

theorem wardenx_zero_owner_rejected (st : ContractState) :
    wardenxAcceptOwner st 0 = none := by
  simp [wardenxAcceptOwner]
end LeanVerify
