import LeanVerify.Transitions
namespace LeanVerify
def super_human_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= super_human_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
