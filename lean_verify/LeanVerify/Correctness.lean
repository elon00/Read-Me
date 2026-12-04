import LeanVerify.Security
namespace LeanVerify
theorem read_me_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : read_meMint st amt val = some st') :
    st'.totalSupply <= read_meMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold read_meMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem read_me_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : read_meMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold read_meMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
