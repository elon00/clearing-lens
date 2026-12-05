import LeanVerify.Transitions
namespace LeanVerify
def clearing_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= clearing_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
