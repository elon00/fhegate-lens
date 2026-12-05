-- Grounded in fhegate-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fhegate_lensUnitCostWei : Nat := 100000
def fhegate_lensMaxCap : Nat := 10000
def fhegate_lensDecimals : Nat := 18
inductive FhegateLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
