-- Grounded in guardian-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def guardian_lensUnitCostWei : Nat := 100000
def guardian_lensMaxCap : Nat := 10000
def guardian_lensDecimals : Nat := 18
inductive GuardianLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
