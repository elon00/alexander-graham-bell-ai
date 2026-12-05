import LeanVerify.Correctness
namespace LeanVerify
def alexander_graham_bell_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (alexander_graham_bell_aiDisburse alexander_graham_bell_aiInitReserve 7 200).isSome = true := by decide
example : alexander_graham_bell_aiDisburse alexander_graham_bell_aiInitReserve 9 200 = none := by decide
example : alexander_graham_bell_aiDisburse alexander_graham_bell_aiInitReserve 7 600 = none := by decide
end LeanVerify
