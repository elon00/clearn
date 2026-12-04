-- Grounded in clearn (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def clearnUnitCostWei : Nat := 1
def clearnMaxCap : Nat := 10000
def clearnDecimals : Nat := 9
inductive ClearnErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
