import LeanVerify.Transitions
namespace LeanVerify
def enigmaiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= enigmaiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
