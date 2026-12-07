import LeanVerify.Security
namespace LeanVerify
theorem omega_point_teleology_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : omega_point_teleologyMint st amt val = some st') :
    st'.totalSupply <= omega_point_teleologyMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold omega_point_teleologyMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem omega_point_teleology_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : omega_point_teleologyMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold omega_point_teleologyMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
