-- Grounded in valkyrie-ejection-arbiter (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def valkyrie_ejection_arbiterUnitCostWei : Nat := 100000
def valkyrie_ejection_arbiterMaxCap : Nat := 10000
def valkyrie_ejection_arbiterDecimals : Nat := 18
inductive ValkyrieEjectionArbiterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
