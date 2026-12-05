-- Grounded in astral-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def astral_gateUnitCostWei : Nat := 100000
def astral_gateMaxCap : Nat := 10000
def astral_gateDecimals : Nat := 18
inductive AstralGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
