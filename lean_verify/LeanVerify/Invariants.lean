import LeanVerify.Transitions
namespace LeanVerify
def guardian_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= guardian_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
