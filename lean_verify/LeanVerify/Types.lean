-- Grounded in qmoosa-governance-tests (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_governance_testsUnitCostWei : Nat := 100000
def qmoosa_governance_testsMaxCap : Nat := 10000
def qmoosa_governance_testsDecimals : Nat := 18
inductive QmoosaGovernanceTestsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
