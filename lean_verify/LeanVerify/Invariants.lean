import LeanVerify.Transitions
namespace LeanVerify
def cureSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cureMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
