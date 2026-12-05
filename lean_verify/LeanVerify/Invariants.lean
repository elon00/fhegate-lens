import LeanVerify.Transitions
namespace LeanVerify
def fhegate_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fhegate_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
