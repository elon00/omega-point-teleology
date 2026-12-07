import LeanVerify.Transitions
namespace LeanVerify
def omega_point_teleologySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= omega_point_teleologyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
