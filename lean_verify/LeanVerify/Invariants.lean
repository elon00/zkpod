import LeanVerify.Transitions
namespace LeanVerify
def zkpodSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zkpodMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
