-- Grounded in shoutx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def shoutxUnitCostWei : Nat := 1
def shoutxMaxCap : Nat := 10000
def shoutxDecimals : Nat := 9
inductive ShoutxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
