-- Grounded in enigmai (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def enigmaiUnitCostWei : Nat := 1
def enigmaiMaxCap : Nat := 10000
def enigmaiDecimals : Nat := 9
inductive EnigmaiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
