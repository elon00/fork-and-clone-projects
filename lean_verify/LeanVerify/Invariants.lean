import LeanVerify.Transitions
namespace LeanVerify
def fork_and_clone_projectsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fork_and_clone_projectsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
