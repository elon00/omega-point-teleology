-- Grounded in omega-point-teleology (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def omega_point_teleologyUnitCostWei : Nat := 100000
def omega_point_teleologyMaxCap : Nat := 10000
def omega_point_teleologyDecimals : Nat := 18
inductive OmegaPointTeleologyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
