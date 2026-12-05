-- Grounded in tensorq (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tensorqUnitCostWei : Nat := 1
def tensorqMaxCap : Nat := 10000
def tensorqDecimals : Nat := 9
inductive TensorqErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
