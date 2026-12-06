import LeanVerify.State
namespace LeanVerify
def replicant_nexus_evaluatorMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * replicant_nexus_evaluatorUnitCostWei then none
  else if st.totalSupply + amount > replicant_nexus_evaluatorMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def replicant_nexus_evaluatorAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
