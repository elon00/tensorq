import LeanVerify.Transitions
namespace LeanVerify
def tensorqSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tensorqMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
