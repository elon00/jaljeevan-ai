import LeanVerify.Invariants
namespace LeanVerify
theorem jaljeevan_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : jaljeevan_aiExecute st n c sig = none := by
  simp [jaljeevan_aiExecute, hP]

theorem jaljeevan_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    jaljeevan_aiExecute st n c false = none := by
  simp [jaljeevan_aiExecute]

theorem jaljeevan_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : jaljeevan_aiExecute st n c sig = none := by
  unfold jaljeevan_aiExecute
  rw [hSeen]
  simp
end LeanVerify
