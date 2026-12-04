-- Grounded in cabal (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cabalUnitCostWei : Nat := 1
def cabalMaxCap : Nat := 10000
def cabalDecimals : Nat := 9
inductive CabalErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
