import LeanVerify.Transitions
namespace LeanVerify
def barxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= barxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
