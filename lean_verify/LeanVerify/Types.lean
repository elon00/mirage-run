-- Grounded in mirage-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mirage_runUnitCostWei : Nat := 100000
def mirage_runMaxCap : Nat := 10000
def mirage_runDecimals : Nat := 18
inductive MirageRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
