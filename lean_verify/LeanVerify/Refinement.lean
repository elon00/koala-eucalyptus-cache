import LeanVerify.Correctness
namespace LeanVerify
def koala_eucalyptus_cacheInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (koala_eucalyptus_cacheMint koala_eucalyptus_cacheInit 2 (2 * koala_eucalyptus_cacheUnitCostWei)).isSome = true := by decide
example : koala_eucalyptus_cacheMint { koala_eucalyptus_cacheInit with locked := 2 } 1 koala_eucalyptus_cacheUnitCostWei = none := by decide
example : koala_eucalyptus_cacheAcceptOwner koala_eucalyptus_cacheInit 0 = none := by decide
end LeanVerify
