import Init

namespace Screen
open Std Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Tangent to t^2 at 16/25, with denominators cleared.
theorem tangent (t : R) : 800*t ≤ 625*t^2 + 256 := by
  have : 0 ≤ (25*t-16)^2 := OrderedRing.sq_nonneg
  grind

theorem weighted (B R0 U : R)
    (h : 800*(5*R0-U) ≤ 625*B+1280*R0)
    (screen : 5*U ≤ 9*R0) : 256*R0 ≤ 125*B := by grind

theorem screen (q p m d : R)
    (h : p ≤ 1) (hmin : m ≤ 1)
    (hsub : m*p ≤ d) (h4 : 5*(q-m) ≤ 4) :
    5*(q+p-d) ≤ 9 := by
  have h0 : 0 ≤ 1-m := by grind
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left h h0
  grind

theorem implication (B R0 S : R) (h : 256*R0 ≤ 125*B)
    (test : 187625*B ≤ 128*S) : 3002*R0 ≤ S := by grind

#print axioms tangent
#print axioms weighted
#print axioms screen
#print axioms implication
end Screen
