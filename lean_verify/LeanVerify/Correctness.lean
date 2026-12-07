import LeanVerify.Security
namespace LeanVerify
theorem koala_eucalyptus_cache_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : koala_eucalyptus_cacheMint st amt val = some st') :
    st'.totalSupply <= koala_eucalyptus_cacheMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold koala_eucalyptus_cacheMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem koala_eucalyptus_cache_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : koala_eucalyptus_cacheMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold koala_eucalyptus_cacheMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
