import LeanVerify.Correctness
namespace LeanVerify
def prosthetic_sensory_feedbackInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (prosthetic_sensory_feedbackMint prosthetic_sensory_feedbackInit 2 (2 * prosthetic_sensory_feedbackUnitCostWei)).isSome = true := by decide
example : prosthetic_sensory_feedbackMint { prosthetic_sensory_feedbackInit with locked := 2 } 1 prosthetic_sensory_feedbackUnitCostWei = none := by decide
example : prosthetic_sensory_feedbackAcceptOwner prosthetic_sensory_feedbackInit 0 = none := by decide
end LeanVerify
