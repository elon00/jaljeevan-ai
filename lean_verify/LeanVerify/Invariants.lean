import LeanVerify.Transitions
namespace LeanVerify
def jaljeevan_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= jaljeevan_aiQuotaCap
end LeanVerify
