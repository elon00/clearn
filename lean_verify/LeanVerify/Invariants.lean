import LeanVerify.Transitions
namespace LeanVerify
def clearnSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= clearnMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
