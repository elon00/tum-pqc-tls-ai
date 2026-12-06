-- Grounded in tum-pqc-tls-ai (contracts/TUMTLSProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def tum_pqc_tls_aiUnitCostWei : Nat := 100000
def tum_pqc_tls_aiMaxCap : Nat := 10000
def tum_pqc_tls_aiDecimals : Nat := 9
inductive TumPqcTlsAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
