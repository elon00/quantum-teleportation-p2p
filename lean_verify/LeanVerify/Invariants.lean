import LeanVerify.Transitions
namespace LeanVerify
def quantum_teleportation_p2pSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= quantum_teleportation_p2pMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
