import LeanVerify.Transitions
namespace LeanVerify
def flashq_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= flashq_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
