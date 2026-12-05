import LeanVerify.Security
namespace LeanVerify
theorem tensorq_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : tensorqMint st amt val = some st') :
    st'.totalSupply <= tensorqMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold tensorqMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem tensorq_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : tensorqMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold tensorqMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
