-- Grounded in fork-and-clone-projects (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def fork_and_clone_projectsUnitCostWei : Nat := 100000
def fork_and_clone_projectsMaxCap : Nat := 10000
def fork_and_clone_projectsDecimals : Nat := 18
inductive ForkAndCloneProjectsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
