import LeanVerify.Transitions
namespace LeanVerify
def wardenxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wardenxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
