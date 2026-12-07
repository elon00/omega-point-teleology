import LeanVerify.Correctness
namespace LeanVerify
def omega_point_teleologyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (omega_point_teleologyMint omega_point_teleologyInit 2 (2 * omega_point_teleologyUnitCostWei)).isSome = true := by decide
example : omega_point_teleologyMint { omega_point_teleologyInit with locked := 2 } 1 omega_point_teleologyUnitCostWei = none := by decide
example : omega_point_teleologyAcceptOwner omega_point_teleologyInit 0 = none := by decide
end LeanVerify
