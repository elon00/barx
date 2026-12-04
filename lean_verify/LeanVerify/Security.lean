import LeanVerify.Invariants
namespace LeanVerify
theorem barx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : barxMint st amt val = none := by
  simp [barxMint, hLock]

theorem barx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * barxUnitCostWei) : barxMint st amt val = none := by
  unfold barxMint
  simp [Nat.not_le_of_lt hUnder]

theorem barx_zero_owner_rejected (st : ContractState) :
    barxAcceptOwner st 0 = none := by
  simp [barxAcceptOwner]
end LeanVerify
