import LeanVerify.Transitions
namespace LeanVerify
def mirage_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mirage_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
