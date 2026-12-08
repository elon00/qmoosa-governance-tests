import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_governance_testsInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_governance_testsMint qmoosa_governance_testsInit 2 (2 * qmoosa_governance_testsUnitCostWei)).isSome = true := by decide
example : qmoosa_governance_testsMint { qmoosa_governance_testsInit with locked := 2 } 1 qmoosa_governance_testsUnitCostWei = none := by decide
example : qmoosa_governance_testsAcceptOwner qmoosa_governance_testsInit 0 = none := by decide
end LeanVerify
