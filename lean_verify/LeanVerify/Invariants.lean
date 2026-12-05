import LeanVerify.Transitions
namespace LeanVerify
def alexander_graham_bell_aiCurvePrice (supply : Nat) : Nat :=
  alexander_graham_bell_aiInitialPrice + alexander_graham_bell_aiSlope * supply
end LeanVerify
