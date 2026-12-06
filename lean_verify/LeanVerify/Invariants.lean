import LeanVerify.Transitions
namespace LeanVerify
def iran_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= iran_sovereign_aiQuotaCap
end LeanVerify
