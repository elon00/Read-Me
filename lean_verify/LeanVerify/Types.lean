-- Grounded in Read-Me (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, tests/reality_check_harness.py)
namespace LeanVerify
def read_meUnitCostWei : Nat := 100000
def read_meMaxCap : Nat := 10000
def read_meDecimals : Nat := 18
inductive ReadMeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
