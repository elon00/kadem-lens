import LeanVerify.Transitions
namespace LeanVerify
def kadem_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kadem_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
