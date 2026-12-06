import LeanVerify.Transitions
namespace LeanVerify
def tum_pqc_tls_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tum_pqc_tls_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
