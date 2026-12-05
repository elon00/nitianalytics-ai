import LeanVerify.Correctness
namespace LeanVerify
def nitianalytics_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (nitianalytics_aiExecute nitianalytics_aiInitNode 101 5 true).isSome = true := by decide
example : nitianalytics_aiExecute nitianalytics_aiInitNode 101 5 false = none := by decide
example : nitianalytics_aiExecute { nitianalytics_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
