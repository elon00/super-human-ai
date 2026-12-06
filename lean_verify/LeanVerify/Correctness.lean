import LeanVerify.Security
namespace LeanVerify
theorem super_human_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : super_human_aiMint st amt val = some st') :
    st'.totalSupply <= super_human_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold super_human_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem super_human_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : super_human_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold super_human_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
