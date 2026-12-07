import LeanVerify.Invariants
namespace LeanVerify
theorem replicant_nexus_evaluator_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : replicant_nexus_evaluatorMint st amt val = none := by
  simp [replicant_nexus_evaluatorMint, hLock]

theorem replicant_nexus_evaluator_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * replicant_nexus_evaluatorUnitCostWei) : replicant_nexus_evaluatorMint st amt val = none := by
  unfold replicant_nexus_evaluatorMint
  simp [Nat.not_le_of_lt hUnder]

theorem replicant_nexus_evaluator_zero_owner_rejected (st : ContractState) :
    replicant_nexus_evaluatorAcceptOwner st 0 = none := by
  simp [replicant_nexus_evaluatorAcceptOwner]
end LeanVerify
