import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_rwa_commodities_protocolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_rwa_commodities_protocolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
