import LeanVerify.Transitions
namespace LeanVerify
def nitianalytics_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= nitianalytics_aiQuotaCap
end LeanVerify
