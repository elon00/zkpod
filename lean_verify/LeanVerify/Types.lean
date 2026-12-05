-- Grounded in zkpod (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zkpodUnitCostWei : Nat := 1
def zkpodMaxCap : Nat := 10000
def zkpodDecimals : Nat := 9
inductive ZkpodErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
