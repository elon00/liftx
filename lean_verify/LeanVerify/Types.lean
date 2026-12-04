-- Grounded in liftx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def liftxUnitCostWei : Nat := 1
def liftxMaxCap : Nat := 10000
def liftxDecimals : Nat := 9
inductive LiftxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
