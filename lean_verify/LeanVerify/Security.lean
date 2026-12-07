import LeanVerify.Invariants
namespace LeanVerify
theorem prosthetic_sensory_feedback_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : prosthetic_sensory_feedbackMint st amt val = none := by
  simp [prosthetic_sensory_feedbackMint, hLock]

theorem prosthetic_sensory_feedback_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * prosthetic_sensory_feedbackUnitCostWei) : prosthetic_sensory_feedbackMint st amt val = none := by
  unfold prosthetic_sensory_feedbackMint
  simp [Nat.not_le_of_lt hUnder]

theorem prosthetic_sensory_feedback_zero_owner_rejected (st : ContractState) :
    prosthetic_sensory_feedbackAcceptOwner st 0 = none := by
  simp [prosthetic_sensory_feedbackAcceptOwner]
end LeanVerify
