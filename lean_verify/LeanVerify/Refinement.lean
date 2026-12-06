import LeanVerify.Correctness
namespace LeanVerify
def replicant_nexus_evaluatorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (replicant_nexus_evaluatorMint replicant_nexus_evaluatorInit 2 (2 * replicant_nexus_evaluatorUnitCostWei)).isSome = true := by decide
example : replicant_nexus_evaluatorMint { replicant_nexus_evaluatorInit with locked := 2 } 1 replicant_nexus_evaluatorUnitCostWei = none := by decide
example : replicant_nexus_evaluatorAcceptOwner replicant_nexus_evaluatorInit 0 = none := by decide
end LeanVerify
