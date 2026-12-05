import LeanVerify.Transitions
namespace LeanVerify
def bible_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bible_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
