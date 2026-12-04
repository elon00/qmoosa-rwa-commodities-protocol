import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_rwa_commodities_protocolInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_rwa_commodities_protocolMint qmoosa_rwa_commodities_protocolInit 2 (2 * qmoosa_rwa_commodities_protocolUnitCostWei)).isSome = true := by decide
example : qmoosa_rwa_commodities_protocolMint { qmoosa_rwa_commodities_protocolInit with locked := 2 } 1 qmoosa_rwa_commodities_protocolUnitCostWei = none := by decide
example : qmoosa_rwa_commodities_protocolAcceptOwner qmoosa_rwa_commodities_protocolInit 0 = none := by decide
end LeanVerify
