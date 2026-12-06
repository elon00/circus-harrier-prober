-- Grounded in circus-harrier-prober (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def circus_harrier_proberUnitCostWei : Nat := 100000
def circus_harrier_proberMaxCap : Nat := 10000
def circus_harrier_proberDecimals : Nat := 18
inductive CircusHarrierProberErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
