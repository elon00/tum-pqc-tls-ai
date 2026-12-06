import LeanVerify.Invariants
namespace LeanVerify
theorem tum_pqc_tls_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tum_pqc_tls_aiMint st amt val = none := by
  simp [tum_pqc_tls_aiMint, hLock]

theorem tum_pqc_tls_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tum_pqc_tls_aiUnitCostWei) : tum_pqc_tls_aiMint st amt val = none := by
  unfold tum_pqc_tls_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem tum_pqc_tls_ai_zero_owner_rejected (st : ContractState) :
    tum_pqc_tls_aiAcceptOwner st 0 = none := by
  simp [tum_pqc_tls_aiAcceptOwner]
end LeanVerify
