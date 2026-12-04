import LeanVerify.Transitions
namespace LeanVerify
def rebalancSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rebalancMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
