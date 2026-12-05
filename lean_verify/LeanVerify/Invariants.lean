import LeanVerify.Transitions
namespace LeanVerify
def astral_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= astral_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
