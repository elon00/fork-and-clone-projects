import LeanVerify.Security
namespace LeanVerify
theorem fork_and_clone_projects_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : fork_and_clone_projectsMint st amt val = some st') :
    st'.totalSupply <= fork_and_clone_projectsMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold fork_and_clone_projectsMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem fork_and_clone_projects_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : fork_and_clone_projectsMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold fork_and_clone_projectsMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
