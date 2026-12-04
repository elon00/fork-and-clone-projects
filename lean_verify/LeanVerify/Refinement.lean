import LeanVerify.Correctness
namespace LeanVerify
def fork_and_clone_projectsInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fork_and_clone_projectsMint fork_and_clone_projectsInit 2 (2 * fork_and_clone_projectsUnitCostWei)).isSome = true := by decide
example : fork_and_clone_projectsMint { fork_and_clone_projectsInit with locked := 2 } 1 fork_and_clone_projectsUnitCostWei = none := by decide
example : fork_and_clone_projectsAcceptOwner fork_and_clone_projectsInit 0 = none := by decide
end LeanVerify
