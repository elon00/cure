-- Grounded in cure (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cureUnitCostWei : Nat := 1
def cureMaxCap : Nat := 10000
def cureDecimals : Nat := 9
inductive CureErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
