-- Grounded in wardenx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wardenxUnitCostWei : Nat := 100000
def wardenxMaxCap : Nat := 10000
def wardenxDecimals : Nat := 18
inductive WardenxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
