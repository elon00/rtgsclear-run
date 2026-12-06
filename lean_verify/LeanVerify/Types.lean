-- Grounded in rtgsclear-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rtgsclear_runUnitCostWei : Nat := 100000
def rtgsclear_runMaxCap : Nat := 10000
def rtgsclear_runDecimals : Nat := 18
inductive RtgsclearRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
