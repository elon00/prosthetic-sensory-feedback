-- Grounded in prosthetic-sensory-feedback (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def prosthetic_sensory_feedbackUnitCostWei : Nat := 100000
def prosthetic_sensory_feedbackMaxCap : Nat := 10000
def prosthetic_sensory_feedbackDecimals : Nat := 18
inductive ProstheticSensoryFeedbackErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
