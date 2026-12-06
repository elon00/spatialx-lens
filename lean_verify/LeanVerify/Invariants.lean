import LeanVerify.Transitions
namespace LeanVerify
def spatialx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spatialx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
