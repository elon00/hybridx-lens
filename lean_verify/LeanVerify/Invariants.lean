import LeanVerify.Transitions
namespace LeanVerify
def hybridx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hybridx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
