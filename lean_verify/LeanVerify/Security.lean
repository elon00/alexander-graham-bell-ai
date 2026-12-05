import LeanVerify.Invariants
namespace LeanVerify
theorem alexander_graham_bell_ai_curve_price_nonzero (supply : Nat) :
    alexander_graham_bell_aiCurvePrice supply > 0 := by
  unfold alexander_graham_bell_aiCurvePrice alexander_graham_bell_aiInitialPrice
  omega

theorem alexander_graham_bell_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : alexander_graham_bell_aiDisburse st caller amt = none := by
  simp [alexander_graham_bell_aiDisburse, hAuth]

theorem alexander_graham_bell_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : alexander_graham_bell_aiDisburse st caller amt = none := by
  unfold alexander_graham_bell_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
