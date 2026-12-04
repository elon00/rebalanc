import LeanVerify.Correctness
namespace LeanVerify
def rebalancInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rebalancMint rebalancInit 2 (2 * rebalancUnitCostWei)).isSome = true := by decide
example : rebalancMint { rebalancInit with locked := 2 } 1 rebalancUnitCostWei = none := by decide
example : rebalancAcceptOwner rebalancInit 0 = none := by decide
end LeanVerify
