import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_governance_tests_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_governance_testsMint st amt val = none := by
  simp [qmoosa_governance_testsMint, hLock]

theorem qmoosa_governance_tests_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_governance_testsUnitCostWei) : qmoosa_governance_testsMint st amt val = none := by
  unfold qmoosa_governance_testsMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_governance_tests_zero_owner_rejected (st : ContractState) :
    qmoosa_governance_testsAcceptOwner st 0 = none := by
  simp [qmoosa_governance_testsAcceptOwner]
end LeanVerify
