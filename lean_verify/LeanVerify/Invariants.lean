import LeanVerify.Transitions
namespace LeanVerify
def replicant_nexus_evaluatorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= replicant_nexus_evaluatorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
