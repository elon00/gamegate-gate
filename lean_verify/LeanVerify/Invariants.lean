import LeanVerify.Transitions
namespace LeanVerify
def gamegate_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gamegate_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
