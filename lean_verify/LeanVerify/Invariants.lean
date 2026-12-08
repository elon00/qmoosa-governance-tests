import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_governance_testsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_governance_testsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
