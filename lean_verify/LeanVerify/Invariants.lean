import LeanVerify.Transitions
namespace LeanVerify
def cabalSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cabalMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
