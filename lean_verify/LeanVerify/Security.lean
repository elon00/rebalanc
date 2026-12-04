import LeanVerify.Invariants
namespace LeanVerify
theorem rebalanc_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rebalancMint st amt val = none := by
  simp [rebalancMint, hLock]

theorem rebalanc_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rebalancUnitCostWei) : rebalancMint st amt val = none := by
  unfold rebalancMint
  simp [Nat.not_le_of_lt hUnder]

theorem rebalanc_zero_owner_rejected (st : ContractState) :
    rebalancAcceptOwner st 0 = none := by
  simp [rebalancAcceptOwner]
end LeanVerify
