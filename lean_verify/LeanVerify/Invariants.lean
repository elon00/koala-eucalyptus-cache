import LeanVerify.Transitions
namespace LeanVerify
def koala_eucalyptus_cacheSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= koala_eucalyptus_cacheMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
