import LeanVerify.Correctness
namespace LeanVerify
def quantum_teleportation_p2pInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (quantum_teleportation_p2pMint quantum_teleportation_p2pInit 2 (2 * quantum_teleportation_p2pUnitCostWei)).isSome = true := by decide
example : quantum_teleportation_p2pMint { quantum_teleportation_p2pInit with locked := 2 } 1 quantum_teleportation_p2pUnitCostWei = none := by decide
example : quantum_teleportation_p2pAcceptOwner quantum_teleportation_p2pInit 0 = none := by decide
end LeanVerify
