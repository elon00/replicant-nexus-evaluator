-- Grounded in replicant-nexus-evaluator (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def replicant_nexus_evaluatorUnitCostWei : Nat := 100000
def replicant_nexus_evaluatorMaxCap : Nat := 10000
def replicant_nexus_evaluatorDecimals : Nat := 18
inductive ReplicantNexusEvaluatorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
