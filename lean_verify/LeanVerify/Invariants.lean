import LeanVerify.Transitions
namespace LeanVerify
def paypos_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= paypos_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
