import LeanVerify.Security
namespace LeanVerify
theorem circus_harrier_prober_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : circus_harrier_proberMint st amt val = some st') :
    st'.totalSupply <= circus_harrier_proberMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold circus_harrier_proberMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem circus_harrier_prober_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : circus_harrier_proberMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold circus_harrier_proberMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
