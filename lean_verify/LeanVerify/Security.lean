import LeanVerify.Invariants
namespace LeanVerify
theorem koala_eucalyptus_cache_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : koala_eucalyptus_cacheMint st amt val = none := by
  simp [koala_eucalyptus_cacheMint, hLock]

theorem koala_eucalyptus_cache_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * koala_eucalyptus_cacheUnitCostWei) : koala_eucalyptus_cacheMint st amt val = none := by
  unfold koala_eucalyptus_cacheMint
  simp [Nat.not_le_of_lt hUnder]

theorem koala_eucalyptus_cache_zero_owner_rejected (st : ContractState) :
    koala_eucalyptus_cacheAcceptOwner st 0 = none := by
  simp [koala_eucalyptus_cacheAcceptOwner]
end LeanVerify
