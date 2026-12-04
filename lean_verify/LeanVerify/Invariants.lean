import LeanVerify.Transitions
namespace LeanVerify
def read_meSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= read_meMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
