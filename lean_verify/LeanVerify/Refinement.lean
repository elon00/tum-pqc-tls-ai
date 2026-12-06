import LeanVerify.Correctness
namespace LeanVerify
def tum_pqc_tls_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tum_pqc_tls_aiMint tum_pqc_tls_aiInit 2 (2 * tum_pqc_tls_aiUnitCostWei)).isSome = true := by decide
example : tum_pqc_tls_aiMint { tum_pqc_tls_aiInit with locked := 2 } 1 tum_pqc_tls_aiUnitCostWei = none := by decide
example : tum_pqc_tls_aiAcceptOwner tum_pqc_tls_aiInit 0 = none := by decide
end LeanVerify
