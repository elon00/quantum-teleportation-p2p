import LeanVerify.Invariants
namespace LeanVerify
theorem quantum_teleportation_p2p_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : quantum_teleportation_p2pMint st amt val = none := by
  simp [quantum_teleportation_p2pMint, hLock]

theorem quantum_teleportation_p2p_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * quantum_teleportation_p2pUnitCostWei) : quantum_teleportation_p2pMint st amt val = none := by
  unfold quantum_teleportation_p2pMint
  simp [Nat.not_le_of_lt hUnder]

theorem quantum_teleportation_p2p_zero_owner_rejected (st : ContractState) :
    quantum_teleportation_p2pAcceptOwner st 0 = none := by
  simp [quantum_teleportation_p2pAcceptOwner]
end LeanVerify
