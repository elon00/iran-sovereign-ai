import LeanVerify.Invariants
namespace LeanVerify
theorem iran_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : iran_sovereign_aiExecute st n c sig = none := by
  simp [iran_sovereign_aiExecute, hP]

theorem iran_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    iran_sovereign_aiExecute st n c false = none := by
  simp [iran_sovereign_aiExecute]

theorem iran_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : iran_sovereign_aiExecute st n c sig = none := by
  unfold iran_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
