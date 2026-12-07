import LeanVerify.Security
namespace LeanVerify
theorem lorikeet_spectrum_analyzer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : lorikeet_spectrum_analyzerMint st amt val = some st') :
    st'.totalSupply <= lorikeet_spectrum_analyzerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold lorikeet_spectrum_analyzerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem lorikeet_spectrum_analyzer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : lorikeet_spectrum_analyzerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold lorikeet_spectrum_analyzerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
