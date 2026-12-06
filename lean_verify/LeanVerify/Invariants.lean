import LeanVerify.Transitions
namespace LeanVerify
def prosthetic_sensory_feedbackSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= prosthetic_sensory_feedbackMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
