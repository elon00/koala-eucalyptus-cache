-- Grounded in koala-eucalyptus-cache (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def koala_eucalyptus_cacheUnitCostWei : Nat := 100000
def koala_eucalyptus_cacheMaxCap : Nat := 10000
def koala_eucalyptus_cacheDecimals : Nat := 18
inductive KoalaEucalyptusCacheErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
