import LeanVerify.Invariants
namespace LeanVerify
theorem omega_point_teleology_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : omega_point_teleologyMint st amt val = none := by
  simp [omega_point_teleologyMint, hLock]

theorem omega_point_teleology_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * omega_point_teleologyUnitCostWei) : omega_point_teleologyMint st amt val = none := by
  unfold omega_point_teleologyMint
  simp [Nat.not_le_of_lt hUnder]

theorem omega_point_teleology_zero_owner_rejected (st : ContractState) :
    omega_point_teleologyAcceptOwner st 0 = none := by
  simp [omega_point_teleologyAcceptOwner]
end LeanVerify
