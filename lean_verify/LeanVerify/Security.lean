import LeanVerify.Invariants
namespace LeanVerify
theorem fork_and_clone_projects_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fork_and_clone_projectsMint st amt val = none := by
  simp [fork_and_clone_projectsMint, hLock]

theorem fork_and_clone_projects_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fork_and_clone_projectsUnitCostWei) : fork_and_clone_projectsMint st amt val = none := by
  unfold fork_and_clone_projectsMint
  simp [Nat.not_le_of_lt hUnder]

theorem fork_and_clone_projects_zero_owner_rejected (st : ContractState) :
    fork_and_clone_projectsAcceptOwner st 0 = none := by
  simp [fork_and_clone_projectsAcceptOwner]
end LeanVerify
