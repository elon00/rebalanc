-- Grounded in rebalanc (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rebalancUnitCostWei : Nat := 1
def rebalancMaxCap : Nat := 10000
def rebalancDecimals : Nat := 9
inductive RebalancErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
