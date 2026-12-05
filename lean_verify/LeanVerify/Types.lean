-- Grounded in kadem-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def kadem_lensUnitCostWei : Nat := 100000
def kadem_lensMaxCap : Nat := 10000
def kadem_lensDecimals : Nat := 18
inductive KademLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
