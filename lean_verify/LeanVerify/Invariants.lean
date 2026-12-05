import LeanVerify.Transitions
namespace LeanVerify
def dilith_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dilith_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
