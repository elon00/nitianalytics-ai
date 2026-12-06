import LeanVerify.Invariants
namespace LeanVerify
theorem nitianalytics_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : nitianalytics_aiExecute st n c sig = none := by
  simp [nitianalytics_aiExecute, hP]

theorem nitianalytics_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    nitianalytics_aiExecute st n c false = none := by
  simp [nitianalytics_aiExecute]

theorem nitianalytics_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : nitianalytics_aiExecute st n c sig = none := by
  unfold nitianalytics_aiExecute
  rw [hSeen]
  simp
end LeanVerify
