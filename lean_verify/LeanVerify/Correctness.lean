import LeanVerify.Security
namespace LeanVerify
theorem valkyrie_ejection_arbiter_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : valkyrie_ejection_arbiterMint st amt val = some st') :
    st'.totalSupply <= valkyrie_ejection_arbiterMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold valkyrie_ejection_arbiterMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem valkyrie_ejection_arbiter_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : valkyrie_ejection_arbiterMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold valkyrie_ejection_arbiterMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
